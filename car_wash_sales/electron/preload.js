const { contextBridge, ipcRenderer } = require('electron');

// Expose protected methods that allow the renderer process to use
// the ipcRenderer without exposing the entire object
contextBridge.exposeInMainWorld(
  'api', {
    // Send a message to the main process
    send: (channel, data) => {
      // whitelist channels
      const validChannels = ['toMain', 'print', 'exportData'];
      if (validChannels.includes(channel)) {
        ipcRenderer.send(channel, data);
      }
    },
    // Receive a message from the main process
    receive: (channel, func) => {
      const validChannels = ['fromMain', 'printComplete', 'exportComplete'];
      if (validChannels.includes(channel)) {
        // Deliberately strip event as it includes `sender` 
        ipcRenderer.on(channel, (event, ...args) => func(...args));
      }
    },
    // Get app version
    getVersion: () => {
      return require('electron').remote.app.getVersion();
    },
    // Get platform information
    getPlatform: () => {
      return process.platform;
    }
  }
);

// Add a global CSS to style the app with native look and feel
window.addEventListener('DOMContentLoaded', () => {
  const platform = process.platform;
  document.documentElement.classList.add(`platform-${platform}`);
});