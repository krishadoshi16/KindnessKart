from django.shortcuts import render, redirect
from AdminApp.models import User, Order
from django.contrib import messages
from django.core.mail import send_mail
from django.conf import settings
import random

# Create your views here.
def DonorLogin(request):
    if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        try:
            user = User.objects.get(username=username, user_type='driver')
            print(user, 'is User', 'and password is ', user.password)
            print(user.check_password(password))
            if user.check_password(password):
                request.session['driver_id'] = user.id
                request.session['username'] = user.username
                request.session['first_name'] = user.first_name
                request.session['last_name'] = user.last_name
                request.session['email'] = user.email
                return redirect('/driver/')
            else:
                messages.error(request, 'Invalid password.')
        except User.DoesNotExist:
            messages.error(request, 'User does not exist.')
    return render(request, 'Dri-login.html')

def DriINdex(request):
    if 'driver_id' in request.session:
        did = request.session['driver_id']
        pen = Order.objects.filter(o_status='2').count()
        com = Order.objects.filter(o_status='3',payment_status='1').count()
        penOrd = Order.objects.filter(o_status='2',driver=did)
        return render(request, 'Dri-index.html',{'pen':pen,'com':com,'penOrd':penOrd})
    else:
        return redirect('/driver/DriLogin/')

def DriLogout(request):
    del request.session['driver_id'] 
    del request.session['username']
    del request.session['first_name']
    del request.session['last_name']
    del request.session['email']
    return redirect('/driver/DriLogin/')

def DisOrders(request):
   if 'driver_id' in request.session:       
      did = request.session['driver_id']
      orders = Order.objects.filter(driver_id=did)
      print(orders)
      return render(request, 'Dri-DisplayOrder.html',{'orders':orders})
   else:
      return redirect('/driver/DriLogin/')

def DeliverOrder(request, id):
    if 'driver_id' in request.session:
        order = Order.objects.get(order_id=id)
        order.o_status = '3'
        order.payment_status = '1'
        order.save()
        user = User.objects.get(id=order.customer_id)
        print(user.email)
        subject = 'Order Delivered'
        message = 'Your order has been delivered successfully.'
        email_from = settings.EMAIL_HOST_USER
        recipient_list = [user.email, ]
        send_mail(subject, message, email_from, recipient_list)
        return redirect('/driver/DriOrders/')
    else:
        return redirect('/driver/DriLogin/')

def DriForgot(request):
    return render(request,'Dri-forgot-password.html')

def DriSendOtp(request):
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
        return render(request, 'Dri-reset-password.html')
    else:
        messages.error(request, 'Email does not exist.')
        return render(request, 'Dri-forgot-password.html')
    
def DriReset(request):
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
                return redirect("/driver/DriLogin/")
            except User.DoesNotExist:
                messages.error(request, "Invalid OTP")
                return render(request, "Dri-forgot-password.html")
        else:
            print(f'{T_pass} and confirm password {T_cpass}')
            messages.error(request, "New password and confirm password does not match")
            return render(request, "Dri-reset-password.html")
    else:
        return redirect("/driver/forgot/")

