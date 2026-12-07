Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678991;
	b=iLILlm/UcUykkxH/3IP7Q0kCEl46jGlf4fEwLb2Z8zVj4mNrPAf62QbqgkTzqXxjW3Hy
	 gabulDHIFS0Pytyf8jAOO5QvYvKhJWfcW4daXZjs84PMm/89g8gdSlOBQKA3El/mP1/XI
	 WTMWRkY0WjRByCtw633vf5CXRM0OVtzdytOl6GMkWMFbyqbBVPG7H2Unc4S5LHGpxrRP7
	 6Yreh5dpN0GneNru7Qu3qAHjNAzjK8VsOhnJOvYFtCPjgxOsXCx4D8Ntics9U//BLQ89E
	 06PkBKiqID5EweR9e+hfwp24aXOUcQzVxR2VuDFFfBCv7psZfN2edb7sJnCW7tXgSZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oEnpz8i5x3cMstpbE3fNqzacqvw6K6BWEmuImaic5IA=;
	b=hPuGkgoaxW7v8WXArHSPE+XhX8850oVNyKG80Z+po5J2lNodvA9rvb8HXs0HcqWR7h9/
	 Z7DZ7PnGO8Z6BjCiXoLI0ecafrAMtY6xxO0YSG8+BaEXDG/gF60UXyLkgYSBtp1YW0kzc
	 HCDIdm07MEROA4DJpgW3p3OQf1umu5G/dC82BDvQPQlIne+hIo5TqAyhSzpx3biy6euM/
	 d48bjbhyWgzuR6i+S4i+DW1TtAz0M3L3dQRI56aphqb7F29fHf3x0LKlWJLSr7uWHxGC0
	 zHNGADTKHY+ML5gRJygYqaHLDas1uqOgnpO7CklXu2by2A7ohhyQ5KkoqEfCIQC1sgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bqgWMq/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9D7606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqgWMq/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD941F00A13;
	Mon,  7 Dec 2026 21:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678990;
	bh=oEnpz8i5x3cMstpbE3fNqzacqvw6K6BWEmuImaic5IA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bqgWMq/zaUs0TI+trpIk/Un2bg9cjt4hxGpERyx0e/aU8Yuv3vUoFGTlXJOtlZsJH
	 uGvWOIMX1k+3+b+Kc2CH/FvAs48SuE+mGq+q2Ueqrvh/QNpVpNJOe4PLtW9GvaYk3I
	 s+CPMlu4YN/QJD0oJXI3IhtCEN1yGr7sh22Q0G0CMw93c04Gv4c3JgJ91Kg0iH5/i4
	 Z8bCRdgzHCQ8hq2aPPASuc4FuqSWWLboa6XbE65yHaVklZNPTBcIonWzuAh0UPNxVj
	 eBO+kiZFDTwUxGwpJTVszxGWbo5MV1KYiIfRQzM3FTffpKvvfSFhrei+VDre3zsQu/
	 VmhL+XFAG2vjQ==
Message-ID: <sashiko-outbox-255164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/40] timekeeping: Update the auxiliary to monotonic
 clock conversion parameters on frequency change
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-19-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-19-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:29:50 +0000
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
- [Medium] timekeeping: mult_was_set_seq collides between core and aux
  clocks
- [Medium] timekeeping: mult_was_set_seq incremented after
  __timekeeping_advance()
- [Medium] timekeeping: tk_aux_update_core_mono_conv() skips
  mult_was_set_seq sync
- [Medium] timekeeping: non-adjtimex multiplier updates skip
  mult_was_set_seq
- [Medium] timekeeping: data race on tk_offsets.clock_was_set_seq for
  aux clocks
--

commit 89daa23300690dc8305cac061a0f10c7759dc67a
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Update the auxiliary to monotonic clock conversion parameters =
on frequency change

