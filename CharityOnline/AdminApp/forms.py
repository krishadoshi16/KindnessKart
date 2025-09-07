from django import forms
from AdminApp.models import Category,Product, User


class CatForm(forms.ModelForm):
    class Meta:
        model = Category
        fields = ['name']


class ProfileForm(forms.ModelForm):
    class Meta:
        model = User
        fields = ['first_name','last_name','username','email','phone_number','address']

class ProductForm(forms.ModelForm):
    image = forms.FileField()
    class Meta:
        model = Product
        fields = ['name', 'description', 'category', 'price', 'available', 'image']
