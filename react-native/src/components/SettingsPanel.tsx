import React from 'react';
import { View, Text, StyleSheet, Switch } from 'react-native';
import Slider from '@react-native-community/slider';
import { useAppContext } from '../context/AppContext';

export const SettingsPanel = () => {
  const {
    state,
    toggleNotifications,
    toggleEmailAlerts,
    toggleDailyDigest,
    toggleWeeklySummary,
    updateVolume,
  } = useAppContext();

  return (
    <View style={styles.container}>
      <Text style={styles.title}>Settings Panel</Text>
      <View style={styles.card}>
        {/* Notifications Switch */}
        <View style={styles.row}>
          <View style={styles.iconLabel}>
            <Text style={styles.icon}>🔔</Text>
            <Text style={styles.label}>Notifications</Text>
          </View>
          <Switch
            value={state.notificationsEnabled}
            onValueChange={toggleNotifications}
          />
        </View>

        <View style={styles.divider} />

        {/* Email Alerts Switch */}
        <View style={styles.row}>
          <View style={styles.iconLabel}>
            <Text style={styles.icon}>📧</Text>
            <Text style={styles.label}>Email Alerts</Text>
          </View>
          <Switch
            value={state.emailAlertsEnabled}
            onValueChange={toggleEmailAlerts}
          />
        </View>

        <View style={styles.divider} />

        {/* Daily Digest Checkbox */}
        <View style={styles.row}>
          <Text style={styles.label}>Daily Digest</Text>
          <Switch
            value={state.dailyDigestChecked}
            onValueChange={toggleDailyDigest}
          />
        </View>

        {/* Weekly Summary Checkbox */}
        <View style={styles.row}>
          <Text style={styles.label}>Weekly Summary</Text>
          <Switch
            value={state.weeklySummaryChecked}
            onValueChange={toggleWeeklySummary}
          />
        </View>

        <View style={styles.divider} />

        {/* Volume Slider */}
        <View style={styles.column}>
          <View style={styles.row}>
            <View style={styles.iconLabel}>
              <Text style={styles.icon}>🔊</Text>
              <Text style={styles.label}>Volume</Text>
            </View>
            <Text style={styles.value}>{Math.round(state.volumeLevel)}%</Text>
          </View>
          <Slider
            style={styles.slider}
            minimumValue={0}
            maximumValue={100}
            value={state.volumeLevel}
            onValueChange={updateVolume}
            minimumTrackTintColor="#6200EA"
            maximumTrackTintColor="#E0E0E0"
          />
        </View>

        <View style={styles.divider} />

        {/* Storage Progress Bar */}
        <View style={styles.column}>
          <View style={styles.row}>
            <View style={styles.iconLabel}>
              <Text style={styles.icon}>💾</Text>
              <Text style={styles.label}>Storage Used</Text>
            </View>
            <Text style={styles.value}>65%</Text>
          </View>
          <View style={styles.progressBar}>
            <View style={[styles.progressFill, { width: '65%' }]} />
          </View>
        </View>
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    padding: 16,
  },
  title: {
    fontSize: 18,
    fontWeight: 'bold',
    marginBottom: 8,
  },
  card: {
    backgroundColor: 'white',
    borderRadius: 8,
    padding: 16,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 2,
    elevation: 2,
  },
  row: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginVertical: 8,
  },
  column: {
    marginVertical: 8,
  },
  iconLabel: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
  },
  icon: {
    fontSize: 24,
    width: 24,
  },
  label: {
    fontSize: 16,
  },
  value: {
    fontSize: 16,
    fontWeight: 'bold',
  },
  divider: {
    height: 1,
    backgroundColor: '#E0E0E0',
    marginVertical: 8,
  },
  slider: {
    width: '100%',
    height: 40,
  },
  progressBar: {
    height: 8,
    backgroundColor: '#E0E0E0',
    borderRadius: 4,
    marginTop: 8,
    overflow: 'hidden',
  },
  progressFill: {
    height: '100%',
    backgroundColor: '#6200EA',
  },
});
