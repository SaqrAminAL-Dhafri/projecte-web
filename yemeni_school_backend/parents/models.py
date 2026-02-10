from django.db import models

# Create your models here.




class Parent(models.Model):
    full_name = models.CharField(
        max_length=255,
        verbose_name="اسم ولي الأمر"
    )

    phone_number = models.CharField(
        max_length=20,
        verbose_name="رقم الهاتف"
    )

    created_at = models.DateTimeField(
        auto_now_add=True,
        verbose_name="تاريخ الإنشاء"
    )

    def __str__(self):
        return self.full_name


from students.models import Student


class ParentStudent(models.Model):
    RELATION_CHOICES = (
        ('father', 'أب'),
        ('mother', 'أم'),
        ('guardian', 'ولي أمر'),
    )

    parent = models.ForeignKey(
        Parent,
        on_delete=models.CASCADE,
        related_name='students'
    )

    student = models.ForeignKey(
        Student,
        on_delete=models.CASCADE,
        related_name='parents'
    )

    relation_type = models.CharField(
        max_length=20,
        choices=RELATION_CHOICES,
        verbose_name="صلة القرابة"
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    def __str__(self):
        return f"{self.parent} - {self.student}"
