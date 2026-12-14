Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267708;
	b=wtpUVRgfJi/xav607JBArHzP98mYaZAxbKAGtYFZ8VPvP4gcDovRbJVu2M5xbmXD59rB
	 d7gQY2P9JWbIcjy2pIIemVX/8spgVloarXHJ0muFkjf5lQo6Iym/kbcwGKTUAh9UUKYf+
	 GMcbNkIBtTBzGDzsrTZeVCHuCOVk1V4ken0NdBh/HSDZksdTaXIQVrJLvpzIx95TeHTbO
	 3YALte6iEsv4pqNYFrgh31J2BgHsZypu5kQ2G+0HVLlkbmlvrIMEZVEiZS2IFoHtWxlCg
	 ZWyOU+Uc1K8C+liDntRCZmi0aW8h8BLUr/UXKg69j1OCEJNBf8yO//LF9Gg1HvNYczg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J2EjczHAPnd+TVtz5jg/4WweyJMKYGBPRcSaPFMNvLI=;
	b=zbMu3Q5YdaveHNB7WbnxuNUits4oAhS9i3MqaoxgIPizIgiMI9CK8VWU6tHeXlVLmZUe
	 JRBqjC2S3Ia2fj8tAz24rzAkIPcUwHndBPPQwgP5E25boEz/51HgBj7zWsH+ESH0bGbji
	 97+CVhxi1DH2sdPq0f4+h2Z5KzxT0rk4G4s5kO3UY/pWellpW9drsIVFBH6nBfSqn2ACj
	 YoNenUfGvRq9ncRNFH/GFVtuhOVwWVYM+J5qpuc239ne7Lz+9Qlp6bTsrqEDkC17ghF/0
	 l9GbxW9fZY1xJbVA/wiOVFkj6PkO5NB8BB6qlnAm/z7l2iLfs2gVI9ufaRaixP+tSdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpiU7GPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7785606A32E
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpiU7GPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7521F01566;
	Mon, 14 Dec 2026 17:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267708;
	bh=J2EjczHAPnd+TVtz5jg/4WweyJMKYGBPRcSaPFMNvLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JpiU7GPwBQK4/Qyj6Ucuu1wdngEJrimxWF9XwKsygzDh8Gz00wnVnD0BV6q7//iBw
	 Vpy8KH0Vf/i2qhd+/XmgBGhl8ppHjyVlxyY7me7yfwAYslWqZbJKhZp1L4PfobY79O
	 b9411N1vwQexkQKQyqd9n2o9e338hRQWL2U3OIsaZVvHI/0CT0Sowobm+ArSRRdrP4
	 KLjedus7v/P98eIcfznFfFaj26SvmnhydEgaW8Hvgzk1yriuqltLiTAwGqgM5wVnAE
	 q8J66o7pdg1jQQk0xADSx2tUkVaThDG2RNAJrNHxZbC1i0Na6KCFkWfXjBjBH/ekw1
	 jE8emPJGODEAw==
Message-ID: <sashiko-outbox-269102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/15] selftests/verification: Add tlob selftests
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <53e0f0e7c5a6bd68ad048be714136c141634bc21.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <53e0f0e7c5a6bd68ad048be714136c141634bc21.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 17:01:48 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] selftests/verification: sym_offset() misparses readelf on
  ppc64le/large ELFs
- [Medium] selftests/verification: non-canonical bindir breaks
  uprobe_bind.tc
- [Medium] selftests/verification: bad offsets and name reuse in tlob
  bind tests
- [Medium] selftests/verification: blind startup sleep races live-window
  teardown
- [Medium] selftests/verification: uprobe_multi.tc ignores PID on
  violation checks
- [Medium] selftests/verification: short 5 s task timeout flakes
  uprobe_pool_exhausted.tc
- [Medium] selftests/verification: startup race in uprobe_restart.tc
  allows false pass
