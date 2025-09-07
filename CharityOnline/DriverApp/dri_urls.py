from django.urls import path
from DriverApp import dri_views
urlpatterns = [
  path('', dri_views.DriINdex),
  path('DriLogin/', dri_views.DonorLogin),
  path('DriLogout/', dri_views.DriLogout),
  path('forgot/', dri_views.DriForgot),
  path('dri-sendotp/', dri_views.DriSendOtp),
  path('dri-reset/',dri_views.DriReset),
  path('DriOrders/', dri_views.DisOrders),
  path('DeliverOrder/<int:id>/', dri_views.DeliverOrder),
]