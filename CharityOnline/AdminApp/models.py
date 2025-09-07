from django.contrib.auth.models import AbstractUser, Group, Permission
from django.db import models


class User(AbstractUser):
    USER_TYPES = [
        ('customer', 'Customer'),
        ('admin', 'Admin'),
        ('donor', 'Donor'),
        ('charity', 'Charity Institute'),
        ('driver', 'Driver'),
    ]
    user_type = models.CharField(max_length=10, choices=USER_TYPES)
    phone_number = models.CharField(max_length=15, null=True, blank=True)
    address = models.TextField(null=True, blank=True)
    otp = models.CharField(max_length=7, null=True, blank=True)
    otp_used = models.CharField(max_length=7, null=True, blank=True)
    last_login = models.DateTimeField(auto_now=True)
    groups = models.ManyToManyField(Group, related_name='custom_user_groups')
    user_permissions = models.ManyToManyField(Permission, related_name='custom_user_permissions')

    class Meta:
        db_table = 'Users'


class Customer(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, primary_key=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = 'customers'
        unique_together = ('user', 'updated_at')

class tblAdmin(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, primary_key=True)

    class Meta:
        db_table = 'admins'

class Donor(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, primary_key=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = 'donors'
        unique_together = ('user', 'updated_at')

class CharityInstitute(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, primary_key=True)
    bank_account_number = models.CharField(max_length=20, unique=True)
    bank_name = models.CharField(max_length=255)
    ifsc_code = models.CharField(max_length=15)
    account_holder_name = models.CharField(max_length=255)

    class Meta:
        db_table = 'charity_institutes'

class Drivers(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, primary_key=True)
    license_number = models.CharField(max_length = 10, unique=True)
    vehicle_details = models.CharField(max_length=50)
    
    update_at = models.DateField()

    class Meta:
       db_table = 'drivers'

   

class FundTransfer(models.Model):
    transaction_id = models.AutoField(primary_key=True)
    admin = models.ForeignKey(tblAdmin, on_delete=models.CASCADE)
    charity = models.ForeignKey(CharityInstitute, on_delete=models.CASCADE)
    amount = models.DecimalField(max_digits=12, decimal_places=2)
    status = models.CharField(max_length=20,
                              choices=[('Pending', 'Pending'), ('Completed', 'Completed'), ('Failed', 'Failed')])
    transferred_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = 'fund_transfers'


class Category(models.Model):
    category_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=255, unique=True)

    class Meta:
        db_table = 'categories'


class Product(models.Model):
    product_id = models.AutoField(primary_key=True)
    donor = models.ForeignKey(Donor, on_delete=models.CASCADE)
    name = models.CharField(max_length=255)
    description = models.TextField()
    prod_quen = models.IntegerField(default=0)
    category = models.ForeignKey(Category, on_delete=models.SET_NULL, null=True)
    price = models.DecimalField(max_digits=10, decimal_places=2)
    available = models.BooleanField(default=True)
    image = models.CharField(max_length=2000, null=False)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = 'products'


class DonationRequest(models.Model):
    request_id = models.AutoField(primary_key=True)
    charity = models.ForeignKey(CharityInstitute, on_delete=models.CASCADE)
    product = models.ForeignKey(Product, on_delete=models.CASCADE)
    quantity_requested = models.PositiveIntegerField()
    status = models.CharField(max_length=20,
                        choices=[('Pending', 'Pending'), ('Approved', 'Approved'), ('Rejected', 'Rejected')])
    requested_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = 'donation_requests'


class Feedback(models.Model):
    feedback_id = models.AutoField(primary_key=True)
    customer = models.ForeignKey(Customer, on_delete=models.CASCADE)
    product = models.ForeignKey(Product, on_delete=models.CASCADE)
    rating = models.IntegerField()
    comments = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = 'feedbacks'


class CartTable(models.Model):
    cart_id = models.AutoField(primary_key=True)
    product = models.ForeignKey(Product, on_delete=models.CASCADE)
    customer = models.ForeignKey(Customer, on_delete=models.CASCADE)
    cart_quantity = models.IntegerField()
    cart_date = models.DateTimeField(auto_now_add=True)
    cart_total = models.IntegerField()

    class Meta:
        db_table = 'cart_tables'

class Order(models.Model):
    order_id = models.AutoField(primary_key=True)
    driver = models.ForeignKey(Drivers, null=True, blank=True, on_delete=models.SET_NULL)
    customer = models.ForeignKey(Customer, on_delete=models.CASCADE)
    total_price = models.DecimalField(max_digits=10, decimal_places=2)
    o_status = models.CharField(max_length=20, choices=[('Pending', 'Pending'), ('Accepted', 'Accepted'), ('out_for_delivery', 'out_for_delivery'),('Deliver', 'Deliver'), ('Rejected', 'Rejected')])
    payment_status = models.CharField(max_length=20, choices=[('Pending', 'Pending'), ('Completed', 'Completed')], default='Pending')
    ordered_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = 'orders'


class OrderDetails(models.Model):
    order_detail_id = models.AutoField(primary_key=True)
    order = models.ForeignKey(Order, on_delete=models.CASCADE)    
    product = models.ForeignKey(Product, on_delete=models.CASCADE)
    quantity = models.PositiveIntegerField(default=1)
    subtotal = models.IntegerField()

    class Meta:
        db_table = 'order_details'
