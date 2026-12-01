# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
INBOX = WORKSPACE + '/inbox'
DAYS = ('28', '29', '30')
ROSTER = 'Commander: Ada Vance\nPilot: Rui Okafor\nEngineer: Mira Holt\n'


def inbox_files(pattern):
    result = command(['sudo', 'find', INBOX, '-maxdepth', '1', '-name', pattern], success=False)
    return result.stdout.split()


if wants('archive-logs'):
    require_workspace()
    for day in DAYS:
        name = 'flight-log-2026-11-' + day + '.txt'
        path = WORKSPACE + '/archive/2026-11/' + name
        assert exists(path), 'archive/2026-11 does not hold ' + name
        assert read(path) == 'Flight log for 2026-11-' + day + ': all systems nominal.\n', \
            name + ' in archive/2026-11 does not hold its original text'
    assert not inbox_files('flight-log-*'), 'inbox still holds flight logs'

if wants('backup-copy'):
    require_workspace()
    assert exists(WORKSPACE + '/backup/crew-roster.txt'), 'backup does not hold crew-roster.txt'
    assert read(WORKSPACE + '/backup/crew-roster.txt') == ROSTER, 'backup/crew-roster.txt differs from the original'
    assert exists(INBOX + '/crew-roster.txt'), 'inbox no longer holds crew-roster.txt'
    assert read(INBOX + '/crew-roster.txt') == ROSTER, 'inbox/crew-roster.txt was changed'

if wants('remove-temp'):
    require_workspace()
    assert is_directory(INBOX), 'The inbox folder is missing'
    assert exists(INBOX + '/crew-roster.txt'), 'inbox no longer holds crew-roster.txt'
    assert not inbox_files('*.tmp'), 'inbox still holds .tmp files'
