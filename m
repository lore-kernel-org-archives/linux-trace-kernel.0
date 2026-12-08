Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691255;
	b=lE1tq4p4fp3KBiGTSiCUlnkXi3kWcEqPX/CnhfJDjsZw5j9Df6TDwgINs5iIRW1h3GNY
	 I5a8MHbyuysE6IBubP1Onzn47vT4h8EeVquy48os2zgAhRgrdXTruOANQELnJT/GI26Zy
	 3oY4Lh19gpP0roQwv58DAZnIQCD5hJ4vWdebfgLNwix57SvJr5GRI9w4wfp74JkMjdHhr
	 Uu3EUrwPoVyB8IvCscm55RzCVTtsciHsYLsVwRtbiDaempM9hWo2OAkF3ltkUzBFJ8zZZ
	 1/z4+b/xGE/UIWgfVwEkmFtU4iwtbeFNQ/wdRuoCTjpEYxLeTYnMerR/ARaXJ4y/ENQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=STGM4Xk3eF3v1UoPRKtWXPC3xDmjn1IgmHj1iBb7T+0=;
	b=kJq2bPkaQrFXl9eLi/sZDPaPnwq4RdTvGAE7xMDBUQZ+TzWJbnkvm2FKro8kuFbLBWnq
	 tvMygxWrUzRXtimJ/s7cGOxoia15xrmuZNWLBxN/QNforU6cDddCM/utyU/045OdtAUj8
	 gKvF1MbMyMJ8KNIbK4mHThM1n0h0PO1UfFjhBOQvGAhVuG7jVhC6yadF3ko+Ua7l5h6BC
	 mybYuG4e4K+7NDw2QX7kdROw5LN4+ydButKnffaemOYRdgIj9IqW4Aid+kkBrcaGbLHGX
	 MVRfKeOtOK2a/B9HiUylzHvWH71Pd6ih4cd58uYF/coLy/oskjqRHIJKsRwQF/WRB/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9G07jhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F22D606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9G07jhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70761F00A21;
	Tue,  8 Dec 2026 00:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691255;
	bh=STGM4Xk3eF3v1UoPRKtWXPC3xDmjn1IgmHj1iBb7T+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R9G07jhy0G3euwilwEmXB/WOe3h6IUDwwHAX+g/qjW285x7QGVwHpRPnP2GmAdDH+
	 LCGmXOK9yOVlzsS/q7zSLm5tc4pUImXhL3aFkE8BX/gdB1N9G3sbGZlbwmXk+5JbCC
	 JhkHrSMSXNpmXy6HviNwpf7dbT+xdfXQ5bb6Wng2e/ptlr4DRTKpqBIVSN4Q/X6zmZ
	 vUtTWZIAKU4FTL/Wwa7+lMhEuaoMGJ28jS7FKvYFKVF9LdUcZe6jNR/3WM152TSHHx
	 wn31s/Of1Kk3bDq9wRiwDRUMMwKWK1j/6spy8kGkNGrr6OpuPfcRysISV/7dgqmHkq
	 dg10VUCv/Wbnw==
Message-ID: <sashiko-outbox-255498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 34/40] timer_list: Add auxiliary clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-34-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-34-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:54:14 +0000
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
- [Medium] timer_list: out-of-range ktime_mono_to_aux() conversion in
  base_now()
- [Medium] timer_list: unlocked reads of disabled_bases and
  aux_mono_conv in print_base()
- [Medium] hrtimer: uninitialized or stale disabled_bases and tk_offsets
  on CPU bring-up
- [Low] timer_list: Timer List Version not bumped after auxiliary clock
  format change
- [Low] scripts/gdb: timerlist.py dereferences offset union for
  auxiliary clock bases
--

commit 075226b5692eb2d313df69715b87b607553e4632
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timer_list: Add auxiliary clock support

This commit updates print_base() in kernel/time/timer_list.c to format
auxiliary clock conversion parameters and compute auxiliary clock base
timestamps via ktime_mono_to_aux().

