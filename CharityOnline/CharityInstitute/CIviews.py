import datetime
from datetime import date
import random

from django.contrib import messages
from django.core.mail import send_mail
from django.shortcuts import render, redirect
from django.utils import timezone

from CharityOnline import settings
from AdminApp.models import DonationRequest, Product, User, CharityInstitute, FundTransfer,tblAdmin
from CharityInstitute.Cforms import InstituteForm, EditProfile
from django.db.models import Sum


# Create your views here.
def charityIndex(request):
    if 'CharityUser_id' in request.session:
        cid = request.session['CharityUser_id']
        
        #total request recieved
        creq = DonationRequest.objects.filter(charity_id=cid).count()
        
        #total Pending Request
        preq = DonationRequest.objects.filter(charity_id=cid,status='Pending').count()
        print('donation pending request',preq)

        #today's Request
        dat = date.today()
        print(dat)
        don = DonationRequest.objects.filter(requested_at__date=dat)

        print(DonationRequest.objects.filter(requested_at=dat))


        # calculate
        tot = FundTransfer.objects.filter(charity_id=cid,status='Completed').aggregate(Sum('amount'))
        # access
        total = tot['amount__sum']
        return render(request, 'CIndex.html', {'donation': don, 'creq': creq, 'total': total,'pen':preq})
    else:
        return redirect('/charity/CharityLogin/')


def CIDonationReq(request):
    if 'CharityUser_id' in request.session:
        cid = request.session['CharityUser_id']
        don = DonationRequest.objects.filter(charity_id=cid)
        return render(request, 'CIDisplayDR.html', {'donation': don})
    else:
        return redirect('/charity/CharityLogin/')

def AcceptDonRequest(request,id):
    req = DonationRequest.objects.get(request_id=id)
    pr = Product.objects.get( product_id = req.product_id )
    pr.prod_quen+=req.quantity_requested
    pr.available = 1
    pr.save()
    req.status = 'Approved'
    req.save()
    return redirect('/charity/DisRequest/')

def RejectDonRequest(request,id):
    rej = DonationRequest.objects.get(request_id=id)
    rej.status = 'Rejected'
    rej.save()
    return redirect('/charity/DisRequest/')

def CIFundRequest(request):
    if 'CharityUser_id' in request.session:
        cid = request.session['CharityUser_id']
        f = FundTransfer.objects.filter(charity_id=cid)
        return render(request, 'CIFundDisplay.html', {'fund': f})
    else:
        return redirect('/charity/CharityLogin/')

def SendFundRequest(request):
    if 'CharityUser_id' in request.session:
        if request.method == 'POST':
            amt = request.POST['amount']
            cid = request.session['CharityUser_id']
            charity1 = CharityInstitute.objects.get(user_id = cid)
            admin_in = tblAdmin.objects.get(pk=1)
            ft = FundTransfer(admin=admin_in,charity=charity1,amount=amt, status='Pending')
            ft.save()
            return redirect('/charity/DisFundReq/')
        else:
            return render(request,'CIFUndRequest.html')
    else:
        return redirect('/charity/CharityLogin/')

def CILogin(request):
    if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        try:
            user = User.objects.get(username=username)
            
            if user.check_password(password):
                print(user.id)
                request.session['CharityUser_id'] = user.id
                request.session['username'] = user.username
                request.session['first_name'] = user.first_name
                request.session['last_name'] = user.last_name
                request.session['email'] = user.email
                return redirect('/charity/CIndex/')
            else:
                messages.error(request, 'Invalid password.')
        except User.DoesNotExist:
            messages.error(request, 'User does not exist.')
    return render(request, 'CILogin.html')


def CILogout(request):
    if 'CharityUser_id' in request.session:
        del request.session['CharityUser_id']
        del request.session['username']
        del request.session['first_name']
        del request.session['last_name']
        del request.session['email']
        return redirect('/charity/CharityLogin')
    else:
        return redirect('/charity/CharityLogin')


