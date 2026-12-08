Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688705;
	b=HJjADv6ZeEb9CAdeeY/nl7U4r8IED6DV1OYNuKzOyHbDghJrg1ItlhoabljEflQLYxyn
	 4dX+yYn/dLkBxUKMElH6jqN7Dk2TWBH8xGn0odwjCXtFaCOmF99/JplHTWnsLoaUnpa1u
	 7r5yBNXdkTN/99NV9tVmbCkaDCxDOUokLodp+A1x3Qgxm0js9o4QxaTOucT0z2+4tVHoo
	 ZFl6o82pQtBjZFnr1av/iG3rNXDXgcTW/q3Cgf+bqtAPhKftuKG2sJV6UlhkpY304TEpY
	 mc2yp5htWDjgu8FgXIEdsIUjDfR3TWnN940VMd2d2XfirEW/Zc/xZuAIaR7j5pPjLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=47NuYLHd6lCbjlIInzRz3AVzUwgvSrpNEaqd7kiWEO0=;
	b=Iz5zVHsZGc63scPpsgDmH3WqUZhsYls7m3582DTJETFrdqpMsofAjAtqrbMTMLxltVlf
	 4EMJ6JLBLdP2IgB4ihusINYQxwWBhj0NAXdxo5AzZVHj3NMqIGW1DS6MpBlLydZFqoJb6
	 +kT1l/UIyUSG1RwRB4kK4E0wvWPHE2tDTO1RQfuiBrks0pOStiBSnIkPwYELEz91Vn+Af
	 7B6ijQaZYbEBWcihXSdVZ2lR4rXr3KV8vE6B98ERg6sEZhk00EG98aF6cKuleZgXFN8X6
	 ru1QzcfV5AkqB56BuneO7MiyjEUUCpO4WpQ2WlWPnRZIY6V0pJWRBYnLOfClq6+bhgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrUFw0Ui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7055F606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrUFw0Ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9981F00936;
	Tue,  8 Dec 2026 00:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688705;
	bh=47NuYLHd6lCbjlIInzRz3AVzUwgvSrpNEaqd7kiWEO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrUFw0UiwMFsskUfn4B5S05VJSaCs7ywPGKw6yU00MnRaYeJZUNxV9wOliSEZVkTE
	 HB75zAjzSKFcGQJmYSxKfjlF+r1eMNnxLN1ZTwPj9YnwHMK0G87CE/KQSAsqMSHzPF
	 fpaWpNyB9Iw+tyeYYvA6Nchknzyeo4o2h4KAvJQ5XpbUXhDgoCHlwndHyhn0JiOP5f
	 nkl6sxXnHqmVyX6p6ghjz/WdK0hJystre/mRzQWrLDhylQhr0MUmTPkd/RefMgw/wR
	 Fyibwwk32OPvDa/l8jjYSlXrGKqmceJTSIZRFV9x3N1d3MP+W2cIEaBSZpb/E8j7OT
	 h3oVew3AkscwA==
Message-ID: <sashiko-outbox-255438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 31/40] hrtimer: Add support for auxiliary clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-31-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-31-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:11:44 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] hrtimer: hrtimer_suitable_target() and hrtimer_reprogram() miss
  disabled check
- [Medium] hrtimer: active_mask mutation in __hrtimer_run_queues() skips
  RT waiter sync
- [Medium] hrtimer: disabled_bases zero-initialized and stale across CPU
  bring-up
- [Medium] hrtimer: __hrtimer_cb_get_time() KTIME_MAX breaks abort and
  relative timers
- [Medium] hrtimer: hrtimer_run_base() aborts timers after concurrent
  aux clock re-enable
- [Medium] timekeeping: aux updates bump tk_offsets.clock_was_set_seq
  outside tk_core.seq
- [Medium] hrtimer: __hrtimer_run_queues() can pass >180s delta to
  ktime_mono_to_aux()
