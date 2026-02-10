from django.shortcuts import render

# Create your views here.

from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status

from .models import Progress
from .serializers import ProgressSerializer






class ProgressAPIView(APIView):
    """
    GET  -> جلب تقدم الطالب في كتاب
    POST -> إنشاء أو تحديث التقدم
    """

    def get(self, request):
        student_id = request.query_params.get('student')
        book_id = request.query_params.get('book')

        if not student_id or not book_id:
            return Response(
                {"detail": "student و book مطلوبان"},
                status=status.HTTP_400_BAD_REQUEST
            )

        try:
            progress = Progress.objects.get(
                student_id=student_id,
                book_id=book_id
            )
        except Progress.DoesNotExist:
            return Response(
                {"detail": "لا يوجد تقدم بعد"},
                status=status.HTTP_404_NOT_FOUND
            )

        serializer = ProgressSerializer(progress)
        return Response(serializer.data, status=status.HTTP_200_OK)

    def post(self, request):
        serializer = ProgressSerializer(data=request.data)

        if serializer.is_valid():
            student = serializer.validated_data['student']
            book = serializer.validated_data['book']

            progress, created = Progress.objects.update_or_create(
                student=student,
                book=book,
                defaults=serializer.validated_data
            )

            return Response(
                ProgressSerializer(progress).data,
                status=status.HTTP_200_OK
            )

        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
