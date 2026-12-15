{ pkgs, username, ... }:
{
  users.groups.plugdev = { };

  # Define a user account. Don't forget to set a password with 'passwd'.
  users.users = {
    ${username} = {
      uid = 1000;
      shell = pkgs.fish;
      isNormalUser = true;
      description = "Emil Fresk";
      extraGroups = [
        "audio"
        "dialout"
        "docker"
        "lp"
        "networkmanager"
        "plugdev"
        "wheel"
        "wireshark"
      ];

      openssh.authorizedKeys.keys = [
        # curl https://gitlab.com/korken89.keys
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID7uig8Y3y7H46psoW3iOGhPdlTAN5fHsgpgoQkSLtU6 Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE0GikMdLCc/fblrNkPZ6El2CcSQUKwILODZ7J2CAP27 Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF0H4FwVWDsnGrIXU2J590raVWhbGc5vx5qwVzrH5Vs8 Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF8clWkc/uvmqQ3u+5oYntRq1Bv5J2o9FxS1L9lHBE9+ Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH5zmlJY9VDbDlFYxU3Q6jjT9yyBB3/FJajqMiPYvw6B Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK1xvogP5S5I3Er6+O5ctuYQJxtJD90Kjy2S3x1wxB0L Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMoXn2bjd1dQjSTE8ZdnwEUqvDDbJNUmcRMIIzkgwASa Emil Fresk (gitlab.com)"
      ];
    };
    root = {
      openssh.authorizedKeys.keys = [
        # curl https://gitlab.com/korken89.keys
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID7uig8Y3y7H46psoW3iOGhPdlTAN5fHsgpgoQkSLtU6 Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE0GikMdLCc/fblrNkPZ6El2CcSQUKwILODZ7J2CAP27 Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF0H4FwVWDsnGrIXU2J590raVWhbGc5vx5qwVzrH5Vs8 Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF8clWkc/uvmqQ3u+5oYntRq1Bv5J2o9FxS1L9lHBE9+ Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH5zmlJY9VDbDlFYxU3Q6jjT9yyBB3/FJajqMiPYvw6B Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK1xvogP5S5I3Er6+O5ctuYQJxtJD90Kjy2S3x1wxB0L Emil Fresk (gitlab.com)"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMoXn2bjd1dQjSTE8ZdnwEUqvDDbJNUmcRMIIzkgwASa Emil Fresk (gitlab.com)"
      ];
    };
  };
}
