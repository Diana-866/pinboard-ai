import React, { createContext, useContext, useEffect, useState, useCallback } from 'react';
import { ThemeConfig, ThemeMode, THEMES } from './types';

interface ThemeContextType {
  theme: ThemeMode;
  setTheme: (theme: ThemeMode) => void;
  currentThemeConfig: ThemeConfig;
  allThemes: ThemeConfig[];
  isInitialized: boolean;
}

const ThemeContext = createContext<ThemeContextType | undefined>(undefined);

const THEME_STORAGE_KEY = 'pinposy_theme';
const THEME_TRANSITION_DURATION = 200;

export const ThemeProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [theme, setThemeState] = useState<ThemeMode>(() => {
    try {
      const saved = localStorage.getItem(THEME_STORAGE_KEY);
      if (saved && ['light-rose', 'light-mono', 'dark-rose', 'dark-mono'].includes(saved)) {
        return saved as ThemeMode;
      }
    } catch {
      // Fallback
    }
    return 'light-rose';
  });
  const [isInitialized, setIsInitialized] = useState(false);

  const setTheme = useCallback((newTheme: ThemeMode) => {
    const root = document.documentElement;
    root.classList.add('theme-transitioning');
    setThemeState(newTheme);
    try {
      localStorage.setItem(THEME_STORAGE_KEY, newTheme);
    } catch {
      // ignore
    }
    setTimeout(() => {
      root.classList.remove('theme-transitioning');
    }, THEME_TRANSITION_DURATION);
  }, []);

  useEffect(() => {
    const root = document.documentElement;
    root.setAttribute('data-theme', theme);
    if (theme.startsWith('dark')) {
      root.classList.add('dark');
    } else {
      root.classList.remove('dark');
    }
  }, [theme]);

  useEffect(() => {
    setIsInitialized(true);
  }, []);

  const currentThemeConfig = THEMES.find((t) => t.id === theme) || THEMES[0];

  return (
    <ThemeContext.Provider value={{ theme, setTheme, currentThemeConfig, allThemes: THEMES, isInitialized }}>
      {children}
    </ThemeContext.Provider>
  );
};

export const useTheme = (): ThemeContextType => {
  const context = useContext(ThemeContext);
  if (!context) {
    throw new Error('useTheme must be used within a ThemeProvider');
  }
  return context;
};
