import React from 'react';
import { View, ScrollView, StyleSheet, TextInput, TouchableOpacity, Text, Alert } from 'react-native';
import { ProfileCard } from '../components/ProfileCard';
import { ActivityList } from '../components/ActivityList';
import { useAppContext } from '../context/AppContext';

export const ProfileScreen = () => {
  const { state, updateUsername, updateBio } = useAppContext();

  return (
    <ScrollView style={styles.container}>
      <ProfileCard />

      <View style={styles.divider} />

      <ActivityList />

      <View style={styles.formCard}>
        <Text style={styles.formTitle}>User Preferences Form</Text>

        <TextInput
          style={styles.input}
          value={state.username}
          onChangeText={updateUsername}
          placeholder="Username"
        />

        <TextInput
          style={[styles.input, styles.bioInput]}
          value={state.bio}
          onChangeText={updateBio}
          placeholder="Bio"
          multiline
          numberOfLines={3}
        />

        <TouchableOpacity
          style={styles.updateButton}
          onPress={() => Alert.alert('Success', 'Profile updated!')}
        >
          <Text style={styles.updateButtonText}>Update</Text>
        </TouchableOpacity>
      </View>

      <View style={{ height: 80 }} />
    </ScrollView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#F5F5F5',
  },
  divider: {
    height: 1,
    backgroundColor: '#E0E0E0',
    marginHorizontal: 16,
  },
  formCard: {
    backgroundColor: 'white',
    borderRadius: 8,
    padding: 16,
    margin: 16,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 2,
    elevation: 2,
  },
  formTitle: {
    fontSize: 18,
    fontWeight: 'bold',
    marginBottom: 12,
  },
  input: {
    borderWidth: 1,
    borderColor: '#E0E0E0',
    borderRadius: 8,
    padding: 12,
    fontSize: 16,
    marginBottom: 12,
    backgroundColor: 'white',
  },
  bioInput: {
    minHeight: 80,
    textAlignVertical: 'top',
  },
  updateButton: {
    backgroundColor: '#6200EA',
    padding: 12,
    borderRadius: 8,
    alignItems: 'center',
  },
  updateButtonText: {
    color: 'white',
    fontSize: 16,
    fontWeight: '600',
  },
});
