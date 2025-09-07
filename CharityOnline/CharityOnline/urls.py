from django.contrib import admin
from django.urls import path,include
from AdminApp import views
from django.urls import re_path as url
from AdminApp.views import HomeView, ChartData
urlpatterns = [

    url(r'^$', HomeView.as_view(), name='home'),
    url(r'^api/chart/data/$', ChartData.as_view(), name = 'api-data'),
    
    path("AIndex/", views.adminIndex),
    path('upProfile/',views.AdminProfile),

    path('Alogin/',views.adminlogin),
    path('Alogout/',views.AdminLogout),
    path('Aforgot/',views.AdminForgot),
    path('Asendotp/',views.sendotp),
    path('ASetPass/',views.set_password),

    path('Cat/',views.CategoryDisplay),
    path('InsertCate/',views.InsertCategory),
    path('UpdateCate/<int:id>/',views.UpdateCategory),
    path('DeleteCat/<int:id>/',views.deleteCate),

    path('product/',views.DisplayProducts),
    path('UpdateProd/<int:id>/',views.UpdateProduct),

    path('fRequest/',views.DisplayFundRequest),
    path('AcceptReq/<int:id>/',views.AcceptFundReq),
    path('RejectReq/<int:id>/',views.RejectFundReq),

    path('DisOrders/',views.DisplayOrders),
    path('AcceptOrder/<int:id>/',views.AcceptOrder),
    path('RejectOrder/<int:id>/',views.RejectOrder),

    path('DisDrivers/',views.DisplayDrivers),
    path('CreateDriver/', views.AddNewDriver),
    path('AssignOrder/<int:id>/',views.AssignOrder),

    path('category_report/', views.category_report),
    path('dateReport/',views.FundRequest_DateReport),

    path('charity/',include('CharityInstitute.CharityUrls')),
    path('donor/',include('DonorApp.donorUrls')),
    path('client/',include('CustomerApp.curls')),
    path('driver/',include('DriverApp.dri_urls')),

]
