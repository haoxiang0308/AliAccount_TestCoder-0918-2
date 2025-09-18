from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A simple Django view that renders a template
    """
    context = {
        'title': 'My Django View',
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'my_template.html', context)

def another_view(request):
    """
    Another example view
    """
    return HttpResponse("<h1>This is another view</h1>")
