Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265833;
	b=cDZpKILpTz5YjjnsroLVC7eavzcMgIRLVm0aruYC/YCJU1tRqkn2pou3dVH4a/r2SqXp
	 OyLz3ieb2RmmTZhxj3UBnfKZi8FbRybGjwU5tK5futJPYsS+7ihfbTeV6ACy1r9RgNL/9
	 0twuj4xM6NrYQTxHSoHqbZtqNUu5DTNSGBCmgaN9OP66LRMqH8i3tJzKnrMtxJ2uRcY2S
	 d76D+qM4EieVMrr/P4yP+B1M9t1Lq7ADPVsAbee4b9bZjJ1R+H2TjvM5VvibShYRonGg3
	 hJWcUbWpPcNyJkf/+BPhyY9imB8FSfxvh6/nj+uYb05iZE62jscPz2WsM/q6PD6BEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265833;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vNh7B8yBarTab8D2H7ZowJMuMQ9GaqixkZxwy6110T0=;
	b=LXLrEA0Dt9/pb/PSfuK6yP3aNpXqLJhv/4Hv0d9nYStPLs/btQPLduzTd01CyebWho4A
	 bMdsi96Ebs6PvLFHJEWDHnN0ybsqCHNpqH1WLN7T7Qk8ech6pNuxrNoWqa/bwCpMp8VCv
	 NC57YM/VYdMVtFQIEaIkkD8S3rJZNElwqzz2rwVs7MsyCevQwhiaE6iWWhfmgyfprnNI+
	 7MBgKuOoenZOLhqDH9qHP3cbSrP3u+BisJipszUDuKhQYaIoJOQoKBiMbc7XhI3DXEbQ1
	 ukzhjQlgn6UYQvKH7N1rEc1aNL7bFiQF29wi94qQzy90RkL1gkwe9secl0D1j4dou4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HgnR58Tz;
	arc=none smtp.remote-ip=91.218.175.46
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D913E606A32F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D913E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HgnR58Tz
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FbRvRgmjElVApIns+039Atgv+J1M5388M9JLfNdskwE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265831; v=1; x=1797870631;
 b=HgnR58Tz61X1Sk4WgSGt/1xsHdTOfrK8uWi0Q+6VL9b7S4YNBahTKoo1hcXRsKK5+jQsbqT0
 wfjChX9ZGwWG7jIaQUXqDss0nQMQiX/a6aHo51WXqv8MNbH0T1CVDEkxIT2VHk4jLo6vB7VzuIO
 YIcTQ7igU+dUpr5BxjcnioBo=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 6ddba945f844286b;
	Mon, 14 Dec 2026 16:30:30 +0000
X-Mizu-Trace-ID: 6ddba945f844286b
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 00/15] tlob: add task-latency-over-budget hybrid automaton monitor
Date: Tue, 15 Dec 2026 00:29:56 +0800
Message-Id: <cover.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Wen Yang <wen.yang@linux.dev>

This series introduces tlob (task latency over budget), a per-task
hybrid automaton RV monitor that measures the elapsed (CLOCK_MONOTONIC)
time across a user-delimited code section and emits an error when it
exceeds a configurable budget.

The monitor tracks four states (running, waiting, sleeping, stopped)
driven by sched_switch and sched_wakeup tracepoints.  A single clock
invariant, clk_elapsed <= BUDGET_NS(), is enforced by a per-task hrtimer
(HRTIMER_MODE_REL_HARD).  On expiry error_env_tlob is emitted; which
phase consumed the budget (running, waiting or sleeping) is recovered
from event_tlob in user space (see monitor_tlob.rst).

Tasks are registered for monitoring by writing to the tracefs monitor
file:
  echo "p:myregion /path/to/binary:OFFSET_START OFFSET_STOP threshold=NS" \
       >> /sys/kernel/tracing/rv/monitors/tlob/monitor

Two uprobes delimit the measured section without modifying the target
binary. A task may repeat the START/STOP sequence any number of times:
the record parks in the "stopped" state and restarts in place.

Patches 1-10 are framework changes; 1, 2 and 5 fix existing code.  Patch
2 does not depend on the rest and can be backported on its own.

