package com.example

import android.app.Activity
import android.os.Bundle
import android.widget.Toast
import android.view.View

class RandomActivity789 : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message when the activity is created
        Toast.makeText(this, "Hello from RandomActivity789!", Toast.LENGTH_SHORT).show()
    }
}