import datetime
import random

from django.conf import settings
from django.shortcuts import render, redirect
from django.contrib import messages
from django.core.mail import send_mail

from AdminApp.forms import ProductForm
from AdminApp.functions import handle_uploaded_file
from AdminApp.models import User, Donor, Product, DonationRequest, CharityInstitute, Category
from CharityInstitute.Cforms import EditProfile


# Create your views here.
def DIndex(request):
    if 'donor_id' in request.session:
        did = request.session['donor_id']
        don = DonationRequest.objects.filter(status='pending',product__donor_id=did)
        item = Product.objects.filter(donor_id=did).count()
        
        approved_requests = DonationRequest.objects.filter(product__donor_id=did, status='Approved'
            ).count()
        pending_requests = DonationRequest.objects.filter(product__donor_id=did, status='Pending'
            ).count()
        return render(request, 'D-Index.html',{'req':don,'item':item,'Approve':approved_requests,'pend':pending_requests})
    else:
        return redirect('/donor/DLogin/')


def DonorLogin(request):
    if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        try:
            user = User.objects.get(username=username, user_type='donor')
            print(user, 'is User', 'and password is ', user.password)
            print(user.check_password(password))
            if user.check_password(password):
                request.session['donor_id'] = user.id
                request.session['username'] = user.username
                request.session['first_name'] = user.first_name
                request.session['last_name'] = user.last_name
                request.session['email'] = user.email
                return redirect('/donor/')
            else:
                messages.error(request, 'Invalid password.')
        except User.DoesNotExist:
            messages.error(request, 'User does not exist.')
    return render(request, 'D-login.html')


def RequestDonation(request):
    if 'donor_id' in request.session:
        if request.method == 'POST':
            proid = request.POST['product']
            charityid= request.POST.get('user_id')
            print(charityid,'charity from dropdown')
            quanRequested = request.POST['quantity_requested']

            
            charity1 = CharityInstitute.objects.get(user_id=charityid)
            print(charity1,'from instanceeeeee')
            pr = Product.objects.get(product_id=proid)

            DonationRequest.objects.create(charity=charity1, product=pr, quantity_requested=quanRequested,
                                           status='Pending')
            return redirect('/donor/')

        else:
            did = request.session['donor_id']
            prod = Product.objects.filter(donor_id= did)
            CI = CharityInstitute.objects.all()

            return render(request, 'D-RequestToDonate.html', {'products': prod,'charity':CI})
    else:
        return redirect('/donor/DLogin/')


def DonorRegister(request):
    if request.method == 'POST':
        firstname = request.POST['first_name']
        lastname = request.POST['last_name']
        username = request.POST['username']
        password = request.POST['password']
        email = request.POST['email']
        phone_number = request.POST['phone_number']
        address = request.POST['address']
        da = datetime.datetime.now()

        donor = User.objects.create_user(first_name=firstname, last_name=lastname, username=username, password=password,
                                         email=email, phone_number=phone_number, address=address, user_type='donor',
                                         is_superuser=0, is_staff=0, is_active=1, date_joined=da, otp=0, otp_used=0)

        Donor.objects.create(user=donor)
        return redirect('/donor/DLogin/')
    else:
        return render(request, 'D-Register.html')


def DonorLogout(request):
    del request.session['donor_id']
    del request.session['username']
    del request.session['first_name']
    del request.session['last_name']
    del request.session['email']
    return redirect('/donor/DLogin/')


def DonorProfile(request):
    if 'donor_id' in request.session:
        if request.method == "POST":
            id = request.session['donor_id']
            e = User.objects.get(id=id)
            print(e, 'Is USER')
            form = EditProfile(request.POST, instance=e)

            if form.is_valid():
                form.save()
                return redirect('/donor/Dprofile')
            else:
                messages.error(request, 'Errors in form')
                print(form)
                return redirect('/donor/Dprofile/')
        else:
            cid = request.session['donor_id']
            print(cid)
            cuser = User.objects.get(id=cid)
            print(cuser, 'in gettttttt')
        return render(request, 'D-Profile.html', {'cuser': cuser})
    else:
        return redirect('/donor/DLogin')


def DisplayDonatedItems(request):
    if 'donor_id' in request.session:
        did = request.session['donor_id']
        don = DonationRequest.objects.filter(product__donor_id=did)
        return render(request,'D-DisplayDI.html',{'items':don})
    else:
        return redirect('/donor/DLogin/')

def DisplayDonationRequest(request):
    if 'donor_id' in request.session:
        did = request.session['donor_id']
        req = DonationRequest.objects.filter(product__donor_id=did)
        return render(request,'D-DisplayDR.html',{'req':req})
    else:
        return redirect('/donor/DLogin/')


def InsertProduct(request):
    cat = Category.objects.all()
    if request.method == 'POST':
        cat = Category.objects.all()
        form = ProductForm(request.POST, request.FILES)
        if form.is_valid():
            print("1111111111111111111111111111111111111")
            try:
                donor_id = request.session['donor_id'] 
                donor = Donor.objects.get(pk=donor_id)
                product = form.save(commit=False)
                product.donor = donor
                handle_uploaded_file(request.FILES['image'])
                product.save()  
                return redirect("/donor/DonRequest/")
            except Exception as e:
                messages.error(request,e)
    else:
        form = ProductForm()
    return render(request, 'D-InsertProduct.html',{'category':cat})


def DonorForgotPassword(request):
    return render(request,'D-forgot-password.html')


def DonorSendOTP(request):
    otp1 = random.randint(10000, 99999)
    e = request.POST['email']
    request.session['temail'] = e
    obj = User.objects.filter(email=e).count()
    if obj == 1:
        val = User.objects.filter(email=e).update(otp=otp1, otp_used=0)
        subject = 'OTP Verification'
        message = f'Your OTP is {otp1}. Please use it to reset your account password.'
        email_from = settings.EMAIL_HOST_USER
        recipient_list = [e, ]
        send_mail(subject, message, email_from, recipient_list)
        return render(request, 'D-reset-password.html')
    else:
        messages.error(request, 'Email does not exist.')
        return render(request, 'D-forgot-password.html')


def DonorSetPassword(request):
    if request.method == 'POST':
        T_otp = request.POST['otp']
        T_pass = request.POST['pass']
        T_cpass = request.POST['cpass']
        if T_pass == T_cpass:
            e = request.session['temail']
            try:
                user = User.objects.get(email=e, otp=T_otp, otp_used=0)
                user.set_password(T_pass)
                user.otp_used = 1
                user.save()
                return redirect("/donor/DLogin/")
            except User.DoesNotExist:
                messages.error(request, "Invalid OTP")
                return render(request, "D-forgot-password.html")
        else:
            print(f'{T_pass} and confirm password {T_cpass}')
            messages.error(request, "New password and confirm password does not match")
            return render(request, "D-reset-password.html")
    else:
        return redirect("/donor/DForgot/")