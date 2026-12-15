Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360821;
	b=eq9oNlFwHAbtp7HS90Xl6WrHWihvTc5118BFodqFeehJKL/wXKfj6h0RgNHRYvCC1N3L
	 SxJnoVjT4ip3cTyys6UTIzst65mc/n6JFIjpYxMqPRNoywD9ZFUqlZZ3CbvTjJpixsBzn
	 GFJtmRM/g2fseUjoS6Y1+ohK6oCG46DEArFXUeYipmnVTvNGNUhINBC4LYCdAS/693iKI
	 i+BO7f0OckJSNAKg1rBVhgCNjIiD131tdhTlMwOsXzQ+mv9eFaTRIw/cNUKcluDBXCX8Y
	 L3T1yhpPlwhrb6M0hz7Cr2If2Zu3EvLfsWsm+m5XoMXlcYKEDYVjaH8YuJZU+N2dUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CsMt8ZszS31k4Y+xm/wCcZp6rYjBrM4jlvMEzf7Mvtc=;
	b=0h+9/Zz9nqUyub5CHeUZ5d44pgfJsEAOetmwOr/XzctHUOir5usfr8X10fGia3MMvsS/
	 YYSpAaCQSi8mtwZusasMsev+9mqdc6cfueSKCd3BbGwgOBohTCYFzpfWC9Z/WZnnmxbD3
	 tfNYGo2sQ/IVW9mIEnBPmjxF+BjQf0FDQ4076Z9upJD65iRRrBNwXw4atGUSVc/R95JcT
	 5/M4SgI/yjLKYBbhlBHhCcKgg4XeDrODAdV7sH8TNsWt+1QyA4rGmgExGmSV5TBhndl/a
	 2UKyGfwE/+yzLYwcW7MBBuoxJM2oocMJMs4hMXskwRV9rIpWdVsOxbblgHXvIHiHJyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDaXhIYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ED9606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDaXhIYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC041F00936;
	Tue, 15 Dec 2026 18:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360821;
	bh=CsMt8ZszS31k4Y+xm/wCcZp6rYjBrM4jlvMEzf7Mvtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDaXhIYLo/VTWYKqFvnYTdSz13/V5dYj8OVkbXRxWyQdJes6iB+CdlthetB34wbdN
	 m11XOVpEshiBA6iz0QW39E/BRi3v9dtWuWJT1FXx4ITfneFyFZ1vRHOyjxLj29L8b/
	 LtlcTIbSg9PHWU9F7sFmfDlaRZO2go57ZORUla0yzoiz2dW6Yf+UYBsmkMWkbG8+Ao
	 q0SwdH9n51w/3dkhbIDMKpvG5kL54DtAxRMpMe4G5Y014sD6Ea0RbF71a7d2mlmGKT
	 Q+0VLAdEItLQI3SxQukwoA6qX0m7oA5pPT/GbIctxoFzEgrtP7wzUjV025Bit+Tyun
	 GC6y++gr0Eedg==
Message-ID: <sashiko-outbox-271279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 6/6] selftests/ftrace: Add concurrent static_call
 and jump_label batch test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v2-6-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-6-16398b5669ca@gmail.com>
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
Date: Tue, 15 Dec 2026 18:53:40 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/ftrace: hardcoded acpi dynamic_debug query no-ops
  and clobbers state
