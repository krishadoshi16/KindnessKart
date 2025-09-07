from django.urls import path
from DonorApp import donorviews
urlpatterns = [
    path('',donorviews.DIndex),
    path('DLogin/',donorviews.DonorLogin, name='DonorIndex'),
    path('DRegister/',donorviews.DonorRegister),
    path('Dlogout/',donorviews.DonorLogout),
    path('Dprofile/',donorviews.DonorProfile),
    path('DonRequest/', donorviews.RequestDonation),
    path('displayDonated/',donorviews.DisplayDonatedItems),
    path('displayRequest/',donorviews.DisplayDonationRequest),
    path('InsertProd/',donorviews.InsertProduct),
    path('DForgot/', donorviews.DonorForgotPassword),
    path('d-sendotp/', donorviews.DonorSendOTP),
    path('D-setpass/', donorviews.DonorSetPassword),
]