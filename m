Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677902;
	b=pDzXv6eopkW4Ud7a+WoDdgKZyevGLI6gT/nOG03SahLjWwkR4eYGVs2fENS6of/UDG/z
	 gkaYsnQc7MMGKtmWnA14cYd//UFuHWSMMSb+CcNwzGvfvOG4WfOIkR1LV9BqLhg8orvUD
	 0KowNNWv189z13hiGqcWBwiQvRhkJbh0F70WRbF2qtpz4j4sze3uEJ7lWwyWiEQLDihkK
	 1pl8ucKtIfBGX9+lmIiryystN892/T9rf5HXuMj+Fg5QWG3KlDcRgUpxI3zB9isQVrsC0
	 g7KXq3ZRWXIRcQ6D9x6ee+pLiRpA3AsBaxED0aWi2zQrQTQLKZUpdlhi6p+1xGwepPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C1+r45r1iV4lm1iVTIIJkwtkv+3NlxnWQwIlVbnHs60=;
	b=l4Y32rpBgjM5SDrBwZ3AKSHKN8rcBtsy8QyhuxTuYygof22UgZkP3kUTWwhlmDI6V6CI
	 P47/vd4T/+rRbU0+BPBVRMdcVtL2N/QMuVL+d5OCJaGenqWgbs8hzhk1Cccb9+XgWYqrD
	 Pxw8PmmAVzdeiKC7yaqys2ZNDmdYYObS6iBTLhISEb96isAdIpgN47tgXBHHP0EQb/lUn
	 mdrHYp/iSwKFwpfyex+9JSTwgwVL4CtXM61jIco81LuV+mx2C72EQtUegIj5bq6/CiTp7
	 l2maVPERFXT3hgFrUOVOVX9YFfN+zp3obFbqBAL+9G9dV19YqgQNiVuKFTb3HkpaU0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qy+mfg9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC18606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qy+mfg9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A21C1F00936;
	Mon,  7 Dec 2026 21:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677902;
	bh=C1+r45r1iV4lm1iVTIIJkwtkv+3NlxnWQwIlVbnHs60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qy+mfg9LOqNSjecNgt417BeqeuKZYOW7BcfjmvB3QIWynD1In1RLJWgMRg4jmK66H
	 O1v9SMJOrrzjBxCQCXb6xHCHqijSRUUZqcD9mAnMHa/TVrkjqRSJYwstr/Tcmrw22H
	 wldOs8jVTBd1InJNDbavZhBfFU8jV4mH1twAUmut4szSoexN09U38GfRqTniLZo6dL
	 ASB8ym/pXe3mEFOyWBHo0DrE+BEVIgfc9/HD7RfF76gQYyRfL66hrYAgyQ/2NeXDPd
	 iBuJqBmuM52ijuV3TrQOAWSpWiJsyjSnyKcHY7FLgWCnFnHRyzz68STlcd3ODRnexu
	 4tN8kDiLXt2YA==
Message-ID: <sashiko-outbox-255121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/40] timekeeping: Maintain conversion parameters
 between auxiliary and the system monotonic clock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-17-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-17-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:11:42 +0000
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
- [High] timekeeping: unbounded NOHZ idle deferment exceeds 180s aux
  conv limit
- [Medium] timekeeping: unprotected clock_was_set_seq increment for aux
  clocks
- [Medium] timekeeping: stale aux conversion parameters in
  timekeeping_resume()
- [Medium] timekeeping: tk_aux_update_core_mono_conv() runs under
  aux_tkd->seq
- [Medium] timekeeping: tk_aux_update_core_mono_conv() skips update on
  TK_ADV_FREQ
- [Low] timekeeping: missing linux/bitops.h include in
  timekeeping_types.h
- [Low] timekeeping: uninitialized tk_aux_mono_conv in aux_clock_test
  mono_conv()
--

commit 517866e66304cabf9ea8b7cced4a3837b994764b
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Maintain conversion parameters between auxiliary and the syste=
m monotonic clock

This commit adds auxiliary-to-monotonic conversion parameters, a validity
bitmap, and a sequence counter to struct tk_clock_offsets, and updates them
from timekeeping_update_from_shadow() when needed.

> diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeepin=
g_types.h
> index f4212ac234038..790eef8eeff19 100644
> --- a/include/linux/timekeeping_types.h
> +++ b/include/linux/timekeeping_types.h
> @@ -3,6 +3,7 @@
>  #define _LINUX_TIMEKEEPING_TYPES_H
> =20
>  #include <linux/types.h>
> +#include <uapi/linux/time.h>

[ ... ]

> @@ -25,24 +26,32 @@ struct tk_aux_mono_conv {
>  	ktime_t			offs_real;
>  	ktime_t			offs_boot;
>  	ktime_t			offs_tai;
> +	DECLARE_BITMAP(conv_aux_valid, __TK_POSSIBLE_AUX_CLOCKS);
> +	struct tk_aux_mono_conv	conv_aux[__TK_POSSIBLE_AUX_CLOCKS];
>  };

