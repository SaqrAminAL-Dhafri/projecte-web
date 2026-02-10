from django.db import models
from students.models import SchoolClass
from curriculum.models import Subject


class Teacher(models.Model):
    full_name = models.CharField(
        max_length=255,
        verbose_name="اسم الأستاذ"
    )

    employee_id = models.CharField(
        max_length=50,
        unique=True,
        verbose_name="الرقم الوظيفي"
    )

    created_at = models.DateTimeField(
        auto_now_add=True,
        verbose_name="تاريخ الإنشاء"
    )

    def __str__(self):
        return self.full_name


class ClassTeacher(models.Model):
    teacher = models.ForeignKey(
        Teacher,
        on_delete=models.CASCADE,
        related_name='class_assignments'
    )

    school_class = models.ForeignKey(
        SchoolClass,
        on_delete=models.CASCADE,
        related_name='teacher_assignments'
    )

    subject = models.ForeignKey(
        Subject,
        on_delete=models.CASCADE,
        related_name='teacher_assignments'
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    class Meta:
        verbose_name = "توزيع أستاذ"
        verbose_name_plural = "توزيعات الأساتذة"

    def __str__(self):
        return f"{self.teacher} - {self.subject} - {self.school_class}"
