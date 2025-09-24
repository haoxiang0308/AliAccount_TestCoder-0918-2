package com.example.mytoastapp

import android.app.Activity
import android.os.Bundle
import android.widget.Toast

class MainActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // A simple toast message on activity creation
        Toast.makeText(this, "Hello from Kotlin Android!", Toast.LENGTH_SHORT).show()
    }
}