[Severity: Low]
Does this header need #include <linux/bitops.h> for DECLARE_BITMAP()?
DECLARE_BITMAP() expands to BITS_TO_LONGS(), which is defined in
linux/bitops.h rather than linux/types.h, so compiling timekeeping_types.h
standalone or before linux/bitops.h fails.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 167c0e29e9f8e..5f4c707e2dc05 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c

[ ... ]

> @@ -262,6 +263,84 @@ ktime_t ktime_aux_to_mono(const struct tk_aux_mono_c=
onv *c, ktime_t aux)

[ ... ]

> +	if (clock_was_set) {
> +		/* When the clock was set or enabled, the existing parameters are wron=
g. */
> +		do_update =3D true;
> +
> +	} else if (ktime_sub(mono_now, mono_conv->mono_base) > TK_AUX_MONO_CONV=
_MAX_DELTA_NS / 2) {
> +		/*
> +		 * The conversions are only accurate in a limited range around mono_ba=
se.
> +		 * Make sure the base time is not too old for this to become an issue.
> +		 * Checking this for the monotonic clock delta is sufficient,
> +		 * as the auxiliary clock delta can not be much larger.
> +		 */
> +		do_update =3D true;

[Severity: High]
Can NO_HZ idle deferment leave mono_conv->mono_base older than
TK_AUX_MONO_CONV_MAX_DELTA_NS (180s)?

tk_aux_update_core_mono_conv() is only refreshed periodically via
update_wall_time() -> tk_aux_advance(), and timekeeping_max_deferment()
returns tk->tkr_mono.clock->max_idle_ns without capping it when
aux_timekeepers is non-empty.  For 64-bit clocksources,
__clocksource_update_freq_scale() allows up to 600s, yielding max_idle_ns
values of 300-600s.

When a CPU wakes from an idle period over 180s and an hrtimer runs before
tick_sched_timer() -> update_wall_time() refreshes conv_aux[],
ktime_mono_to_aux() trips lockdep_assert(mono_delta <=3D
TK_AUX_MONO_CONV_MAX_DELTA_NS) and past ~275s (even without frequency skew)
overflows delta * conv_mult in tk_aux_mono_conv_mul_shr_ns(), corrupting
the converted timestamp and causing premature or missed auxiliary hrtimer
expirations.  Should timekeeping_max_deferment() cap deferment to
TK_AUX_MONO_CONV_MAX_DELTA_NS / 2 while any auxiliary clock is active?

> +	} else {
> +		/*
> +		 * The scaled math used in the conversion of the timestamp deltas is i=
mprecise.
> +		 * For larger deltas the error also becomes larger. To avoid the error=
s becoming
> +		 * observable for the user, update the conversion parameters when the =
deviation
> +		 * becomes too big.
> +		 */
> +		deviation =3D ktime_sub(ktime_mono_to_aux(mono_conv, mono_now), aux_no=
w);
> +		do_update =3D abs(deviation) >=3D TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS;
> +	}
> +
> +	if (!do_update)
> +		return;

[Severity: Medium]
Does this skip updating tk_offsets.conv_aux[] when a clock's frequency is
adjusted via clock_adjtime() or adjtimex()?

__do_adjtimex() applies frequency changes through
__timekeeping_advance(tkd, TK_ADV_FREQ) -> timekeeping_update_from_shadow(t=
kd,
0).  Because timekeeping_apply_adjustment() keeps aux_now continuous across
the multiplier change, deviation is near zero (below
TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS), so do_update evaluates to false and
conv_aux[] retains the old multiplier; core clock frequency adjustments in
do_adjtimex() likewise do not refresh conv_aux[].

Once auxiliary hrtimers use these parameters, arming a CLOCK_AUX timer after
slowing the clock (for example via ADJ_TICK) can program and expire the tim=
er
early using the stale rate, before CLOCK_AUX reaches the requested time.
Note that follow-up commit "timekeeping: Update the auxiliary to monotonic
clock conversion parameters on frequency change" increments mult_was_set_seq
after __timekeeping_advance(tkd, TK_ADV_FREQ) rather than before it, so
tk_aux_update_core_mono_conv() still skips the update during clock_adjtime(=
),
and matching core and auxiliary frequency changes before the next tick make
their mult_was_set_seq values equal again.

> +	clock_valid =3D aux_tk->clock_valid;
> +
> +	if (clock_valid) {
> +		updated_mono_conv =3D *mono_conv;
> +		/* Perform the divisions outside of the tk_core.seq critical section. =
*/
> +		tk_aux_capture_mono_conv(&updated_mono_conv,
> +					 mono_now, mono_mult, aux_now, aux_mult);
> +	}

