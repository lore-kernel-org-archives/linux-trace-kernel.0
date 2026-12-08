Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690461;
	b=aJbS5p1buUFmPGPIAdmCoKULGTKqVuAnLS8gfvOqshYR3ezYhORijxRl+72/PGde4BWL
	 dY7pg/IuKG4J92Ggv6zRwQggxhum1i3vO7VSb/Ix+Op7O5UVYfihueDtKT/6UNo7Qsb2d
	 7nmqz2JadvhhliOZ9sZrAmFFYnoearq+WaxWL1+oXsylfPhQ4NYl7J383W6YASzhXEPFc
	 +aPzXIZEwEDVqk1Cr/hlA7eKST0mq8DzqHiXxPPEtKVh7+SWE5bP8xOToLdvcyxkwwACA
	 xdKDZeJpHXambxAfTR8N9Ie0mVmBo7eVAZH3KVtG88W0RGNNNwlcybEDThX9zdTj84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cOSixLhxUBPcAi/fflqvJXez8bfHNaKn56xc8rJM3YM=;
	b=4SSqrt7bFoJG6UoTUw08RtQdSJc3Jdx4qHmCZaZcXom2LJoWN2qL2YDmI0CGsLop931V
	 9+iA0VxxVgRQkJ8afTRT5EyI+X7VTObclr3FPcAX+hBB4wbjz6YSVfiyFAx9ucu2CffSf
	 y72l2k+kkUhM5A++OcwqVG1c3NEgRr8q4L8mmPJm7p4e243k4I25qBnALlj2oFId4KW04
	 tqMMAk3gIMytnnA6J160Z/lBh1ojBRXqbGB9tVtatNoPq7kmojBsN1Ws8N65ghFRw6Y+l
	 D+s9eKmQTQkGdGXgu3T8KFQn14VOYEIiqglPLL6Pd8LNwEqx3xH5a3E38t2cIYiDZkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJa+9qzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9358606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJa+9qzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948861F00936;
	Tue,  8 Dec 2026 00:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690461;
	bh=cOSixLhxUBPcAi/fflqvJXez8bfHNaKn56xc8rJM3YM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QJa+9qzr+N1jy6hGT4NpWm/AdiJzIdybqdldl1acUFpssufyJV6dHotmQzSj5z5XR
	 xKiYlWZQ5Btmvtirj5HzS4oUjhSNbDHrWPjfBAAIrruR6H/BGhBmnSihzWtJFBMKGy
	 m5uFkZMQDIDcwtfxOpXIVX7ft19Z/0x11QlKPhp0kxVBm58rltTftx15o/+pHPDYpI
	 gIwzlZfewgILAtAlVrmbCN4VzjHYB1EEGssVHHYR3MS8rJQKIeZRwvuXqziUYrzQaX
	 jh5wkTmAkFlCfqj9odxwcbWQAipvfMn+44dU34vvPUcoc7pEO8Gz3MHUdDEgCy22wb
	 IdZPZbb187cLw==
Message-ID: <sashiko-outbox-255477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 33/40] timekeeping: Notify hrtimers about changes
 affecting auxiliary clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-33-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-33-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:41:01 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] timekeeping: frequency updates fail to refresh conv_aux and
  notify hrtimers
- [Medium] timekeeping: mult_was_set_seq ordering and collision drop aux
  conv updates
- [Medium] timekeeping: aux clock enable/disable leaves disabled_bases
  stale in low-res
- [Medium] timekeeping: aux updates bump clock_was_set_seq outside
  tk_core.seq
- [Medium] timekeeping: __do_adjtimex() misses aux hrtimer notify on
  freq updates
- [Low] timekeeping: unused CLOCK_SET_TIMERFD macro in tick-internal.h
- [Low] timekeeping: Missing clock_was_set() for aux clocks in
  timekeeping_notify()
--

commit d9c724db3e919dac6a336ae53af4954e25f54fbd
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Notify hrtimers about changes affecting auxiliary clocks

This commit adds clock_was_set() bitmask helpers for auxiliary clocks and
calls clock_was_set() when auxiliary clocks are set, adjusted, enabled, or
disabled, as well as from do_adjtimex().

