package com.example.helloworld.model

data class AppState(
    // User Profile
    val username: String = "john_doe",
    val bio: String = "Software engineer with passion for mobile development",

    // Settings
    val notificationsEnabled: Boolean = true,
    val emailAlertsEnabled: Boolean = false,
    val dailyDigestChecked: Boolean = true,
    val weeklySummaryChecked: Boolean = false,
    val volumeLevel: Float = 75f,

    // UI State
    val showBottomSheet: Boolean = false,
    val showAlertDialog: Boolean = false,
    val isLoading: Boolean = false
)