[Severity: Low]
Here updated_mono_conv is initialized from *mono_conv before calling
tk_aux_capture_mono_conv(), but does mono_conv() in
kernel/time/aux_clock_test.c (from commit "timekeeping: Add a test for
auxiliary to monotonic clock conversions") pass an uninitialized struct
tk_aux_mono_conv?

mono_conv() declares struct tk_aux_mono_conv conv on the stack without
initializing it and passes it to setup_aux_mono_conv() ->
tk_aux_capture_mono_conv(), which reads conv->mono_mult and conv->aux_mult
to decide whether to compute the conversion multipliers.  This is an
uninitialized read (KMSAN failure) and skips computing the multipliers if t=
he
stack bytes happen to match.  Zero-initializing conv fixes it.

[ ... ]

> @@ -1076,6 +1159,7 @@ static void timekeeping_update_from_shadow(struct t=
k_data *tkd, unsigned int act
>  		tk_offsets.offs_tai =3D tk->offs_tai;
>  	} else {
>  		vdso_time_update_aux(tk);
> +		tk_aux_update_core_mono_conv(tk, action & TK_CLOCK_WAS_SET);
>  	}

[Severity: Medium]
Does tk_aux_update_core_mono_conv() need to run inside
write_seqcount_begin(&tkd->seq) in timekeeping_update_from_shadow()?

It only reads shadow timekeeper state protected by tk_core_lock and updates
tk_offsets under tk_core.seq without modifying tkd->timekeeper.  Running it
inside aux_tkd->seq blocks concurrent CLOCK_AUX readers (ktime_get_aux(),
ktime_get_snapshot_id()) across a second tk_clock_read(&core_tk->tkr_mono) =
on
every tick per active auxiliary clock (after __timekeeping_advance() already
read the clocksource), two 64-bit div_u64() divisions in
tk_aux_capture_mono_conv(), and the nested tk_core.seq write critical
section.  On slower clocksources such as HPET or ACPI PM timer, the extra
hardware reads also extend IRQ-disabled tk_core_lock hold time across up to
MAX_AUX_CLOCKS clocks per tick.

>  	if (action & TK_CLOCK_WAS_SET)

[Severity: Medium]
For auxiliary timekeepers, is tk_offsets.clock_was_set_seq++ right after
this line now racing with lockless tk_core.seq readers?

When timekeeping_update_from_shadow() runs for an auxiliary clock with
TK_CLOCK_WAS_SET, tkd->seq is aux_tkd->seq and tk_core.seq was already
released inside tk_aux_update_core_mono_conv().  Because clock_was_set_seq
and clock_aux_conv_seq share the 64-bit union tk_offsets.clock_seq,
incrementing clock_was_set_seq outside tk_core.seq races with
ktime_get_update_offsets_now():

CPU0 (aux clock set)             CPU1 (hrtimer_interrupt)
timekeeping_update_from_shadow()
  write_seqcount_begin(&aux->seq)
  tk_aux_update_core_mono_conv()
    write_seqcount_begin(&tk_core.seq)
    tk_offsets.clock_aux_conv_seq++
    write_seqcount_end(&tk_core.seq)
                                 ktime_get_update_offsets_now()
                                   read_seqcount_begin(&tk_core.seq)
  tk_offsets.clock_was_set_seq++
    <-- outside tk_core.seq
                                   if (clock_seq !=3D tk_offsets.clock_seq)
                                     *tko =3D tk_offsets; <-- data race
                                   read_seqcount_retry(&tk_core.seq)
  write_seqcount_end(&aux->seq)

On 32-bit architectures (or if accesses are split), CPU1 can observe a torn
64-bit clock_seq without read_seqcount_retry(&tk_core.seq) retrying.  On all
architectures this causes a KCSAN data race, splits one auxiliary update in=
to
two sequence transitions, and spuriously advances core clock_was_set_seq
(which ktime_get_snapshot_id() and get_device_system_crosststamp() also read
under tkd->seq).

[ ... ]

> @@ -3235,7 +3319,7 @@ void do_timer(unsigned long ticks)
>   *
>   * Returns current monotonic time and updates the offsets if the sequence
>   * numbers in @tko and tk_offsets differ. The latter are updated when th=
e clock
> - * was set.
> + * was set or when the AUX clock conversion parameters have changed.
>   *
>   * Called from hrtimer_interrupt() or retrigger_next_event()
>   */

[Severity: Medium]
Can timekeeping_resume() leave tk_offsets.conv_aux[] stale when
retrigger_next_event() runs on resume?

With a CLOCK_SOURCE_SUSPEND_NONSTOP clocksource (such as ARM64 arch_timer or
nonstop x86 TSC), CLOCK_MONOTONIC is paused across suspend while active
auxiliary clocks keep advancing relative to their pre-suspend cycle_last.
timekeeping_resume() calls timekeeping_update_from_shadow(&tk_core,
TK_CLOCK_WAS_SET) without refreshing conv_aux[], then immediately calls
tick_resume() -> tick_resume_local() -> hrtimers_resume_local() ->
retrigger_next_event().  That copies the pre-suspend mono_base and aux_base
(stale by the suspend duration) and misprograms pending auxiliary hrtimers
until a later tick runs update_wall_time() -> tk_aux_advance().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D17
