package com.example.myapp

import android.app.Activity
import android.os.Bundle
import android.widget.Toast

class MyActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // Assuming you have a layout file

        val toastMessage = "Hello from Kotlin Activity!"
        Toast.makeText(this, toastMessage, Toast.LENGTH_SHORT).show()
    }
}