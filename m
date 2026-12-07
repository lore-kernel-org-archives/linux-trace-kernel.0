Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674507;
	b=yCjkovYfnBHuoGEKz9YzsK8HPf8ITEpL4S9vVteOpQKz+ae6KETUdMn94ZAjYWUewYxc
	 5GBnEGI7lacgw0lHUuzjFXtxoAPxsykAEomUjS1GRG38F3+Naxoxiy9y4NgfQO+2Nwzt9
	 HXH9e6Z5vv9sopEuAi9cQXPX4htktqoRELBtysesjeJ6XYqsAP9simVlK+oTGr2GBOjoO
	 0yMvk+8qPEHpua02sJACTTh7QsTfVHCyUSvZHfL9Km2uZyYxPjr4FxlfMHM0IbLlNI+bG
	 E+S2LuHz7skvcIUXyMnCgH+UAgPF2Qfv9N7dmHgkSh2dIwCTuBShahB5mE9lOAnupUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tIIaYr5bVi6AxoAB/FqTBaXBin5Nsvh6jb6p9efEBVo=;
	b=qdkAFt++oG6Icy98WyaA197VYraJkY6+L9yuTsOJlayrLwjdJ6PAwOuW1AXuOB8+utgX
	 OegoUM5jUyZS+NfQ/p+i2jKUeX2+zzwoOrOztFCZMKGH86X9ueE/5RTeyHx08FeljKQG2
	 cnVjN40lXFcmTa/xbRLKo8Om+nY5OXI7DHK76qDf89ZYqQoy7VKzaSs/wylkFZtak+Jxn
	 /87prxvBCaQGYsXgAPSJjWKqPuK3Zx+9lufC5sjc4vNEFfac+Z+kirjgVbKih9RibK1c8
	 R2mftqe1zGkjPeJD3BEV9qL393sTTOllfoJjiKDYfcJjy5Q+zAW2t1ZetnmjNqwVq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOiueGz4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE7C606A333
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOiueGz4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E97C71F00A07;
	Mon,  7 Dec 2026 20:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674507;
	bh=tIIaYr5bVi6AxoAB/FqTBaXBin5Nsvh6jb6p9efEBVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mOiueGz4Tp1znE6G2C3QLUpUyPPlAVziOKqsDP0wCJG0FfIJp1vq1B48LABygtmKn
	 r4ZF3B5btBa27dlf7cRZ2k/OvSosUoT4+NDvMUXDRmtGVqH0ycZTXb3GEqY6ErvokK
	 GgAK/FNPMaDwsTO0NF4+SV+b/QyGFg8/vdeinL7h47UIQJOBpTLMNYf/2L0EmNih1a
	 wZ0HcNKJ6vXrx+E9L1M2IrhuO3CDXE6SYPf1ljkaQ+d6Co+Q8B58Y8IF73IPQMwLU7
	 c69RXgdQOZXPBvs92THKTsGNX/0GKA+dhw35j2razljlhZHCDvaKF7Zj2h4KLf+5+b
	 L+jCEu68d8Awg==
Message-ID: <sashiko-outbox-254986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/40] timekeeping: Add facilities to convert between
 monotonic and auxiliary clock timestamps
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-14-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-14-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:15:06 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] timekeeping: downward rounding in ktime_aux_to_mono() causes
  hrtimer retries
- [Medium] timekeeping: off-by-one in tk_aux_mono_conv_mul_shr_ktime()
  negative path
- [Medium] timekeeping: u64 overflow in tk_aux_mono_conv_mul_shr_ns()
  under NTP slew
- [Low] timekeeping: misuse of lockdep_assert() for arithmetic bounds
  checks
- [Low] timekeeping: stale function name and wrong shift exponent in
  conversion comment
--

commit 964f2234363b4b3a634bafbfd1523a2f8e2afcc1
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Add facilities to convert between monotonic and auxiliary cloc=
k timestamps

This commit adds struct tk_aux_mono_conv and scaled-math conversion
helpers ktime_mono_to_aux() and ktime_aux_to_mono() to convert timestamps
between CLOCK_MONOTONIC and auxiliary clocks.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 8421502cde344..328b3f17a768d 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -71,6 +71,192 @@ static inline bool tk_get_aux_ts64(unsigned int tkid,=
 struct timespec64 *ts)
