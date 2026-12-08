#!/usr/bin/env bash

# Checks that init updates the files of an older Matomo release. The files
# directory is marked as 5.14.2: its "14." once made init treat the update as
# one from Matomo 4 and stop on files that Matomo 5 no longer has. For Matomo 6
# this is an update to a new major version.
#
# The files directory also gets a console command that the new release doesn't
# have, as an update leaves behind; init must delete it, because the console
# loads every command it finds, and an old command whose classes are gone in
# the new release breaks it.

set -e

if [[ -n "${DEBUG}" ]]; then
    set -x
fi

version_file="${APP_ROOT}/core/Version.php"
gone_command="${APP_ROOT}/plugins/CoreConsole/Commands/GoneCommand.php"

echo -n "Updating the files of Matomo 5.14.2... "
sed -i -E "s/(const VERSION = ')[^']+'/\15.14.2'/" "${version_file}"
cat > "${gone_command}" <<'PHP'
<?php

namespace Piwik\Plugins\CoreConsole\Commands;

use Piwik\Plugin\ConsoleCommand;

class GoneCommand extends ConsoleCommand
{
    protected function configure()
    {
        $this->setName('wodby:gone');
    }
}
PHP
make init -f /usr/local/bin/actions.mk > /dev/null
grep -q "const VERSION = '${MATOMO_VER}'" "${version_file}"
[[ ! -e "${gone_command}" ]]
php "${APP_ROOT}/console" list > /dev/null
echo "OK"
