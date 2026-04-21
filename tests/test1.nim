

import std/[unittest, sets]

import pysignal

suite "pysignal":
  test "signal and getsignal roundtrip":
    let prev = getsignal(SIGINT)
    discard signal(SIGINT, SIG_IGN)
    let ignored = getsignal(SIGINT)
    check not ignored.isNil
    check ignored != prev
    discard signal(SIGINT, prev)
    check getsignal(SIGINT) == prev

  test "strsignal for SIGINT":
    check strsignal(SIGINT).len > 0

  when declared(valid_signals):
    test "valid_signals contains SIGINT":
      check int(SIGINT) in valid_signals()