> diff --git a/kernel/time/timer_list.c b/kernel/time/timer_list.c
> index ecea9cd6fcf22..fd2fedcf0e359 100644
> --- a/kernel/time/timer_list.c
> +++ b/kernel/time/timer_list.c
> @@ -95,6 +95,18 @@ static void print_active_timers(struct seq_file *m, st=
ruct hrtimer_clock_base *b
>  	raw_spin_unlock_irqrestore(&base->cpu_base->lock, flags);
>  }
> =20
> +static ktime_t base_now(const struct hrtimer_clock_base *base, ktime_t m=
ono_now)
> +{
> +	if (clockid_is_aux_clock(base->clockid)) {
> +		if (hrtimer_base_is_disabled(base))
> +			return KTIME_MAX;
> +
> +		return ktime_mono_to_aux(base->aux_mono_conv, mono_now);

[Severity: Medium]
Can base_now() call ktime_mono_to_aux() with a delta exceeding
TK_AUX_MONO_CONV_MAX_DELTA_NS (180 seconds)?

tk_aux_update_core_mono_conv() refreshes the global conversion every
90 seconds without calling clock_was_set(), so a NOHZ-idle CPU does not
run hrtimer_update_base() and its aux_mono_conv->mono_base can lag more
than 180 seconds behind mono_now.

Because print_base() calls base_now() for every online CPU, reading
/proc/timer_list then triggers the lockdep_assert() checks in
ktime_mono_to_aux() and overflows the 64-bit multiplication in
tk_aux_mono_conv_mul_shr_ns(), corrupting relative expiry times.

[ ... ]

> @@ -103,11 +115,23 @@ print_base(struct seq_file *m, struct hrtimer_clock=
_base *base, ktime_t now)
> =20
>  	SEQ_printf(m, "  .resolution: %u nsecs\n", hrtimer_resolution);
>  #ifdef CONFIG_HIGH_RES_TIMERS
> -	SEQ_printf(m, "  .offset:     %lld nsecs\n",
> -		   (long long) *base->offset);
> +	if (clockid_is_aux_clock(base->clockid)) {
> +		bool enabled =3D !hrtimer_base_is_disabled(base);

[Severity: Medium]
Can hrtimer_base_is_disabled() treat disabled auxiliary clocks as enabled
on a newly onlined or re-onlined CPU?

hrtimer_bases zero-initializes disabled_bases, and hrtimers_cpu_starting()
neither sets it to HRTIMER_ACTIVE_AUX nor refreshes tk_offsets.  Because
clock_was_set() only iterates online CPUs, a re-onlined CPU can also carry
stale pre-offline state until its first hrtimer_update_base().

Reading /proc/timer_list in that window prints .enabled: 1 with zeroed or
stale conversion parameters and passes mono_base =3D=3D 0 to
ktime_mono_to_aux(), triggering lockdep_assert() warnings after 180
seconds of uptime even when no auxiliary clock is enabled.

> +		const struct tk_aux_mono_conv *conv =3D base->aux_mono_conv;
> +
> +		SEQ_printf(m, "  .enabled:      %d\n", enabled);
> +		if (enabled) {
> +			SEQ_printf(m, "    .mono_base:  %lld nsecs\n", (long long)conv->mono_=
base);
> +			SEQ_printf(m, "    .aux_base:   %lld nsecs\n", (long long)conv->aux_b=
ase);
> +			SEQ_printf(m, "    .mono_mult:  %u\n", conv->mono_mult);
> +			SEQ_printf(m, "    .aux_mult:   %u\n", conv->aux_mult);
> +		}
> +	} else {
> +		SEQ_printf(m, "  .offset:     %lld nsecs\n", (long long)*base->offset);
> +	}
>  #endif

[Severity: Low]
Should timer_list_header() bump Timer List Version from v0.11 to v0.12?

This replaces .offset with .enabled and the auxiliary conversion fields
for auxiliary clock bases, and past format changes to /proc/timer_list
have incremented the version header for userspace parsers.

[Severity: Low]
Does scripts/gdb/linux/timerlist.py need a matching update for auxiliary
clock bases?

print_base() in timerlist.py still dereferences base['offset'] for every
entry in HRTIMER_MAX_CLOCK_BASES.  Because offset and aux_mono_conv share
a union in struct hrtimer_clock_base, lx-timerlist prints conv->mono_base
mislabeled as .offset on auxiliary clock bases.

>  	SEQ_printf(m,   "active timers:\n");
> -	print_active_timers(m, base, ktime_add(now, *base->offset));
> +	print_active_timers(m, base, base_now(base, now));

[Severity: Medium]
Can print_base() and base_now() race with hrtimer_update_base() by reading
disabled_bases and aux_mono_conv without base->cpu_base->lock?

CPU0 (timer_list)                 CPU1 (hrtimer_interrupt)
print_base()
                                  raw_spin_lock(&base->lock)
                                  hrtimer_update_base()
                                    ktime_get_update_offsets_now()
                                      *tko =3D tk_offsets
  !hrtimer_base_is_disabled()
  read conv->mono_base ...        <-- torn / inconsistent snapshot
                                    hrtimer_update_disabled_bases()
                                  raw_spin_unlock(&base->lock)

ktime_get_update_offsets_now() overwrites base->tk_offsets non-atomically
inside a tk_core.seq retry loop, and hrtimer_update_disabled_bases()
updates disabled_bases with plain stores.

Reading these fields unlocked in print_base() and again in base_now()
allows torn 64-bit loads on 32-bit systems, inconsistent snapshots, and
mismatches between the two disabled checks.  A torn or zeroed mono_base
passed to ktime_mono_to_aux() also triggers lockdep_assert().

Snapshotting disabled_bases and *base->aux_mono_conv under
base->cpu_base->lock before printing (as print_active_timers() does) would
avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D34
