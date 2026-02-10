from django.urls import path
from .views import ProgressAPIView

urlpatterns = [
    path('progress/', ProgressAPIView.as_view(), name='progress-api'),
]
