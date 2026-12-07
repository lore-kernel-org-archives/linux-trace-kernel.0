Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670366;
	b=cKd5Rff9ZJQJMCMNuTyikQiXlxeH7rGJ9msRSRptyCIygdmQ2tBa7viz8foS5huWR1v7
	 vMVRCvs3NFUVWgBKkE0S72hgFi0DnXg0dJbJZz2ftXiv4x1Db2zxD/JY4P0ID1Dus2rgN
	 4vkFmirfm7yt1HfrPPuDIVtpH78CNtO14tLqX1fEu5cfvharoplZdTrhZqpKp3iDEbaeM
	 LDQaeBU88ESTRUFvI8K14fg6la2tkI113j+mGgyMTqZcOcn6VCFU9SXxVPTzq1tcfl1Fp
	 +bPRbmbVa+3HiUAocF0bUuD/GzKXWsH5MlIKl69g8JNOT7XCRjHYGdePQMPTkv7jobQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=S45NMmZyz68asEtSaF3StQ457IqFjekJmzago8pkTGI=;
	b=S1Cd0d+ALs1A9Yhq25a/oLI6jdj3UkPu2zpH+fhnGzt/KfHgahxLuslkbzO1dk1WlMMB
	 0TcnX/EXE94lvBIbiBUBprlz37bmVAm+uyR0mvs8hKtWebKKtgRD1PyAGJ6rPiYkM6tyk
	 vQwPLOFrH9UStofa1Eq7TE7ChZsauoJ0JMx979lVwPQaDpNfqxyJMRxjuwXCDA5fzUQWV
	 22TdPGdioVtFz7vhgkcJ++LLGc6oPSxe9yU8Kj6SfU06cbQjln7K815EPQTRydFZSMSJG
	 YccnjpXp3++c5XouRX6vcCGPvuzPtC5PCiKX3wAEZ9MI9S+GaUt7cKfcnrFQ5E8GJ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pgm3sGjq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F02606A32F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pgm3sGjq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6DF91F0093B;
	Mon,  7 Dec 2026 19:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670366;
	bh=S45NMmZyz68asEtSaF3StQ457IqFjekJmzago8pkTGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pgm3sGjqcEW3c969xQ1ZHZXxDBLxvwCACMN01aeLLsk+CG3y/hQTRhiFS+ZMbLGNY
	 izyMhOBvq51eFQh7meRUPnF+PIBkVwN1eNLhSiqg9GtneAbuJnnE3bLMeVBDc49K4R
	 EMMZaQIrnKNwNzPytRztcMHLU9B6Fv1S5LVgs3KvK8XQfdHz2kUB2OHLDMYVJhHV/g
	 7jdgK87y2dkBKxyrQp5BnCCQKqoTSfhW65zxuJoEzYji2TQi2VWUMnyAGbMTNKeJDv
	 UihP4awtrZYlY5tmO73apOIlbkuUn9D5SHJIs6GqkUtGQ/KI8U0aqW3rvG2uHj0pTc
	 DaBSHjYmnQWMw==
Message-ID: <sashiko-outbox-254820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/40] timekeeping: Maintain clock offsets for hrtimers
 in a static structure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-10-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-10-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:06:05 +0000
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
- [Medium] timekeeping: timekeeping_update_from_shadow() dirties
  tk_offsets every tick
--

commit 6301677959b0aef529fc439101225a43cb509f1d
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Maintain clock offsets for hrtimers in a static structure

This commit adds a cacheline-aligned global tk_offsets structure to hold the
core timekeeper clock offsets, updates it in timekeeping_update_from_shadow=
(),
and copies it in ktime_get_update_offsets_now().

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 18948425d1ffb..22e2f7034f058 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -61,6 +61,9 @@ static struct tk_data timekeeper_data[TIMEKEEPERS_MAX];
>  #define tk_core		(timekeeper_data[TIMEKEEPER_CORE])
>  static __cacheline_aligned DEFINE_RAW_SPINLOCK(tk_core_lock);
> =20
> +/* The timekeeper offsets for hrtimer consumption, protected by tk_core.=
seq */
> +static __cacheline_aligned struct tk_clock_offsets tk_offsets;
> +
>  #ifdef CONFIG_POSIX_AUX_CLOCKS
>  static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 =
*ts)
>  {

[ ... ]

> @@ -876,6 +879,10 @@ static void timekeeping_update_from_shadow(struct tk=
_data *tkd, unsigned int act
> =20
>  		update_fast_timekeeper(&tk->tkr_mono, &tk_fast_mono);
>  		update_fast_timekeeper(&tk->tkr_raw,  &tk_fast_raw);
> +
> +		tk_offsets.offs_real =3D tk->offs_real;
> +		tk_offsets.offs_boot =3D tk->offs_boot;
> +		tk_offsets.offs_tai =3D tk->offs_tai;
>  	} else {
>  		vdso_time_update_aux(tk);
>  	}

[Severity: Medium]
Should the tk_offsets writes be guarded by (action & TK_CLOCK_WAS_SET)?

Unconditionally writing tk_offsets dirties its dedicated cacheline on every
periodic tick via update_wall_time() -> __timekeeping_advance() even when no
offsets changed.  When tick_do_timer_cpu migrates under CONFIG_NO_HZ_IDLE,
this adds a cross-CPU cache miss while tk_core.seq is held for writing.

Later in the series, commit "timekeeping: Move the clock_was_set sequence
into tk_clock_offsets" places the sequence counter in the same cacheline,
which every CPU reads on hrtimer interrupts.  Dirtying tk_offsets every tick
then bounces a cacheline that should remain read-mostly across all CPUs.

Every path that updates offs_real, offs_boot, or offs_tai already passes
TK_CLOCK_WAS_SET, so moving these writes under if (action & TK_CLOCK_WAS_SE=
T)
avoids the per-tick cacheline dirtying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D10