>  }
> =20
>  static inline struct tk_data *aux_get_tk_data(clockid_t id);
> +
> +/*
> + * We need to convert between auxiliary and monotonic clock timestamps.
> + *
> + * ktime_mono_to_aux() and ktime_aux_before_mono_and_convert() utilize c=
onversion

[ ... ]

> + * For the chosen shift value of 26, this gives the following bounds:
> + *
> + * conv_mult_max =3D 1.5 << 26 =3D 0x6000000
> + * conv_range_max =3D (U64_MAX ns) / conv_mult_max =3D ~183s
> + * conv_error =3D 1 / (1 << 24) =3D ~1.4e-8
> + * conv_range_max_error =3D ~2.7us

[Severity: Low]
Two small inaccuracies in this comment: ktime_aux_before_mono_and_convert()
does not exist (this should be ktime_aux_to_mono()), and conv_error lists
1 / (1 << 24) instead of 1 / (1 << 26) to match TK_AUX_MONO_CONV_SHIFT and
the ~1.4e-8 value.

[ ... ]

> +#define TK_AUX_MONO_CONV_SHIFT			26
> +#define TK_AUX_MONO_CONV_MAX_DELTA_NS		(180LL * NSEC_PER_SEC)

[ ... ]

> +static __always_inline
> +u64 tk_aux_mono_conv_mul_shr_ns(u64 delta, u32 conv_mult)
> +{
> +	lockdep_assert(delta <=3D TK_AUX_MONO_CONV_MAX_DELTA_NS);
> +
> +	return (delta * conv_mult) >> TK_AUX_MONO_CONV_SHIFT;
> +}

[Severity: Medium]
Can delta * conv_mult overflow u64 here when NTP phase slew is active?

At delta =3D 180 s, the product overflows whenever other_mult / this_mult
exceeds ~1.5271.  timekeeping_adjust() folds NTP phase slew into
tk->tkr_mono.mult without clamping to clock->mult +- clock->maxadj, only
emitting a printk_once() warning.

Opposing ADJ_TICK (+-10%) and ADJ_OFFSET phase slew (+-12.5% at
ADJ_TIMECONST =3D 0) reach a ratio of ~1.58, and under CONFIG_NTP_PPS a
PPS phase slew alone reaches +-50% (ratio 2.0 with default ADJ_TICK).

When ktime_aux_to_mono() clamps a far-future auxiliary timer to 180 s,
the wrapped product yields a monotonic timestamp near mono_base,
programming the clockevent far too early and breaking timer ordering.

> +
> +static __always_inline
> +ktime_t tk_aux_mono_conv_mul_shr_ktime(ktime_t delta, u32 conv_mult)
> +{
> +	if (delta >=3D 0)
> +		return tk_aux_mono_conv_mul_shr_ns(delta, conv_mult);
> +
> +	/*
> +	 * The converted time is expected to be rounded down due to the scaled =
math.
> +	 * Due to the negation, a rounded down value will now be effectively ro=
unded up.
> +	 * Correct for this by subtracting 1.
> +	 */
> +	return -tk_aux_mono_conv_mul_shr_ns(-delta, conv_mult) - 1;
> +}

[Severity: Medium]
Does subtracting 1 unconditionally here over-correct by -1 ns whenever
(-delta) * conv_mult is an exact multiple of 1 << TK_AUX_MONO_CONV_SHIFT?

When mono_mult =3D=3D aux_mult, tk_aux_calc_conv_mult() returns exactly
1 << TK_AUX_MONO_CONV_SHIFT, so the shift drops no fractional bits on
any negative delta.  delta =3D -1 then converts to -2 while delta =3D 0
converts to 0, creating a 2 ns discontinuity across base.

For conv_mult > 0, subtracting 1 from the product before shifting (as in
ns_to_timespec64()) avoids the extra -1 ns when the remainder is zero.

[ ... ]

> +ktime_t ktime_mono_to_aux(const struct tk_aux_mono_conv *c, ktime_t mono)
> +{
> +	ktime_t aux_delta, mono_delta;
> +
> +	mono_delta =3D ktime_sub(mono, c->mono_base);
> +
> +	lockdep_assert(mono_delta >=3D -TK_AUX_MONO_CONV_MAX_DELTA_NS);
> +	lockdep_assert(mono_delta <=3D TK_AUX_MONO_CONV_MAX_DELTA_NS);

[Severity: Low]
Should these range checks (and the duplicate one in
tk_aux_mono_conv_mul_shr_ns()) use WARN_ON_ONCE() instead of
lockdep_assert()?

lockdep_assert() expands to non-once WARN_ON(debug_locks && !(cond)), so
it is disabled when CONFIG_LOCKDEP is off or debug_locks is cleared, and
can emit repeated warnings from hrtimer_interrupt() on an out-of-range
delta.

[ ... ]

> +ktime_t ktime_aux_to_mono(const struct tk_aux_mono_conv *c, ktime_t aux)
> +{
> +	ktime_t aux_delta, mono_delta;
> +
> +	aux_delta =3D ktime_sub(aux, c->aux_base);

[ ... ]

> +	aux_delta =3D clamp(aux_delta, -TK_AUX_MONO_CONV_MAX_DELTA_NS, TK_AUX_M=
ONO_CONV_MAX_DELTA_NS);
> +
> +	mono_delta =3D tk_aux_mono_conv_mul_shr_ktime(aux_delta, c->aux_to_mono=
_conv_mult);
> +
> +	return ktime_add(c->mono_base, mono_delta);
> +}

[Severity: High]
Does downward rounding in both tk_aux_calc_conv_mult() and
ktime_aux_to_mono() create a dead-zone that triggers hrtimer_interrupt()
retries and false hang detection?

Both multipliers are truncated by div_u64() and both conversions round
down on the right-shift.  Whenever mono_mult !=3D aux_mult and the division
is inexact, ktime_mono_to_aux(c, ktime_aux_to_mono(c, T_aux)) < T_aux for
future expirations.

For example, at 1 ppm (mono_mult =3D 1000000, aux_mult =3D 1000001) and
T_aux =3D 100 s, this opens a ~1.5 us window where hrtimer_update_next_even=
t()
sees expires_next < now while __hrtimer_run_queues() still sees
basenow < softexpires.  hrtimer_interrupt() then retries and sets
cpu_base->hang_detected, causing hang-backoff delays in hrtimer_rearm().

Rounding aux_to_mono_conv_mult and the shift in ktime_aux_to_mono()
upward would keep ktime_mono_to_aux(c, ktime_aux_to_mono(c, T_aux)) >=3D
T_aux for in-range future expirations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D14
