from django.urls import path
from CustomerApp import cviews

urlpatterns = [
  path('cust_index/', cviews.CIndex),
  path('client_header_cart/',cviews.count_cart),
  path('client_login/',cviews.CLogin),
  path('client_register/', cviews.CRegister),
  path('client_logout/', cviews.CLogout),

  path('ProductL/', cviews.DisplayProductsL),
  path('ProdD/<int:id>',cviews.ProdcutDetail),
  
  path('prodSearch/', cviews.search_product),
  path('filter-products/<int:id>', cviews.sort_product),

  path('InsertFeed/', cviews.InsertFeedback),

  path('showCart/',cviews.ShowCart),
  path('insert_cart/',cviews.insert_cart),
  path('clearItems/',cviews.cart_clear),
  path('remove/<int:id>/',cviews.cart_dalete),

  path('checkout/', cviews.client_Checkout),
  path('placeOrder/<int:total>/', cviews.placeOrder),
  path('order_history/', cviews.OrderHistory),
]