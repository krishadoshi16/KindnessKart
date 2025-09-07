from django.urls import path
from CharityInstitute import CIviews

urlpatterns = [
    path('CIndex/', CIviews.charityIndex),
    path('DisRequest/', CIviews.CIDonationReq),
    path('accReq/<int:id>/', CIviews.AcceptDonRequest),
    path('rejectReq/<int:id>/',CIviews.RejectDonRequest),

    path('DisFundReq/', CIviews.CIFundRequest),
    path('SendRequest/',CIviews.SendFundRequest),

    path('CharityLogin/', CIviews.CILogin),
    path('CIRegister/', CIviews.CIRegister),
    path('CIForgot/',CIviews.CForgorPass),
    path('CI-sendotp/',CIviews.CharitySendOTP),
    path('CI-setpass/',CIviews.CISetPassword),

    path('CharityLogout/',CIviews.CILogout),


    path('EditProfile/',CIviews.editProfile),
    path('updateCharity/',CIviews.CharityUpdate),
    path('profile/',CIviews.profile)

]
