Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671638;
	b=ZPvZD4I38XHaSdoJQbzr2XX/IaVYubKvtoQFcRtzMcstu2czY0PoFawu44w3u6q6EO3P
	 4eGYmn8E3MI9altCp1Lzj3ZEGCQa3C2X5xJGpDLRMruvF2CDQD9ewynJtRAIKdXzrAj53
	 RLovnsVQlmYl4OjFa5F/aUXTtBwvkWXkv8oxXwDx+bOqwjLG15EHPEjjWOq6Jh6yV3zXO
	 uPFlKwtTtvPgm8+NRtPOfdFxFHKT/gcwoxSZU0T83wWa2agSIvP+kIkYla62VeSm+Fpfw
	 V8BAOPaqmHNbPox6u77Eq2u95T+x7BDPnckz/ML4c4xFxbCEI9rIjRsFkaIf8wugwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=di2g/HWQ714lRpZDSjakKsA2SKkso4jCsSgjfzwgH9M=;
	b=idQtNi8NtI9TUDbSj/HIUdoIJf1rBLMhKfdRtc/gVVx+AEfAatqm2t972u+lx9tc/Jxm
	 pQSaVtBctDQEQVfPAYPJVXP5vudc76VLRhFAeZIy/CjbM3yRrFxtscp5ALMxeoiIYKN+H
	 dUns8B25hj5q3et9//SMLqek50wrQt3s6bNFZkzCmrrlhqVl3EIs+IxMODWm+RjyaJR+v
	 3UKyMsXp0H+tHJ9mUMkK6jVUevGHFkrUbwDqgBzdTe8z64JRE3CB/RhsiUdW/88NaQVvC
	 j/RdYAOQthKpdhcKKrpwaeNBg87NeYDIM/RI0wtBzKoJn5LYFWePdJ7vxg+e5mapqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOZvdx5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C2D606A33B
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOZvdx5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B03F1F00A14;
	Mon,  7 Dec 2026 19:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671638;
	bh=di2g/HWQ714lRpZDSjakKsA2SKkso4jCsSgjfzwgH9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UOZvdx5UtK2UBSvs4ux4Tbs3BLLb4Z4/s41V4m+IfzCBsWwaZNy8eszLiVBWJcm39
	 kxzFZ36FCO0eTrAqvUWleQ+sfR8PKn3btXGjptXzs6frzSiOg14pyCkwvDc7LqzJ/a
	 /81yWXTZAIOI25y7gDQ9be3RZa9MAdiRwIiOuQWjsrxMwW5I9pkSRcGGaRPwKFX5D2
	 82hw4PCyZc0sn38MZZ7WajYzJ2a9A+UZD7X6tLtNEcR8yTuGhMlXvkk55rr+Vu5G7T
	 kK4yRX8zzxoh6AY4vgJEKqCI5SblMJuYhwUP2y/7F2CIqboN5M0kBnqYxhdiB3o/BE
	 OjXv+eibnDAsQ==
Message-ID: <sashiko-outbox-254879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/40] timekeeping: Move the clock_was_set sequence into
 tk_clock_offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-11-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-11-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:27:17 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] timekeeping: seqcount mismatch and data race on
  tk_offsets.clock_was_set_seq
- [Medium] timekeeping: global clock_was_set_seq causes false
  crosststamp discontinuity
- [Low] timekeeping: per-tick tk_offsets writes dirty clock_was_set_seq
  cacheline
--

commit 89855bd1f5e86caa8cefedfc169600e4baa173a6
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Move the clock_was_set sequence into tk_clock_offsets

