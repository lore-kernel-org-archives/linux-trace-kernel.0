Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708028;
	b=xsD99wvIaaI77vLvmX/m14DL3bak/aYQW4i3jr+8as55F4eeuD0CgnyCrSTaf4PXUkLa
	 o9maLvGJ/kYhDq3xWDlRHMKJ/X0iuzPYBiJOHnnS084SEMHnaPl1DFlY1GhGDxZRnLmjF
	 /GDe4mxz8oA7zGzzBqsJY42HCvnni0c37jjpLpCbKj7AOQ+oLUUwEoXt5z+T04f9m+qbc
	 r1Sf7ESyohkHNbZWCl120N/MlNQeS9X4ZLKPCTF1yCA9izo6mTWV2UHTnVFzlyyiFjvPc
	 tT60pJk5A4RnazizYuMf/ZCGp9u4QfnLNB4anZsRHcLU50Jc+FvuaF4B0seBoP5IsFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIhtKKQa9Kwbnd/iRw5bCHoM4q0Zo+cJ5CbwvhHWbXU=;
	b=OXz37ExVog+ptcwQPrptYf4dGF02G/4izIzIbAvBvicyAkrNvlHDP8k+dSDLbFmpNWqo
	 W3jM4/udFxLLX5oLrGH1rRU95HUHGx8Q3gvx3iY/NevN4UIosrRg9/GKwTEmICrcTRBRd
	 i77PcFrLWFWZu7s09jYCiFdQZ7/GwAb0SWgLj5EoyDHcTM4O8onOYvpGx3LEaZ+SJnXTk
	 /PYUYeI58M2G+W8jKnwgnWUsPIL+3H8hYhGZcDvrXJiTg9ffmd/1yhqfGXQIcvutJ1K4c
	 1fPLxXLsLMW2kqqTF/VOHuwm8F7VAP6+TuGSWvA5X6GRuZ0ONIeKXdq+8ePVDUB43gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkpChjgj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADDA606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkpChjgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617AF1F0092B;
	Tue,  8 Dec 2026 05:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708028;
	bh=CIhtKKQa9Kwbnd/iRw5bCHoM4q0Zo+cJ5CbwvhHWbXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BkpChjgj5pATONFgHNfPi0o/RYHAKNHcpzLmr2ch1PDA1ZUCPaPcx9K5mGmBz8+qn
	 R3ew0FpiAt4D3c1+6PMOZdIFnd782K1ZEgxZgcnKVrA+ojUIIq6xLaGIJ7NvnIEuvU
	 srFKOqg8rPBAZLMfdo9VfbsWM6j9q1QUg6BiYFXSsbP1M5K1Qu0G98soaoRDgwsRTJ
	 M9RbYsUymuy1xHd6+nEQm9O0vWRdagBFNeo8orkAQuMxb6pODmrA8Q6A3tfQK9myIg
	 pyVbZAjQFCdNwrA5oMxQoOFoWMYeyzJ6rC+vKXogBhUvd3eC3/WqseB5LHBE0ys7Td
	 Jzi1mNCP09ACQ==
Message-ID: <sashiko-outbox-255806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/5] selftests/ftrace: Add a stackmap basic
 functionality test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Pengfei" <ljdlns1987@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208035113.853398-6-lipengfei28@xiaomi.com>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com>
 <20261208035113.853398-6-lipengfei28@xiaomi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:33:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/ftrace: State D poll races synchronize_rcu() in
  stackmap-basic.tc
- [Low] selftests/ftrace: missing CONFIG_FTRACE_STACKMAP=3Dy in ftrace
  config fragment
- [Low] selftests/ftrace: bare fractional sleep fails on minimal BusyBox
- [Low] selftests/ftrace: bare exec in cleanup() redirects stderr to
  /dev/null
- [Low] selftests/ftrace: stackmap-basic.tc races stats check with
  in-flight writers
- [Low] selftests/ftrace: unguarded awk on /proc/$free_pid/status under
  set -e
--

commit bac4127f0af0f6fa87e6b1c087f90a22787ca384
Author: Pengfei Li <lipengfei28@xiaomi.com>

selftests/ftrace: Add a stackmap basic functionality test

This commit adds a new ftrace selftest checking stackmap deduplication,
resets while tracing is active, statistics accounting, and the reader-wait
and generation rules on free.

> diff --git a/tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.=
tc b/tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc
> new file mode 100644
> index 0000000000000..6ec7824e5022e
> --- /dev/null
> +++ b/tools/testing/selftests/ftrace/test.d/ftrace/stackmap-basic.tc
> @@ -0,0 +1,221 @@
> +#!/bin/sh
> +# SPDX-License-Identifier: GPL-2.0
> +# description: ftrace - stackmap basic functionality
> +# requires: stack_map stack_map_stat options/stackmap options/stacktrace=
 events/sched/sched_switch/enable

[Severity: Low]
Should this commit also add CONFIG_FTRACE_STACKMAP=3Dy to
tools/testing/selftests/ftrace/config?

CONFIG_FTRACE_STACKMAP defaults to n in kernel/trace/Kconfig, so kernels
built with kselftest-merge leave it disabled and this test always skips as
unsupported (or fails when ftracetest runs with --fail-unsupported).

[ ... ]

