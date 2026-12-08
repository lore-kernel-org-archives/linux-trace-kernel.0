Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696053;
	b=qb7FGfeoMlaNVlOzi9EEQFfjsFJ/oXDfJNp1/C6yQprwT6ozBOQx4xwoYlz8YhefZzff
	 EXgKPXxQpgwv6qWCkyPw6dh3vWSul+o0VMOW2H8KTJYmsd9rbzsoD8vhUQcvT49LAWpGL
	 tgIiN1fX7uBUUUQQIbRSwT5PRwX27c4rVzYM3MOiD03Z6EjEG77ViDwNsygUjVVCxEmp1
	 FblP6E0UiCiqPv61hhlWadaHz5v+F+nL3yXC/+AoKCEIbFLC183St0qxmRVG1jPR56imx
	 AyTG60Sr2HtxU1L/6s+CoiUfGrg2bHzD13/F4oni2YZBX7e3z7IsxR9am+IDlYHptHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CeijxVruBxv6D8R9X/D4cFfWbkr9761XZ/ph6TmuAwA=;
	b=suYF8+S/creO6Qp5skwSvGBJUGGwJY0RtnrKTYgaIQOsBvPMeXCHiSZ5BeGMgviSn/M6
	 0+tKuzFaITdRcS6syvVA0RSkgNbUg9AnvlQ3K2vbUY2I0SYkzbvA++nv3aq1KbkcKsQiz
	 1i9P1bGnfBL+88q5Cihz581ix5JW5P/RTT6X+O24ab4ZzEdeYh7tvIkvEK7Flkj8vw+AX
	 J/FJ1RxOHRrB28X1D8Lsl2t6NZrqvyqFyFguRecq16Dc7naS0oHRm21abg+4Fi+A5VNtu
	 49gQyBvwK0Yd4UgtI+OMUsthP/+M63+EB1yMjOUnKTsJp01eLFZ8//LLAtaChHvo4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4JocKTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48B5606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4JocKTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA081F00936;
	Tue,  8 Dec 2026 02:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696053;
	bh=CeijxVruBxv6D8R9X/D4cFfWbkr9761XZ/ph6TmuAwA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4JocKTPguUqbkjHmMMxZ67TsyN7eibeyFcq7gHGew++rOnyYfJv/ri2gBdUTZwv1
	 47xsp4E/s5/zHVgd2TDuxZ4lPoTxfoEqaXdi/j0LDqkFg7n0pyjwQXUHtRtGcv91aq
	 tHHO7wy4Nm1eFKDO6Lg2lXf/v51DIV3fknSYPOZP5OY9aHOPxh6hT0VvoJN7npDoSv
	 evHim1p8BFFKJW5MkQbJiipgPRbPqk9a3zmb/yyQCfRnPghCJxsxJA3Gn/NNaDhbsp
	 OUB2Moc6MggjE9nQTGXo7SGH/hpq2gbNiMy5Bj9Xihtvlh9Uw4XE5rdnmBj2+grrxf
	 7s1n0FOzv/z9A==
Message-ID: <sashiko-outbox-255598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 39/40] selftests: timers: Add selftests for auxiliary
 clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-39-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-39-0cd360894879@linutronix.de>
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
Date: Tue, 08 Dec 2026 02:14:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] hrtimer: clock_was_set() skips disabled_bases update in
  periodic low-res mode
- [Medium] selftests/timers: waitpid() before clock_gettime() skews
  auxclock check
- [Low] selftests/timers: auxclock fails instead of skipping on EPERM or
  EROFS
- [Low] selftests/timers: leaked child on error return in auxclock.c
- [Low] selftests/timers: missing elapsed-time check in
  test_nanosleep_far_past()
- [Low] selftests/timers: auxclock uses ksft_test_result_fail() for
  setup errors
- [Low] selftests/timers: auxclock leaves CLOCK_AUX+0 enabled after exit
--

commit de93f06af2870ee3b9686b25542bb835fe758dc0
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

