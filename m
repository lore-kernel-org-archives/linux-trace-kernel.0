Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456906;
	b=W5mkWWdvCU00DcE4CQA9VvXGoyO10GAbq8DsVMaSZSJ+jQSEqX2b5LmXcA1auNEOD0rk
	 5mQ1MI3NEthFjfwiVOSBD9YGWSPh6hwG4qi5fqcunEEpuV3xNZiBEqqY3eCGKfdzsmEXN
	 InvmjHEyDu2iRahcvcubeiO6qdo3n1K9wEeJVNnXoOULfD4e8u/uk0H/xEtAQVnJcFg4C
	 XODwnb51BA0Z7oUcbibQD5c3mKThhPoe3Yx9JCtPQGBEFEdjNqwctBiREZVGT1bD3LyMX
	 9X6Qa6xOYU8SwdVbcKIjErZLyjdd0WK7VMgceW7ZFBB2Fz/W4FASBB9Cma9uMlthFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hrBxJVzpVRM8PHz8yGGVurabclaR6Bw5IYN7aRdMPqk=;
	b=jYk8ezVGdNLNKwVgvjB6HUGKofOtjjCE+PLFiBkQqKxh0HrI+9VZjMU+OGHnaIzrK1yR
	 96Thh3/O4/PDHPhwtU8VDdSiaOkCzof3NJCVxe6jgyVDWANacVIed3eWDugIfRLCRmBNt
	 IdwN8BXodZaf8qDy53R2vN5MjEyvfj8RBwsEEXtNCM8GUaZZD30pVVZYwzseyOJBhvvZB
	 YDPFdP99v663zLGtituFh8PMa596z1HWB1R2syXcetG3GWK6739f/5ENYFfPoTZZR6FrB
	 fvl1FBYgMalWrVyTynZT+iw7F91JFOQ9wNcUcWy8anvOZpM4owtsy1P3W4+zwbU6l9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfYHmddR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E00C606A32E
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfYHmddR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D471F01562;
	Wed, 16 Dec 2026 21:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456905;
	bh=hrBxJVzpVRM8PHz8yGGVurabclaR6Bw5IYN7aRdMPqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CfYHmddREho7vi1iXOhrwEIMBFBq97aiQP25mtFQMGFqX7xwez+Bgh92K6oZLNWOt
	 cgVGoHz5Z1ZFZMabzOB7WKXp1b1/ruF86W0Oe7m1IT633dBE1W2ZvvjSfNhH32uQaB
	 Ppz1oBKvz185LxGM3TQY1EaHi9DcKZ/5gD0CBCQ5ak1yzEs7OZfRTsAcgDKU7EwH8X
	 c6goaHlPML6oafmb/xkqk5CnHKcH8oTc3tCBkfAFSQjnYgXryjMrJa27tE9xavBdkm
	 kzvr7OpOK+IrTWZ/n3HzUB6zsaczwoYGrWxJwQ4CQn/XVk+LijcP0g9eMvNMURw4sG
	 FzHYL8fVlF1uQ==
Message-ID: <sashiko-outbox-273957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 6/6] selftests/ftrace: Add concurrent static_call
 and jump_label batch test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tracepoint-batch-v3-6-ec68132b0a41@gmail.com>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
 <20261216-tracepoint-batch-v3-6-ec68132b0a41@gmail.com>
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
Date: Wed, 16 Dec 2026 21:35:05 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/ftrace: INT/TERM/HUP trap in cleanup() returns
  without exiting
- [Low] selftests/ftrace: config omits CONFIG_DYNAMIC_DEBUG=3Dy for new
  test