> +cleanup() {
> +    exec 3<&- 2>/dev/null || :

[Severity: Low]
Does this command-less exec permanently redirect stderr to /dev/null for
the rest of cleanup()?

In POSIX sh, exec without a command applies its redirections to the shell
process itself.  Because ftracetest runs testcases under set -x, all
remaining command traces and error messages in cleanup() are silently
discarded if teardown fails or hangs.  Closing fd 3 with bare exec 3<&-
(or tracking whether fd 3 was opened) avoids clobbering stderr.

[ ... ]

> +# A sleeping loop: a busy loop on an idle CPU is rarely switched out.
> +(while :; do sleep 0.01; done) &

[Severity: Low]
Can the bare fractional sleep calls here and in the polling loops abort
the test on minimal BusyBox environments?

tools/testing/selftests/ftrace/README notes that testcases should run on
dash/busybox under set -e.  On a sleep implementation without floating
point support, sleep 0.01 and sleep 0.1 fail immediately and terminate the
worker subshell or the test itself.  Using a fallback chain like yield()
in tools/testing/selftests/ftrace/test.d/functions (sleep .001 || usleep 1
|| sleep 1) avoids this.

[ ... ]

> +kill -STOP "$worker" || fail "could not stop final reset workload"
> +wait_for_worker_stopped ||
> +    fail "final reset workload did not enter the stopped state"
> +disable_tracing
> +
> +entries=3D$(records)
> +[ "$entries" -gt 0 ] || fail "stackmap did not refill after active-write=
r reset"
> +ref=3D$(max_ref)
> +[ "$ref" -ge 2 ] || fail "no record reused after reset ($entries records=
, max ref $ref)"
> +
> +# Nothing records now, so every stored stack and every hit is counted.
> +n=3D$(stat_val entries)
> +[ "$n" -eq "$entries" ] || fail "stat entries $n, stack_map has $entries=
 records"
> +n=3D$(stat_val successes)
> +[ "$n" -eq "$(hits)" ] || fail "stat successes $n, stack_map has $(hits)=
 hits"

[Severity: Low]
Can these equality checks race with an in-flight stackmap writer from the
stopping worker?

do_signal_stop() sets TASK_STOPPED before calling schedule(), so
wait_for_worker_stopped() can observe state T before trace_sched_switch()
finishes.  disable_tracing only sets RB_BUFFER_OFF in
ring_buffer_record_off() without synchronize_rcu(), so a writer already
inside ftrace_stackmap_get_cookie() can still run concurrently:

CPU0 (test)                       CPU1 (worker)
                                  do_signal_stop()
                                    set_special_state(TASK_STOPPED)
wait_for_worker_stopped() -> T
                                    schedule() -> trace_sched_switch()
                                      ftrace_stackmap_get_cookie()
disable_tracing
                                        stackmap_get_elt() // next_elt++
entries=3D$(records)
stat_val entries                  <-- sees next_elt before entry->val
                                        smp_store_release(&entry->val, val)

Because stackmap_seq_start() and stackmap_stat_show() do not serialize
against lock-free writers, entries or successes can disagree with the
separate stack_map reads and cause spurious failures.  Resuming, killing,
and reaping worker right after disable_tracing drains the prior
trace_sched_switch() while RB_BUFFER_OFF blocks new reservations.

[ ... ]

> +# free waits for a reader that opened the map, which still reads it.
> +exec 3< stack_map
> +(exec 3<&-; echo free > stack_map) &
> +free_pid=3D$!
> +# The waiting writer sleeps killable (D); an exited one is a zombie (Z).
> +i=3D0
> +st=3D
> +while [ "$i" -lt 100 ]; do
> +    st=3D$(awk '/^State:/ { print $2 }' "/proc/$free_pid/status" 2>/dev/=
null)

[Severity: Low]
Will this unguarded awk abort the script under set -e if free_pid exits
early?

POSIX shells (bash, dash, busybox ash) reap exited background children
before wait is called, so /proc/$free_pid/status disappears with ENOENT
rather than staying a zombie.  When awk fails to open it, set -e exits
immediately without printing the fail diagnostic below; guarding awk in an
if like wait_for_worker_stopped() avoids that.

> +    [ "$st" =3D D ] && break
> +    sleep 0.1
> +    i=3D$((i + 1))
> +done
> +[ "$st" =3D D ] || fail "free is not blocked on the open reader (state '=
$st')"
> +[ "$(records)" -eq 0 ] || fail "a new reader still sees the map during f=
ree"
> +grep -q '^stack_id ' <&3 || fail "the open reader lost the map"
> +exec 3<&-
> +wait "$free_pid" || fail "free failed after the reader closed"

[Severity: Medium]
Can the state D poll catch free_pid inside synchronize_rcu() rather than
wait_event_killable(), allowing a silent false pass?

stackmap_free() clears tr->stackmap and calls synchronize_rcu() under
trace_types_lock before releasing the lock and calling
wait_event_killable().  Both synchronize_rcu() and wait_event_killable()
report state D in /proc/$free_pid/status:

CPU0 (test)                       CPU1 (free_pid)
                                  stackmap_free()
                                    lock(&trace_types_lock)
                                    tr->stackmap =3D NULL
                                    synchronize_rcu()   // State: D
awk /proc/$free_pid/status -> D
records() // blocks on lock
                                    unlock(&trace_types_lock)
                                    wait_event_killable() // fails to block
                                    stackmap_put(smap)
                                    exit(0)
records() -> 0
grep <&3  -> ok (fd 3 pins smap)
exec 3<&-
wait "$free_pid" -> 0             <-- silent false pass

State D is never re-checked after records() returns 0, so a broken
wait_event_killable() still passes the test.  Conversely, if free_pid
sleeps in state D before clearing tr->stackmap (such as on
trace_types_lock contention), records() can run first and fail spuriously.
Waiting for records() to return 0 before checking state D right before
closing fd 3 closes both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035113.8533=
98-1-lipengfei28@xiaomi.com?part=3D5