selftests: timers: Add selftests for auxiliary clocks

This commit adds a new destructive timer selftest, auxclock, covering
auxiliary clock clock_nanosleep() behavior when disabled, disabled
mid-sleep, or given a far-past absolute timestamp.

> diff --git a/tools/testing/selftests/timers/auxclock.c b/tools/testing/se=
lftests/timers/auxclock.c
> new file mode 100644
> index 0000000000000..24d421e9f8095
> --- /dev/null
> +++ b/tools/testing/selftests/timers/auxclock.c

[ ... ]

> +	if (ret =3D=3D ENOENT || ret =3D=3D EACCES) {				\
> +		ksft_test_result_skip("%s: configure_clock(): %s\n",	\
> +				      __func__, strerror(ret));		\
> +		return;							\
> +	} else if (ret) {						\
> +		ksft_test_result_fail("%s: configure_clock(): %s\n",	\
> +				      __func__, strerror(ret));		\
> +		return;							\
> +	}								\

[Severity: Low]
Should this skip condition also handle EPERM and EROFS?

aux_clock_enable_store() returns -EPERM when the caller passes DAC checks
as UID 0 but lacks CAP_SYS_TIME, and open() returns EROFS on a read-only
/sys mount.  Right now both fall into the else branch and report failures
instead of skips, unlike timerfd-tai.c which skips on EPERM.

> +} while (0)
> +
> +#define CLOCK_GETTIME_OR_RETURN(_clock, _ts) do {			\
> +	int ret =3D clock_gettime(_clock, _ts);				\
> +	if (ret) {							\
> +		ksft_test_result_fail("%s: clock_gettime(): %s\n",	\
> +				      __func__, strerror(errno));	\
> +		return;							\
> +	}								\
> +} while(0)

[Severity: Low]
Should setup and scaffolding errors here report ksft_test_result_error()
instead of ksft_test_result_fail()?

The same applies to unexpected sysfs setup errors in
CONFIGURE_AUXCLOCK_OR_RETURN() and to the fork() and waitpid() checks in
test_nanosleep_disabled_clock_while_sleeping().  Using
ksft_test_result_error() keeps environment failures distinct from failures
of the behavior under test.

[ ... ]

> +	/* Long timeout to catch cases where the abortion does not work */
> +	aux_sleep.tv_sec =3D 100000;
> +	aux_sleep.tv_nsec =3D 0;
> +	ret =3D clock_nanosleep(clock, 0, &aux_sleep, NULL);
> +	if (ret !=3D ENODEV) {
> +		ksft_test_result_fail("%s: clock_nanosleep() unexpected return value: =
%d/%s\n",
> +				      __func__, ret, strerror(ret));
> +		return;
> +	}

[Severity: Low]
Does returning here leak the forked child process?

If clock_nanosleep() returns anything other than ENODEV, the child is left
running and will disable CLOCK_AUX + 0 via sysfs up to two seconds later
while test_nanosleep_far_past() is running, causing spurious ENODEV
failures.  Overwriting pid with the return value of waitpid() below has a
similar issue if waitpid() returns -1 on EINTR, losing the child PID
without killing or reaping it.

> +	pid =3D waitpid(pid, &wait_status, 0);
> +	if (pid =3D=3D -1 || !WIFEXITED(wait_status) || WEXITSTATUS(wait_status=
)) {
> +		ksft_test_result_fail("%s: waitpid()\n", __func__);
> +		return;
> +	}
> +
> +	CLOCK_GETTIME_OR_RETURN(CLOCK_MONOTONIC, &mono_now);
> +	VALIDATE_TIMESPEC_DIFFERENCE_NS(20 * NSEC_PER_MSEC, &mono_expiration, &=
mono_now);

[Severity: Medium]
Does calling waitpid() before sampling mono_now defeat the premature-wakeup
check and skew the 20 ms latency bound?

