Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687197;
	b=KA/4rL0c43ysxpvBj6H5EdaBRPkKmxkieVZ2u4QN/0amhxnk2UR/MeSmWkFgD28Za7Nm
	 vKLsvwTpwXmflgtgr+hfcNEikkCAYTSBGxDzQRfUo+b2WnGv3rRZqE3kP60RK/spsOX8w
	 gqSmAf9U7TCi8U/jBkoe0Omexjjn05M6Jww0pkLTLngpSlrfTNWyF0f11lW0sx86KVhLJ
	 KL8WKsHTq+HvbHt542EPQJXoc1JVELssmWGPwhC87ZbGDW/AMn+5Q+e4BTQ5T/nT21DuA
	 tBDppPMNVD4uySmhLtlDJ3TN8/aub6aZREcCGbchxjnSbrBc24rVwZLk6Ta8kkBKQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OynjJEwcLqOs7PrfhalRSSIgcA/38N6/VOany4IYg8E=;
	b=lQ0Dc7CCKDTx/lR4kNPtsoTN3rBLnXBioC593kU4q+eysla4F0TUWBa3n8igJ085UWA8
	 tmodZ3SByS2hBp8mwaLd2GKXXa5KXhp6Z8SMQJCuIeXTo3jiNs+RlFlsJgabLkqc5sFhX
	 a6SUr55Nz5mrJmgMd7aRjNpcrONancFoYJ5Ti1kanpeK5n3OSGfkH7yasS7hmPz193eV/
	 6V+T3Zswe3rP1W0e/3k+//nJRv/DngX3eAiVkHBuugVEZV5QW2CrSZSpm2LU7i9gBb4gb
	 AcDbaj5hvNopgCTBaXuTL65K7QOYildv0WcTqXOo7NIXurg0E1l7kyj5GXI/0IDP+Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZGSLQfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE66606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZGSLQfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320631F0093B;
	Mon,  7 Dec 2026 23:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687197;
	bh=OynjJEwcLqOs7PrfhalRSSIgcA/38N6/VOany4IYg8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bZGSLQfKSPC6C2FD20HWzz7nKQ5ISEdJNE0BABkJX8dOjzShXisboagQYFtcrHnC3
	 PBu/YjQq0dvYMEdLK/COILfgNzSlMc9lqJTmoK/fB67+UcF9Drd+T5vbjn/evL2M65
	 MXOYvx1Lt3UorNWMMcOOyLTOFXDH0/qeVZl/bWFCN1X/Pw0J0bnEZPxCniFoZesHuW
	 bnq5hVIRbqQ6ZeThs5c6a6Dr3QgTOpn4dNL62rRci7Xs5f8zUXAXl/6h/KgnNHjywn
	 quHP0t5NVWXkfWpZazXoPg26qyN7jM1mXPMyXX4mSaVDDrlv8H5/Zuoz1GS2O4o1oI
	 D9r3zMcYLgqTg==
Message-ID: <sashiko-outbox-255411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 30/40] hrtimer: Actually read clock when checking for
 future timer expiration
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-30-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-30-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:46:36 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hrtimer: bypass of CLOCK_REALTIME leap-second adjustment in
  hrtimer_check_user_timer()
- [Medium] hrtimer: stale is_aborted vs live clock read in
  hrtimer_check_user_timer()
--

commit eda28c1e297707abf0d334675214194f20577592
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Actually read clock when checking for future timer expiration

This commit changes hrtimer_check_user_timer() to check future expiration
against hrtimer_cb_get_time(timer) instead of comparing the monotonic-
converted expiry against ktime_get(), avoiding conversion inaccuracies for
auxiliary clocks.

> diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
> index 437a8fbac2aa7..a03b03488a38d 100644
> --- a/kernel/time/hrtimer.c
> +++ b/kernel/time/hrtimer.c
> @@ -1591,9 +1591,6 @@ static inline bool hrtimer_check_user_timer(struct =
hrtimer *timer)
>  	 */
>  	expires =3D hrtimer_get_softexpires(timer);
> =20
> -	/* Convert to monotonic */
> -	expires =3D hrtimer_expires_to_monotonic(base, expires);
> -
>  	/* An already aborted timer is never queued. */
>  	if (unlikely(is_aborted))
>  		; /* Fall through to expiration. */
> @@ -1603,11 +1600,11 @@ static inline bool hrtimer_check_user_timer(struc=
t hrtimer *timer)
>  	 * the CPU base. If not, no further checks required as it's then
>  	 * guaranteed to expire in the future.
>  	 */
> -	else if (expires >=3D cpu_base->expires_next)
> +	else if (hrtimer_expires_to_monotonic(base, expires) >=3D cpu_base->exp=
ires_next)
>  		return true;
> =20
>  	/* Validate that the expiry time is in the future. */
> -	else if (expires > ktime_get())
> +	else if (expires > hrtimer_cb_get_time(timer))
>  		return true;
> =20
>  	debug_hrtimer_deactivate(timer);

[Severity: Medium]
Can this expire CLOCK_REALTIME timers up to a second early at a positive
leap-second edge?

Previously, hrtimer_expires_to_monotonic() used base->offset, which
ktime_get_update_offsets_now() adjusts by -1s at tk->next_leap_ktime,
preserving 833f32d76302 ("time: Prevent early expiry of
hrtimers[CLOCK_REALTIME] at the leap second edge").

Now hrtimer_cb_get_time(timer) calls ktime_get_real(), which reads
tk->offs_real directly without checking tk->next_leap_ktime and stays
one second ahead until the next tick runs second_overflow().

Between tk->next_leap_ktime and that tick, if cpu_base->expires_next is
later than the leap-adjusted expiry, expires > hrtimer_cb_get_time(timer)
is false and a future CLOCK_REALTIME timer expires immediately.

[Severity: Medium]
Does mixing cached cpu_base->disabled_bases with a live
hrtimer_cb_get_time() read cause clock_nanosleep() on a disabled
auxiliary clock to return 0 instead of -ENODEV?

Once auxiliary clocks are wired up in this series, aux_clock_disable()
clears clock_valid and drops tk_core_lock before clock_was_set() updates
each CPU's disabled_bases (and in periodic low-resolution mode without
nohz, clock_was_set() defers the update until the next tick):

CPU0                           CPU1
aux_clock_disable()
  clock_valid =3D false
  unlock(tk_core_lock)
                               clock_nanosleep(CLOCK_AUX + id, ...)
                                 hrtimer_check_user_timer()
                                   is_aborted =3D hrtimer_base_is_disabled()
                                     /* false: stale disabled_bases */
                                   hrtimer_cb_get_time() -> KTIME_MAX
                                   expires > KTIME_MAX  <-- false
                                   hrtimer_set_aborted(timer, false)
clock_was_set(...)
  update_needs_ipi()
    hrtimer_update_base()

Because expires > KTIME_MAX is false while is_aborted is still false,
the future timer is dequeued as normally expired and clock_nanosleep()
returns 0 immediately instead of -ENODEV.  Treating a KTIME_MAX return
from hrtimer_cb_get_time(timer) as aborted would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D30
