import datetime
from datetime import date
from django.shortcuts import render, redirect
from django.contrib import messages
from django.db.models import Avg
from django.http import JsonResponse
from django.conf import settings
from django.core.mail import send_mail

from CustomerApp.cart import client_Cart
from AdminApp.models import User, Customer, Product,Category,Feedback,CartTable,Order,OrderDetails
from django.core.paginator import Paginator, PageNotAnInteger, EmptyPage

def CLogin(request):
  if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        print(username, password,'---------------')
        try:
            if username and password != '':
                user = User.objects.get(username=username, user_type='customer')
                
                print(user.check_password(password))
                if user.check_password(password):
                    request.session['client_id'] = user.id
                    request.session['username'] = user.username
                    request.session['first_name'] = user.first_name
                    request.session['last_name'] = user.last_name
                    request.session['cemail'] = user.email
                    return redirect('/client/cust_index/')
                else:
                    messages.error(request, 'Invalid password.')
            else:
                messages.error(request, 'Enter Username and Password')
        except User.DoesNotExist:
            messages.error(request, 'User does not exist.')
        
  return render(request,'CLogin.html')

def CLogout(request):
    del request.session['client_id']
    del request.session['username']
    del request.session['first_name']
    del request.session['last_name']
    return redirect('/client/client_login/')

def CRegister(request):
    if request.method == 'POST':
        firstname = request.POST['first_name']
        lastname = request.POST['last_name']
        username = request.POST['username']
        password = request.POST['password']
        email = request.POST['email']
        phone_number = request.POST['phone_number']
        address = request.POST['address']
        da = datetime.datetime.now()

        cust = User.objects.create_user(first_name=firstname, last_name=lastname, username=username, password=password,
                                         email=email, phone_number=phone_number, address=address, user_type='customer',
                                         is_superuser=0, is_staff=0, is_active=1, date_joined=da, otp=0, otp_used=0)

        Customer.objects.create(user=cust)
        return redirect('/client/client_login/')
    else:
        return render(request,'CRegister.html')

def CIndex(request):
    #static count product of each category 
    oc = Product.objects.filter(category=1).count()
    wc = Product.objects.filter(category=2).count()
    menc = Product.objects.filter(category=3).count()

    #Just Arrived
    rprod = Product.objects.filter(available=1).order_by('-product_id')[:4]
    
    #trendy products
    high_rated = Product.objects.annotate(avg_rating=Avg('feedback__rating')).filter(avg_rating__gte=4, avg_rating__isnull=False).order_by('-feedback__feedback_id')[:4]
    return render (request, 'cust_index.html',{'rprod':rprod,'wc':wc,'oc':oc,'menc':menc,'rats':high_rated})

def DisplayProductsL(request):
    pro = Product.objects.filter(available=1)

    page = request.GET.get('page', 1)
    paginator = Paginator(pro, 6)
    try:
        prod = paginator.page(page)
    except PageNotAnInteger:
        prod = paginator.page(1)
    except EmptyPage:
        prod = paginator.page(paginator.num_pages)
    return render(request, 'shop.html',{'prod':pro,'prod':prod})

def ProdcutDetail(request,id):
    prod = Product.objects.get(available=1,product_id=id)
    fedcount = Feedback.objects.filter(product_id=id).count()
    feddis = Feedback.objects.filter(product_id=id)
    return render(request,'ProductDetails.html',{'prod':prod,'fc':fedcount,'dis':feddis})

def InsertFeedback(request):
    if 'client_id' in request.session:
        if request.method == 'POST':
            feed = request.POST.get('comments')
            pid = request.POST.get('product_id')
            print(pid,'is product idddddds')
            rate = request.POST.get('rating')
            cid = request.session['client_id']
            f = Feedback(customer_id=cid, product_id=pid, rating=rate, comments=feed)
            f.save()
            return redirect('/client/ProdD/%s' % pid)
    else:
        return redirect('/client/client_login/')

def ShowCart(request):
    if 'client_id' in request.session:
        cid = request.session['client_id']
        cart_item = CartTable.objects.filter(customer_id=cid)
        total=0
        for data in cart_item:
            total=data.cart_total+total
        ship=50
        grand_total=total+ship
        return render(request, "cart.html", {"item": cart_item,'sub':total,'gt':grand_total})
    else:
        return redirect('/client/client_login/')

def cart_clear(request):
    if 'client_id' in request.session:
        cid = request.session['client_id']
        c = CartTable.objects.filter(customer=cid)
        c.delete()
        return redirect("/client/showCart/")
    else:
        cart = client_Cart(request)
        cart.clear()
        return redirect("/client/showCart/")

def cart_dalete(request,id):
    if 'client_id' in request.session:
        cid = CartTable.objects.get(cart_id=id)
        cid.delete()
        return redirect("/client/showCart/")
    else:
        cart = client_Cart(request)
        p = Product.objects.get(product_id=id)
        cart.remove(p)
        return redirect("/client/showCart/") 

