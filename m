Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659883;
	b=IdUY5O25BULvmia5oN2Bo3NcCvXFPGC9Dnihn3sB2RNQfi5GnHyCPxaCkz6UdoGfV3rG
	 q0ffP6kG20XzHkcvDU6GUnrMJQKMN0V8olo3TqcqRc+JxqvkDBFPYRNcB4GYZKQ6aZ0me
	 9i1wOkiT54Jbkv/c6cRPe1YDTmvgysKuo3mhdpo6M1v8qx6u2qIs5eNbIgJWiGAnRhTWt
	 wBIsnrmmiGdO92zzyR6z3t2/TOICulHr5eorCe6AcVdK/axsiVKHTp3dr0c05Oj4se6ij
	 UAtJxWcUtD+0Wf3YfLzJOXy0tq3ZviKYy3mC5CpD+mJIXCzpTNz9OnP2zNLLBuBi4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659883;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=gcHL+l2H8hxwkWn03T70aZnF3M8XCNMuL6ZqOK1HiZs=;
	b=HugU5Fkn8qbHRb2z1TS6GlUKgJKmwCPQ8nYb/ICSQGhtsJd3XfU0NSX4XzOOVK4EyQcu
	 poeIJQGlMTNSZgBO5fSh8nmIHFhNJRkMWnRfGX54HNoKYO/ldYQZibSR6plT7TxkuZxJj
	 vuBD91yUU/1mjblgxFjm8IB09KTK/9k4P3fYpr+BWLOSXsCCQ52J5Gx3tbdN49TuAZEDi
	 RSJyVp38s+2lYMsEraN4c4N5ujGh78Asg7ofbyO93QTTcvwG92AymQcNeGP9Kzm6U+ZqW
	 8c4/ZZnNIcnbTU2Ubw7vL4iPvJ+VSnA4Sk0GP3tS3xqiH11DrEjJUUqhSSgn94nYFHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xs94WJlR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gTX9B9IN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C111606A31D;
	Mon,  7 Dec 2026 16:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C111606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xs94WJlR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gTX9B9IN
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=gcHL+l2H8hxwkWn03T70aZnF3M8XCNMuL6ZqOK1HiZs=;
	b=xs94WJlRlY2JUDpiGkfDv94d+w2WPdU9GTKMc+obXOWsecmQk5Hzw8iwdYHn0Mu5jTEnB9
	FvwpjY85cpn3dFmbV8/bu77on+WEJMtS0rNB4i2wLOazzl0KSQAJtUWW0p3+WwW5XAVCJ8
	qrBvIj+ubTTg/3nufCIPalvKh/yofWqr5ZFgZ0wzaHWHS1UK6aen5dZj3BHGYfbkFN6B5a
	ijxoRHPjVdly/Lzfi+O6GHCVy6NdEzqOpy4IQpmhdnnK+hwVN3vcnL8CcPfkaRbxfAeH3J
	cYd2COCEUIYhrjAwJkJoIoMLLQ0y+SPu3VP0OJ4XL13mwyJZNZjLlz+qwBlf/A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=gcHL+l2H8hxwkWn03T70aZnF3M8XCNMuL6ZqOK1HiZs=;
	b=gTX9B9ING8GtZ/ACFrSV2GfRc/3MTEH3ECIUg+26yXewpUUuLgtYr9DE2a/sveOrgzTjyf
	Pt/hLY6T6fFY2oCg==
Subject: [PATCH 00/40] hrtimer, timekeeping: clock_nanosleep() and hrtimer
 support for auxiliary clocks
Date: Mon, 07 Dec 2026 17:10:01 +0100
Message-Id: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWN3Y6DIBBGX4VwXURQxPgqm14ATu2kCizgxqTpu
 y/Wi0m+Mz9n3jRDQsh0Im+a4A8zBl9B3Ah1T+MXYDhXprKVqtWyZ2Y/3Brci3njQ14BImuF7sZ
 Zq643A62HMcEDj6/0535xgt+9usvVpNZkYCUBTORZSswT5wuW5gXJw9qEtPC4W57dxlf0+8Gvw
 bnDC8azmppJwQ1S5i4kOP9+rS5sG5aJmN7I0UA7KC2U0nqcByVdZ8HOtsZRCamkAEHvn88/hyu
 aqwYBAAA=
X-Change-ID: 20250724-auxclock-nanosleep-01738d7534a6
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Anna-Maria Behnsen <anna-maria@linutronix.de>, 
 Frederic Weisbecker <frederic@kernel.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=6076;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=Ig7Cb3vafhH5NTr7Rtz5prAVYqpViiHFekHZdvmttcE=;
 b=z5SJKGYl+7Hi/naYmJlys9qp6JSYWzLDrHwM7mhun6i9SCeJ/vXjGA4t2bc+E5kwocNWMl8EQ
 LXw+9VTuNrXCLFKTOOHUl7ZFqW0vvnlIx5TkgKoz9a8lzBS2Li0+LQp
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

To use auxiliary clocks in application control loops they need to be
supported by clock_nanosleep(). clock_nanosleep() in turn is backed by
hrtimers.  Implement CLOCK_AUX support in the hrtimers subsystem and use
it to implement clock_nanosleep().

Parts of the series:

Patch 1:
  A somewhat unrelated optimization.

Patches 2 - 13:
  hrtimers operate a snapshot of all clocks, see ktime_get_update_offsets_now().
  This snapshot is read out under the core timekeeper's sequence lock.
  To allow a consistent readout of both the system clocks and auxiliary clocks,
  the snapshot is not maintained in the core timekeeper anymore but in a
  dedicated structure.

