import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_django_view_file(filename):
    """Create a Django view file with template rendering"""
    view_content = '''from django.shortcuts import render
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
'''
    
    with open(filename, 'w') as f:
        f.write(view_content)
    
    return filename

if __name__ == "__main__":
    # Generate random filename
    filename = generate_random_filename()
    
    # Create the Django view file
    created_file = create_django_view_file(filename)
    
    print(f"Created Django view file: {created_file}")
    
    # Display the content of the created file
    print("\\nContent of the file:")
    print("-" * 40)
    with open(created_file, 'r') as f:
        print(f.read())