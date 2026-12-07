Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676409;
	b=il20ILr7JwUiw240jiJyYa7FgJJc3+meViK1Sy0U8oGfgxPSgDKNumiUEQlb7H3eYxoC
	 CNXhSGsR1Vifjf3vjM+h8L9Y1FDZHugwRJsvB0guxkTu2GlsDUW+aECj3iCB9O6Zhf/7f
	 SoyYOxnlteMPYmpnhZYUBS+Sviu6rHlKPjxSXWn6JhL/ymZcLg35tjEZP+wlAv/eDYsQz
	 oMniYfDnR8Sc6M7ef1WVquSuL6RoBcUYXcNJA6PJ5upF0cVP+GXsSaaz3aV2Pp+/xcIqr
	 C59GTUCgNLcIqJOj+cArhvCOhkfzjRpy/sq524aJ2FVGzQNfMnzppWIl8G73f08JS/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OUW63FIW3y9xbGZJhu+gMwkM9GA5PlsLlAIa4wVOEEw=;
	b=a45RZks8EDHknswnIVft/yhc2NrgOjpD60HwXcNnNX2xRDG+lpX/6wp00mOhrK8Tttd5
	 ol1AyUlq85TvhuUChhlzdvI5wsVY2Tn2zxbduVwKxhidwwj+rCU4F6MLWkDXPg+Wf/4Pk
	 zEGPGL2CyBOBp1qfMb8SsjJdXfatuUZDLFkQj8NLcmQR5/t+t4c0AFssgaXvr5IAtXZ/b
	 q7jYALOsvn1CiE+YVKtyTj3R2myV34uj1G+D50LG3dji5xc3vAXHG84fmsO7MM7yjBDMK
	 jerXyNEfNZr+gBbsdb3LhF4r24lGf6ugH5bfr/EzRhVBQloNELeYYwzPGujL88B9Kiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am6tHDP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE2F606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am6tHDP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A131F00A12;
	Mon,  7 Dec 2026 20:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676409;
	bh=OUW63FIW3y9xbGZJhu+gMwkM9GA5PlsLlAIa4wVOEEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Am6tHDP7+Yr0zpLxV4zi3kqN6sssdBRNveNqwZFWLWiQtoQg6oQuxZcyX+23cEB/O
	 2hTD7Gv9c+QgqThZLkjcCMNcLaMKJI6mLNuo3cg2uumj5ecfxe5rP0GVYwYQTjfWPG
	 sT8IiCKNGmhvK9jTLDGgXXAljLKkgCRzpHSZvP6mZCE8Ln0qQC2metZVYzxfaogB3e
	 c1VIfFUD9a7k0iCMD1/DjnWUlMwrGvYbTZ5oqNXHSWACnbtPynmAuaGIl5HwjGfyZV
	 6um5/3/itTbHbLy6FP3HmpQt41hhTnJxWsm9h0E+XDxoU8WIArUUBzIgNLpbzdgjN1
	 NYBmvIBY0gEuw==
Message-ID: <sashiko-outbox-255061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/40] timekeeping: Prepare for additional sequence
 counters in tk_clock_offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-16-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-16-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:46:48 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] timekeeping: aux clocks race on tk_offsets.clock_seq outside
  tk_core.seq
--

commit f315ac33f4b8f1ffc65e55b81a0b2c1223f55231
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Prepare for additional sequence counters in tk_clock_offsets

This commit wraps clock_was_set_seq in struct tk_clock_offsets inside a uni=
on
with a u64 clock_seq field, and updates hrtimer and timekeeping callers to
check clock_seq instead of clock_was_set_seq.

[ ... ]

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 47c5877e2a309..167c0e29e9f8e 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -3242,7 +3242,7 @@ void do_timer(unsigned long ticks)
>  ktime_t ktime_get_update_offsets_now(struct tk_clock_offsets *tko)
>  {
>  	struct timekeeper *tk =3D &tk_core.timekeeper;
> -	u32 cwsseq_orig =3D tko->clock_was_set_seq;
> +	u64 clock_seq =3D tko->clock_seq;
>  	unsigned int seq;
>  	ktime_t base;
>  	u64 nsecs;
> @@ -3254,7 +3254,7 @@ ktime_t ktime_get_update_offsets_now(struct tk_cloc=
k_offsets *tko)
>  		nsecs =3D timekeeping_get_ns(&tk->tkr_mono);
>  		base =3D ktime_add_ns(base, nsecs);
> =20
> -		if (cwsseq_orig !=3D tk_offsets.clock_was_set_seq)
> +		if (clock_seq !=3D tk_offsets.clock_seq)
>  			*tko =3D tk_offsets;
> =20
>  		/* Handle leapsecond insertion adjustments */

[Severity: Medium]
Can auxiliary timekeeper updates race with this read of tk_offsets.clock_se=
q?

In timekeeping_update_from_shadow(), tk_offsets.clock_was_set_seq++ runs
outside the if (timekeeper_is_core_tk(tk)) branch.  When an auxiliary clock
is updated (for example via aux_clock_set()), it mutates global tk_offsets
under aux_tkd->seq rather than tk_core.seq:

CPU0                                CPU1
aux_clock_set()                     ktime_get_update_offsets_now()
  timekeeping_update_from_shadow()    read_seqcount_begin(&tk_core.seq)
    write_seqcount_begin(&aux->seq)
    tk_offsets.clock_was_set_seq++    if (clock_seq !=3D tk_offsets.clock_s=
eq)
      <-- data race                     *tko =3D tk_offsets
    write_seqcount_end(&aux->seq)     read_seqcount_retry(&tk_core.seq, seq)

Because tk_core.seq is not written, ktime_get_update_offsets_now() will not
retry.  Widening this read to a 64-bit clock_seq load allows torn reads on
32-bit architectures, and the plain concurrent write races with both the
comparison and struct copy.

Similarly, ktime_get_snapshot_id() and get_device_system_crosststamp() read
global tk_offsets.clock_was_set_seq under tkd->seq, so they race across
seqcounts and can falsely report a discontinuity when an unrelated clock is
set.

Should tk_offsets.clock_was_set_seq only be incremented inside
if (timekeeper_is_core_tk(tk)) (with auxiliary clocks keeping their own
per-timekeeper sequence counter)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D16
