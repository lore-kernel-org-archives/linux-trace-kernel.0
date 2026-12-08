Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696630;
	b=1psAzxhdkYsNuh6uLUssH5TevPK4pm3dMtH+9l+r7yaIcGRZFps5cqwK8C+P0b+p+h0d
	 G3Ohy/LTP5sjopx0knFEw87lyAcJbzMu3NF9dyfEmGxdK1PfjPUmDsMQ0XIQM0Zx8JB+w
	 ks4oLi7gcfe/pCZGig0qCyE0UwWAurYfv1xNzciYhNrY3woelq3NDj1PlxrZux6z7mnMp
	 CVvSdLLhk/z8aX9hiPrpQRaVGNfVqv9/HElHuknf0hXP6YOCFy1jJ2UsMhS6sZS5pJUzB
	 +tBGFULrkPPPj5KSgWPvgDPCE07YItHEpeCR5Fw3tT47A3SmGFlSgQO2IF62Grv1/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ExZsBji9k/67Eq0DPvh0Z9Ezra6iYQvsZ51V9jK/Bjg=;
	b=Uvc4i2Rl+jo0281B/rwfU/Weu2jAwsFyJs6R9sJjWe4p36R/nifqzTCtJiLrRqNgLlse
	 P+TG9HEmhT0nObiA98anUA+4QCrTRBqouOryJ1t2YM41dFQ23gdAzZW7DQ3tRbxjOXcFz
	 r4KlBcUpls61YrxiN9oXc5G1rkBiHuSV0Pv18IB40mjk+1shJiepK5Qvzn1MyzVcFdLUR
	 BH8AbcA5H1Kxh1AS6LSFnxsmcPVKntg6L5ZnfuR4KDv04CEpFjSN0yVd/VD5LVRLN69LZ
	 /U1a4jJgG5zcKRICziy38LJdXBavX/HNU+Ifvwnvtr9zknZa+QbKCfuShRry+vFEFxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6n0k7Yi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8926606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6n0k7Yi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4F81F00936;
	Tue,  8 Dec 2026 02:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696630;
	bh=ExZsBji9k/67Eq0DPvh0Z9Ezra6iYQvsZ51V9jK/Bjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d6n0k7YivUt0oD+ADuQEpFm3F+EaF19q2sbbhWhygs26APCsNs6l0DV4flhLqVtOk
	 Wy9bgwV/qjnSFON4yvTzgaVcxaGDTSmqrNInlVJWdA3ODnpMOhnf/FnK/I0Ib2bHsD
	 9Rro60XlD5AVqKBv4BHAjIVxnhNcJ6oAlt+ES9nIwEdHrgotjXai/XZSxsdIsEcLPp
	 l4lNfSC2+w+b0+PZdIPRWcf6RcwCLdsdJxOIEtSnoX6Qz54iI+Bdz33umQrIxcK6aL
	 /9fTBda7qfnfc9xc8xAsYY7Pb96bi5qUM470H9kfvpjxTCqEvHOX51QrDIogvhxhG7
	 dBjCIavTX1QGA==
Message-ID: <sashiko-outbox-255618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 40/40] timekeeping: Copy only valid auxiliary clock
 conversion parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-40-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-40-0cd360894879@linutronix.de>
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
Date: Tue, 08 Dec 2026 02:23:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] timekeeping: unsynchronized clock_was_set_seq update outside
  tk_core.seq
- [Medium] timekeeping: aligning conv_aux splits hot cacheline in
  hrtimer_cpu_base
- [Medium] hrtimer: hrtimer_suitable_target() uses disabled aux clock
  conv_aux
- [Low] timekeeping: static_assert misuses IS_ALIGNED() on
  tk_aux_mono_conv size
- [Low] timekeeping: unnecessary _find_next_bit() call in
  tk_copy_clock_offsets()
--

commit a89f4b4a4a478dd9b650e8cf9a2c4780ba170aac
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Copy only valid auxiliary clock conversion parameters

This commit aligns struct tk_clock_offsets::conv_aux to cacheline
boundaries and copies only valid auxiliary clock conversion parameters
in ktime_get_update_offsets_now() via a new tk_copy_clock_offsets()
helper.

> diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeepin=
g_types.h
> index 790eef8eeff19..2626a664787c8 100644
> --- a/include/linux/timekeeping_types.h
> +++ b/include/linux/timekeeping_types.h

[ ... ]

> @@ -51,7 +55,12 @@ struct tk_clock_offsets {
>  	ktime_t			offs_boot;
>  	ktime_t			offs_tai;
>  	DECLARE_BITMAP(conv_aux_valid, __TK_POSSIBLE_AUX_CLOCKS);
> -	struct tk_aux_mono_conv	conv_aux[__TK_POSSIBLE_AUX_CLOCKS];
> +	struct tk_aux_mono_conv	conv_aux[__TK_POSSIBLE_AUX_CLOCKS]
> +		__aligned(IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) ? SMP_CACHE_BYTES : 1);
>  };

[Severity: Medium]
Does aligning conv_aux to SMP_CACHE_BYTES split a hot cacheline in
struct hrtimer_cpu_base?

Adding __aligned(SMP_CACHE_BYTES) to conv_aux raises the alignment of
struct tk_clock_offsets itself to SMP_CACHE_BYTES.  In
struct hrtimer_cpu_base (with CONFIG_HIGH_RES_TIMERS,
CONFIG_POSIX_AUX_CLOCKS, and !CONFIG_PREEMPT_RT on 64-bit SMP with
64-byte cachelines), offs_none ends at byte 88, so tk_offsets previously
packed clock_seq through conv_aux_valid into the rest of cacheline 1 and
left conv_aux[0] already starting on cacheline 2.

