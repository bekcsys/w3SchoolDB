#!/bin/sh
set -eu

storage_user=$(printf '%s' "${PGADMIN_DEFAULT_EMAIL}" | sed 's/@/_/g; s#/#slash#g; s#\\#slash#g')
case "${storage_user}" in
    [0-9]*) storage_user="pga_user_${storage_user}" ;;
esac

storage_dir="/var/lib/pgadmin/storage/${storage_user}"
pgpass="${storage_dir}/.pgpass"
import_json="/var/lib/pgadmin/servers.import.json"

mkdir -p "${storage_dir}"
umask 077
printf 'postgres:5432:*:%s:%s\n' "${POSTGRES_USER}" "${POSTGRES_PASSWORD}" > "${pgpass}"
chmod 700 "${storage_dir}"
chmod 600 "${pgpass}"

cat > "${import_json}" <<EOF
{
  "Servers": {
    "1": {
      "Name": "W3Schools",
      "Group": "Servers",
      "Host": "postgres",
      "Port": 5432,
      "MaintenanceDB": "${POSTGRES_DB}",
      "Username": "${POSTGRES_USER}",
      "SSLMode": "prefer",
      "PassFile": ".pgpass"
    }
  }
}
EOF

# The pgAdmin image imports this file only while its own database is still
# empty, so a normal restart does not replace servers you added or edited.
export PGADMIN_SERVER_JSON_FILE="${import_json}"

exec /entrypoint.sh "$@"