This commit adds a mult_was_set_seq counter to struct timekeeper,
incremented in __do_adjtimex(), so tk_aux_update_core_mono_conv()
recalculates the auxiliary-to-monotonic conversion parameters when either
clock has its multiplier changed.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 06e3e515c277c..5935ed69fe850 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -310,6 +310,11 @@ static void tk_aux_update_core_mono_conv(struct time=
keeper *aux_tk, bool clock_w
>  		 */
>  		do_update =3D true;
> =20
> +	} else if (aux_tk->mult_was_set_seq !=3D core_tk->mult_was_set_seq) {
> +		/* The core or auxiliary timekeeper had its multiplier changed explici=
tly. */
> +		do_update =3D true;
> +		aux_tk->mult_was_set_seq =3D core_tk->mult_was_set_seq;
> +
>  	} else {

[Severity: Medium]
Can independent increments of mult_was_set_seq on core_tk and aux_tk
collide and silently drop multiplier updates?

Starting from core_tk->mult_was_set_seq =3D=3D aux_tk->mult_was_set_seq =3D=
=3D N,
an auxiliary adjustment in __do_adjtimex() increments aux_tk to N + 1, and
a core adjustment before the next tick increments core_tk to N + 1.  On
the next tick, tk_aux_update_core_mono_conv() sees (N + 1) =3D=3D (N + 1) a=
nd
skips updating tk_offsets.conv_aux until drift reaches 25 ns or half of
TK_AUX_MONO_CONV_MAX_DELTA_NS elapses.

Moving the increment before __timekeeping_advance() fails in the opposite
order (core then aux), because aux_tk->mult_was_set_seq cannot act as both
a cached snapshot of core_tk and an independent counter.  Tracking core
and auxiliary changes separately would avoid the collision.

[Severity: Medium]
Should aux_tk->mult_was_set_seq also be synced to core_tk->mult_was_set_seq
when the clock_was_set or base-age branches trigger do_update?

Those earlier branches already refresh tk_offsets.conv_aux with the
current multipliers, but leave aux_tk->mult_was_set_seq stale.  If aux_tk
was ahead of core_tk (for example after aux_clock_adj() followed by
aux_clock_set()), the next core adjustment increments core_tk to match it
and is silently missed.

Conversely, if core_tk was already ahead, the stale sequence forces a
redundant conversion update and tk_core.seq write lock on the next tick.

[Severity: Medium]
In timekeeping_update_from_shadow(), does incrementing
tk_offsets.clock_was_set_seq for an auxiliary clock race with readers
holding only tk_core.seq?

Since commit "timekeeping: Move the clock_was_set sequence into
tk_clock_offsets", clock_was_set_seq lives in the global tk_offsets
(unioned with clock_seq) and is protected by tk_core.seq.  For auxiliary
clocks, timekeeping_update_from_shadow() only holds aux_tkd->seq after
tk_aux_update_core_mono_conv() releases tk_core.seq:

CPU0                                 CPU1
timekeeping_update_from_shadow(...)
  write_seqcount_begin(&aux_tkd->seq)
  tk_aux_update_core_mono_conv()
    write_seqcount_begin(&tk_core.seq)
    ...
    write_seqcount_end(&tk_core.seq)
                                     ktime_get_update_offsets_now()
                                       read_seqcount_begin(&tk_core.seq)
  tk_offsets.clock_was_set_seq++       if (clock_seq !=3D tk_offsets.clock_=
seq)
    <-- data race on tk_offsets

This causes a data race on tk_offsets and can produce torn 64-bit
clock_seq reads on 32-bit architectures in ktime_get_update_offsets_now(),
leading to missed or inconsistent offset copies.  ktime_get_snapshot_id()
and get_device_system_crosststamp() also read tk_offsets.clock_was_set_seq
under their own tkd->seq rather than the writer's seqcount.

[ ... ]

> @@ -3530,6 +3535,8 @@ static int __do_adjtimex(struct tk_data *tkd, struc=
t __kernel_timex *txc,
>  		if (!aux_clock)
>  			tick_nohz_claim_do_timer();
>  		result->clock_set |=3D __timekeeping_advance(tkd, TK_ADV_FREQ);
> +		if (IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
> +			tks->mult_was_set_seq++;
>  	}

[Severity: Medium]
Does incrementing tks->mult_was_set_seq after __timekeeping_advance()
leave conversion parameters stale and shadow_timekeeper out of sync with
tkd->timekeeper?

Inside __timekeeping_advance(tkd, TK_ADV_FREQ),
timekeeping_update_from_shadow() runs tk_aux_update_core_mono_conv() and
copies shadow_timekeeper to tkd->timekeeper before the increment runs.
clock_adjtime() on an auxiliary clock therefore returns with stale
conversion multipliers in tk_offsets.conv_aux until a later tick.

Because shadow_timekeeper.mult_was_set_seq is left ahead of
tkd->timekeeper.mult_was_set_seq, any failing do_settimeofday64() or
__timekeeping_inject_offset() that calls timekeeping_restore_shadow()
overwrites and loses the increment.

In addition, if an auxiliary adjustment follows a core adjustment before
the next tick, tk_aux_update_core_mono_conv() already captures both
multipliers and syncs mult_was_set_seq, so the post-advance increment
forces a redundant conversion update on the next tick.

[Severity: Medium]
Do non-adjtimex multiplier changes in timekeeping_adjust() bypass
mult_was_set_seq?

second_overflow() decays and ends active ADJ_OFFSET and ADJ_ADJTIME slews
at second boundaries, stepping skew_delta back to zero (up to 500 ppm)
without calling __do_adjtimex().  hardpps() frequency and skew updates,
TK_CLEAR_NTP slew cancellations, and err_drain changes also alter
tkr_mono.mult without touching mult_was_set_seq.

tk_offsets.conv_aux then remains stuck on the old skewed multiplier until
drift reaches 25 ns or half of TK_AUX_MONO_CONV_MAX_DELTA_NS elapses.
Tracking multiplier changes inside timekeeping_adjust() before
timekeeping_update_from_shadow() would cover all of these paths uniformly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D19
