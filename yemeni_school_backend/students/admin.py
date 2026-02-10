from django.contrib import admin
from .models import SchoolClass, Student


@admin.register(SchoolClass)
class SchoolClassAdmin(admin.ModelAdmin):
    list_display = ('grade_level', 'section', 'school_year')
    list_filter = ('grade_level', 'school_year')
    search_fields = ('grade_level', 'section')

@admin.register(Student)
class StudentAdmin(admin.ModelAdmin):
    list_display = ('full_name', 'academic_id', 'grade_level', 'school_class', 'created_at')
    list_filter = ('grade_level', 'school_class')
    search_fields = ('full_name', 'academic_id')