- [Medium] selftests/verification: tail-recursion in tlob_nested_start()
  breaks at -O2
- [Medium] selftests/verification: GCC -O2 IPA opts in tlob_target.c
  bypass uprobes
- [Low] selftests/verification: tlob tests leak enabled RV tracefs
  events on error
- [Low] selftests/verification: broken failure-diagnostic greps and set
  -e handling
- [Low] selftests/verification: uprobe_seq_budget.tc races on exact
  overrun count
- [Low] selftests/verification: 32-bit unsigned long overflow in
  __tlob_busy_wait()
--

commit a8d9b9f22e763de7129562cf36aff4de4052e635
Author: Wen Yang <wen.yang@linux.dev>

selftests/verification: Add tlob selftests

This commit adds ftrace-style selftests for the tlob RV monitor under
tools/testing/selftests/verification/test.d/tlob/, along with the
tlob_target uprobe helper binary and a sym_offset() helper in
test.d/functions.

[ ... ]

> diff --git a/tools/testing/selftests/verification/test.d/functions b/tool=
s/testing/selftests/verification/test.d/functions
> index ec36a092f56e2..43c119682c1f2 100644
> --- a/tools/testing/selftests/verification/test.d/functions
> +++ b/tools/testing/selftests/verification/test.d/functions
> @@ -25,6 +25,15 @@ check_requires() { # Check required files, monitors an=
d reactors
>  	done
>  }
> =20
> +sym_offset() { # <binary> <symbol>: print the ELF file offset of <symbol>
> +	readelf -W -S -s "$1" | awk -v symbol=3D"$2" '
> +		{ gsub(/\[ /, "[") }
> +		$1 ~ /^\[[0-9]+\]$/ { sections[$1]=3D"0x"$4; offsets[$1]=3D"0x"$5 }
> +		$1 ~ /^[0-9]+:$/ && $NF =3D=3D symbol { addr=3D"0x"$2; sec=3D"["$7"]" }
> +		END { printf "printf \"0x%%x\\n\" $((%s - %s + %s))\n", addr, sections=
[sec], offsets[sec] }
> +	' | sh
> +}
> +

[Severity: Medium]
Can sym_offset() misparse readelf output on ppc64le or binaries with 100
or more sections?

On ppc64le ELFv2, readelf -W -s prints st_other annotations such as
[<localentry>: 8] between Vis and Ndx, shifting Ndx from $7 to $(NF-1)
so sections[sec] is empty and sh fails with an arithmetic syntax error.

In addition, gsub(/\[ /, "[") only strips one space after "[", which
misses multi-space padding when an ELF has 100 or more sections, and the
END block emits an invalid $(( -  + )) expression instead of exiting
non-zero when readelf fails or the symbol is missing (e.g. a stripped
binary).

>  initialize_system() { # Reset RV to initial-state
>  	echo > enabled_monitors
>  	for m in monitors/*; do

[Severity: Low]
Will failing tlob tests leave RV tracefs events enabled for subsequent
tests and after ftracetest finishes?

Twelve of the new tlob tests enable events under ../events/rv/ and write
to ../trace, then only clean them up at the bottom of the script.  Since
ftracetest runs tests under set -e (and uprobe_disable_live.tc can also
take exit_unresolved when /proc/timer_list is unreadable), any early exit
skips that cleanup, and initialize_system() does not disable
../events/rv/enable or clear ../trace.

[ ... ]

> diff --git a/tools/testing/selftests/verification/test.d/tlob/uprobe_bind=
.tc b/tools/testing/selftests/verification/test.d/tlob/uprobe_bind.tc
> new file mode 100644
> index 0000000000000..ab8698c1e4fe4
> --- /dev/null
> +++ b/tools/testing/selftests/verification/test.d/tlob/uprobe_bind.tc
> @@ -0,0 +1,46 @@
> +#!/bin/sh
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +# description: Test tlob monitor uprobe binding (named, listed, removabl=
e, duplicate name/range rejected, O_TRUNC clears)
> +# requires: tlob:monitor readelf:program
> +
> +# make sets this; installed kselftests fall back to the sibling director=
y.
> +: "${VERIFICATIONTEST_BINDIR:=3D"$FTRACETEST_ROOT/../verification"}"
> +
> +UPROBE_TARGET=3D"${VERIFICATIONTEST_BINDIR}/tlob_target"

[ ... ]

> +# Binding must appear in monitor file with canonical hex-offset format.
> +grep -qE "^p:busy_work ${UPROBE_TARGET}:0x[0-9a-f]+ 0x[0-9a-f]+ threshol=
d=3D[0-9]+$" "$TLOB_MONITOR"

[Severity: Medium]
Does this fallback path break uprobe_bind.tc when run as an installed
kselftest or directly via verificationtest-ktap?

verificationtest-ktap invokes ftracetest with --rv ../verification, so
FTRACETEST_ROOT is already the verification directory.  Appending
/../verification produces a non-canonical UPROBE_TARGET across all 13
uprobe_*.tc scripts, whereas tlob_add_uprobe() canonicalizes binpath via
d_path() before tlob_seq_show() prints it, causing the grep above to
fail.

Using $FTRACETEST_ROOT directly as the fallback and canonicalizing
UPROBE_TARGET (for example with readlink -f) avoids this mismatch.

[ ... ]

> +# Duplicate range must be rejected.
> +! echo "p:busy_work ${UPROBE_TARGET}:${busy_offset} ${stop_offset} thres=
hold=3D9999000" >> "$TLOB_MONITOR" 2>/dev/null || false
> +
> +# Duplicate name on a disjoint range must be rejected too.
> +! echo "p:busy_work ${UPROBE_TARGET}:$((stop_offset + 64)) $((stop_offse=
t + 128)) threshold=3D5000000" >> "$TLOB_MONITOR" 2>/dev/null || false

[Severity: Medium]
Do these two checks actually test duplicate-range rejection and
duplicate-name rejection on a disjoint range?

In tlob_add_uprobe(), duplicate names are rejected before range overlap
is checked, so reusing p:busy_work on the first check never exercises the
overlap check.

For the second check, tlob_target.c defines tlob_busy_work_done() and
__tlob_busy_wait() before tlob_busy_work(), so under default -O0 builds
stop_offset < busy_offset with a gap larger than 128 bytes; that puts
[stop_offset + 64, stop_offset + 128] inside [stop_offset, busy_offset]
instead of disjoint from it, masking any duplicate-name regression behind
range overlap.

For the same layout reason, the second case in uprobe_overlap_register.tc
($((busy_offset + 8)) ${busy_stop}) normalizes to a superset of
[busy_stop, busy_offset] rather than a nested range.  Using a distinct
symbol pair such as sleep_offset/sleep_stop avoids relying on compiler
layout.

[ ... ]

> diff --git a/tools/testing/selftests/verification/test.d/tlob/uprobe_disa=
ble_live.tc b/tools/testing/selftests/verification/test.d/tlob/uprobe_disab=
le_live.tc
> new file mode 100644
> index 0000000000000..78072c0bf60bb
> --- /dev/null
> +++ b/tools/testing/selftests/verification/test.d/tlob/uprobe_disable_liv=
e.tc

[ ... ]

> +"$UPROBE_TARGET" 0 sleep &
> +target_pid=3D$!
> +teardown() {
> +    kill "$target_pid" 2>/dev/null || true; wait "$target_pid" 2>/dev/nu=
ll || true
> +}
> +trap teardown EXIT
> +sleep 0.05
> +
> +# Disable with the window open: the armed hrtimer must be cancelled by t=
he
> +# disable path, or it fires on freed storage.  Check /proc/timer_list.
> +echo 0 > monitors/tlob/enable

[Severity: Medium]
Can this fixed 50 ms sleep allow the test to pass without ever opening a
live window?

If tlob_target takes longer than 50 ms to fork, exec, and hit
tlob_sleep_work() on a slow VM or debug kernel (or if the shell is
delayed past the 200 ms sleep window), monitors/tlob/enable is cleared
while no hrtimer is armed, so /proc/timer_list shows 0 timers and the
test silently passes without exercising live-window cancellation.

uprobe_unbind_live.tc has the same unsynchronized sleep 0.05 before
unbinding.  Polling ../trace for event_tlob start transitions (as
uprobe_task_exit.tc does) ensures a window is actually open first.

[ ... ]

> diff --git a/tools/testing/selftests/verification/test.d/tlob/uprobe_mult=
i.tc b/tools/testing/selftests/verification/test.d/tlob/uprobe_multi.tc
> new file mode 100644
> index 0000000000000..62ab788f5db54
> --- /dev/null
> +++ b/tools/testing/selftests/verification/test.d/tlob/uprobe_multi.tc

[ ... ]

> +# Wait up to 2 s for error_env_tlob from binding B.
> +found=3D0; i=3D0
> +while [ "$i" -lt 20 ]; do
> +	sleep 0.1
> +	grep -q "error_env_tlob" ../trace && { found=3D1; break; }
> +	i=3D$((i+1))
> +done

[ ... ]

> +grep "error_env_tlob" ../trace | head -n 1 | grep -q "clk_elapsed=3D"

[Severity: Medium]
Should these checks filter by PID to confirm that sleep_pid violated and
busy_pid did not?

Matching any error_env_tlob line lets the test silently pass even if
binding B's 10 us threshold erroneously applies to binding A and trips
busy_pid instead of sleep_pid.  Filtering for "error_env_tlob:
${sleep_pid}:" and asserting "error_env_tlob: ${busy_pid}:" is absent
verifies per-binding isolation.

[ ... ]

> diff --git a/tools/testing/selftests/verification/test.d/tlob/uprobe_pool=
_exhausted.tc b/tools/testing/selftests/verification/test.d/tlob/uprobe_poo=
l_exhausted.tc
> new file mode 100644
> index 0000000000000..6fc6aa6ea5e5f
> --- /dev/null
> +++ b/tools/testing/selftests/verification/test.d/tlob/uprobe_pool_exhaus=
ted.tc

[ ... ]

> +pids=3D
> +for i in $(seq 1 $POOL_SIZE); do
> +    "$UPROBE_TARGET" 5000 sleep 0 &
> +    pids=3D"$pids $!"
> +done

[ ... ]

> +# Wait until every slot is taken: each of the 64 tasks opened a window o=
nce.
> +n=3D0
> +i=3D0
> +while [ "$i" -lt 200 ]; do
> +    n=3D$(sed -n 's/.*event_tlob: \([0-9][0-9]*\): stopped x start -> ru=
nning.*/\1/p' ../trace | sort -u | wc -l)
> +    [ "$n" -ge "$POOL_SIZE" ] && break
> +    sleep 0.05
> +    i=3D$((i + 1))
> +done

[Severity: Medium]
Can the 5000 ms duration on the 64 pool-filling tasks expire before the
65th task is tested?

The polling loop allows up to 10+ seconds while spawning 64 processes
and repeatedly scanning ../trace, and only counts historical PIDs that
logged a start event rather than live slot holders.  If any early task
exits after 5 s, handle_sched_process_exit() frees its storage slot and
lets the 65th task be monitored, causing a spurious failure.

Passing duration 0 (capped at TLOB_MAX_DURATION_MS =3D 60000 ms, with
teardown() killing all PIDs on exit) avoids premature exit.

[ ... ]

> diff --git a/tools/testing/selftests/verification/test.d/tlob/uprobe_rest=
art.tc b/tools/testing/selftests/verification/test.d/tlob/uprobe_restart.tc
> new file mode 100644
> index 0000000000000..8635a6a847121
> --- /dev/null
> +++ b/tools/testing/selftests/verification/test.d/tlob/uprobe_restart.tc

[ ... ]

> +dump_tlob_diag() {
> +	TRACE=3D../trace
> +	echo "=3D=3D=3D=3D=3D tlob restart diagnostic (pid ${busy_pid}) =3D=3D=
=3D=3D=3D" >&2
> +	echo "--- error_env_tlob (violations) ---" >&2
> +	grep "error_env_tlob" "$TRACE" >&2 || true
> +	echo "--- event_tlob (state transitions for target pid) ---" >&2
> +	grep "event_tlob" "$TRACE" | grep ":${busy_pid}:" >&2 || true
> +	echo "--- last 50 trace lines (full context) ---" >&2
> +	tail -50 "$TRACE" >&2 || true
> +}

[Severity: Low]
Will grep ":${busy_pid}:" ever match any trace line on failure?

event_da_monitor_id() prints "event_tlob: <pid>: ..." with a space after
the first colon, so ":${busy_pid}:" matches nothing here or in the same
diagnostic filters in uprobe_restart_violation.tc,
uprobe_nested_start.tc, and uprobe_pool_exhausted.tc.

In addition, uprobe_restart_violation.tc never enables
../events/rv/event_tlob/enable so its event_tlob diagnostic is always
empty, and uprobe_nested_start.tc runs starts=3D$(grep -c ...) without
"|| true", which aborts under set -e on zero matches before its
diagnostic message can print.

[ ... ]

> +"$UPROBE_TARGET" 900 &
> +busy_pid=3D$!
> +teardown() {
> +	kill "$busy_pid" 2>/dev/null || true; wait "$busy_pid" 2>/dev/null || t=
rue
> +}
> +trap teardown EXIT
> +sleep 0.05
> +
> +echo 1 > ../events/rv/event_tlob/enable
> +echo 1 > ../events/rv/error_env_tlob/enable
> +echo 1 > ../tracing_on
> +echo 1 > monitors/tlob/enable
> +echo > ../trace
> +
> +# 300ms budget covers one ~200ms window.  A restart that failed to re-an=
chor
> +# the budget clock would trip on the second window; with a correct resta=
rt,
> +# no window exceeds it.
> +echo "p:busy_work ${UPROBE_TARGET}:${busy_offset} ${stop_offset} thresho=
ld=3D300000000" >> "$TLOB_MONITOR"
> +
> +wait "$busy_pid" || true
> +
> +if grep -q "error_env_tlob" ../trace; then
> +	dump_tlob_diag
> +	false
> +fi

[Severity: Medium]
Can uprobe_restart.tc pass vacuously without ever exercising the restart
path?

tlob_target is started for 900 ms before the monitor is enabled and the
uprobe is registered, and the script only checks that error_env_tlob is
absent without verifying that event_tlob recorded at least two start
transitions for busy_pid.  If setup and uprobe registration consume most
of the 900 ms on a slow or debug host, zero or one window runs while
bound and the test silently passes.

Registering the uprobe before starting tlob_target (as
uprobe_restart_violation.tc does) and asserting multiple start
transitions for busy_pid closes this gap.

[ ... ]

> diff --git a/tools/testing/selftests/verification/test.d/tlob/uprobe_seq_=
budget.tc b/tools/testing/selftests/verification/test.d/tlob/uprobe_seq_bud=
get.tc
> new file mode 100644
> index 0000000000000..b0526c0194de6
> --- /dev/null
> +++ b/tools/testing/selftests/verification/test.d/tlob/uprobe_seq_budget.=
tc

[ ... ]

> +errors=3D$(grep -c "error_env_tlob: ${tpid}:" ../trace || true)
> +if [ "$errors" -ne 2 ]; then
> +    echo "ERROR: expected 2 overruns (one per sleep window), got $errors=
" >&2
> +    grep "error_env_tlob" ../trace >&2 || true
> +    false
> +fi

[Severity: Low]
Can requiring an exact count of 2 cause uprobe_seq_budget.tc to flake
when the hrtimer callback races with a scheduler or stop event?

In include/rv/ha_monitor.h and include/rv/da_monitor.h, there is no
mutual exclusion between the hardirq timer callback and concurrent
da_event() constraint checks prior to da_monitor_reset():

CPU0                              CPU1
__ha_monitor_timer_callback()
  da_monitor_handling_event()
                                  __da_handle_event_common()
                                    da_event()
                                      ha_monitor_handle_constraint()
  ha_trace_error_env()                ha_trace_error_env()  <-- 2nd event
  da_monitor_reset()                da_monitor_reset()

When both paths emit error_env_tlob for the same sleep window, errors
exceeds 2 and the test fails.  uprobe_restart_violation.tc avoids this by
checking for at least one violation per overrunning window.

[ ... ]

> diff --git a/tools/testing/selftests/verification/tlob_target.c b/tools/t=
esting/selftests/verification/tlob_target.c
> new file mode 100644
> index 0000000000000..e3d018b5f21df
> --- /dev/null
> +++ b/tools/testing/selftests/verification/tlob_target.c

[ ... ]

> +#ifndef noinline
> +#define noinline __attribute__((noinline))
> +#endif

[Severity: Medium]
Can GCC -O2 interprocedural optimizations bypass the uprobe symbols in
tlob_target.c despite __attribute__((noinline))?

When built with USERCFLAGS=3D-O2, GCC -fipa-icf can fold the identical
tlob_busy_work_done(), tlob_sleep_work_done(), and tlob_nested_done()
functions into one symbol, redirecting calls past the stop uprobes.
Likewise, because main() always passes constant 200 to tlob_busy_work()
and tlob_sleep_work(), -fipa-cp/-fipa-sra can redirect main() to cloned
symbols while sym_offset() resolves the uncloned names.

Using __attribute__((noipa)) or compiling tlob_target with -O0 prevents
these bypasses.

[ ... ]

> +/* Busy-wait for at least duration_ms ms. */
> +static inline void __tlob_busy_wait(unsigned long duration_ms)
> +{
> +	struct timespec start, now;
> +	unsigned long elapsed;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	do {
> +		clock_gettime(CLOCK_MONOTONIC, &now);
> +		elapsed =3D (unsigned long)(now.tv_sec - start.tv_sec)
> +			  * 1000000000UL
> +			+ (unsigned long)(now.tv_nsec - start.tv_nsec);
> +	} while (elapsed < duration_ms * 1000000UL);
> +}

[Severity: Low]
Can elapsed and duration_ms * 1000000UL overflow on 32-bit architectures?

On 32-bit targets, unsigned long wraps every ~4.295 seconds, so a stalled
task can wrap back into the first 200 ms and spin for an extra window,
and any duration_ms >=3D 4295 overflows the loop bound.  Using uint64_t
with ULL constants (or the existing timespec_add_ms() and
timespec_before() helpers) avoids the truncation.

[ ... ]

> +noinline void tlob_nested_start(void)
> +{
> +	if (tlob_nested_depth++ < 1)
> +		tlob_nested_start();
> +}

[Severity: Medium]
Will compiler optimization eliminate the recursive call in
tlob_nested_start() and break uprobe_nested_start.tc?

__attribute__((noinline)) does not disable tail-recursion elimination, so
under -O2 both GCC and Clang turn this self tail-call into a loop or
straight-line update.  The uprobe at tlob_nested_start then fires only
once instead of twice, causing uprobe_nested_start.tc to fail.

Adding asm volatile("" ::: "memory") after the recursive call (or
building tlob_target at -O0) preserves the second entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D14