> diff --git a/kernel/time/tick-internal.h b/kernel/time/tick-internal.h
> index 343eda839c89a..4a5d8e1a58173 100644
> --- a/kernel/time/tick-internal.h
> +++ b/kernel/time/tick-internal.h
> @@ -221,6 +221,23 @@ void timer_clear_idle(void);
>  #define CLOCK_SET_BOOT							\
>  	(BIT(HRTIMER_BASE_BOOTTIME) | BIT(HRTIMER_BASE_BOOTTIME_SOFT))
> =20
> +#define CLOCK_SET_TIMERFD						\
> +	(BIT(HRTIMER_BASE_REALTIME) | BIT(HRTIMER_BASE_REALTIME_SOFT) |	\
> +	 BIT(HRTIMER_BASE_TAI) | BIT(HRTIMER_BASE_TAI_SOFT) |		\
> +	 BIT(HRTIMER_BASE_BOOTTIME) | BIT(HRTIMER_BASE_BOOTTIME_SOFT))

[Severity: Low]
Is CLOCK_SET_TIMERFD used anywhere?  It duplicates CLOCK_SET_WALL |
CLOCK_SET_BOOT, and clock_was_set() checks bases & (CLOCK_SET_WALL |
CLOCK_SET_BOOT) directly instead.

[ ... ]

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 3e65bfa4f1629..d29768bf6d33a 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -3569,7 +3569,7 @@ int do_adjtimex(struct __kernel_timex *txc)
>  	audit_ntp_log(&result.ad);
> =20
>  	if (result.clock_set)
> -		clock_was_set(CLOCK_SET_WALL);
> +		clock_was_set(CLOCK_SET_WALL | CLOCK_SET_AUX_ALL);

[Severity: High]
Can frequency updates in do_adjtimex() or aux_clock_adj() trigger
clock_was_set() or refresh tk_offsets.conv_aux[] in time?

In __do_adjtimex(), frequency changes call result->clock_set |=3D
__timekeeping_advance(tkd, TK_ADV_FREQ), which only returns true when
accumulate_nsecs_to_secs() processes a leap second.  Routine frequency
adjustments (such as ADJ_FREQUENCY or ADJ_TICK) leave result.clock_set false
for CLOCK_MONOTONIC and always leave it false for auxiliary clocks (which
reject leap seconds and ADJ_TAI), so clock_was_set() is skipped and armed
auxiliary hrtimers on nohz-idle CPUs can fire late.

Even when clock_was_set() runs, tk_offsets.conv_aux[] is still stale:
do_adjtimex() never calls tk_aux_update_core_mono_conv() for active auxilia=
ry
timekeepers, and aux_clock_adj() increments tks->mult_was_set_seq after
__timekeeping_advance() has already run.  When a later tick refreshes
conv_aux[] via update_wall_time() -> tk_aux_advance(), tk_aux_advance() nev=
er
schedules clock_was_set_delayed() (and clock_was_set_work() only passes
CLOCK_SET_WALL).

[Severity: Medium]
Should do_adjtimex() pass CLOCK_SET_AUX_ALL on wall-clock and TAI steps?

When do_adjtimex() handles ADJ_SETOFFSET, ADJ_TAI, or a leap second without
changing monotonic frequency, result.clock_set is true even though neither
CLOCK_MONOTONIC nor auxiliary clock conversions changed.  Passing
CLOCK_SET_AUX_ALL causes update_needs_ipi() to iterate active auxiliary bas=
es
and convert their expiries under every online CPU's IRQ-disabled
cpu_base->lock unnecessarily.

[ ... ]

> @@ -3773,6 +3773,7 @@ static int aux_clock_set(const clockid_t id, const =
struct timespec64 *tnew)
>  		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
>  	}
> =20
> +	clock_was_set(CLOCK_SET_AUX(id));
>  	return 0;
>  }

[Severity: Medium]
Does calling timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL) race wi=
th
tk_core.seq readers on tk_offsets.clock_was_set_seq?

CPU0                              CPU1
aux_clock_set()
  timekeeping_update_from_shadow()
    write_seqcount_begin(&aux_tkd->seq)
    tk_aux_update_core_mono_conv()
      write_seqcount_begin(&tk_core.seq)
      ...
      write_seqcount_end(&tk_core.seq)
                                  <hardirq>
                                  ktime_get_update_offsets_now()
                                    read_seqcount_begin(&tk_core.seq)
    tk_offsets.clock_was_set_seq++  <-- data race outside tk_core.seq
                                    if (clock_seq !=3D tk_offsets.clock_seq)
                                      *tko =3D tk_offsets

