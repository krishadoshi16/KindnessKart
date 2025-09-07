from django.core.mail import send_mail
from django.shortcuts import render, redirect
from django.contrib import messages
from django.utils.dateparse import parse_date
from django.db.models import Sum
from django.conf import settings
import random
import datetime

from AdminApp.functions import handle_uploaded_file
from AdminApp.models import tblAdmin, User, Category, Product, FundTransfer, Feedback, Order, Drivers, OrderDetails
from AdminApp.forms import CatForm, ProductForm, ProfileForm

from django.db import connection
from django.shortcuts import render
from django.views.generic import View

from rest_framework.views import APIView
from rest_framework.response import Response

# Create your views here.
class HomeView(View):
    def get(self, request, *args, **kwargs):
        return render(request, 'index.html', {"customers": 10})


class ChartData(APIView):
    authentication_classes = []
    permission_classes = []

    def get(self, request, format=None):
        #qs = Company.objects.all()
        cursor=connection.cursor()
        cursor.execute('''SELECT DATE_FORMAT(o.ordered_at, '%m-%Y') AS month,
       SUM(od.subtotal) AS total_sales_margin
        FROM orders o
        JOIN Order_Details od ON o.order_id = od.order_id
        WHERE o.o_status = '1'
        GROUP BY DATE_FORMAT(o.ordered_at, "%Y-%m")
        ORDER BY month ASC;''')
        qs=cursor.fetchall()
        print(qs)
        labels = []
        default_items = []

        for item in qs:

            labels.append(item[0])
            default_items.append(item[1])

        data = {
            "labels": labels,
            "default": default_items,
        }
        return Response(data)

def adminIndex(request):
    feed = Feedback.objects.all()[:2]
    freq = FundTransfer.objects.filter(status='Pending')[:5]

    users = User.objects.all().exclude(user_type='admin').count()

    #FundRequest
    cfreq = FundTransfer.objects.all().count()

    #calculate Sales
    order_tot = Order.objects.filter(o_status='3').aggregate(Sum('total_price'))
    totSale = order_tot['total_price__sum']

    # calculate fund Transfer
    tot = FundTransfer.objects.filter(status='Completed').aggregate(Sum('amount'))
    total = tot['amount__sum']
    return render(request, 'index.html',{'feed':feed,'freq':freq,'ftran':total,'sale':totSale,'cfreq':cfreq,'user':users})

def adminlogin(request):
    if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        try:
            user = User.objects.get(username=username)
            print(user ,'is User', user.password)

            if password == user.password:
                print('password Match','type-',user.user_type)
                if user.user_type == 'admin':

                    admin = tblAdmin.objects.get(user=user)
                    request.session['user_id'] = user.id
                    request.session['username'] = user.username
                    request.session['first_name'] = user.first_name
                    request.session['last_name'] = user.last_name
                    request.session['email'] = user.email
                    request.session['admin_id'] = admin.pk
                    return redirect('/AIndex/')
                else:
                    messages.error(request, 'You are not an Admin.')
            else:
                messages.error(request, 'Invalid password.')
        except user.DoesNotExist:
            messages.error(request, 'User does not exist.')
        except tblAdmin.DoesNotExist:
            messages.error(request, 'Admin record does not exist.')
    return render(request, 'AdminLogin.html')

def AdminLogout(request):
    del request.session['user_id']
    del request.session['username']
    del request.session['first_name']
    del request.session['last_name']
    del request.session['email']
    del request.session['admin_id']
    return redirect('/Alogin/')

def AdminForgot(request):
    return render(request,'forgot-password.html')

def sendotp(request):
    otp1 = random.randint(10000,99999)
    e = request.POST['email']
    request.session['temail']=e
    obj = User.objects.filter(email=e).count()
    if obj == 1:
        val = User.objects.filter(email=e).update(otp=otp1, otp_used=0)
        subject = 'OTP Verification'
        message =f'Your OTP is {otp1}. Please use it to reset your account password.'
        email_from = settings.EMAIL_HOST_USER
        recipient_list = [e, ]
        send_mail(subject, message, email_from, recipient_list)
        return render(request, 'reset-password.html')
    else:
        messages.error(request, 'Email does not exist.')
        return render(request, 'forgot-password.html')

