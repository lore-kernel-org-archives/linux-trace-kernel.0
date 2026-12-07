Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664249;
	b=LnSm4DfEOHPQvTUuMAIoWjjtoqhWcu675ZvtLyOCTpd2ra4IKRGjD33pbTmvZrddaTSV
	 /IXePP3CGh9y24CF+kkDLzD+xlWd6fH1jqc1W4VS6Aukfa2dZ/of62pglZ2Uoo/BrA8OW
	 6U3I8FwLjdCeRQxVSyNEDeL61d29N6cANJI3Nd8c+8U10ZZnU2TiP1V5dbzfuuws6y1BS
	 Z7NQqS5sMDbmVLr39EclredMTOIgXwyZf8Oa/jvJ80Ehd2Hs5uaStNluXPGjoGEaumwiG
	 xldMB+DKYF0K77trhamPfrfGNorSxmsXoqmDm9vkMzEH+0QDkoVsb5nns/9Xgsf+Ttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Kf4xKm9LhndwaFut4diL2h+3MRVe/L+68kXQFZuZTEc=;
	b=2FnA6t6eWOVzXJGbQBoHAlCV9+XS4CH+YyBr3xtqVf85UZ9ONnl2ODzjDx/3RFpwTIzA
	 uf++mM5ME7gOtu95cN08s65R78R/wXRpz4Gf7k1MH5v3mvfIx05NcCfJSB4dIMSp4RV6R
	 6P6HEgiMG2EquujfPBxcfNV5IB5agDruBpZ1xha2A01LmcALssei6y6DNIQAs9h4MO3AX
	 JBy9CQy+5vAvAITs2Mzl2aM5EUiqd0aUYy32WIsj1qfZUo/IO2m+NorfNddrgg99/zJdu
	 50gk7knXsjtp7e3fRDG9soWDkvKmHi3x2aVSdohPgpJQzR0tkH//LA2TiJRDcOe+GLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OetR4Ama;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BC0606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OetR4Ama
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A254F1F00936;
	Mon,  7 Dec 2026 17:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664249;
	bh=Kf4xKm9LhndwaFut4diL2h+3MRVe/L+68kXQFZuZTEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OetR4AmaW6nnHRJZZ4dZmGagnEB6mMH1P+l6ByJG4Yz+EelTj4s2e0ScyZNfNQ9mo
	 sFGPJ8WfQQGI2Szx5MtNYJOaY6r6nS1COUhoPYMOQ7mVd8YEkvLGY7Q6VBpOWg/hYt
	 tMoXWG/7H4AR/MibkWQVhUmME3OyBZCv3Cnhf9pHsRdxXnY7Cn7khtWvclVPdlBht0
	 Bs0caHNAk5gbnVlhNdHuLux9MYdVqImiYevuFslUBhkcDJTa647CNtjm5FXPUU2lBJ
	 s1FtIkWEj2rOICfvN6egqhjIwhrHJGo03KtjIhg4Oxfb8bbPxGeyQd/GBujmYjq1pM
	 9l/RKQqtVh0mw==
Message-ID: <sashiko-outbox-254600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/40] hrtimer: Push down the negative expiration
 normalization in hrtimer_reprogram()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-1-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-1-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:24:09 +0000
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
- [Medium] hrtimer: deferred clamp in hrtimer_reprogram() causes
  redundant reprogramming
--

commit 08ae81cf7209e94dc3e6f520de27a564687ef360
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Push down the negative expiration normalization in hrtimer_reprogr=
am()

This commit moves the clamping of negative expiry times in
hrtimer_reprogram() from right after subtracting base->offset to just
before calling __hrtimer_reprogram().

> diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
> index d48ffa4946ee7..7b91a2c085d5b 100644
> --- a/kernel/time/hrtimer.c
> +++ b/kernel/time/hrtimer.c
> @@ -854,12 +854,6 @@ static void hrtimer_reprogram(struct hrtimer *timer,=
 bool reprogram)
>  	WARN_ON_ONCE(expires < 0);
> =20
>  	expires =3D ktime_sub(expires, base->offset);
> -	/*
> -	 * CLOCK_REALTIME timer might be requested with an absolute
> -	 * expiry time which is less than base->offset. Set it to 0.
> -	 */
> -	if (expires < 0)
> -		expires =3D 0;
> =20
>  	if (timer->is_soft) {
>  		/*
> @@ -900,6 +894,13 @@ static void hrtimer_reprogram(struct hrtimer *timer,=
 bool reprogram)
> =20
>  	cpu_base->next_timer =3D timer;
> =20
> +	/*
> +	 * CLOCK_REALTIME timer might be requested with an absolute
> +	 * expiry time which is less than base->offset. Set it to 0.
> +	 */
> +	if (expires < 0)
> +		expires =3D 0;
> +
>  	__hrtimer_reprogram(cpu_base, expires);
>  }

[Severity: Medium]
Does deferring this clamp break the early-return checks against
cpu_base->expires_next and timer_cpu_base->softirq_expires_next?

Both fields are kept non-negative by __hrtimer_get_next_event() and
__hrtimer_reprogram().  If cpu_base->expires_next is already 0 from an
earlier past-due timer, a later timer with expires < base->offset bypasses
expires >=3D cpu_base->expires_next and calls __hrtimer_reprogram(cpu_base,=
 0).

For soft timers, the unclamped negative value also bypasses the
softirq_expires_next check and is stored in
timer_cpu_base->softirq_expires_next, breaking consistency with
hrtimer_update_next_event().

In high-resolution mode, the redundant __hrtimer_reprogram(cpu_base, 0)
reaches clockevents_program_event(), which unconditionally reprograms
coupled clockevent hardware (such as an x86 TSC-deadline MSR write) before
checking dev->next_event_forced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D1
