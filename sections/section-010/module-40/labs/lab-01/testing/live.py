# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
LOG = '/srv/archive/logs/station-2026-11-30.log'

if wants('found-path'):
    require_workspace()
    assert answer('docking-path.txt') == '/srv/archive/2024/q3/vault/docking-codes.txt', \
        'docking-path.txt does not hold the absolute path of docking-codes.txt'

if wants('program-path'):
    require_workspace()
    assert answer('nano-path.txt') in ('/usr/bin/nano', '/bin/nano'), \
        'nano-path.txt does not hold the path of the program nano'

if wants('log-link'):
    require_workspace()
    link = WORKSPACE + '/current-log'
    assert is_symlink(link), 'current-log is not a symbolic link'
    target = command(['sudo', 'readlink', '-f', link], success=False).stdout.strip()
    assert target == LOG, 'current-log does not lead to the newest log in /srv/archive/logs'
    assert exists(LOG), 'The newest log in /srv/archive/logs is missing'
