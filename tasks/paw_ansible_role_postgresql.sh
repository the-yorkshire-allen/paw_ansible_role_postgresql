#!/bin/bash
set -e

# Puppet task for executing Ansible role: ansible_role_postgresql
# This script runs the entire role via ansible-playbook

# Determine the ansible modules directory
if [ -n "$PT__installdir" ]; then
  ANSIBLE_DIR="$PT__installdir/lib/puppet_x/ansible_modules/ansible_role_postgresql"
else
  # Fallback to /opt/puppetlabs/puppet/cache/lib/puppet_x/ansible_modules
  ANSIBLE_DIR="/opt/puppetlabs/puppet/cache/lib/puppet_x/ansible_modules/ansible_role_postgresql"
fi

# Check if ansible-playbook is available
if ! command -v ansible-playbook &> /dev/null; then
  echo '{"_error": {"msg": "ansible-playbook command not found. Please install Ansible.", "kind": "puppet-ansible-converter/ansible-not-found"}}'
  exit 1
fi

# Check if the role directory exists
if [ ! -d "$ANSIBLE_DIR" ]; then
  echo "{\"_error\": {\"msg\": \"Ansible role directory not found: $ANSIBLE_DIR\", \"kind\": \"puppet-ansible-converter/role-not-found\"}}"
  exit 1
fi

# Build extra-vars from PT_* environment variables
EXTRA_VARS="{"
FIRST=true
if [ -n "$PT_postgresql_data_dir" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_data_dir\": \"$PT_postgresql_data_dir\""
fi
if [ -n "$PT_postgresql_bin_path" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_bin_path\": \"$PT_postgresql_bin_path\""
fi
if [ -n "$PT_postgresql_enablerepo" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_enablerepo\": \"$PT_postgresql_enablerepo\""
fi
if [ -n "$PT_postgresql_restarted_state" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_restarted_state\": \"$PT_postgresql_restarted_state\""
fi
if [ -n "$PT_postgresql_python_library" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_python_library\": \"$PT_postgresql_python_library\""
fi
if [ -n "$PT_postgresql_user" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_user\": \"$PT_postgresql_user\""
fi
if [ -n "$PT_postgresql_group" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_group\": \"$PT_postgresql_group\""
fi
if [ -n "$PT_postgresql_auth_method" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_auth_method\": \"$PT_postgresql_auth_method\""
fi
if [ -n "$PT_postgresql_unix_socket_directories" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_unix_socket_directories\": \"$PT_postgresql_unix_socket_directories\""
fi
if [ -n "$PT_postgresql_service_state" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_service_state\": \"$PT_postgresql_service_state\""
fi
if [ -n "$PT_postgresql_service_enabled" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_service_enabled\": \"$PT_postgresql_service_enabled\""
fi
if [ -n "$PT_postgresql_global_config_options" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_global_config_options\": \"$PT_postgresql_global_config_options\""
fi
if [ -n "$PT_postgresql_hba_entries" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_hba_entries\": \"$PT_postgresql_hba_entries\""
fi
if [ -n "$PT_postgresql_locales" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_locales\": \"$PT_postgresql_locales\""
fi
if [ -n "$PT_postgresql_databases" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_databases\": \"$PT_postgresql_databases\""
fi
if [ -n "$PT_postgresql_users" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_users\": \"$PT_postgresql_users\""
fi
if [ -n "$PT_postgresql_privs" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgresql_privs\": \"$PT_postgresql_privs\""
fi
if [ -n "$PT_postgres_users_no_log" ]; then
  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    EXTRA_VARS="$EXTRA_VARS,"
  fi
  EXTRA_VARS="$EXTRA_VARS\"postgres_users_no_log\": \"$PT_postgres_users_no_log\""
fi
EXTRA_VARS="$EXTRA_VARS}"

# Execute ansible-playbook with the role
cd "$ANSIBLE_DIR"
ansible-playbook playbook.yml \
  --extra-vars "$EXTRA_VARS" \
  --connection=local \
  --inventory=localhost, \
  2>&1

EXIT_CODE=$?

# Return JSON result
if [ $EXIT_CODE -eq 0 ]; then
  echo '{"status": "success", "role": "ansible_role_postgresql"}'
else
  echo "{\"status\": \"failed\", \"role\": \"ansible_role_postgresql\", \"exit_code\": $EXIT_CODE}"
fi

exit $EXIT_CODE