- [Medium] hrtimer: disabled aux clock in hrtimer_reprogram() triggers
  WARN and stalls
- [Medium] hrtimer: hrtimer_suitable_target() converts expiry on
  disabled aux clock
- [Low] scripts/gdb: timerlist print_base() dereferences offset for aux
  clocks
--

commit f5d2ecb116cfb0876b6af475db590e6bfe4f0884
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Add support for auxiliary clocks

This commit extends the hrtimer subsystem to support auxiliary clocks
(CLOCK_AUX) when CONFIG_POSIX_AUX_CLOCKS is enabled, adding per-CPU
hard and soft auxiliary clock bases, monotonic conversion via
aux_mono_conv, and aborting timers when an auxiliary clock is disabled.

> diff --git a/include/linux/hrtimer_bases.h b/include/linux/hrtimer_bases.h
> index ec51c877c3380..620e3786cb3c1 100644
> --- a/include/linux/hrtimer_bases.h
> +++ b/include/linux/hrtimer_bases.h
[ ... ]
> @@ -34,7 +35,10 @@ struct hrtimer_clock_base {
>  	ktime_t				expires_next;
>  	struct hrtimer			*running;
>  	struct timerqueue_linked_head	active;
> -	const ktime_t			*offset;
> +	union {
> +		const ktime_t			*offset;
> +		const struct tk_aux_mono_conv	*aux_mono_conv;
> +	};
>  } __hrtimer_clock_base_align;

[Severity: Low]
Does scripts/gdb/linux/timerlist.py need an update for this union?

print_cpu() iterates over all HRTIMER_MAX_CLOCK_BASES entries and
print_base() unconditionally dereferences base['offset'] when
CONFIG_HIGH_RES_TIMERS is enabled.  For the 16 auxiliary clock bases
where aux_mono_conv is active instead of offset, lx-timerlist will print
tk_aux_mono_conv::mono_base as .offset.

> diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
> index a03b03488a38d..60b7c5d5d0a08 100644
> --- a/kernel/time/hrtimer.c
> +++ b/kernel/time/hrtimer.c
[ ... ]
> @@ -134,9 +170,20 @@ bool hrtimer_clock_base_has_active_disabled(const st=
ruct hrtimer_cpu_base *base)
>  	return hrtimer_cpubase_disabled_bases(base) & base->active_bases;
>  }
> =20
> +static __always_inline bool hrtimer_base_is_aux_clock(const struct hrtim=
er_clock_base *base)
> +{
> +	return clockid_is_aux_clock(base->clockid);
> +}
> +
>  static ktime_t hrtimer_expires_to_monotonic(const struct hrtimer_clock_b=
ase *base, ktime_t t)
>  {
> -	return ktime_sub(t, *base->offset);
> +	if (likely(!hrtimer_base_is_aux_clock(base)))
> +		return ktime_sub(t, *base->offset);
> +
> +	/* Disabled auxiliary clocks should have been handled by the caller. */
> +	WARN_ON_ONCE(hrtimer_base_is_disabled(base));
> +
> +	return ktime_aux_to_mono(base->aux_mono_conv, t);
>  }

[Severity: High]
Do hrtimer_suitable_target() and hrtimer_reprogram() violate this
contract by calling hrtimer_expires_to_monotonic() without checking
hrtimer_base_is_disabled()?

Both callers invoke hrtimer_expires_to_monotonic() directly on a
potentially disabled auxiliary clock base.  When a disabled clock still
has stale conversion parameters in aux_mono_conv (which are not cleared
on disable), this fires WARN_ON_ONCE() and converts the expiry to a
stale future monotonic time instead of treating it as 0.  In
hrtimer_suitable_target(), that can migrate a disabled-clock timer to a
remote CPU; in hrtimer_reprogram() (for example via
hrtimer_update_softirq_timer() or hrtimer_start_range_ns()), it can skip
reprogramming the clockevent device and leave the timer stranded instead
of immediately aborted.