This commit moves clock_was_set_seq out of struct timekeeper into the global
struct tk_clock_offsets (tk_offsets) and updates the timekeeping readers and
writers accordingly.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 22e2f7034f058..4a0ed79f3e72b 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -888,7 +888,7 @@ static void timekeeping_update_from_shadow(struct tk_=
data *tkd, unsigned int act
>  	}
> =20
>  	if (action & TK_CLOCK_WAS_SET)
> -		tk->clock_was_set_seq++;
> +		tk_offsets.clock_was_set_seq++;
> =20
>  	/*
>  	 * Update the real timekeeper.

[Severity: Medium]
Does incrementing tk_offsets.clock_was_set_seq unconditionally here introdu=
ce
a seqcount mismatch and data race when CONFIG_POSIX_AUX_CLOCKS is enabled?

tk_offsets is protected by tk_core.seq, but timekeeping_update_from_shadow()
only enters tkd->seq and runs this increment outside the
timekeeper_is_core_tk(tk) branch.  Auxiliary clock updates such as
aux_clock_set() pass TK_UPDATE_ALL under aux_tkd->seq, racing with readers
synchronized on tk_core.seq:

CPU0                                CPU1
ktime_get_update_offsets_now()
  read_seqcount_begin(&tk_core.seq)
  *cwsseq =3D
    tk_offsets.clock_was_set_seq
                                    aux_clock_set()
                                      timekeeping_update_from_shadow(...)
                                        write_seqcount_begin(&aux_tkd->seq)
                                        tk_offsets.clock_was_set_seq++
  *tko =3D tk_offsets  <-- data race
  read_seqcount_retry(&tk_core.seq, seq)

Because ktime_get_update_offsets_now() reads tk_offsets.clock_was_set_seq
separately for *cwsseq and *tko =3D tk_offsets, *cwsseq and
tko->clock_was_set_seq can disagree without triggering a tk_core.seq retry.

The reverse race also happens in ktime_get_snapshot_id() and
get_device_system_crosststamp() for CLOCK_AUX, which read
tk_offsets.clock_was_set_seq under aux_tkd->seq while core or other
auxiliary timekeepers increment it under a different seqcount.

[ ... ]

> @@ -1722,7 +1722,7 @@ int get_device_system_crosststamp(int (*get_time_fn)
>  		now =3D tk_clock_read(&tk->tkr_mono);
>  		interval_start =3D tk->tkr_mono.cycle_last;
>  		if (!timestamp_in_interval(interval_start, now, cycles)) {
> -			clock_was_set_seq =3D tk->clock_was_set_seq;
> +			clock_was_set_seq =3D tk_offsets.clock_was_set_seq;
>  			cs_was_changed_seq =3D tk->cs_was_changed_seq;
>  			cycles =3D interval_start;
>  			do_interp =3D true;

[Severity: Medium]
Can sharing a single global tk_offsets.clock_was_set_seq across core and
auxiliary timekeepers cause false discontinuity detection in historical
cross-timestamps?

Previously each struct timekeeper tracked its own clock_was_set_seq, so
updates to one clock did not affect another.  Now setting or stepping a
CLOCK_AUX clock during a CLOCK_REALTIME cross-timestamp window (or vice
versa) causes history_begin->clock_was_set_seq !=3D clock_was_set_seq to set
discontinuity =3D true.

adjust_historical_crosststamp() then discards exact historical interpolation
and falls back to approximate multiplier-ratio scaling.  Keeping a
per-timekeeper clock_was_set_seq in struct timekeeper for snapshots and
cross-timestamps while limiting tk_offsets.clock_was_set_seq to core updates
would avoid both this regression and the seqcount mismatch above.

[ ... ]

> @@ -3064,8 +3064,8 @@ ktime_t ktime_get_update_offsets_now(u32 *cwsseq, s=
truct tk_clock_offsets *tko)
>  		nsecs =3D timekeeping_get_ns(&tk->tkr_mono);
>  		base =3D ktime_add_ns(base, nsecs);
> =20
> -		if (cwsseq_orig !=3D tk->clock_was_set_seq) {
> -			*cwsseq =3D tk->clock_was_set_seq;
> +		if (cwsseq_orig !=3D tk_offsets.clock_was_set_seq) {
> +			*cwsseq =3D tk_offsets.clock_was_set_seq;
>  			*tko =3D tk_offsets;
>  		}

[Severity: Low]
Does reading tk_offsets.clock_was_set_seq here while
timekeeping_update_from_shadow() writes tk_offsets.offs_* on every tick
cause unnecessary cross-CPU cacheline invalidations?

timekeeping_update_from_shadow() unconditionally writes tk_offsets.offs_rea=
l,
offs_boot, and offs_tai on every core tick even when TK_CLOCK_WAS_SET is not
set.  Previously tk_offsets was only read on rare clock-set events, so those
writes stayed local to the ticking CPU.

Now ktime_get_update_offsets_now() reads tk_offsets on every hrtimer
interrupt on every CPU, and ktime_get_snapshot_id() and
get_device_system_crosststamp() also touch this tick-dirtied cacheline in
addition to tkd cacheline 3.  Gating the tk_offsets.offs_* writes on
TK_CLOCK_WAS_SET would keep tk_offsets in shared cache state across CPUs
between clock updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D11
