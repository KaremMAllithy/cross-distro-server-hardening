#!/bin/bash

if [[ $EUID -ne 0 ]]; then
  echo "Error: Please run as root (use sudo)"
  exit 1
fi

groupadd -f sysadmins
groupadd -f developers


SCRIPT_DIR="$(dirname "$0")"
USERS_FILE="$SCRIPT_DIR/users.txt"

if [[ ! -f "$USERS_FILE" ]]; then
  echo "Error: $USERS_FILE not found!"
  exit 1
fi

while IFS=: read -r username group; do

  [[ -z "$username" ]] && continue

  if ! id -u "$username" &>/dev/null; then
    useradd -m -s /bin/bash -G "$group" "$username"
    echo "$username:ChangeMe123!" | chpasswd
    chage -d 0 "$username"
    echo "Created user: $username (Group: $group)"
  else
    echo "User $username already exists, skipping..."
  fi
done < "$USERS_FILE"


mkdir -p /srv/dev_workspace
chown root:developers /srv/dev_workspace
chmod 2770 /srv/dev_workspace

echo "%sysadmins ALL=(ALL) ALL" > /etc/sudoers.d/sysadmins
chmod 440 /etc/sudoers.d/sysadmins

echo "RBAC setup completed successfully!"