Patch 1 is Gabriele's "rv: Represent uninitialised and dying DA
monitors":
https://lore.kernel.org/r/20261201073453.56226-2-gmonaco@redhat.com
- smp_store_release/smp_load_acquire on the started flag, so the
  free-path read on another CPU is ordered.
- A state-invariant check in the HA timer callback before reporting, so
  a timer that outlives its session cannot report against the new
  one. Only monitors with timers use it.

Changes in v9
=============
- 1/15: Gabriele's patch with the additions above.
- 2/15 (was 2/14): read the stored clock once and compare without
  wraparound, so an unset clock (ENV_INVALID_VALUE) no longer reports a
  false violation; moved ahead of 3/15 so it does not depend on it
  (Karl).
- 4/15 (was 3/14): build conditionally from the Makefile, register
  teardown as a KUnit action, plain assertive comments (Gabriele).
- 5/15 (was 4/14): cancel on free when da_monitor_started(), not
  da_monitoring(), closing the rearm race after a reset (Karl); end
  da_monitor_destroy() with rcu_barrier() so a timer left on an
  unlinked storage cannot fire after re-enable (Karl, Gabriele).
- 6/15 (was 5/14): keep the stale pointer inside the RCU read-side
  section, wait for twice the budget (Gabriele); add a case that
  resets, arms late and asserts the timer is gone after destroy, which
  fails on the old da_monitoring() predicate.
- 8/15 (was 7/14): no own rcu_barrier(), only mempool_exit(); log a
  one-time warning when the pool is exhausted (Gabriele).
- 9/15 (was 8/14): fold the empty check into TARGET_PTR(), no #ifdef in
  function bodies (Gabriele).
- 10/15 (was 9/14): rv_uprobe_register() takes the caller's struct
  path; drop the extra igrab()/iput() (Gabriele). 
- 12/15 (was 11/14): Kconfig entry placed where rvgen expects it;
  constraint helpers follow rvgen output, keeping only the start-only
  timer arming; START and STOP handlers just feed events to the model;
  path ownership handed over as in trace_uprobe.c; unused includes
  dropped (Gabriele). 
- 14/15 (was 13/14): overlap test only checks registration rejection;
  new test for back-to-back windows of two bindings on one task.

v8: https://lore.kernel.org/all/cover.1793900349.git.wen.yang@linux.dev/
v7: https://lore.kernel.org/all/cover.1791745088.git.wen.yang@linux.dev/
v6: https://lore.kernel.org/all/cover.1787243842.git.wen.yang@linux.dev/
v4: https://lore.kernel.org/all/cover.1783524627.git.wen.yang@linux.dev/
v3: https://lore.kernel.org/all/cover.1780847473.git.wen.yang@linux.dev/
v2: https://lore.kernel.org/all/cover.1778522945.git.wen.yang@linux.dev/
v1: https://lore.kernel.org/all/cover.1776020428.git.wen.yang@linux.dev/


Gabriele Monaco (2):
  rv: Represent uninitialised and dying DA monitors
  rv: Force environment reset action on HA monitor start

