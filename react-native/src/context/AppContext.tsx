import React, { createContext, useContext, useState, ReactNode } from 'react';

interface AppState {
  username: string;
  bio: string;
  notificationsEnabled: boolean;
  emailAlertsEnabled: boolean;
  dailyDigestChecked: boolean;
  weeklySummaryChecked: boolean;
  volumeLevel: number;
}

interface AppContextType {
  state: AppState;
  updateUsername: (username: string) => void;
  updateBio: (bio: string) => void;
  toggleNotifications: () => void;
  toggleEmailAlerts: () => void;
  toggleDailyDigest: () => void;
  toggleWeeklySummary: () => void;
  updateVolume: (volume: number) => void;
}

const AppContext = createContext<AppContextType | undefined>(undefined);

export const AppProvider = ({ children }: { children: ReactNode }) => {
  const [state, setState] = useState<AppState>({
    username: 'john_doe',
    bio: 'Software engineer with passion for mobile development',
    notificationsEnabled: true,
    emailAlertsEnabled: false,
    dailyDigestChecked: true,
    weeklySummaryChecked: false,
    volumeLevel: 75,
  });

  const updateUsername = (username: string) => {
    setState(prev => ({ ...prev, username }));
  };

  const updateBio = (bio: string) => {
    setState(prev => ({ ...prev, bio }));
  };

  const toggleNotifications = () => {
    setState(prev => ({ ...prev, notificationsEnabled: !prev.notificationsEnabled }));
  };

  const toggleEmailAlerts = () => {
    setState(prev => ({ ...prev, emailAlertsEnabled: !prev.emailAlertsEnabled }));
  };

  const toggleDailyDigest = () => {
    setState(prev => ({ ...prev, dailyDigestChecked: !prev.dailyDigestChecked }));
  };

  const toggleWeeklySummary = () => {
    setState(prev => ({ ...prev, weeklySummaryChecked: !prev.weeklySummaryChecked }));
  };

  const updateVolume = (volume: number) => {
    setState(prev => ({ ...prev, volumeLevel: volume }));
  };

  return (
    <AppContext.Provider
      value={{
        state,
        updateUsername,
        updateBio,
        toggleNotifications,
        toggleEmailAlerts,
        toggleDailyDigest,
        toggleWeeklySummary,
        updateVolume,
      }}
    >
      {children}
    </AppContext.Provider>
  );
};

export const useAppContext = () => {
  const context = useContext(AppContext);
  if (!context) {
    throw new Error('useAppContext must be used within AppProvider');
  }
  return context;
};
