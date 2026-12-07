Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685601;
	b=DMZb9VdpxfHLgpLxWc7oU9+kupeWcRtSeHd/lJmrr6GJGUSjRwwbkGNG7saWTm/ddqTd
	 tn/8wI7UcyEckInfhF8V0/AGBuira7ihPlXRoVfAUtRhDa7ZKgPuLrguuIrgYTfo6e16x
	 iaJxZxlG3tvhgYiUC3RUFtz5fRnNF5MYL75Ld7EQgk+HD3D55XIhAEp5GcCUqYpYQbsR4
	 uKWJwzEI+PJxv0wKxYs3chWz3N61dEpd0XGEOhnn6hK8h+Gbu6bJFSSiFqscg1TOzmfTT
	 rFzMKNMSEaL6C4ojDrf2FE0pxKAVfa7zIdyngFQ4E/d1la9R+LnontH0USnYMTRMVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SHXtB6RqOvQPH0KMS3soZuOR6341YAuZcxfoqBcc0TE=;
	b=AjmheKb/bRB3AJLG2QuKTa+o30At9/zbrOduwqaj9ExZWGt3XbJLvWM3ewAQhO7HRbEw
	 LblmGTzHExhE9U42eOHsBWQCVvonBPo7VW1+kB0stf/IZpeczu3NVEUK7gTxxDUG1F4Sz
	 Mueu/AzasaIhkXEmzO9ylfQnYCpTM7zgfmPp/XMCyTkyx7R6eEzECVCuxUATphoSlz1zh
	 WUsl1tYvLDNL9b/N6yXKPbLnUezagPNRa4mgo987MgO0bga3eNiDeKZ5zQHnWx68fa13b
	 mbW2cabE6+MhOMczIlVmHz+nOgSxqnL337I7wUR+ycJpbBjgPY6ihdeqr90ufAY7l6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfagXhsZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A481D606A334
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfagXhsZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A671F00A07;
	Mon,  7 Dec 2026 23:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685601;
	bh=SHXtB6RqOvQPH0KMS3soZuOR6341YAuZcxfoqBcc0TE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FfagXhsZapLar/qTPZ1CoCAV9AKRk0mn48D+aiFmlpIsUED5r2ZsL+/sX5a6NVcp+
	 ad0iWVKpIXWzDLW0UxqTv+5L+sT/fA3Gk1NF7OxYZJRWpI4kjQqpTa94Gf82uxPll1
	 5TXbi0XLbf5fk14eZAx57/4+4FI2UZRqHCoIl/KvyhMlhjQI9jlTETKZm8YsRfIAS5
	 nMlB9stLeHA3gghR3LGZrcNmEhqRhs9v7hav4NUdLPOjoDfaZ06nAHcqG0o7U1HD5W
	 uqtqo/VrCCMOJm5W6GrlFibNB3ST60B031YJI0IpXjfMOE6hVRDvd0A/7mMI5iIq33
	 xJoWsz/CWGPDQ==
Message-ID: <sashiko-outbox-255373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 27/40] hrtimer: Add timer abortion
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-27-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-27-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:20:00 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] hrtimer: hrtimer_reprogram() and hrtimer_suitable_target() miss
  disabled base
- [Medium] hrtimer: hrtimer_bases_next_event_without() ignores active
  mask for disabled
- [Medium] hrtimer: stale is_aborted flag not cleared when re-queuing
  reused timers
- [Medium] hrtimer: disabled_bases placement spills softirq_next_timer
  to next cacheline
- [Medium] hrtimer: hrtimer_run_base() fails to re-check disabled state
  after lock drop
- [Medium] hrtimer: stale disabled_bases after CPU hotplug bring-up
--

commit 9068b5aaa9aa2edd461d3fe544123bfe687849c2
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Add timer abortion

This commit adds core hrtimer infrastructure to mark clock bases as
disabled and abort their timers, exposing hrtimer_is_aborted() so
callbacks and callers can detect disablement.

> diff --git a/include/linux/hrtimer.h b/include/linux/hrtimer.h
> index acfc5f93d967a..2c5b70fae81b1 100644
> --- a/include/linux/hrtimer.h
> +++ b/include/linux/hrtimer.h
> @@ -123,6 +123,20 @@ static inline ktime_t hrtimer_expires_remaining(cons=
t struct hrtimer *timer)
>  	return ktime_sub(timer->node.expires, hrtimer_cb_get_time(timer));
>  }
> =20
> +/**
> + * hrtimer_is_aborted() - Test if an hrtimer has been aborted.
> + * @timer:	The timer to test.
> + *
> + * Context: From @timer's callback or on a stopped timer.
> + */
> +static inline bool hrtimer_is_aborted(const struct hrtimer *timer)
> +{
> +	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
> +		return false;
> +
> +	return ACCESS_PRIVATE(timer, is_aborted);
> +}

