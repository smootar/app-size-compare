package com.example.helloworld.ui

import android.widget.Toast
import androidx.compose.foundation.layout.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import com.example.helloworld.ui.components.ImageGrid

@Composable
fun GalleryScreen() {
    val context = LocalContext.current

    Column(
        modifier = Modifier.fillMaxSize()
    ) {
        ImageGrid { index ->
            Toast.makeText(context, "Photo ${index + 1} clicked", Toast.LENGTH_SHORT).show()
        }

        Spacer(modifier = Modifier.height(80.dp)) // Space for FAB
    }
}
