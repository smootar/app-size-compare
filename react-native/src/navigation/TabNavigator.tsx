import React, { useState } from 'react';
import { View, Text, TouchableOpacity, StyleSheet, Modal, Alert } from 'react-native';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { ProfileScreen } from '../screens/ProfileScreen';
import { SettingsScreen } from '../screens/SettingsScreen';
import { GalleryScreen } from '../screens/GalleryScreen';

const Tab = createBottomTabNavigator();

const TabIcon = ({ name }: { name: string }) => (
  <Text style={styles.tabIcon}>{name}</Text>
);

export const TabNavigator = () => {
  const [showBottomSheet, setShowBottomSheet] = useState(false);
  const [showFAB, setShowFAB] = useState(true);

  return (
    <>
      <Tab.Navigator
        screenOptions={{
          headerShown: true,
          headerStyle: {
            backgroundColor: '#6200EA',
          },
          headerTintColor: '#fff',
          headerTitleStyle: {
            fontWeight: 'bold',
          },
          headerRight: () => (
            <View style={styles.headerIcons}>
              <TouchableOpacity
                onPress={() => Alert.alert('Notifications', 'Notifications clicked')}
                style={styles.headerButton}
              >
                <Text style={styles.headerIcon}>🔔</Text>
              </TouchableOpacity>
              <TouchableOpacity
                onPress={() => Alert.alert('Settings', 'Settings clicked')}
                style={styles.headerButton}
              >
                <Text style={styles.headerIcon}>⚙️</Text>
              </TouchableOpacity>
            </View>
          ),
        }}
      >
        <Tab.Screen
          name="Profile"
          component={ProfileScreen}
          options={{
            headerTitle: 'Profile & Settings',
            tabBarIcon: () => <TabIcon name="👤" />,
          }}
        />
        <Tab.Screen
          name="Settings"
          component={SettingsScreen}
          options={{
            headerTitle: 'Profile & Settings',
            tabBarIcon: () => <TabIcon name="⚙️" />,
          }}
        />
        <Tab.Screen
          name="Gallery"
          component={GalleryScreen}
          options={{
            headerTitle: 'Profile & Settings',
            tabBarIcon: () => <TabIcon name="📷" />,
          }}
        />
      </Tab.Navigator>

      {/* Floating Action Button */}
      {showFAB && (
        <TouchableOpacity
          style={styles.fab}
          onPress={() => setShowBottomSheet(true)}
        >
          <Text style={styles.fabIcon}>+</Text>
        </TouchableOpacity>
      )}

      {/* Bottom Sheet Modal */}
      <Modal
        visible={showBottomSheet}
        transparent
        animationType="slide"
        onRequestClose={() => setShowBottomSheet(false)}
      >
        <View style={styles.modalOverlay}>
          <View style={styles.bottomSheet}>
            <Text style={styles.sheetTitle}>Add New Item</Text>

            <View style={styles.divider} />

            <TouchableOpacity
              style={styles.sheetOption}
              onPress={() => {
                setShowBottomSheet(false);
                Alert.alert('Create Task', 'Create Task selected');
              }}
            >
              <Text style={styles.sheetOptionText}>• Create Task</Text>
            </TouchableOpacity>

            <TouchableOpacity
              style={styles.sheetOption}
              onPress={() => {
                setShowBottomSheet(false);
                Alert.alert('Upload Photo', 'Upload Photo selected');
              }}
            >
              <Text style={styles.sheetOptionText}>• Upload Photo</Text>
            </TouchableOpacity>

            <TouchableOpacity
              style={styles.sheetOption}
              onPress={() => {
                setShowBottomSheet(false);
                Alert.alert('Add Note', 'Add Note selected');
              }}
            >
              <Text style={styles.sheetOptionText}>• Add Note</Text>
            </TouchableOpacity>

            <TouchableOpacity
              style={styles.cancelButton}
              onPress={() => setShowBottomSheet(false)}
            >
              <Text style={styles.cancelButtonText}>Cancel</Text>
            </TouchableOpacity>
          </View>
        </View>
      </Modal>
    </>
  );
};

const styles = StyleSheet.create({
  headerIcons: {
    flexDirection: 'row',
    marginRight: 8,
  },
  headerButton: {
    padding: 8,
  },
  headerIcon: {
    fontSize: 20,
  },
  tabIcon: {
    fontSize: 24,
  },
  fab: {
    position: 'absolute',
    right: 16,
    bottom: 80,
    width: 56,
    height: 56,
    borderRadius: 28,
    backgroundColor: '#6200EA',
    justifyContent: 'center',
    alignItems: 'center',
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.3,
    shadowRadius: 4,
    elevation: 8,
  },
  fabIcon: {
    fontSize: 28,
    color: 'white',
    fontWeight: 'bold',
  },
  modalOverlay: {
    flex: 1,
    backgroundColor: 'rgba(0,0,0,0.5)',
    justifyContent: 'flex-end',
  },
  bottomSheet: {
    backgroundColor: 'white',
    borderTopLeftRadius: 20,
    borderTopRightRadius: 20,
    padding: 24,
    minHeight: 300,
  },
  sheetTitle: {
    fontSize: 20,
    fontWeight: 'bold',
    marginBottom: 8,
  },
  divider: {
    height: 1,
    backgroundColor: '#E0E0E0',
    marginVertical: 16,
  },
  sheetOption: {
    paddingVertical: 12,
  },
  sheetOptionText: {
    fontSize: 16,
  },
  cancelButton: {
    backgroundColor: '#6200EA',
    padding: 16,
    borderRadius: 8,
    alignItems: 'center',
    marginTop: 16,
  },
  cancelButtonText: {
    color: 'white',
    fontSize: 16,
    fontWeight: '600',
  },
});
