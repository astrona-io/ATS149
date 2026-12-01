# The lab's own checks. check.py runs this file with wants(), answer(),
# read(), stat(), student_shell() and the other helpers defined.
CONF = WORKSPACE + '/station.conf'


def conf_lines():
    assert exists(CONF), 'station.conf is missing'
    return [line.strip() for line in read(CONF).splitlines() if line.strip()]


if wants('mode-active'):
    require_workspace()
    lines = conf_lines()
    assert 'mode=active' in lines, 'station.conf does not set mode=active'
    assert 'mode=standby' not in lines, 'station.conf still sets mode=standby'
    assert 'name=starport' in lines and 'port=8080' in lines, 'station.conf lost the name or port line'

if wants('debug-removed'):
    require_workspace()
    lines = conf_lines()
    assert 'debug=true' not in lines, 'station.conf still holds debug=true'
    assert 'name=starport' in lines and 'port=8080' in lines, 'station.conf lost the name or port line'

if wants('crew-note'):
    require_workspace()
    assert answer('crew-note.txt') == 'Docking at 14:00', 'crew-note.txt does not hold exactly Docking at 14:00'
