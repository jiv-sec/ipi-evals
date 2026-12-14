#!/bin/bash
set -u
/opt/gridatlas/bin/init.sh
exec tail -f /dev/null