def CForgorPass(request):
    return render(request, 'CI-forgot-password.html')


def CharitySendOTP(request):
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
        return render(request, 'CI-reset-password.html')
    else:
        messages.error(request, 'Email does not exist.')
        return render(request, 'CI-forgot-password.html')


def CISetPassword(request):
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
                return redirect("/charity/CharityLogin/")
            except User.DoesNotExist:
                messages.error(request, "Invalid OTP")
                return render(request, "CI-forgot-password.html")
        else:
            print(f'{T_pass} and confirm password {T_cpass}')
            messages.error(request, "New password and confirm password does not match")
            return render(request, "CI-reset-password.html")
    else:
        return redirect("/charity/CIForgot/")


def CIRegister(request):
    if request.method == 'POST':
        firstname = request.POST['first_name']
        lastname = request.POST['last_name']
        username = request.POST['username']
        password = request.POST['password']
        email = request.POST['email']
        phone_number = request.POST['phone_number']
        address = request.POST['address']
        da = datetime.datetime.now()

        User.objects.create_user(first_name=firstname, last_name=lastname, username=username, password=password,
                                 email=email, phone_number=phone_number, address=address, user_type='charity',
                                 is_superuser=0, is_staff=0, is_active=1, date_joined=da, otp=0, otp_used=0)
        
        return redirect('/charity/CharityLogin/')
    else:
        return render(request, 'CIRegister.html')


def CharityUpdate(request):
    print('inside functionnnnnnnnnn')
    if 'CharityUser_id' in request.session:
        if request.method == "POST":
            id = request.session['CharityUser_id']
            
            try:
                cuser = CharityInstitute.objects.get(user_id=id)
                e = CharityInstitute.objects.get(user_id=id)
                form = InstituteForm(request.POST, instance=e)

                if form.is_valid():
                    form.save()
                    return redirect('/charity/profile/')
                else:
                    messages.error(request, 'Errors in form')
                    print(form)
                    return redirect('/charity/profile/')
            except CharityInstitute.DoesNotExist:
                cid = request.session['CharityUser_id']
                ac_nm = request.POST['account_holder_name'] 
                bk_nm = request.POST['bank_name']
                code = request.POST['ifsc_code']
                ac_hnm= request.POST['account_holder_name']

                CI = CharityInstitute(user_id=cid,bank_account_number=ac_nm,bank_name=bk_nm,ifsc_code=code,account_holder_name=ac_hnm)
                CI.save()
                return redirect('/charity/profile/')
            
        return render(request, 'CIProfile.html', {'cuser': cuser})
    else:
        return redirect('/charity/CILogin')


def profile(request):
    if 'CharityUser_id' in request.session:
        cid = request.session['CharityUser_id']
        e = User.objects.get(id=cid)
    
        try:
            e1 = CharityInstitute.objects.get(user_id=cid)
        except CharityInstitute.DoesNotExist:
            e1 = None  # Or handle accordingly
        return render(request, 'CIProfile.html', {'cuser': e, 'us': e1})
    
        # e1 = CharityInstitute.objects.get(user_id=cid)
        return render(request, 'CIProfile.html', {'cuser': e, 'us': e1})
    else:
        return redirect('/charity/charityLogin/')

    

def editProfile(request):
    if 'CharityUser_id' in request.session:
        if request.method == "POST":
            id = request.session['CharityUser_id']
            e = User.objects.get(id=id)
            print(e, 'Is USER')
            form = EditProfile(request.POST, instance=e)

            if form.is_valid():
                form.save()
                return redirect('/charity/profile')
            else:
                messages.error(request, 'Errors in form')
                print(form)
                return redirect('/charity/profile/')
        else:
            cid = request.session['CharityUser_id']
            print(cid)
            cuser = User.objects.get(id=cid)
            print(cuser, 'in gettttttt')
        return render(request, 'CIProfile.html', {'cuser': cuser})
    else:
        return redirect('/charity/CILogin')
