#!/bin/bash
# Uninstall script for Personalized HP Omen GRUB Theme
# Modified version from Cyberpunk Theme [https://github.com/anoopmsivadas/Cyberpunk-GRUB-Theme]

ROOT_UID=0
THEME_DIR="/usr/share/grub/themes"
THEME_NAME=Personalized_Hp_Omen
GRUB_CONFIG="/etc/default/grub"
GRUB_BACKUP="/etc/default/grub.bak"

MAX_DELAY=20                                        # max delay for user to enter root password

#COLORS
CDEF=" \033[0m"                                     # default color
CCIN=" \033[0;36m"                                  # info color
CGSC=" \033[0;32m"                                  # success color
CRER=" \033[0;31m"                                  # error color
CWAR=" \033[0;33m"                                  # waring color
b_CDEF=" \033[1;37m"                                # bold default color
b_CCIN=" \033[1;36m"                                # bold info color
b_CGSC=" \033[1;32m"                                # bold success color
b_CRER=" \033[1;31m"                                # bold error color
b_CWAR=" \033[1;33m"                                # bold warning color

# echo like ...  with  flag type  and display message  colors
prompt () {
  case ${1} in
    "-s"|"--success")
      echo -e "${b_CGSC}${@/-s/}${CDEF}";;          # print success message
    "-e"|"--error")
      echo -e "${b_CRER}${@/-e/}${CDEF}";;          # print error message
    "-w"|"--warning")
      echo -e "${b_CWAR}${@/-w/}${CDEF}";;          # print warning message
    "-i"|"--info")
      echo -e "${b_CCIN}${@/-i/}${CDEF}";;          # print info message
    *)
    echo -e "$@"
    ;;
  esac
}

# Welcome message
prompt -s "\n\t****************************\n\t*  ${THEME_NAME} - Uninstall  *\n\t****************************"

# Check command availability
function has_command() {
  command -v $1 > /dev/null
}

prompt -w "\nChecking for root access...\n"

# Checking for root access and proceed if it is present
if [ "$UID" -eq "$ROOT_UID" ]; then

  # Remove theme directory
  if [[ -d ${THEME_DIR}/${THEME_NAME} ]]; then
    prompt -i "\nRemoving ${THEME_NAME} theme...\n"
    rm -rf "${THEME_DIR}/${THEME_NAME}"
    prompt -s "Theme directory removed successfully.\n"
  else
    prompt -w "\nTheme directory not found. Skipping theme removal.\n"
  fi

  # Restore or remove GRUB theme configuration
  prompt -i "\nRestoring GRUB configuration...\n"

  # Check if backup exists and restore it
  if [[ -f ${GRUB_BACKUP} ]]; then
    prompt -i "Backup found. Restoring from backup...\n"
    cp -f ${GRUB_BACKUP} ${GRUB_CONFIG}
    prompt -s "Configuration restored from backup.\n"
  else
    # No backup, just remove the GRUB_THEME line
    prompt -i "No backup found. Removing GRUB_THEME line from configuration...\n"
    sed -i '/^GRUB_THEME=/d' ${GRUB_CONFIG}
    prompt -s "GRUB_THEME line removed.\n"
  fi

  # Update grub config
  prompt -i "\nUpdating GRUB configuration...\n"
  if has_command update-grub; then
    update-grub
  elif has_command grub-mkconfig; then
    grub-mkconfig -o /boot/grub/grub.cfg
  elif has_command grub2-mkconfig; then
    if has_command zypper; then
      grub2-mkconfig -o /boot/grub2/grub.cfg
    elif has_command dnf; then
      grub2-mkconfig -o /boot/efi/EFI/fedora/grub.cfg
    fi
  fi

  # Success message
  prompt -s "\n\t          **********************\n\t          *  Uninstall complete!  *\n\t          **********************\n"

else

  # Error message
  prompt -e "\n [ Error! ] -> Run me as root "

  # persisted execution of the script as root
  read -p "[ trusted ] specify the root password : " -t${MAX_DELAY} -s
  [[ -n "$REPLY" ]] && {
    sudo -S <<< $REPLY $0
  } || {
    prompt  "\n Operation canceled  Bye"
    exit 1
  }
fi

# sleep and exit
for i in {3..1}; do
    echo "Exiting in $i"
    sleep 1
done
echo "Exit"