Because tk_offsets.clock_seq overlays clock_was_set_seq and
clock_aux_conv_seq, incrementing clock_was_set_seq outside tk_core.seq races
with ktime_get_update_offsets_now() and can cause torn 64-bit clock_seq rea=
ds
or inconsistent tk_offsets snapshots on 32-bit systems.

Bumping the global clock_was_set_seq on auxiliary clock updates also causes
get_device_system_crosststamp() on system clocks to detect spurious
discontinuities, while ktime_get_snapshot_id() and
get_device_system_crosststamp() on auxiliary clocks read it under
aux_tkd->seq rather than tk_core.seq.

> @@ -3780,12 +3781,18 @@ static int aux_clock_adj(const clockid_t id, stru=
ct __kernel_timex *txc)
>  {
>  	struct tk_data *aux_tkd =3D aux_get_tk_data(id);
>  	struct adjtimex_result result =3D { };
> +	int ret;
> =20
> -	/*
> -	 * @result is ignored for now as there are neither hrtimers nor a
> -	 * RTC related to auxiliary clocks for now.
> -	 */
> -	return __do_adjtimex(aux_tkd, txc, &result);
> +	ret =3D __do_adjtimex(aux_tkd, txc, &result);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (result.clock_set)
> +		clock_was_set(CLOCK_SET_AUX(id));

[Severity: Medium]
Can core and auxiliary frequency adjustments cancel out in mult_was_set_seq
and drop the conv_aux[] update?

In __do_adjtimex(), tks->mult_was_set_seq++ runs after
__timekeeping_advance(tkd, TK_ADV_FREQ), so aux_clock_adj() does not refresh
conv_aux[] immediately.  If clock_adjtime(CLOCK_AUX0, ADJ_FREQUENCY) and
adjtimex(ADJ_FREQUENCY) both run before the next tick, both
aux_tk->mult_was_set_seq and core_tk->mult_was_set_seq advance from N to
N + 1.

On the next tick, tk_aux_update_core_mono_conv() checks
aux_tk->mult_was_set_seq !=3D core_tk->mult_was_set_seq, sees them equal, a=
nd
drops both multiplier updates until deviation exceeds
TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS or the max delta elapses.

[ ... ]

> @@ -3828,6 +3835,8 @@ static void aux_clock_enable(clockid_t id)
>  		 */
>  		set_bit(id - CLOCK_AUX, &aux_timekeepers);
>  	}
> +
> +	clock_was_set(CLOCK_SET_AUX(id));
>  }
> =20
>  static void aux_clock_disable(clockid_t id)
> @@ -3838,6 +3847,8 @@ static void aux_clock_disable(clockid_t id)
>  		aux_tkd->shadow_timekeeper.clock_valid =3D false;
>  		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
>  	}
> +
> +	clock_was_set(CLOCK_SET_AUX(id));
>  }

[Severity: Medium]
Does clock_was_set() leave cpu_base->disabled_bases and tk_offsets stale in
periodic low-resolution mode?

When !hrtimer_highres_enabled() && !tick_nohz_is_active(), clock_was_set()
jumps directly to out_timerfd without calling update_needs_ipi() or
hrtimer_update_base() on any CPU, leaving disabled_bases and conv_aux[] sta=
le
until the next jiffy tick runs hrtimer_run_queues().

For up to a jiffy after aux_clock_enable(), user timers are spuriously
aborted with -ENODEV in hrtimer_check_user_timer(), and kernel timers hit
WARN_ON_ONCE(hrtimer_base_is_disabled(base)) in
hrtimer_expires_to_monotonic().  After aux_clock_disable(), user timers can
enqueue on the disabled clock or report normal expiration instead of -ENODE=
V.

[Severity: Low]
Should timekeeping_notify() also call clock_was_set(CLOCK_SET_AUX_ALL) after
a clocksource switch?

change_clocksource() -> tk_aux_update_clocksource() calls
timekeeping_update_from_shadow(tkd, TK_UPDATE_ALL) for each active auxiliary
clock, which cancels active ADJ_ADJTIME or ADJ_OFFSET slews via TK_CLEAR_NTP
and updates tk_offsets.conv_aux[].  timekeeping_notify() only calls
tick_clock_notify(), which is a no-op once nohz or high-resolution mode is
active, leaving armed auxiliary hrtimers on idle nohz or nohz_full CPUs with
stale conversion parameters and deadlines so they can fire late.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D33
