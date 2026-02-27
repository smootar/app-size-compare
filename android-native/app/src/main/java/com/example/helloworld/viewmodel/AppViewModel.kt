package com.example.helloworld.viewmodel

import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.lifecycle.ViewModel
import com.example.helloworld.model.AppState

class AppViewModel : ViewModel() {
    var state by mutableStateOf(AppState())
        private set

    fun updateUsername(username: String) {
        state = state.copy(username = username)
    }

    fun updateBio(bio: String) {
        state = state.copy(bio = bio)
    }

    fun toggleNotifications() {
        state = state.copy(notificationsEnabled = !state.notificationsEnabled)
    }

    fun toggleEmailAlerts() {
        state = state.copy(emailAlertsEnabled = !state.emailAlertsEnabled)
    }

    fun toggleDailyDigest() {
        state = state.copy(dailyDigestChecked = !state.dailyDigestChecked)
    }

    fun toggleWeeklySummary() {
        state = state.copy(weeklySummaryChecked = !state.weeklySummaryChecked)
    }

    fun updateVolume(volume: Float) {
        state = state.copy(volumeLevel = volume)
    }

    fun showBottomSheet() {
        state = state.copy(showBottomSheet = true)
    }

    fun hideBottomSheet() {
        state = state.copy(showBottomSheet = false)
    }

    fun showAlertDialog() {
        state = state.copy(showAlertDialog = true)
    }

    fun hideAlertDialog() {
        state = state.copy(showAlertDialog = false)
    }

    fun setLoading(loading: Boolean) {
        state = state.copy(isLoading = loading)
    }
}
