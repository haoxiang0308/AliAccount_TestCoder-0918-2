package com.example.randomactivity

import android.app.Activity
import android.os.Bundle
import android.widget.Toast

class RandomActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message
        Toast.makeText(this, "Hello from Kotlin Android Activity!", Toast.LENGTH_LONG).show()
        
        // Finish the activity since we're just showing the toast
        finish()
    }
}