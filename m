Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694147;
	b=SEZ19KqUqPSDdX/q/faSZBG6UYMh5ghKdmSGE4iFRafqTI5YgymlSdi9y5DUFuedR5SX
	 dmk0mMfAbLtAC7eso86wHjLOU3gOQfsBgS3XzdLN4v3DdEogpxotM6eEV1ua8bOgSuCan
	 2fXnJ+2AaZmfViLSxY0ZJHxXPOVMF+jW6UsgS0UI+nWnxIhKLEMAw3GDefY7cc+Jgxm/P
	 xy5p4hDJ++dNg2fu8b7cpq4exLiTsc5x4ZM0c+Sp6AK5Roa/RK0sPxYEsJ/SGCKQEXJhJ
	 u8zU4vLzvnrlHixvKDZaiqu+Wge7NaOfMTXpo0ozh7R9gTwZ1VuOWb5lWiI8oqyVAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ipQ+85j/lcSXteXgRZBGSFlLSMs9cqG+Kn1tx5Ycd7g=;
	b=5RhwxBO6ovsI8PNpo4fK2e9P3pLo3liDOsM3Ai7kI0Sy7yi4lbvRRE+RDX/UtkYqYuKL
	 2jyOSz+T0flJcJfWV1RgT0Sv+Ep11eBKkF0Uwo4E4fjpNipiSMAogr18I9uWj8XbaQXo7
	 YHpRHMpTRL8J9fETWdyUiQFKdD17IA66JLfZOIM12gR1V2RIZUwiY7GGiBesymAPGyTn8
	 UcW8IPPtwWK55qoLmUwWIN0ipvEKHr9e9P+6JGMs0ochfC8Sh+htmrfDHV/LxRKyow6tC
	 JKvcEfxSNaWph6SdHHpfs2pbWtr2Vy3HFiHn7nyXYY59wO/9Z61DfP/Hu72Au2C+lJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxaxY3PV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18B7606A32D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxaxY3PV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626A51F0092B;
	Tue,  8 Dec 2026 01:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694146;
	bh=ipQ+85j/lcSXteXgRZBGSFlLSMs9cqG+Kn1tx5Ycd7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxaxY3PVTyNR/2Pg+4pOm4HUKXOut/XZ7kTviQcaHZX9TUKA+ozYvmrBIIBO2+hi9
	 IKSzbep+4rl5XrqW5ws08Bohj1kMytQmzCbfwo/ZJKi821l+aF2DtNAgpkNbYwTuPG
	 EajWcNTHXAX0stZNcLVJPPP2l/zI+o2YhsKf4JjEKwwYkuC5MM44fxNRiGWr53AfSn
	 Go3ixMdCG/nfMMNHzS8DoaICO8f13LEp9W1X/pgKrsduw90KnsTL0EaBF6x2vnjGBm
	 yZYT61+ToL4cCIjk0s8H1FQYcRtwmm3CuPp1QhioIST6idinHmu7kzBXuOxgHb9Yii
	 1+drEC5g3uZlQ==
Message-ID: <sashiko-outbox-255546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 35/40] hrtimer: Return ENODEV on timer abort during
 hrtimer_nanosleep()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-35-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-35-0cd360894879@linutronix.de>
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
Date: Tue, 08 Dec 2026 01:42:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hrtimer: do_nanosleep() returns 0 on signal with disabled aux
  clock
- [Medium] hrtimer: stale disabled_bases makes do_nanosleep() return 0
  not -ENODEV
- [Medium] hrtimer: hrtimer_suitable_target() converts disabled aux
  clock base
- [Medium] hrtimer: hrtimer_reprogram() converts disabled soft aux clock
  base
--

commit 63bc01c3832efbecac056092836e074c9d584506
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Return ENODEV on timer abort during hrtimer_nanosleep()

This commit returns -ENODEV from do_nanosleep() when the sleeper hrtimer
is marked as aborted due to a disabled auxiliary clock.

> diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
> index 60b7c5d5d0a08..6cc9549ffd09f 100644
> --- a/kernel/time/hrtimer.c
> +++ b/kernel/time/hrtimer.c
> @@ -2595,6 +2595,11 @@ static int __sched do_nanosleep(struct hrtimer_sle=
eper *t, enum hrtimer_mode mod
> =20
>  	__set_current_state(TASK_RUNNING);
> =20
> +	if (hrtimer_is_aborted(&t->timer)) {
> +		/* Disabled auxiliary clock. */
> +		return -ENODEV;
> +	}
> +
>  	if (!hrtimer_sleeper_task_get(t))
>  		return 0;
> =20

[Severity: Medium]
Can do_nanosleep() still return 0 instead of -ENODEV when a signal wakes
a relative sleep concurrently with disabling the auxiliary clock?

If the signal cancels the timer before the clock abort runs,
hrtimer_is_aborted() stays false and do_nanosleep() falls into the
restart->nanosleep.type !=3D TT_NONE path:

CPU0                              CPU1
do_nanosleep()
  schedule()
  <signal wakes task>
  hrtimer_cancel(&t->timer)
                                  aux_clock_disable()
                                    clock_valid =3D false
                                    timekeeping_update_from_shadow()
  hrtimer_is_aborted() -> false
  hrtimer_expires_remaining()
    hrtimer_cb_get_time() -> KTIME_MAX
  rem <=3D 0  <-- returns 0

Because __hrtimer_cb_get_time() returns KTIME_MAX once ktime_get_aux()
sees clock_valid =3D=3D false, hrtimer_expires_remaining() produces a
non-positive remainder and do_nanosleep() reports normal sleep completion
without writing rmtp instead of returning -ENODEV.

[Severity: Medium]
Does a stale cpu_base->disabled_bases cache cause do_nanosleep() to
return 0 immediately on a disabled auxiliary clock?

In hrtimer_check_user_timer(), is_aborted is read from the cached
cpu_base->disabled_bases bitmap, while the expiry comparison reads the
live timekeeper via ktime_get_aux():

kernel/time/hrtimer.c:hrtimer_check_user_timer() {
	is_aborted =3D hrtimer_base_is_disabled(base);
	...
	else if (expires > hrtimer_cb_get_time(timer))
		return true;

	debug_hrtimer_deactivate(timer);
	__remove_hrtimer(timer, base, HRTIMER_STATE_INACTIVE, false);
	hrtimer_set_aborted(timer, is_aborted);
	trace_hrtimer_start_expired(timer);
	return false;
}

When !hrtimer_highres_enabled() && !tick_nohz_is_active(),
clock_was_set() skips updating cpu_base->disabled_bases until the next
tick (and on SMP there is also a window before clock_was_set() updates
remote bases, or on CPU online in hrtimers_cpu_starting()).
hrtimer_cb_get_time() then returns KTIME_MAX so the timer is deactivated
with is_aborted =3D=3D false, hrtimer_sleeper_start_expires() clears t->tas=
k,
and do_nanosleep() returns 0 instead of -ENODEV.

[Severity: Medium]
Can starting the unpinned sleeper timer in do_nanosleep() hit
WARN_ON_ONCE(hrtimer_base_is_disabled(base)) in
hrtimer_expires_to_monotonic()?

On SMP with timer migration enabled, __hrtimer_start_range_ns() calls
switch_hrtimer_base() -> hrtimer_suitable_target() before
hrtimer_check_user_timer() runs whenever a remote CPU base is elected
(for instance if the task migrated CPUs after
hrtimer_setup_sleeper_on_stack()).  hrtimer_suitable_target() calls
hrtimer_expires_to_monotonic(new_base, ...) without checking
hrtimer_base_is_disabled(new_base), triggering the warning and running
ktime_aux_to_mono() with zeroed or stale conversion parameters, which can
also migrate the disabled-clock timer to the remote CPU instead of
aborting it locally.

[Severity: Medium]
Can disabling a soft auxiliary clock while hrtimer_run_softirq() is
running trigger WARN_ON_ONCE in hrtimer_expires_to_monotonic() and delay
the -ENODEV wakeup?

CPU0                              CPU1
hrtimer_run_softirq()
  __hrtimer_run_queues()
    snapshot active disabled
    __run_hrtimer() drops lock
                                  aux_clock_disable(CLOCK_AUX0)
                                    clock_was_set()
                                      sets AUX0_SOFT in disabled_bases
  softirq_activated =3D false
  hrtimer_update_softirq_timer()
    __hrtimer_get_next_event() -> 0
    hrtimer_reprogram()
      hrtimer_expires_to_monotonic()  <-- WARN_ON_ONCE

Because softirq_activated is true during __hrtimer_run_queues(),
retrigger_next_event() skips soft bases, and the loop finishes over its
stale active snapshot.  hrtimer_update_softirq_timer() then discards the
0 returned by __hrtimer_get_next_event() and calls hrtimer_reprogram(),
which converts the disabled base using stale aux_mono_conv parameters
instead of 0, potentially skipping hardware reprogramming and leaving the
sleeping task un-aborted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D35
