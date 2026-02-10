from django.shortcuts import render

# Create your views here.
from rest_framework.generics import ListAPIView
from .models import Subject
from .serializers import SubjectSerializer






class SubjectListAPIView(ListAPIView):
    queryset = Subject.objects.all().order_by('order')
    serializer_class = SubjectSerializer


from .models import Book
from .serializers import BookSerializer


class BookListAPIView(ListAPIView):
    serializer_class = BookSerializer

    def get_queryset(self):
        queryset = Book.objects.all()

        subject_id = self.request.query_params.get('subject')
        term = self.request.query_params.get('term')

        if subject_id:
            queryset = queryset.filter(subject_id=subject_id)

        if term:
            queryset = queryset.filter(term=term)

        return queryset


# from .models import Summary
# from .serializers import SummarySerializer


# class SummaryListAPIView(ListAPIView):
#     serializer_class = SummarySerializer

#     def get_queryset(self):
#         queryset = Summary.objects.all()

#         book_id = self.request.query_params.get('book')

#         if book_id:
#             queryset = queryset.filter(book_id=book_id)

#         return queryset




from rest_framework.generics import RetrieveAPIView
from rest_framework.exceptions import NotFound
from .models import BookPage
from .serializers import BookPageSerializer



class BookPageAPIView(RetrieveAPIView):
    serializer_class = BookPageSerializer

    def get_object(self):
        book_id = self.request.query_params.get('book')
        page_number = self.request.query_params.get('page')

        if not book_id or not page_number:
            raise NotFound("book and page parameters are required")

        try:
            return BookPage.objects.get(
                book_id=book_id,
                page_number=page_number
            )
        except BookPage.DoesNotExist:
            raise NotFound("Page not found")


from rest_framework.generics import ListAPIView
from .models import PageSummary
from .serializers import PageSummarySerializer


class PageSummaryListAPIView(ListAPIView):
    serializer_class = PageSummarySerializer

    def get_queryset(self):
        book_page_id = self.request.query_params.get('page')

        if not book_page_id:
            return PageSummary.objects.none()

        return PageSummary.objects.filter(
            book_page_id=book_page_id
        )





from .models import PageSummaryPage
from .serializers import PageSummaryPageSerializer

class PageSummaryPageAPIView(RetrieveAPIView):
    serializer_class = PageSummaryPageSerializer

    def get_object(self):
        summary_id = self.request.query_params.get('summary')
        page_order = self.request.query_params.get('page')

        if not summary_id or not page_order:
            raise NotFound("summary and page parameters are required")

        try:
            return PageSummaryPage.objects.get(
                summary_id=summary_id,
                page_order=page_order
            )
        except PageSummaryPage.DoesNotExist:
            raise NotFound("Summary page not found")



from django.http import HttpResponse, Http404
from .models import BookPage

def book_page_html_view(request, page_id):
    try:
        page = BookPage.objects.get(id=page_id)
    except BookPage.DoesNotExist:
        raise Http404("Page not found")

    html = page.content_html

    # ✅ إضافة viewport ذكي للجوال
    viewport_meta = '''
    <meta name="viewport"
          content="width=device-width,
                   initial-scale=1.0,
                   maximum-scale=1.0,
                   user-scalable=yes">
    '''

    if '<head>' in html:
        html = html.replace('<head>', f'<head>{viewport_meta}')
    else:
        html = viewport_meta + html

    return HttpResponse(html)


# from django.shortcuts import render, get_object_or_404
# from .models import BookPage

# def book_page_html_view(request, page_id):
#     page = get_object_or_404(BookPage, id=page_id)

#     return render(
#         request,
#         'book_page_wrapper.html',
#         {
#             'page_html': page.content_html
#         }
#     )