[Severity: Medium]
Can an unprivileged task on a nohz_full CPU deterministically hit this
WARN_ON_ONCE() through hrtimer_suitable_target()?

Once commit "timekeeping: auxclock: Implement clock_nanosleep()" wires
up CLOCK_AUX, calling clock_nanosleep() on a disabled auxiliary clock
from a nohz_full CPU goes through __hrtimer_start_range_ns() ->
switch_hrtimer_base() -> hrtimer_suitable_target() on a remote
housekeeping CPU before hrtimer_check_user_timer() runs, immediately
triggering WARN_ON_ONCE(hrtimer_base_is_disabled(base)).

[ ... ]

> @@ -697,11 +744,29 @@ static ktime_t hrtimer_update_next_event(struct hrt=
imer_cpu_base *cpu_base)
>  	return expires_next;
>  }
> =20
> +static inline void hrtimer_update_disabled_bases(struct hrtimer_cpu_base=
 *base)
> +{
> +#ifdef CONFIG_POSIX_AUX_CLOCKS
> +	unsigned int enabled_bases;
> +
> +	enabled_bases =3D base->tk_offsets.conv_aux_valid[0];
> +	enabled_bases =3D enabled_bases << HRTIMER_BASE_AUX0 |
> +			enabled_bases << HRTIMER_BASE_AUX0_SOFT;
> +
> +	base->disabled_bases =3D ~enabled_bases & HRTIMER_ACTIVE_AUX;
> +#endif
> +}

[Severity: Medium]
Does disabled_bases start out inverted on boot and remain stale across
CPU hotplug bring-up?

hrtimer_bases leaves disabled_bases zero-initialized (marking all
auxiliary clocks enabled while conv_aux is zeroed), and neither
hrtimers_prepare_cpu() nor hrtimers_cpu_starting() initializes
disabled_bases or refreshes tk_offsets before setting cpu_base->online.
Because clock_was_set() only updates online CPUs, any auxiliary clock
enabled or disabled while a CPU is offline leaves that CPU's
disabled_bases stale until its first hrtimer_update_base(), either
spuriously aborting valid timers or treating disabled clocks as enabled.

>  static inline ktime_t hrtimer_update_base(struct hrtimer_cpu_base *base)
>  {
> +	ktime_t now;
> +
>  	lockdep_assert_held(&base->lock);
> =20
> -	return ktime_get_update_offsets_now(&base->tk_offsets);
> +	now =3D ktime_get_update_offsets_now(&base->tk_offsets);
> +	hrtimer_update_disabled_bases(base);
> +
> +	return now;
>  }

[Severity: Medium]
Can auxiliary clock updates race with ktime_get_update_offsets_now() on
tk_offsets.clock_was_set_seq?

In timekeeping_update_from_shadow(), auxiliary timekeepers only hold
write_seqcount_begin(&tkd->seq) (aux_tkd->seq), yet unconditionally
increment tk_offsets.clock_was_set_seq++ outside tk_core.seq:

kernel/time/timekeeping.c:timekeeping_update_from_shadow() {
    ...
	} else {
		vdso_time_update_aux(tk);
		tk_aux_update_core_mono_conv(tk, action & TK_CLOCK_WAS_SET);
	}

	if (action & TK_CLOCK_WAS_SET)
		tk_offsets.clock_was_set_seq++;
    ...
}

Readers such as ktime_get_update_offsets_now(), ktime_get_snapshot(),
and get_device_system_crosststamp() synchronize on tk_core.seq, so this
is a data race on the tk_offsets.clock_seq union (risking torn reads on
32-bit systems) and spuriously bumps the core clock discontinuity
counter on auxiliary clock updates.

[ ... ]

