from django.shortcuts import render

def my_random_view(request):
    # Example context data
    context = {
        'title': 'Random View',
        'message': 'Hello from the randomly named view!'
    }
    # Render the template
    return render(request, 'my_template.html', context)
