#!/bin/bash

set -ouex pipefail

cp -avf "/ctx/system_files"/. /

/ctx/packages/kernel.sh
/ctx/packages/pkgs.sh 
