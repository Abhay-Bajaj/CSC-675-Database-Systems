# test_services.py
#
# Aggregate runner for Abhay's service-layer tests (payment + access).
# Runs every test in one command:
#
#   python3 tests/test_services.py
#
# Individual suites live in test_payment_service.py and test_access_service.py
# and can also be run on their own.

import sys

from tests._harness import run
from tests.test_payment_service import TESTS as PAYMENT_TESTS
from tests.test_access_service import TESTS as ACCESS_TESTS


if __name__ == "__main__":
    print("== Payment service ==")
    payment_code = run(PAYMENT_TESTS)
    print("\n== Access service ==")
    access_code = run(ACCESS_TESTS)
    sys.exit(payment_code or access_code)