With the new alignment, 40 bytes of padding are inserted before
tk_offsets and 24 bytes before conv_aux, growing struct hrtimer_cpu_base
by one cacheline per CPU (64, 128, or 256 bytes depending on
SMP_CACHE_BYTES) and contradicting the commit message's note that the
cacheline count does not increase.  Hot paths such as hrtimer_interrupt()
then touch an extra cacheline on every CPU even when no auxiliary clocks
are enabled.

> +/* Avoid unnecessarily impacted cachelines. */
> +static_assert(IS_ALIGNED(SMP_CACHE_BYTES, sizeof(struct tk_aux_mono_conv=
)) ||
> +	      IS_ALIGNED(sizeof(struct tk_aux_mono_conv), SMP_CACHE_BYTES));

[Severity: Low]
Can IS_ALIGNED(SMP_CACHE_BYTES, sizeof(struct tk_aux_mono_conv)) silently
pass for non-dividing struct sizes?

IS_ALIGNED(x, a) uses bitmask arithmetic and requires its second argument
to be a power of 2.  Because SMP_CACHE_BYTES is a single power-of-2 bit,
any struct size s in 1 <=3D s <=3D SMP_CACHE_BYTES (such as 40 or 48 bytes =
on
64-byte cachelines) clears that bit in (s - 1) and passes the assertion
even though conv_aux[] entries would straddle cachelines.  Checking
modulo divisibility instead enforces the invariant if fields are added
later.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index e1760df5332a4..0824c8629411d 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -3326,6 +3326,18 @@ void do_timer(unsigned long ticks)
>  	calc_global_load();
>  }
> =20
> +static void tk_copy_clock_offsets(struct tk_clock_offsets *dst, const st=
ruct tk_clock_offsets *src)
> +{
> +	unsigned int id;
> +
> +	/* Always copy system clocks and auxiliary clock validity flags. */
> +	memcpy(dst, src, offsetofend(typeof(*src), conv_aux_valid));

[Severity: Medium]
Can this memcpy() race with auxiliary timekeeper updates to
tk_offsets.clock_was_set_seq?

When timekeeping_update_from_shadow() updates an auxiliary timekeeper,
it holds aux_tkd->seq rather than tk_core.seq, and increments
tk_offsets.clock_was_set_seq after tk_aux_update_core_mono_conv() has
already released tk_core.seq:

CPU0                                  CPU1
timekeeping_update_from_shadow(aux)
  write_seqcount_begin(&aux_tkd->seq)
  tk_aux_update_core_mono_conv()
    write_seqcount_begin(&tk_core.seq)
    tk_offsets.clock_aux_conv_seq++
    write_seqcount_end(&tk_core.seq)
                                      ktime_get_update_offsets_now()
                                        read_seqcount_begin(&tk_core.seq)
                                        tk_copy_clock_offsets()
  tk_offsets.clock_was_set_seq++          memcpy(...)  <-- data race
                                        read_seqcount_retry(&tk_core.seq)

Because tk_core.seq does not change during the increment, CPU1's
read_seqcount_retry() succeeds with a potentially torn 64-bit clock_seq
on 32-bit SMP or an inconsistent clock_was_set_seq.  Similarly,
ktime_get_snapshot_id() and get_device_system_crosststamp() read
tk_offsets.clock_was_set_seq under aux_tkd->seq for CLOCK_AUX, racing
with core timekeeper updates under tk_core.seq.

> +	/* Auxiliary clock conversion parameters are only copied as needed. */
> +	for_each_set_bit(id, src->conv_aux_valid, ARRAY_SIZE(src->conv_aux))
> +		dst->conv_aux[id] =3D src->conv_aux[id];
> +}

[Severity: Medium]
Can hrtimer_suitable_target() still use a disabled auxiliary clock's
conv_aux[] entry even though this loop skips copying it?

On a nohz_full CPU, an unprivileged clock_nanosleep() on a disabled
CLOCK_AUX enters aux_clock_nsleep() -> hrtimer_nanosleep() ->
__hrtimer_start_range_ns() -> switch_hrtimer_base() ->
hrtimer_suitable_target() before hrtimer_check_user_timer() runs.
Because hrtimer_suitable_target() calls hrtimer_expires_to_monotonic()
on the remote housekeeping CPU's disabled base without checking
hrtimer_base_is_disabled(new_base), it deterministically hits
WARN_ON_ONCE(hrtimer_base_is_disabled(base)) (panicking on
panic_on_warn=3D1 systems) and passes the uncopied or stale conv_aux[id]
to ktime_aux_to_mono().

Checking hrtimer_base_is_disabled(new_base) in hrtimer_suitable_target()
and returning false avoids both the warning and the use of invalid
conversion parameters.

[Severity: Low]
Does for_each_set_bit() emit an avoidable out-of-line _find_next_bit()
call when CONFIG_POSIX_AUX_CLOCKS is disabled?

With CONFIG_POSIX_AUX_CLOCKS=3Dn, ARRAY_SIZE(src->conv_aux) is 0, so
small_const_nbits(0) is false and find_next_bit() falls back to the
non-pure external _find_next_bit() inside the tk_core.seq reader loop
instead of compiling away.  Returning early when
!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) avoids the dead call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D40
