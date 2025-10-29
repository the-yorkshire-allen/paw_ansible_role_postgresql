# paw_ansible_role_postgresql
# @summary Manage paw_ansible_role_postgresql configuration
#
# @param postgresql_data_dir Parameter from role
# @param postgresql_bin_path Parameter from role
# @param postgresql_enablerepo RHEL/CentOS only. Set a repository to use for PostgreSQL installation.
# @param postgresql_restarted_state `restarted` or `reloaded`
# @param postgresql_python_library Parameter from role
# @param postgresql_user Parameter from role
# @param postgresql_group Parameter from role
# @param postgresql_auth_method `md5` or `scram-sha-256` (https://www.postgresql.org/docs/10/auth-methods.html)
# @param postgresql_unix_socket_directories Parameter from role
# @param postgresql_service_state Parameter from role
# @param postgresql_service_enabled Parameter from role
# @param postgresql_global_config_options Global configuration options that will be set in postgresql.conf.
# @param postgresql_hba_entries variable's defaults reflect the defaults that come with a fresh installation.
# @param postgresql_locales Debian only. Used to generate the locales used by PostgreSQL databases.
# @param postgresql_databases Databases to ensure exist.
# @param postgresql_users Users to ensure exist.
# @param postgresql_privs see https://docs.ansible.com/ansible/latest/collections/community/postgresql/postgresql_privs_module.html#ansible-collections-community-postgresql-postgresql-privs-module
# @param postgres_users_no_log Whether to output user data when managing users.
class paw_ansible_role_postgresql (
  Optional[String] $postgresql_data_dir = undef,
  Optional[String] $postgresql_bin_path = undef,
  Optional[String] $postgresql_enablerepo = undef,
  String $postgresql_restarted_state = 'restarted',
  String $postgresql_python_library = 'python-psycopg2',
  String $postgresql_user = 'postgres',
  String $postgresql_group = 'postgres',
  String $postgresql_auth_method = '{{ ansible_fips  | ternary(\'scram-sha-256\', \'md5\') }}',
  Array $postgresql_unix_socket_directories = ['/var/run/postgresql'],
  String $postgresql_service_state = 'started',
  Boolean $postgresql_service_enabled = true,
  Array $postgresql_global_config_options = [{ 'option' => 'unix_socket_directories', 'value' => '{{ postgresql_unix_socket_directories | join(",") }}' }, { 'option' => 'log_directory', 'value' => 'log' }],
  Array $postgresql_hba_entries = [{ 'type' => 'local', 'database' => 'all', 'user' => 'postgres', 'auth_method' => 'peer' }, { 'type' => 'local', 'database' => 'all', 'user' => 'all', 'auth_method' => 'peer' }, { 'type' => 'host', 'database' => 'all', 'user' => 'all', 'address' => '127.0.0.1/32', 'auth_method' => '{{ postgresql_auth_method }}' }, { 'type' => 'host', 'database' => 'all', 'user' => 'all', 'address' => '::1/128', 'auth_method' => '{{ postgresql_auth_method }}' }],
  Array $postgresql_locales = ['en_US.UTF-8'],
  Array $postgresql_databases = [],
  Array $postgresql_users = [],
  Array $postgresql_privs = [],
  Boolean $postgres_users_no_log = true
) {
  # Execute the Ansible role using PAR (Puppet Ansible Runner)
  par { 'paw_ansible_role_postgresql-main':
    ensure        => present,
    playbook      => "${settings::vardir}/lib/puppet_x/ansible_modules/ansible_role_postgresql/playbook.yml",
    playbook_vars => {
      'postgresql_data_dir'                => $postgresql_data_dir,
      'postgresql_bin_path'                => $postgresql_bin_path,
      'postgresql_enablerepo'              => $postgresql_enablerepo,
      'postgresql_restarted_state'         => $postgresql_restarted_state,
      'postgresql_python_library'          => $postgresql_python_library,
      'postgresql_user'                    => $postgresql_user,
      'postgresql_group'                   => $postgresql_group,
      'postgresql_auth_method'             => $postgresql_auth_method,
      'postgresql_unix_socket_directories' => $postgresql_unix_socket_directories,
      'postgresql_service_state'           => $postgresql_service_state,
      'postgresql_service_enabled'         => $postgresql_service_enabled,
      'postgresql_global_config_options'   => $postgresql_global_config_options,
      'postgresql_hba_entries'             => $postgresql_hba_entries,
      'postgresql_locales'                 => $postgresql_locales,
      'postgresql_databases'               => $postgresql_databases,
      'postgresql_users'                   => $postgresql_users,
      'postgresql_privs'                   => $postgresql_privs,
      'postgres_users_no_log'              => $postgres_users_no_log,
    },
  }
}