> @@ -1925,6 +1995,20 @@ static ktime_t __hrtimer_cb_get_time(clockid_t clo=
ck_id)
>  		return ktime_get_boottime();
>  	case CLOCK_TAI:
>  		return ktime_get_clocktai();
> +	case CLOCK_AUX ... CLOCK_AUX_LAST:
> +		if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
> +			break;
> +
> +		ktime_t kt;
> +
> +		if (ktime_get_aux(clock_id, &kt))
> +			return kt;
> +
> +		/*
> +		 * Timers for disabled clocks expire instantly.
> +		 * Make sure that their expiration is in the past.
> +		 */
> +		return KTIME_MAX;
>  	}

[Severity: Medium]
Does returning KTIME_MAX here break both abort reporting and relative
timers on disabled auxiliary clocks?

First, in hrtimer_check_user_timer(), is_aborted is read from the cached
cpu_base->disabled_bases while hrtimer_cb_get_time() reads the live
timekeeper.  When disabled_bases is stale (for example in periodic
low-res mode or during the window between aux_clock_disable() and
clock_was_set()), is_aborted is false, expires > KTIME_MAX fails, and
the timer is deactivated with is_aborted =3D false so clock_nanosleep()
returns 0 instead of -ENODEV.

Second, for HRTIMER_MODE_REL timers in __hrtimer_start_range_ns(),
ktime_add_safe(tim, __hrtimer_cb_get_time(base->clockid)) saturates the
expiry to KTIME_MAX (far future) instead of expiring or aborting
immediately.

[ ... ]

