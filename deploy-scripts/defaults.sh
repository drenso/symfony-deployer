#! /bin/bash -e

# Script defaults
DEPLOY_DIR=.deploy
DEPLOY_INDICATOR=.deploying
DEPLOY_TOKEN_FILE=.deploy-token

HAS_GIT_SUBMODULES=false

HAS_LATEX_PODMAN_SERVICE=false
LATEX_PODMAN_USER=bobv-latex-pdflatex

STOP_RUNNING_MESSENGER_WORKERS=false

SYSTEMD_SERVICES=()

SYSTEMD_MESSENGER_BASENAME_DEFAULT="symfony-messenger"
MESSENGER_QUEUES=()

DOWNLOAD_ASSETS_FROM_CI=true
ASSET_PATHS=(
  "public/build"
)

RUN_BACK_ONLINE=true

RUN_WITH_SUDO=true

function post_asset_download_hook() {
  echo "post_asset_download_hook - override to customize"
}

function pre_offline_hook() {
  echo "pre_offline_hook - override to customise"
}

function pre_restore_hook() {
  echo "pre_restore_hook - override to customise"
}

function pre_remove_deploy_dir_hook() {
  echo "pre_remove_deploy_dir_hook - override to customise"
}

function systemctl_root() {
  if [[ "${RUN_WITH_SUDO}" = true ]] ; then
    echo "running systemctl ${@} as root"
    sudo -n systemctl "${@}"
  else
    echo "running systemctl ${@}"
    systemctl "${@}"
  fi
}

function console_www_data() {
  if [[ "${RUN_WITH_SUDO}" = true ]] ; then
    echo "running console ${@} as www-data"
    sudo -n -u www-data php bin/console "${@}"
  else
    echo "running console ${@}"
    php bin/console "${@}"
  fi
}