Patches 14 - 24:
  hrtimers are designed around the assumption that all covered clocks run with
  the same rate and only differ in an absolute offset. This is specificially not
  true for auxiliary clocks as these are intended to run at different rates.
  A conversion framework between auxiliary clock and monotonic timestamps is
  added. It uses reprocal divisions to avoid real divisions in the fast path.

Patches 25 - 27:
  Auxiliary clocks can be disabled. Timers for a disabled auxiliary clock
  expire instantly, either when queing them against a disabled clock are when
  a previously enabled clock is disabled.
  This requires changes to the core hrtimer subsystem.

Patches 28 - 34:
  Auxiliary clock hrtimers.

Patches 35 - 36:
  clock_nanosleep(CLOCK_AUX).

Patches 37 - 39:
  Selftests.

Patch 40:
  A performance optimization.

Based on tip/timers/core.

---
Thomas Weißschuh (Schneider Electric) (40):
      hrtimer: Push down the negative expiration normalization in hrtimer_reprogram()
      timekeeping: Introduce an alias for the core timekeeper lock
      timekeeping: Use the core timekeeper lock for auxiliary clock timekeepers
      timekeeping: Move the timerkeeper lock out of per-timekeeper data
      timekeeping: Use per-timekeeper lockdep classes for their sequence locks
      hrtimer: Introduce a helper to convert from clockbase to monotonic expiration
      hrtimer: Switch hrtimer_clock_base::offset to a pointer
      timekeeping: Introduce a struct for clock offsets
      hrtimer: Move the clock base offset storage to hrtimer_cpu_base
      timekeeping: Maintain clock offsets for hrtimers in a static structure
      timekeeping: Move the clock_was_set sequence into tk_clock_offsets
      hrtimer: Use the clock_was_set sequence counter in tk_offsets
      timekeeping: Remove the sequence counter argument from ktime_get_update_offsets_now()
      timekeeping: Add facilities to convert between monotonic and auxiliary clock timestamps
      timekeeping: Add a test for auxiliary to monotonic clock conversions
      timekeeping: Prepare for additional sequence counters in tk_clock_offsets
      timekeeping: Maintain conversion parameters between auxiliary and the system monotonic clock
      timekeeping: Deduplicate the frequency adjustment checks
      timekeeping: Update the auxiliary to monotonic clock conversion parameters on frequency change
      tracing/timer: Split clock ID decoding into a new header
      tracing/timekeeping: Decode auxiliary clock IDs
      tracing/timekeeping: Add tracepoint scaffolding
      tracing/timekeeping: Add a tracepoint for the deviation of auxiliary clocks
      tracing/timekeeping: Add a tracepoint for auxiliary clock conversion updates
      hrtimer: Split up __hrtimer_run_queues()
      hrtimer: Add a local clock base variable to hrtimer_check_user_timer()
      hrtimer: Add timer abortion
      hrtimer: Only notify timerfd subsystem for relevant clock changes
      hrtimer: Move invalid clock id handling out of the switch statement
      hrtimer: Actually read clock when checking for future timer expiration
      hrtimer: Add support for auxiliary clocks
      timekeeping: Use scoped_guard() in auxiliary clock management functions
      timekeeping: Notify hrtimers about changes affecting auxiliary clocks
      timer_list: Add auxiliary clock support
      hrtimer: Return ENODEV on timer abort during hrtimer_nanosleep()
      timekeeping: auxclock: Implement clock_nanosleep()
      selftests: timers: nanosleep: Test auxiliary clocks
      selftests: timers: nsleep-lat: Test auxiliary clocks
      selftests: timers: Add selftests for auxiliary clocks
      timekeeping: Copy only valid auxiliary clock conversion parameters

 MAINTAINERS                                 |   3 +
 include/linux/hrtimer.h                     |  14 +
 include/linux/hrtimer_bases.h               |  44 ++-
 include/linux/hrtimer_types.h               |   2 +
 include/linux/timekeeper_internal.h         |   4 +-
 include/linux/timekeeping_types.h           |  66 ++++
 include/trace/events/timekeeping.h          |  58 +++
 include/trace/events/timer.h                |   8 +-
 include/trace/misc/timekeeping.h            |  35 ++
 kernel/time/.kunitconfig                    |   1 +
 kernel/time/Makefile                        |   4 +-
 kernel/time/aux_clock_test.c                | 191 ++++++++++
 kernel/time/hrtimer.c                       | 304 +++++++++++----
 kernel/time/tick-internal.h                 |  32 ++
 kernel/time/timekeeping.c                   | 567 ++++++++++++++++++++++------
 kernel/time/timekeeping.h                   |  23 +-
 kernel/time/timer_list.c                    |  30 +-
 scripts/gdb/linux/timerlist.py              |   2 +-
 tools/testing/selftests/timers/.gitignore   |   1 +
 tools/testing/selftests/timers/Makefile     |   2 +-
 tools/testing/selftests/timers/auxclock.c   | 204 ++++++++++
 tools/testing/selftests/timers/nanosleep.c  |  13 +-
 tools/testing/selftests/timers/nsleep-lat.c |   8 +
 23 files changed, 1413 insertions(+), 203 deletions(-)
---
base-commit: a4a28ae0657155778d652c3bebdbd658512521e1
change-id: 20250724-auxclock-nanosleep-01738d7534a6

Best regards,
--  
Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>

