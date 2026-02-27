package com.example.helloworld.ui

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.example.helloworld.ui.components.SettingsPanel
import com.example.helloworld.viewmodel.AppViewModel
import kotlinx.coroutines.delay

@Composable
fun SettingsScreen(viewModel: AppViewModel) {
    val scrollState = rememberScrollState()
    var showLoading by remember { mutableStateOf(true) }

    LaunchedEffect(Unit) {
        delay(1000)
        showLoading = false
    }

    if (showLoading) {
        Box(
            modifier = Modifier.fillMaxSize(),
            contentAlignment = Alignment.Center
        ) {
            CircularProgressIndicator()
        }
    } else {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .verticalScroll(scrollState)
        ) {
            SettingsPanel(
                state = viewModel.state,
                onNotificationsToggle = { viewModel.toggleNotifications() },
                onEmailAlertsToggle = { viewModel.toggleEmailAlerts() },
                onDailyDigestToggle = { viewModel.toggleDailyDigest() },
                onWeeklySummaryToggle = { viewModel.toggleWeeklySummary() },
                onVolumeChange = { viewModel.updateVolume(it) }
            )

            Spacer(modifier = Modifier.height(80.dp)) // Space for FAB
        }
    }
}
