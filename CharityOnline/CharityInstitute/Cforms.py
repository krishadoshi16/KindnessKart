from django import forms
from AdminApp.models import CharityInstitute, User


class InstituteForm(forms.ModelForm):
    class Meta:
        model = CharityInstitute
        fields = ['bank_account_number','bank_name','ifsc_code','account_holder_name']


class EditProfile(forms.ModelForm):
    class Meta:
        model = User
        fields = ['first_name', 'last_name', 'username', 'email', 'phone_number', 'address']