Wen Yang (13):
  rv: Fix ha_monitor timer and invariant underflow
  rv: Add a KUnit test for the HA timer underflow
  rv: Disarm HA timers on the storage free path
  rv: Add KUnit tests for the storage free path
  rv: Make da_monitor_reset_hook, sync_hook and EVENT_NONE_LBL
    overridable
  rv: Introduce DA_MON_ALLOCATION_STRATEGY
  rv: Support embedded target types in per-object DA storage
  rv: Add generic uprobe infrastructure for RV monitors
  rv: Add tlob model DOT file
  rv: Add tlob hybrid automaton monitor
  rv: Add KUnit tests for the tlob monitor
  selftests/verification: Add tlob selftests
  selftests/ftrace: Walk up parent dirs to find test.d/functions

 Documentation/trace/rv/index.rst              |   1 +
 Documentation/trace/rv/monitor_tlob.rst       | 178 +++++
 include/linux/rv.h                            |   2 +
 include/rv/da_monitor.h                       | 293 +++++++-
 include/rv/ha_monitor.h                       |  85 ++-
 include/rv/rv_uprobe.h                        |  31 +
 kernel/trace/rv/Kconfig                       |   7 +-
 kernel/trace/rv/Makefile                      |   7 +
 kernel/trace/rv/monitors/nomiss/nomiss.c      |   2 +-
 kernel/trace/rv/monitors/opid/opid.h          |   1 +
 kernel/trace/rv/monitors/tlob/Kconfig         |  12 +
 kernel/trace/rv/monitors/tlob/tlob.c          | 681 ++++++++++++++++++
 kernel/trace/rv/monitors/tlob/tlob.h          | 141 ++++
 kernel/trace/rv/monitors/tlob/tlob_kunit.c    | 151 ++++
 kernel/trace/rv/monitors/tlob/tlob_kunit.h    |  18 +
 kernel/trace/rv/monitors/tlob/tlob_trace.h    |  20 +
 kernel/trace/rv/rv_ha_kunit.c                 | 263 +++++++
 kernel/trace/rv/rv_monitors_test.c            |   2 +
 kernel/trace/rv/rv_trace.h                    |   1 +
 kernel/trace/rv/rv_uprobe.c                   |  44 ++
 tools/testing/selftests/ftrace/ftracetest     |  19 +-
 .../testing/selftests/verification/.gitignore |   1 +
 tools/testing/selftests/verification/Makefile |   4 +
 tools/testing/selftests/verification/config   |   3 +
 .../selftests/verification/test.d/functions   |   9 +
 .../test.d/tlob/run_tlob_tests.sh             |  27 +
 .../verification/test.d/tlob/uprobe_bind.tc   |  46 ++
 .../test.d/tlob/uprobe_disable_live.tc        |  78 ++
 .../verification/test.d/tlob/uprobe_multi.tc  |  57 ++
 .../test.d/tlob/uprobe_multi_instance.tc      |  64 ++
 .../test.d/tlob/uprobe_nested_start.tc        |  61 ++
 .../test.d/tlob/uprobe_no_event.tc            |  17 +
 .../test.d/tlob/uprobe_overlap_register.tc    |  41 ++
 .../test.d/tlob/uprobe_pool_exhausted.tc      |  74 ++
 .../test.d/tlob/uprobe_restart.tc             |  65 ++
 .../test.d/tlob/uprobe_restart_violation.tc   |  47 ++
 .../test.d/tlob/uprobe_seq_budget.tc          |  48 ++
 .../test.d/tlob/uprobe_task_exit.tc           |  64 ++
 .../test.d/tlob/uprobe_unbind_live.tc         |  64 ++
 .../test.d/tlob/uprobe_violation.tc           |  52 ++
 .../selftests/verification/tlob_target.c      | 157 ++++
 tools/verification/models/tlob.dot            |  27 +
 tools/verification/rvgen/rvgen/dot2c.py       |   2 +
 43 files changed, 2924 insertions(+), 43 deletions(-)
 create mode 100644 Documentation/trace/rv/monitor_tlob.rst
 create mode 100644 include/rv/rv_uprobe.h
 create mode 100644 kernel/trace/rv/monitors/tlob/Kconfig
 create mode 100644 kernel/trace/rv/monitors/tlob/tlob.c
 create mode 100644 kernel/trace/rv/monitors/tlob/tlob.h
 create mode 100644 kernel/trace/rv/monitors/tlob/tlob_kunit.c
 create mode 100644 kernel/trace/rv/monitors/tlob/tlob_kunit.h
 create mode 100644 kernel/trace/rv/monitors/tlob/tlob_trace.h
 create mode 100644 kernel/trace/rv/rv_ha_kunit.c
 create mode 100644 kernel/trace/rv/rv_uprobe.c
 create mode 100755 tools/testing/selftests/verification/test.d/tlob/run_tlob_tests.sh
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_bind.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_disable_live.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_multi.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_multi_instance.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_nested_start.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_no_event.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_overlap_register.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_pool_exhausted.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_restart.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_restart_violation.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_seq_budget.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_task_exit.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_unbind_live.tc
 create mode 100644 tools/testing/selftests/verification/test.d/tlob/uprobe_violation.tc
 create mode 100644 tools/testing/selftests/verification/tlob_target.c
 create mode 100644 tools/verification/models/tlob.dot


base-commit: 4104c32ea516bcd69e3811494e252c4c6abc8bd6
-- 
2.25.1

