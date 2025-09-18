package com.example.toastapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import kotlin.random.Random

class MainActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        // Generate a random message
        val messages = arrayOf(
            "Hello, Android!",
            "Welcome to Kotlin!",
            "This is a toast message",
            "Have a great day!",
            "Android development is fun!"
        )
        
        val randomMessage = messages[Random.nextInt(messages.size)]
        
        // Display the toast message
        Toast.makeText(this, randomMessage, Toast.LENGTH_SHORT).show()
    }
}
