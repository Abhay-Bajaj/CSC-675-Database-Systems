# _harness.py
#
# Owner: Abhay
#
# Tiny shared test harness for the milestone 4 service/ORM tests. Keeps the
# actual test files short and readable. These are integration tests: they need a
# reachable MySQL database configured through the project's .env file. When no
# database is reachable, the harness lets a test SKIP cleanly instead of crashing.

import os
import sys

# Make `import app...` work when a test file is run directly, e.g.
#   python3 tests/test_payment_service.py
PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if PROJECT_ROOT not in sys.path:
    sys.path.insert(0, PROJECT_ROOT)


class SkipTest(Exception):
    """Raised to skip a test (e.g. no database / no seed data available)."""
    pass


def db_available():
    """Return True if a MySQL connection can be opened, else False."""
    try:
        from app.orm.connection import MySQL
        connection, cursor = MySQL.instance()
        cursor.close()
        connection.close()
        return True
    except Exception as error:
        print("   (database not reachable: %s)" % error)
        return False


def scalar(query, params=None):
    """Read helper for test setup/teardown: run a SELECT and return the first
    column of the first row (or None). Used only to discover existing seed ids
    and to verify persistence -- never inside the services themselves."""
    from app.orm.connection import MySQL
    rows = MySQL.execute(query, params or [], commit=False)
    if not rows:
        return None
    first = rows[0]
    return list(first.values())[0]


def run(tests):
    """Run a list of (name, fn) tests. Prints PASS/FAIL/SKIP and returns an exit
    code (0 = all passed or skipped, 1 = at least one failure)."""
    passed = failed = skipped = 0
    for name, fn in tests:
        try:
            fn()
            print("PASS  - " + name)
            passed += 1
        except SkipTest as why:
            print("SKIP  - " + name + " (" + str(why) + ")")
            skipped += 1
        except AssertionError as error:
            print("FAIL  - " + name + " :: " + str(error))
            failed += 1
        except Exception as error:
            print("ERROR - " + name + " :: " + repr(error))
            failed += 1

    print("\n%d passed, %d failed, %d skipped" % (passed, failed, skipped))
    return 1 if failed else 0
