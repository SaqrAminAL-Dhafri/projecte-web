from django.db import models


class SchoolClass(models.Model):
    grade_level = models.CharField(
        max_length=50,
        verbose_name="الصف الدراسي"
    )

    section = models.CharField(
        max_length=10,
        verbose_name="الشعبة"
    )

    school_year = models.CharField(
        max_length=20,
        verbose_name="السنة الدراسية"
    )

    def __str__(self):
        return f"{self.grade_level} - {self.section} ({self.school_year})"


class Student(models.Model):
    academic_id = models.CharField(
        max_length=20,
        unique=True,
        verbose_name="الرقم الأكاديمي"
    )

    full_name = models.CharField(
        max_length=255,
        verbose_name="اسم الطالب"
    )

    grade_level = models.CharField(
        max_length=50,
        verbose_name="الصف الدراسي"
    )

    school_class = models.ForeignKey(
        SchoolClass,
        on_delete=models.PROTECT,
        related_name="students",
        verbose_name="الفصل الدراسي"
    )

    created_at = models.DateTimeField(
        auto_now_add=True,
        verbose_name="تاريخ الإنشاء"
    )

    def __str__(self):
        return f"{self.full_name} ({self.academic_id})"