> @@ -2171,12 +2255,33 @@ static void hrtimer_run_base(struct hrtimer_cpu_b=
ase *cpu_base, struct hrtimer_c
>  static void __hrtimer_run_queues(struct hrtimer_cpu_base *cpu_base, ktim=
e_t now,
>  				 unsigned long flags, unsigned int active_mask)
>  {
> -	unsigned int active =3D cpu_base->active_bases & active_mask;
>  	struct hrtimer_clock_base *base;
> +	unsigned int active;
> =20
> +	active =3D cpu_base->active_bases & active_mask & HRTIMER_ACTIVE_SYSTEM;
>  	for_each_active_base(base, cpu_base, active)
>  		hrtimer_run_base(cpu_base, base, ktime_add(now, *base->offset), flags,=
 active_mask,
>  				 /* is_aborted=3D */ false);
> +
> +	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
> +		return;
> +
> +	active_mask &=3D HRTIMER_ACTIVE_AUX;
> +
> +	active =3D cpu_base->active_bases & ~hrtimer_cpubase_disabled_bases(cpu=
_base) & active_mask;
> +	for_each_active_base(base, cpu_base, active) {
> +		ktime_t basenow =3D ktime_mono_to_aux(base->aux_mono_conv, now);
> +
> +		hrtimer_run_base(cpu_base, base, basenow, flags, active_mask,
> +				 /* is_aborted=3D */ false);
> +	}

[Severity: Medium]
Does mutating active_mask in place break hrtimer_sync_wait_running() on
CONFIG_PREEMPT_RT?

Masking active_mask with HRTIMER_ACTIVE_AUX strips the system softirq
bits, so the active_mask =3D=3D HRTIMER_ACTIVE_SOFT check in
hrtimer_run_base() is always false for auxiliary softirq bases.  On
PREEMPT_RT, cpu_base->softirq_expiry_lock stays held across all
remaining expired or aborted auxiliary timers, causing unbounded
hrtimer_cancel() latency spikes.  Keeping active_mask unmodified and
using a separate local variable for active_mask & HRTIMER_ACTIVE_AUX
would avoid this.

[Severity: Medium]
Can ktime_mono_to_aux() be called here with a mono_delta larger than
TK_AUX_MONO_CONV_MAX_DELTA_NS (180s)?

timekeeping_max_deferment() does not cap NOHZ idle deferment when
auxiliary clocks are active, and ktime_aux_to_mono() clamps far-future
expiries at +180s before multiplying by aux_to_mono_conv_mult.  When two
NOHZ idle CPUs arm far-future CLOCK_AUX timers, both wake at the same
clamped deadline:

CPU0                              CPU1
tick_do_update_jiffies64()
  smp_store_release(
    &tick_next_period, nextp)
  raw_spin_unlock(&jiffies_lock)
                                  tick_do_update_jiffies64()
                                    now < tick_next_period -> return
                                  hrtimer_interrupt()
                                    hrtimer_update_base() // stale conv
                                    __hrtimer_run_queues()
                                      ktime_mono_to_aux(..., now)
                                        <-- mono_delta > 180s
  update_wall_time()
    tk_aux_update_core_mono_conv()

A similar issue occurs on a non-idle CPU after a long stall or VM pause:
the HRTIMER_ACTIVE_SYSTEM pass runs update_wall_time(), but
__hrtimer_run_queues() does not refresh cpu_base->tk_offsets before the
HRTIMER_ACTIVE_AUX pass.  Exceeding 180s fires lockdep_assert() in
ktime_mono_to_aux() and tk_aux_mono_conv_mul_shr_ns(), and above ~220s
to ~275s overflows (delta * conv_mult) >> TK_AUX_MONO_CONV_SHIFT,
yielding a wrapped basenow.

> +
> +	active =3D cpu_base->active_bases & hrtimer_cpubase_disabled_bases(cpu_=
base) & active_mask;
> +	for_each_active_base(base, cpu_base, active) {
> +		/* Force all timers to expire */
> +		hrtimer_run_base(cpu_base, base, KTIME_MAX, flags, active_mask,
> +				 /* is_aborted=3D */ true);
> +	}

[Severity: Medium]
Can hrtimer_run_base() falsely abort a newly enqueued timer if the
auxiliary clock is re-enabled while cpu_base->lock is dropped during an
abort callback?

CPU0                              CPU1
__hrtimer_run_queues()
  hrtimer_run_base(..., KTIME_MAX,
                   is_aborted=3Dtrue)
    __run_hrtimer(T1)
      unlock(&cpu_base->lock)
                                  aux_clock_enable()
                                    clock_was_set()
                                      hrtimer_update_base(CPU0)
                                        // clears disabled_bases bit
                                  enqueue future timer T2 on CPU0
      lock(&cpu_base->lock)
    next loop iteration:
    __run_hrtimer(T2, KTIME_MAX,
                  is_aborted=3Dtrue)  <-- aborts valid future timer

Because hrtimer_run_base() does not re-check hrtimer_base_is_disabled()
after reacquiring cpu_base->lock, T2 is immediately aborted and a
clock_nanosleep() caller on an enabled clock receives -ENODEV.

[Severity: Medium]
Can disabling a second auxiliary clock while cpu_base->lock is dropped
in hrtimer_run_softirq() stall its soft timers and hit WARN_ON_ONCE()?

CPU0                              CPU1
hrtimer_run_softirq()
  __hrtimer_run_queues()
    active =3D ... // AUX0_SOFT only
    __run_hrtimer(T1 on AUX0_SOFT)
      unlock_irqrestore(&lock)
                                  aux_clock_disable(AUX1)
                                    clock_was_set()
                                      hrtimer_update_base(CPU0)
                                        // sets AUX1_SOFT disabled
                                      IPI -> retrigger_next_event()
                                        // skips SOFT: softirq_activated
      lock_irq(&lock)
  softirq_activated =3D false
  hrtimer_update_softirq_timer()
    __hrtimer_get_next_event()
      // returns 0, softirq_next_timer =3D T2 on AUX1_SOFT
    hrtimer_reprogram(T2)
      hrtimer_expires_to_monotonic()  <-- WARN_ON_ONCE, stale expiry

Because active was snapshotted before the loop and
hrtimer_update_softirq_timer() discards the 0 expiry before calling
hrtimer_reprogram(), T2 is converted with stale conv_aux parameters and
can remain blocked for up to 180 seconds instead of aborting
immediately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D31