def set_password(request):
    if request.method == 'POST':
        T_otp = request.POST['otp']
        T_pass = request.POST['pass']
        T_cpass = request.POST['cpass']
        if T_pass == T_cpass:
            e = request.session['temail']
            val = User.objects.filter(email=e, otp = T_otp, otp_used = 0).count()
            if val == 1:
                User.objects.filter(email=e).update(otp_used = 1,password = T_pass)
                return redirect("/Alogin")
            else:
                messages.error(request,"Invalid OTP")
                return render(request,"forgot-password.html")
        else:
            messages.error(request,"New password and confirm password does not match")
            return render(request,"reset-password.html")
    else:
        return redirect("/forgot_password/")

def AdminProfile(request):
    if 'user_id' in request.session:
        aid = request.session['admin_id']
        
        if request.method == 'POST':
            ad = User.objects.get(id=aid,user_type='admin')
            form = ProfileForm(request.POST, instance=ad)
            if form.is_valid():
                form.save()
                return redirect('/upProfile/')
            else:
                messages.error(request, 'Form is not valid. Please enter proper data.')
                return render(request,"AdminProfile.html",{'form':form,'user':ad})
        else:
            ad = User.objects.get(id=aid,user_type='admin')
            return render(request,"AdminProfile.html",{'user':ad})
    else:
        return redirect('/Alogin')
    
def CategoryDisplay(request):
    if 'user_id' in request.session:
        ca = Category.objects.all()
        return render(request, 'DisplayCategory.html',{'c':ca})
    else:
        return redirect('/Alogin')

def InsertCategory(request):
    if 'user_id' in request.session:
        if request.method == 'POST':
            form = CatForm(request.POST)
            print('Form-----',form)
            if form.is_valid():
                try:
                    form.save()
                    messages.success(request, 'Category added successfully!')
                    return redirect('/Cat/')
                except Exception as e:
                    messages.error(request, f'Error: {e}')
            else:
                messages.error(request, 'Form is not valid. Please proper data.')
        else:
            form = CatForm()
            return render(request, 'InsertCategory.html', {'form': form})
    else:
        return redirect('/Alogin')

def UpdateCategory(request,id):
    if 'user_id' in request.session:
        if request.method == "POST":
            e = Category.objects.get(category_id=id)
            form = CatForm(request.POST, instance=e)
            if form.is_valid():
                try:
                    form.save()
                    return redirect('/Cat/')
                except Exception as ex:
                    messages.error(request, f'Error: {ex}')
        else:
            e = Category.objects.get(category_id=id)
        return render(request,'UpdateCategory.html',{'c':e})
    else:
        return redirect('/Alogin')

def deleteCate(request,id):
    if 'user_id' in request.session:
        aid = Category.objects.get(category_id=id)
        aid.delete()
        return redirect('/Cat/')
    else:
        return redirect('/Alogin')

def DisplayProducts(request):
    pr = Product.objects.filter(available=1)
    return render(request,'DisplayProducts.html',{'pro':pr})

def UpdateProduct(request,id):
    cat = Category.objects.all()
    if request.method == 'POST':
        pr = Product.objects.get(product_id=id)
        cat = Category.objects.all()
        form = ProductForm(request.POST, request.FILES, instance=pr)
        if form.is_valid():
            print("1111111111111111111111111111111111111")
            try:
                handle_uploaded_file(request.FILES['image'])
                form.save()
                return redirect("/product/")
            except:
                    print('Error in update product')
    else:
        print('Inside getttttttttttt')
        pr = Product.objects.get(product_id=id)
    return render(request,'UpdateProduct.html',{'prod':pr,'category':cat})

def DisplayFundRequest(request):
    if 'user_id' in request.session:
        dr = FundTransfer.objects.all()
        return render(request, 'DisplayFundRequest.html',{'dr':dr})
    else:
        return redirect('/Alogin')

def AcceptFundReq(request,id):
    if 'user_id' in request.session:
        req = FundTransfer.objects.get(transaction_id=id)
        req.status='Completed'
        req.save()
        return redirect('/fRequest/')
    else:
        return redirect('/Alogin/')

def RejectFundReq(request,id):
    if 'user_id' in request.session:
        req = FundTransfer.objects.get(transaction_id=id)
        req.status='Failed'
        req.save()
        return redirect('/fRequest/')
    else:
        return redirect('/Alogin/')