def insert_cart(request):
    if 'client_id' in request.session:
        qty = request.POST.get("cart_quantity")
        print(type(qty),'type of quentity')
        print(qty,'quentity in cart insert')
        pid = request.POST.get("product_id")

        cid = request.session['client_id']
        prid = Product.objects.get(product_id=pid)
        print(prid,'productttttttttttttin cart insert',prid.price)
        d = date.today()
        amt = int(qty) * prid.price
        ca = CartTable(product_id=pid, customer_id=cid, cart_quantity=qty, cart_total=amt, cart_date=d)


        ca.save()
        return redirect('/client/showCart/')
    else:
	    return redirect('/client/client_login/')

def count_cart(request):
    if 'client_id' in request.session:
        cid=request.session['client_id']
        c1=CartTable.objects.filter(customer=cid).count()
    else:
        c = Cart(request)
        c1 = 0
        for x in c:
            print('xxxxxxxxxxxxxxxxxxxxxxxxx in else without login ',x)
            c1 = c1 + 1
        print("------------- count ---------------", c1)
    return render(request, "cart_count.html", {"total": c1})

def sort_product(request,id):
    if id == 1:
        results = Product.objects.filter(available=1).order_by("-price")
    elif id==2:
        results = Product.objects.filter(available=1).order_by("price")
    else:
        messages.error(request,'Please select')
    page = request.GET.get('page', 1)
    paginator = Paginator(results, 6)
    try:
        prod = paginator.page(page)
    except PageNotAnInteger:
        prod = paginator.page(1)
    except EmptyPage:
        prod = paginator.page(paginator.num_pages)
    
    return render(request, 'shop.html', {'prod': results,'prod':prod})

def search_product(request):
    if request.method == "GET":
        pname = request.GET["prod_name"]
        prod = Product.objects.filter(name__contains=pname,available=1)
        print(prod, 'in search')
        pro = Product.objects.filter(name__contains=pname,available=1).count()
        if pro == 0:
            return redirect('/client/404/')
    else:
        prod = Product.objects.all()
    return render(request, 'shop.html', {'prod': prod})

def OrderHistory(request):
    if 'client_id' in request.session:
        cid = request.session['client_id']
        order = Order.objects.filter(customer=cid).order_by('-order_id')
        return render(request, 'OrderHistory.html',{'order':order})
    else:
        return redirect('/client/client_login')

def client_Checkout(request):
    if 'client_id' in request.session:
        cid = request.session['client_id']
        user = Customer.objects.get(user_id=cid)
        
        items = CartTable.objects.filter(customer=cid)
        total = 0
        for data in items:
            total = data.cart_total + total
        print("000000000000000000000000000000000000000", total)
        ship = 50
        gt = total + ship
        return render(request, "checkout.html",
                      {'user': user, 'sub': total, 'ship': ship, 'total': gt})
    else:
        return redirect('/client/client_login/')

def placeOrder(request,total):
    if request.session['client_id']:
        uid = request.session['client_id']
        amt = total
        ca = CartTable.objects.filter(customer=uid)
        ca1 = CartTable.objects.filter(customer=uid).count()
        if ca1==0:
            ship=0
            messages.error(request,"Your Cart is empty...")
            return render(request,"cart.html",{'ship':ship})
        else:
            amt = 0
            for val in ca:
                amt = amt + (int(val.product.price) * int(val.cart_quantity))
            amt = amt + 50
            date1 = date.today().strftime("%Y-%m-%d")
            cid1 = User.objects.get(id = uid, user_type='customer')
            cid = Customer.objects.get(user_id=uid)
            o = Order(customer=cid, total_price=amt,payment_status=0, o_status=0)
            o.save()

            oid = Order.objects.latest('order_id')
            for data in ca:
                pid = data.product
                qty = data.cart_quantity
                pri = data.product.price
                total = int(qty) * pri
                od = OrderDetails(quantity=int(qty), product=pid, order_id =oid.order_id,
                                 subtotal=total)
                od.save()
            ca.delete()
            
            
            # Send email confirmation
            try:
                print(cid,'custommmmmmmmmmmmmmmmmmr')
                user = cid1
                recipient_email = cid1.email
                
                if recipient_email:
                    order_details = OrderDetails.objects.filter(order=oid)
                    subject = 'Order Confirmation'
                    message = f"Dear {user.first_name} {user.last_name},\n\nYour order has been created successfully.\n"
                    message += "Here are the details:\n\n"
                    message += "----------------------------------------------------------------------\n"
                    message += "Product Name:\n"
                    message += "----------------------------------------------------------------------\n"
                    for detail in order_details:
                        message += f"- {detail.product.name}\n"
                    message += "----------------------------------------------------------------------\n"
                    message += f"Total Amount: ₹{amt}\n"
                    message += "----------------------------------------------------------------------\n\n"
                    message += "Thank you for shopping with us!\nRegards,\nOnline Charity Store"

                    send_mail(
                        subject,
                        message,
                        settings.EMAIL_HOST_USER,
                        [recipient_email],
                        fail_silently=False  
                    )
                    messages.success(request, "Order created successfully and email sent!")
                    return render(request, "success.html")
                else:
                    messages.warning(request, "Order created, but no email address found for customer.")
                    return render(request, "success.html")

            except Exception as email_error:
                messages.error(request, f"Order created, but email could not be sent: {email_error}")
                return render(request, "success.html")
            except Exception as e:
                messages.error(request, f"An error occurred: {e}")
                return redirect("/client/client_login/")
            
            return redirect("/client/cust_index/")
    else:
        return redirect('/client/client_login/')