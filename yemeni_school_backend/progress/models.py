from django.db import models
from students.models import Student
from curriculum.models import Book


class Progress(models.Model):
    student = models.ForeignKey(
        Student,
        on_delete=models.CASCADE,
        related_name='progress_records',
        verbose_name="الطالب"
    )

    book = models.ForeignKey(
        Book,
        on_delete=models.CASCADE,
        related_name='progress_records',
        verbose_name="الكتاب"
    )

    last_page = models.PositiveIntegerField(
        default=1,
        verbose_name="آخر صفحة"
    )

    pages_read = models.PositiveIntegerField(
        default=0,
        verbose_name="عدد الصفحات المقروءة"
    )

    total_time_minutes = models.PositiveIntegerField(
        default=0,
        verbose_name="إجمالي وقت الدراسة (دقائق)"
    )

    interaction_score = models.PositiveIntegerField(
        default=0,
        verbose_name="مستوى التفاعل"
    )

    progress_percent = models.FloatField(
        default=0.0,
        verbose_name="نسبة التقدم"
    )

    last_activity_at = models.DateTimeField(
        null=True,
        blank=True,
        verbose_name="آخر نشاط"
    )

    created_at = models.DateTimeField(
        auto_now_add=True,
        verbose_name="تاريخ الإنشاء"
    )

    class Meta:
        unique_together = ('student', 'book')
        verbose_name = "تقدم الطالب"
        verbose_name_plural = "تقدم الطلاب"

    def __str__(self):
        return f"{self.student} - {self.book}"
