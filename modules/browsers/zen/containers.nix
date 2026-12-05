# Containers are the isolation boundary; every space maps to one.
{ config, ... }:
{
  programs.zen-browser.profiles.${config.home.username} = {
    containersForce = true;
    containers = {
      Personal = {
        color = "green";
        icon = "fingerprint";
        id = 1;
      };
      FEUP = {
        color = "orange";
        icon = "briefcase";
        id = 3;
      };
      NI = {
        color = "red";
        icon = "briefcase";
        id = 2;
      };
    };
  };
}
