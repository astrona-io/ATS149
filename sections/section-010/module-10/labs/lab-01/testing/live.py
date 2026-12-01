# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
import posixpath


def folder_answer(name):
    text = answer(name)
    return text if text == '/' else text.rstrip('/')


if wants('config-folder'):
    require_workspace()
    assert folder_answer('config-folder.txt') == '/etc', \
        'config-folder.txt does not name the folder of the system-wide configuration files'

if wants('log-folder'):
    require_workspace()
    assert folder_answer('log-folder.txt') == '/var/log', 'log-folder.txt does not name the folder of the log files'

if wants('relative-path'):
    require_workspace()
    path = answer('relative-path.txt')
    assert path and not path.startswith(('/', '~')), 'relative-path.txt does not hold a relative path'
    start = WORKSPACE + '/station/deck-1'
    assert posixpath.normpath(posixpath.join(start, path)) == WORKSPACE + '/station/deck-2/bay-7/beacon.txt', \
        'relative-path.txt does not lead from station/deck-1 to beacon.txt'
