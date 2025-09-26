#!/usr/bin/env python3

import os
import random
import string
import shutil

# Path to the template script
TEMPLATE_PATH = "/workspace/api_script_template.py"

# Characters to use for the random part of the filename
RAND_CHARS = string.ascii_lowercase + string.digits

def generate_random_filename(base_name="api_call_", extension=".py", length=8):
  """Generates a random filename."""
  random_part = ''.join(random.choice(RAND_CHARS) for _ in range(length))
  return f"{base_name}{random_part}.{extension.lstrip('.')}"


def create_random_script(template_path, output_dir="/workspace"):
  """Creates a copy of the template script with a random name."""
  random_filename = generate_random_filename()
  output_path = os.path.join(output_dir, random_filename)

  # Copy the template to the new random filename
  shutil.copyfile(template_path, output_path)
  print(f"Created new script: {output_path}")
  return output_path


if __name__ == "__main__":
  new_script_path = create_random_script(TEMPLATE_PATH)
  print(f"Successfully created {new_script_path}")