If clock_nanosleep() erroneously returns ENODEV before mono_expiration,
waitpid() blocks until the child wakes and exits, so mono_now is always
after mono_expiration and the diff_ns < 0 check in
VALIDATE_TIMESPEC_DIFFERENCE_NS() cannot catch it.  In the normal path,
waiting for the child first also charges child teardown overhead against
the 20 ms budget, which is already tight on non-highres periodic-tick
kernels where clock_was_set() defers timer abort to the next tick (for
comparison, nsleep-lat.c allows 40 ms for a single wakeup).

Sampling mono_now right after clock_nanosleep() returns and before
waitpid() avoids both issues.

[ ... ]

> +static void test_nanosleep_far_past(clockid_t clock)
> +{
> +	struct timespec ts;
> +	int ret;
> +
> +	CONFIGURE_AUXCLOCK_OR_RETURN(clock, true);
> +
> +	ts.tv_sec =3D 86400;
> +	ts.tv_nsec =3D 0;
> +	ret =3D clock_settime(clock, &ts);
> +	if (ret) {
> +		ksft_test_result_fail("%s: clock_settime(): %s\n",
> +				      __func__, strerror(errno));
> +		return;
> +	}
> +
> +	ts.tv_sec =3D 0;
> +	ret =3D clock_nanosleep(clock, TIMER_ABSTIME, &ts, NULL);

[Severity: Medium]
Can this clock_nanosleep() fail with a spurious -ENODEV on periodic
low-resolution kernels?

When CONFIG_HIGH_RES_TIMERS=3Dn and CONFIG_NO_HZ_COMMON=3Dn (or with
highres=3Doff nohz=3Doff), clock_was_set() skips the per-CPU loop that calls
hrtimer_update_base() -> hrtimer_update_disabled_bases():

kernel/time/hrtimer.c:clock_was_set() {
    ...
	if (!hrtimer_highres_enabled() && !tick_nohz_is_active())
		goto out_timerfd;
    ...
}

Because neither hrtimer_start_range_ns_user() nor
hrtimer_check_user_timer() calls hrtimer_update_base(),
cpu_base->disabled_bases stays stale after aux_clock_enable() until the
next periodic tick.  Calling clock_nanosleep() immediately after enabling
CLOCK_AUX + 0 then sees a stale disabled bit in hrtimer_check_user_timer()
and returns -ENODEV on an enabled clock.  The reverse happens right after
aux_clock_disable(), where clock_nanosleep() fails to abort immediately
with -ENODEV.

> +	if (ret !=3D 0) {
> +		ksft_test_result_fail("%s: clock_nanosleep() unexpected return value: =
%d/%s\n",
> +				      __func__, ret, strerror(ret));
> +		return;
> +	}
> +
> +	ksft_test_result_pass("%s\n", __func__);
> +}

[Severity: Low]
Should test_nanosleep_far_past() also check elapsed CLOCK_MONOTONIC time
around clock_nanosleep()?

Unlike test_nanosleep_disabled_clock(), this test only checks ret !=3D 0,
and tools/testing/selftests/timers/settings sets timeout=3D0, so an
unintended finite sleep before returning 0 would pass silently.

> +int main(int argc, char **argv)
> +{
> +	clockid_t clock =3D CLOCK_AUX + 0;
> +
> +	ksft_print_header();
> +	ksft_set_plan(3);
> +
> +	test_nanosleep_disabled_clock(clock);
> +	test_nanosleep_disabled_clock_while_sleeping(clock);
> +	test_nanosleep_far_past(clock);
> +	ksft_finished();
> +}

[Severity: Low]
Does auxclock leave CLOCK_AUX + 0 enabled at 86400s after exiting?

test_nanosleep_far_past() enables CLOCK_AUX + 0 via sysfs without
disabling it or restoring its prior state before main() exits.  Because
aux_clock_enable is persistent across process exit, bit 0 stays set in
aux_timekeepers, keeping tk_aux_advance() running on every tick and
causing subsequent runs of nanosleep and nsleep-lat to observe an active
auxiliary clock instead of ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D39
