from django.shortcuts import render

def my_random_view(request):
    """
    A simple Django view that renders a template.
    """
    context = {
        'message': 'Hello from the randomly named view!',
        'title': 'Random View Page'
    }
    return render(request, 'my_template.html', context)