- [Low] selftests/ftrace: event-batch-race.tc hardcodes drivers/acpi/*
  target
- [Low] selftests/ftrace: event-batch-race.tc misses concurrent
  static_call_batch
- [Low] selftests/ftrace: event-batch-race.tc omits post-enable
  set_event check
- [Low] selftests/ftrace: saved_dd restores dynamic_debug +p at file
  granularity
--

commit a95bd1a44b7bdc8752abecf2ea2639379f97843f
Author: Jim Cromie <jim.cromie@gmail.com>

selftests/ftrace: Add concurrent static_call and jump_label batch test

This commit adds an ftrace selftest that toggles function_graph tracing
concurrently with dynamic_debug pr_debug callsites, followed by a mass
set_event enable and clear.

> diff --git a/tools/testing/selftests/ftrace/test.d/event/event-batch-race=
.tc b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
> new file mode 100644
> index 0000000000000..8abe75234e620
> --- /dev/null
> +++ b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
> @@ -0,0 +1,91 @@

[ ... ]

> +DD_CTL=3D"/proc/dynamic_debug/control"
> +if [ ! -w "$DD_CTL" ]; then
> +	echo "$DD_CTL not writable"
> +	exit_unsupported
> +fi

[Severity: Low]
Should tools/testing/selftests/ftrace/config also enable
CONFIG_DYNAMIC_DEBUG=3Dy?  CONFIG_DYNAMIC_DEBUG defaults to n, so kernels
built with make kselftest-merge lack /proc/dynamic_debug/control and will
always skip this test as unsupported.

> +
> +if ! grep -q '^drivers/acpi/' "$DD_CTL"; then
> +	echo "no drivers/acpi/* dynamic_debug callsites"
> +	exit_unsupported
> +fi

[Severity: Low]
Does hardcoding drivers/acpi/* as the only dynamic_debug target cause
unnecessary skips on non-ACPI kernels?  Even with CONFIG_DYNAMIC_DEBUG
enabled, non-ACPI builds skip the test, and enabling +p across all of
drivers/acpi/* can flood kernel logs on live ACPI systems.

Selecting an available prefix dynamically from $DD_CTL, or falling back
across a table of quiet subsystems, would avoid both.

> +
> +saved_dd=3D$(awk '$1 ~ /^drivers\/acpi\// && $3 ~ /p/ {
> +	sub(/:.*/, "", $1); print "file " $1 " +p"
> +}' "$DD_CTL" | sort -u)

[Severity: Low]
Will stripping :lineno here leave extra dynamic_debug callsites enabled
after cleanup()?  Without a line number, ddebug_change() matches the whole
file, so replaying "file <path> +p" permanently enables +p on every
default-class callsite in any file that previously had one enabled line.

The awk filter also matches classed callsites (class:<name>), causing
cleanup() to enable unrelated default-class callsites in the same file.
Preserving :lineno (which ddebug_parse_query() accepts) and excluding
classed entries would restore the exact prior state.

> +
> +# Stress concurrent static_call_update() (via function_graph) against
> +# jump_label static_key_batch() (via dynamic_debug) on text_poke_array.
> +cleanup() {
> +	if [ -n "${pid_fg:-}" ]; then
> +		kill "$pid_fg" 2>/dev/null || :
> +		wait "$pid_fg" 2>/dev/null || :
> +	fi
> +	if [ -n "${pid_dd:-}" ]; then
> +		kill "$pid_dd" 2>/dev/null || :
> +		wait "$pid_dd" 2>/dev/null || :
> +	fi
> +	echo 'file drivers/acpi/* -p' > "$DD_CTL" 2>/dev/null || :
> +	if [ -n "$saved_dd" ]; then
> +		printf '%s\n' "$saved_dd" | while IFS=3D read -r q; do
> +			echo "$q" > "$DD_CTL" 2>/dev/null || :
> +		done
> +	fi
> +	do_reset
> +}
> +trap cleanup EXIT INT TERM HUP

[Severity: Medium]
Can trapping INT, TERM, and HUP directly to cleanup() swallow termination
signals and let the script keep running?  In POSIX sh, returning from a
signal trap does not exit the shell, and cleanup() neither exits nor clears
pid_fg and pid_dd.

If a signal arrives during the set_event phase (such as a harness timeout),
cleanup() runs and returns 0, execution resumes through exit 0, and
ftracetest reports a pass for a killed test while running cleanup() a
second time on EXIT.

If a signal arrives during wait "$pid_fg" instead, cleanup() reaps both
workers and execution resumes into wait "$pid_dd" (failing with 127) before
running cleanup() again on already-reaped PIDs.

Trapping cleanup only on EXIT, exiting non-zero from dedicated signal traps
(or re-raising the signal), and clearing pid_fg and pid_dd in cleanup()
would ensure immediate termination and single cleanup execution.

[ ... ]

> +# Also exercise sparse event enable/disable and clear_events batching.
> +echo '*:*' > set_event
> +echo > set_event

[Severity: Low]
Does this test actually race multi-key static_call_batch against jump_label
batching as the description states?  During the concurrent phase, pid_fg
only toggles function_graph, which calls single-key static_call_update() in
ftrace_graph_enable_direct() without staging a multi-key batch.

The only path exercising scoped_guard(static_call_batch) (via
tracepoint_batch_flush()) is this set_event block, which runs after both
workers have exited.  The comment also claims sparse event enable/disable,
whereas '*:*' and truncate only perform a full enable and clear.

> +
> +count=3D$(cat set_event | wc -l)
> +if [ "$count" -ne 0 ]; then
> +	fail "set_event not empty after clear"
> +fi

[Severity: Low]
Should the test verify that set_event became non-empty before clearing it?
If mass event enable batching returns 0 without arming any events,
echo > set_event clears zero events without exercising batched disabling
and this final empty check passes silently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tracepoint=
-batch-v3-0-ec68132b0a41@gmail.com?part=3D6
