from django.contrib import admin





from .models import (
    Subject,
    Book,
    OldSummary,
    BookPage,
    PageSummary,
    PageSummaryPage,
)



@admin.register(Subject)
class SubjectAdmin(admin.ModelAdmin):
    list_display = ('name', 'grade_level', 'education_stage', 'order')
    list_filter = ('grade_level', 'education_stage')
    search_fields = ('name',)
    ordering = ('order',)


@admin.register(Book)
class BookAdmin(admin.ModelAdmin):
    list_display = ('title', 'subject', 'term', 'total_pages')
    list_filter = ('subject', 'term')
    search_fields = ('title',)


@admin.register(OldSummary)
class OldSummaryAdmin(admin.ModelAdmin):
    list_display = ('title', 'book', 'summary_type', 'created_at')
    list_filter = ('book', 'summary_type')
    search_fields = ('title',)



admin.site.register(BookPage)
admin.site.register(PageSummary)
admin.site.register(PageSummaryPage)