- [Low] selftests/ftrace: event-batch-race.tc clobbers drivers/acpi/*
  dyndbg flags
- [Low] selftests/ftrace: config fragment omits CONFIG_DYNAMIC_DEBUG=3Dy
  for new test
- [Low] selftests/ftrace: event-batch-race.tc reimplements ftracetest
  shared helpers
- [Low] selftests/ftrace: EXIT-only trap skips cleanup() on INT/TERM/HUP
  signals
- [Low] selftests/ftrace: unguarded do_reset() under set -e aborts
  cleanup()
- [Low] selftests/ftrace: failed wait leaves stale PIDs killed by
  cleanup()
--

commit 64eeb87da463bf6bbe62d682054692d49572a3d4
Author: Jim Cromie <jim.cromie@gmail.com>

selftests/ftrace: Add concurrent static_call and jump_label batch test

This commit adds an ftrace selftest that concurrently toggles function_graph
tracing and dynamic_debug pr_debug sites, then enables and clears all trace
events to stress text patching batching.

> diff --git a/tools/testing/selftests/ftrace/test.d/event/event-batch-race=
.tc b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
> new file mode 100644
> index 0000000000000..ed9f4e2b6ce84
> --- /dev/null
> +++ b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
> @@ -0,0 +1,78 @@
> +#!/bin/sh
> +# SPDX-License-Identifier: GPL-2.0
> +# description: event tracing - concurrent static_call and jump_label bat=
ching
> +# requires: set_event current_tracer available_tracers
> +
> +do_reset() {
> +	echo nop > current_tracer
> +	echo > set_event
> +	clear_trace
> +}

[ ... ]

> +if ! grep -qw function_graph available_tracers; then
> +	echo "function_graph tracer not available"
> +	exit_unsupported
> +fi

[Severity: Low]
Could this declare function_graph:tracer in "# requires:" and call
reset_tracer from test.d/functions instead of open-coding both?

ftracetest runs checkreq before initialize_system, so grepping
available_tracers in the test body runs initialize_system unnecessarily bef=
ore
skipping with exit_unsupported.  do_reset() also duplicates reset_tracer().

> +DD_CTL=3D"/proc/dynamic_debug/control"
> +if [ ! -w "$DD_CTL" ]; then
> +	echo "$DD_CTL not writable"
> +	exit_unsupported
> +fi

[Severity: Low]
Should tools/testing/selftests/ftrace/config also enable
CONFIG_DYNAMIC_DEBUG=3Dy?

CONFIG_DYNAMIC_DEBUG defaults to n, so kernels built with make kselftest-me=
rge
will lack /proc/dynamic_debug/control and always skip this test as
unsupported.

[ ... ]

> +	echo 'file drivers/acpi/* -p' > "$DD_CTL" 2>/dev/null || :

[Severity: Low]
Does this clobber pre-existing +p dynamic_debug flags on drivers/acpi/*?

/proc/dynamic_debug/control is global state that ftracetest does not save or
restore, so unconditionally writing -p here and in the worker clears flags
enabled before the test.  Saving and restoring matching entries (as
livepatch/functions.sh does) avoids altering host debugging state.

> +	do_reset
> +}

[Severity: Low]
Can a failed current_tracer reset inside do_reset() abort cleanup() before
set_event and the trace buffer are cleared?

ftracetest runs test cases under set -e, and writing nop to current_tracer =
can
fail with -EBUSY in tracing_set_tracer() when tr->trace_ref is non-zero.
Unlike the lines above it, do_reset() has no "|| :" guards, so under
ftracetest -s (which skips finish_system()) all trace events remain enabled.

> +trap cleanup EXIT

[Severity: Low]
Is cleanup() skipped if the test receives SIGINT, SIGTERM, or SIGHUP?

ftracetest runs tests under /bin/sh (targeting dash and busybox sh), where =
an
EXIT trap does not execute on uncaught signals.  On a timeout or interrupt,
pid_fg and pid_dd can be left orphaned and continue mutating current_tracer
and /proc/dynamic_debug/control; trapping INT, TERM, and HUP avoids this.

[ ... ]

> +(
> +	i=3D0
> +	while [ "$i" -lt 6 ]; do
> +		echo 'file drivers/acpi/* +p' > "$DD_CTL"
> +		echo 'file drivers/acpi/* -p' > "$DD_CTL"
> +		i=3D$((i + 1))
> +	done
> +) &
> +pid_dd=3D$!

[Severity: Medium]
Does the pid_dd loop silently become a no-op and report a false pass when no
drivers/acpi/* callsites exist?

On non-ACPI kernels (such as CONFIG_ACPI=3Dn), ddebug_exec_queries() matches
zero callsites while ddebug_proc_write() still returns success.
__jump_label_finish() then skips arch_jump_label_transform_apply(), so the
test passes without exercising concurrent static_call and jump_label patchi=
ng.

Discovering available callsites from /proc/dynamic_debug/control (or skippi=
ng
via exit_unsupported with a reason when none match) would prevent silent fa=
lse
passes.

> +wait "$pid_fg"
> +pid_fg=3D
> +wait "$pid_dd"
> +pid_dd=3D

[Severity: Low]
If pid_fg or pid_dd exits non-zero, can cleanup() send SIGTERM to an
already-reaped PID?

Under set -e, a failing wait reaps the child and aborts before the PID
variable is cleared, leaving cleanup() to run kill as root on a PID that may
already be reused.  Capturing each wait status before clearing the variable
(wait "$pid_fg" || rc=3D$?; pid_fg=3D) avoids signaling reaped PIDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v2-0-16398b5669ca@gmail.com?part=3D6