[Severity: Medium]
Can hrtimer_is_aborted() return a stale true when a reused timer is
re-queued and then cancelled?

hrtimer_set_aborted() is only called in __run_hrtimer() and on the
un-queued failure path of hrtimer_check_user_timer().  If a timer is
aborted once, re-queued later without re-running hrtimer_setup(), and
cancelled via hrtimer_cancel() before expiry, is_aborted remains true on
the stopped timer, violating the documented contract.

Clearing is_aborted when re-queuing (while avoiding races with a running
callback and preserving it when cancelling an already-inactive aborted
timer) would prevent this.

> diff --git a/include/linux/hrtimer_bases.h b/include/linux/hrtimer_bases.h
> index c97d62c5ebcab..ec51c877c3380 100644
> --- a/include/linux/hrtimer_bases.h
> +++ b/include/linux/hrtimer_bases.h

[ ... ]

> @@ -101,6 +102,9 @@ struct hrtimer_cpu_base {
>  #ifdef CONFIG_PREEMPT_RT
>  	spinlock_t			softirq_expiry_lock;
>  	atomic_t			timer_waiters;
> +#endif
> +#ifdef CONFIG_POSIX_AUX_CLOCKS
> +	unsigned int			disabled_bases;
>  #endif
>  	ktime_t				expires_next;
>  	struct hrtimer			*next_timer;

[Severity: Medium]
Does placing disabled_bases before expires_next spill softirq_next_timer
into the second cacheline?

On 64-bit SMP builds with CONFIG_HIGH_RES_TIMERS and
CONFIG_POSIX_AUX_CLOCKS (without PREEMPT_RT), inserting a 4-byte
unsigned int before 8-byte-aligned expires_next creates a 4-byte padding
hole and pushes softirq_next_timer from offset 56 to offset 64.  Hot-path
writes in __hrtimer_get_next_event() and hrtimer_reprogram() then cross
into cacheline 1 and dirty it alongside read-mostly offs_none and
tk_offsets.

Moving disabled_bases after softirq_next_timer (or deferred_expires_next)
avoids the hole and preserves the single-cacheline layout.

[ ... ]

> diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
> index 09530eaa9c88e..a0ae798acdee9 100644
> --- a/kernel/time/hrtimer.c
> +++ b/kernel/time/hrtimer.c

[ ... ]

> @@ -556,6 +562,9 @@ static ktime_t hrtimer_bases_next_event_without(struc=
t hrtimer_cpu_base *cpu_bas
> =20
>  	lockdep_assert_held(&cpu_base->lock);
> =20
> +	if (hrtimer_clock_base_has_active_disabled(cpu_base))
> +		return 0;
> +
>  	for_each_active_base(base, cpu_base, active) {
>  		expires =3D hrtimer_expires_to_monotonic(base, base->expires_next);
>  		if (expires >=3D expires_next)

[Severity: Medium]
Should this check mask with the active parameter rather than all of
cpu_base->active_bases?

hrtimer_next_event_without() intentionally omits HRTIMER_ACTIVE_SOFT when
cpu_base->softirq_activated is set and queries only HRTIMER_ACTIVE_HARD.
If a disabled soft base still has pending timers while softirq_activated
is true (for example on PREEMPT_RT when ksoftirqd blocks in a callback),
hrtimer_clock_base_has_active_disabled() ignores active and returns 0,
causing tick_nohz_get_sleep_length() to clamp sleep time to 0 and block
deep idle states.

Testing active & hrtimer_cpubase_disabled_bases(cpu_base), as
hrtimer_bases_first() does below, restricts the check to the requested
bases.

> @@ -594,8 +603,16 @@ static void hrtimer_bases_first(struct hrtimer_cpu_b=
ase *cpu_base,unsigned int a
>  				ktime_t *expires_next, struct hrtimer **next_timer)
>  {
>  	struct hrtimer_clock_base *base;
> +	unsigned int active_disabled;
>  	ktime_t expires;
> =20
> +	active_disabled =3D active & hrtimer_cpubase_disabled_bases(cpu_base);
> +	for_each_active_base(base, cpu_base, active_disabled) {
> +		*expires_next =3D 0;
> +		*next_timer =3D clock_base_next_timer(base);
> +		return;
> +	}
> +
>  	for_each_active_base(base, cpu_base, active) {
>  		expires =3D hrtimer_expires_to_monotonic(base, base->expires_next);
>  		if (expires < *expires_next) {

[Severity: High]
Do hrtimer_reprogram() and hrtimer_suitable_target() handle disabled
bases properly?

hrtimer_bases_first() returns expires_next =3D 0 for a disabled base
without scanning enabled bases, but hrtimer_update_softirq_timer()
discards the returned 0 and calls hrtimer_reprogram() on
cpu_base->softirq_next_timer.  Because hrtimer_reprogram() computes
hrtimer_expires_to_monotonic(base, expires) without checking
hrtimer_base_is_disabled(base), it writes a future timestamp into
softirq_expires_next and skips reprogramming, which can strand the
aborted timer and delay earlier enabled soft timers that
hrtimer_bases_first() skipped.  hrtimer_start_range_ns() on a disabled
base hits the same issue in hrtimer_reprogram().

Separately, hrtimer_suitable_target() checks expires >=3D
new_base->cpu_base->expires_next without checking
hrtimer_base_is_disabled(new_base), so a non-pinned timer started on a
disabled base can migrate to a remote CPU where hrtimer_reprogram()
returns early on base->cpu_base !=3D cpu_base, stranding it without
reprogramming or an IPI.

[ ... ]

> @@ -1545,11 +1566,22 @@ void hrtimer_start_range_ns(struct hrtimer *timer=
, ktime_t tim, u64 delta_ns,
>  }
>  EXPORT_SYMBOL_GPL(hrtimer_start_range_ns);
> =20
> +static void hrtimer_set_aborted(struct hrtimer *timer, bool is_aborted)
> +{
> +	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
> +		return;
> +
> +	ACCESS_PRIVATE(timer, is_aborted) =3D is_aborted;
> +}
> +
>  static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
>  {
>  	struct hrtimer_clock_base *base =3D timer->base;
>  	struct hrtimer_cpu_base *cpu_base =3D base->cpu_base;
>  	ktime_t expires;
> +	bool is_aborted;
> +
> +	is_aborted =3D hrtimer_base_is_disabled(base);

[Severity: Medium]
Can cpu_base->disabled_bases be stale on a newly onlined CPU until its
first periodic tick?

clock_was_set() only updates online CPUs, and hrtimers_cpu_starting()
brings cpu_base online without refreshing disabled_bases or tk_offsets
(while DEFINE_PER_CPU(hrtimer_bases) leaves disabled_bases zeroed).
Because no hrtimer_update_base() path runs on the brought-up CPU until
its first periodic tick, a task scheduled there immediately after
CPUHP_AP_ACTIVE can enter hrtimer_check_user_timer() with stale
disabled_bases, causing a spurious -ENODEV on an enabled auxiliary clock
or failing to abort a timer on a disabled one.

[ ... ]

> @@ -2104,7 +2143,8 @@ static void __run_hrtimer(struct hrtimer_cpu_base *=
cpu_base, struct hrtimer_cloc
>  }
> =20
>  static void hrtimer_run_base(struct hrtimer_cpu_base *cpu_base, struct h=
rtimer_clock_base *base,
> -			     ktime_t basenow, unsigned long flags, unsigned int active_mask)
> +			     ktime_t basenow, unsigned long flags, unsigned int active_mask,
> +			     bool is_aborted)
>  {
>  	struct hrtimer *timer;
> =20
> @@ -2124,7 +2164,7 @@ static void hrtimer_run_base(struct hrtimer_cpu_bas=
e *cpu_base, struct hrtimer_c
>  		if (basenow < hrtimer_get_softexpires(timer))
>  			break;
> =20
> -		__run_hrtimer(cpu_base, base, timer, basenow, flags);
> +		__run_hrtimer(cpu_base, base, timer, basenow, flags, is_aborted);
>  		if (active_mask =3D=3D HRTIMER_ACTIVE_SOFT)
>  			hrtimer_sync_wait_running(cpu_base, flags);
>  	}

[Severity: Medium]
Can hrtimer_run_base() spuriously abort a newly queued timer if the clock
base is re-enabled while cpu_base->lock is dropped?

__run_hrtimer() drops cpu_base->lock across fn(timer) (and
hrtimer_sync_wait_running() can drop it in softirq mode), while
hrtimer_run_base() keeps reusing the original basenow and is_aborted
values across loop iterations:

CPU0                              CPU1
hrtimer_run_base(..., true)
  __run_hrtimer(..., T1, true)
    unlock(&cpu_base->lock)
    fn(T1)
                                  clock_was_set()
                                    lock(&cpu_base->lock)
                                    hrtimer_update_base()
                                    /* clears disabled_bases bit */
                                    unlock(&cpu_base->lock)
                                  /* T2 queued on re-enabled base */
    lock(&cpu_base->lock)
  clock_base_next_timer() -> T2
  __run_hrtimer(..., T2, true)    <-- spuriously aborts T2

If a disabled base is re-enabled and a future timer T2 is enqueued during
that window, the next iteration sees the stale KTIME_MAX basenow and
is_aborted =3D true and aborts T2 even though its clock is enabled.
Re-checking hrtimer_base_is_disabled(base) on each iteration would close
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D27
