package com.example.toastapp

import android.os.Bundle
import android.widget.Button
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastDisplayActivity : AppCompatActivity() {
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_toast_display)
        
        val showToastButton = findViewById<Button>(R.id.showToastButton)
        showToastButton.setOnClickListener {
            // Display a toast message when button is clicked
            Toast.makeText(this, "Hello from Kotlin Activity!", Toast.LENGTH_SHORT).show()
        }
    }
}