def category_report(request):
    cat = Category.objects.all()
    if request.method == "POST":
        sd = request.POST.get('category_id')
        pro = Product.objects.filter(category=sd)
    else:
        cat = Category.objects.all()
        pro = Product.objects.all()
    return render(request, "Report_Category.html", {'pro': pro, 'cate': cat})

def FundRequest_DateReport(request):
    if request.method == "POST":
        sd = request.POST.get('startdt')
        ed = request.POST.get('endddt')
        start = parse_date(sd)
        end = parse_date(ed)
        trans_dt = FundTransfer.objects.filter(transferred_at__range=[start, end])
        return render(request,'Date_report.html',{'frd':trans_dt})
    else:
        trans_dt = FundTransfer.objects.all()
    return render(request,'Date_report.html',{'frd':trans_dt})

def DisplayOrders(request):
    ord = Order.objects.all()
    return render(request, 'DisplayOrder.html',{'ord':ord})

def DisplayDrivers(request):
    dr = Drivers.objects.all()
    return render(request, 'DisplayDrivers.html',{'dr':dr})

def AddNewDriver(request):
    if request.method == 'POST':
        firstname = request.POST['first_name']
        lastname = request.POST['last_name']
        username = request.POST['username']
        password = request.POST['password']
        email = request.POST['email']
        phone_number = request.POST['phone_number']
        address = request.POST['address']
        da = datetime.datetime.now()

        dri = User.objects.create_user(first_name=firstname, last_name=lastname, username=username, password=password,
                                 email=email, phone_number=phone_number, address=address, user_type='driver',
                                 is_superuser=0, is_staff=0, is_active=1, date_joined=da, otp=0, otp_used=0)

        print('driver created iiddddd:',dri.id)                                 
        ld = User.objects.filter(user_type='driver',id=dri.id).first()
        firstname = request.POST['license_number']
        lastname = request.POST['vehicle_details']       
        if not ld:
            messages.error(request, "No driver user found to associate.")
            return redirect('/CreateDriver/')
        
        Drivers.objects.create(user=ld, license_number=firstname, vehicle_details=lastname, available='Yes', update_at=da)
        subject = "Welcome to the Driver App!"
        message = f"Hi {ld.first_name},\n\nYour driver account has been successfully created. You can now log in to the Driver Portal using your credentials:\n\nUsername: {ld.username}\nPassword: {password}\n\n Note: you can change your password later using register email.\n\nThank you,\nAdmin"
        from_email = settings.EMAIL_HOST_USER
        recipient_list = [ld.email]

        send_mail(subject, message, from_email, recipient_list)
        return redirect('/DisDrivers/')                     

    return render(request, 'CreateDriver.html')

def AcceptOrder(request,id):
    order = Order.objects.get(order_id=id)
    ord = Order.objects.all()
    try:
        if order.o_status == '0':
            order_details = OrderDetails.objects.filter(order=order)
            print(order_details)
            
            for detail in order_details:
                product = detail.product
                if product.prod_quen >= detail.quantity:
                    product.prod_quen -= detail.quantity
                    product.save()
                else:
                    messages.error(request, f"Insufficient stock for product: {product.name}")
                    order.o_status = '4'
                    return redirect("/DisOrders/")
            order.o_status = '1' 
            order.save()
            return redirect("/DisOrders/")
        return render(request, 'DisplayOrder.html',{'ord':ord})
    except Order.DoesNotExist:
        messages.error(request, "Order not found.")
        return redirect("/DisOrders/")

def RejectOrder(request,id):
    order = Order.objects.get(order_id=id)
    ord = Order.objects.all()
    try:
        if order.o_status == '0':
            order.o_status = '4'
            order.payment_status='3'
            order.save()
            return redirect("/DisOrders/")
        return render(request, 'DisplayOrder.html',{'ord':ord})
    except Order.DoesNotExist:
        messages.error(request, "Order not found.")
        return redirect("/DisOrders/")

def AssignOrder(request,id):
    if request.method == 'POST':
        driver_id = request.POST['driver_id']
        order = Order.objects.get(order_id=id)
        driver = Drivers.objects.get(user_id=driver_id)
        order.driver_id = driver
        order.o_status = 2
        driver.save()
        order.save()
        return redirect('/DisOrders/')
    else:
        order = Order.objects.get(o_status=1,order_id=id)
        drivers = Drivers.objects.all()
        return render(request, 'AssignDriver.html', {'orders': order, 'drivers': drivers})