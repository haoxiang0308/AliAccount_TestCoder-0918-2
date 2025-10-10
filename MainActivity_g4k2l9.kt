package com.example.myapp

import android.app.Activity
import android.os.Bundle
import android.widget.Toast

class MainActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(android.R.layout.simple_list_item_1) // A simple layout is used here

        // Display a toast message
        Toast.makeText(this, "Hello from Kotlin Android!", Toast.LENGTH_SHORT).show()
    }
}