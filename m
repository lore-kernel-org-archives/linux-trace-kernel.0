Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683699;
	b=UZSWKRiAe7iQFdtm2PrjaqMJUpVkIzGnL0pMdtm6n9n76jageFZkARsVUzU4fdUYO+q7
	 aqkxyqdf8u/EjJvifRWFnpQYvg6XBo8M5vtvq0567tgFjRRatxD7/GsQzy377lRL3GjBV
	 eatXJdFS0kizbL+ELtN3IJubKdA2M56XC8C4izY9VCOFI4VehbviFf1mi1E00iRzIUJPH
	 aTcUUxVShYJfKEmgvv6HyuGilLW+uNmSC9DP8yTl5GlB5tMUZxNXdm/nf0mGKm7lCDQkc
	 pidqs1v5Ntb/iY7Wvx48qW/HjI3vi7+871JjtdaBUMyeK3kg3DNRPFMs2lnhtGAE+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2hOI76V1eX0cxs7VP3VV3ateIUWZOxzNrJi0GpCqWHs=;
	b=E4sKOH0lDGPlfkf8VEs875kgeOE6UmoBMEmoenmI1RlQ7zhkltOyImz+FB9GxbuvXwhP
	 wx/NebiWFumLHI2LKQBe5L/pfBVKFwa2i5PN26fizGsWqJzmy095iX46T9jopQe7hWu4P
	 XAzSKoFhQulzM+uZE7Umj1ctsBr0EzAK/Y7rvkd3KQ1JEhm4zHIm7CpNMfRnoyNs3s1QS
	 FiKggyG1Kl0cJlVZSjuFhU4M2PBMxZTZkjYdqMWWCtiCUxBw9UtQaBTDY/hUlzIMvRI9/
	 5Cv0TNl1v6sXL92b/hizV8rEwfzDnRjPNPiVDg6lOYV8OW45+mc7OlrnIRkXgLxGJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dh0IK0k0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA724606A336
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dh0IK0k0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758031F00936;
	Mon,  7 Dec 2026 22:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683698;
	bh=2hOI76V1eX0cxs7VP3VV3ateIUWZOxzNrJi0GpCqWHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dh0IK0k0ulhIaIjRDjk9ZO+CjqtfrASRK1VukX5LF+c7MxYQAEXwOUeTEPtfbBE1f
	 wdmPRvYArwbBmcQJIZ3O6B84unfVJ9hlhZ+y4YN6XgMh/0G7vCCe1MKcgYbZ8WPNR6
	 g6e4YiH5IQnjjhz6CRwxM9pvU42fBYLTKQt48e5kdLA7iEHvzWhuCEevgGhGFKsPjQ
	 Wosq7ObpxOxP29pEVapproCy+XUtQKk9NQCPBP4KdG6a5ZpMexnoRSJrKeETHVeoCO
	 L5OL126cu4eEL0mAuBUlAnTobi6DfJiOn0iZnCdv+YBq4h57TjCZlSgp7XqucLW+6Z
	 Kf5EQN4iEfmhQ==
Message-ID: <sashiko-outbox-255330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/40] tracing/timekeeping: Add a tracepoint for
 auxiliary clock conversion updates
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-24-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-24-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:48:18 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] tracing/timekeeping: opaque __field_struct in conversion
  update tracepoint
- [Medium] timekeeping: late mult_was_set_seq increment drops aux clock
  conv updates
- [Medium] timekeeping: clock_was_set_seq updated outside tk_core.seq
  for aux clocks
- [Low] tracing/timekeeping: unguarded auxclock tracepoint when
  POSIX_AUX_CLOCKS=3Dn
--

commit 89c0c43ccf9d688cb5e36d25e26cc136b2e78af3
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

tracing/timekeeping: Add a tracepoint for auxiliary clock conversion updates

This commit adds the timekeeping_auxclock_conversion_update tracepoint
and emits it from tk_aux_update_core_mono_conv() whenever auxiliary clock
conversion parameters are updated.

> diff --git a/include/trace/events/timekeeping.h b/include/trace/events/ti=
mekeeping.h
> index e6fd73ff6741b..6e82043b27117 100644
> --- a/include/trace/events/timekeeping.h
> +++ b/include/trace/events/timekeeping.h

[ ... ]

> @@ -28,6 +29,29 @@ TRACE_EVENT(timekeeping_auxclock_deviation,
>  		  decode_clockid(__entry->clock), __entry->deviation)
>  );
> =20
> +TRACE_EVENT(timekeeping_auxclock_conversion_update,

[Severity: Low]
Should this tracepoint be guarded with #ifdef CONFIG_POSIX_AUX_CLOCKS?

kernel/time/timekeeping.c unconditionally instantiates the tracepoints
from this header, while tk_aux_update_core_mono_conv() is only compiled
when CONFIG_POSIX_AUX_CLOCKS=3Dy.  On default CONFIG_POSIX_AUX_CLOCKS=3Dn
builds with CONFIG_TRACEPOINTS=3Dy, this triggers an unused-tracepoint
warning under make UT=3D1, consumes up to ~5 KB of kernel memory, and
exposes an unreachable event in tracefs.

> +
> +	TP_PROTO(clockid_t clock, bool clock_valid, const struct tk_aux_mono_co=
nv *conv),
> +
> +	TP_ARGS(clock, clock_valid, conv),
> +
> +	TP_STRUCT__entry(
> +		__field(	clockid_t,			clock		)
> +		__field(	bool,				clock_valid	)
> +		__field_struct(	struct tk_aux_mono_conv,	conv		)
> +	),
> +
> +	TP_fast_assign(
> +		__entry->clock		=3D clock;
> +		__entry->clock_valid	=3D clock_valid;
> +		__entry->conv		=3D *conv;
> +	),
> +
> +	TP_printk("clock=3D%s valid=3D%d mono_base=3D%lld aux_base=3D%lld mono_=
mult=3D%u aux_mult=3D%u",
> +		  decode_clockid(__entry->clock), __entry->clock_valid, __entry->conv.=
mono_base,
> +		  __entry->conv.aux_base, __entry->conv.mono_mult, __entry->conv.aux_m=
ult)
> +);

[Severity: Medium]
Can userspace parsers and in-kernel filters handle __field_struct() for
struct tk_aux_mono_conv here?

__field_struct() exports conv as a single opaque 32-byte field in the
tracefs format file without member names or offsets, so libtraceevent,
trace-cmd, and perf cannot resolve REC->conv.mono_base and friends from
print fmt.  In-kernel filters and histograms also cannot match on the
conversion fields, and options/fields prints <INVALID-SIZE> for a
32-byte field.

Copying *conv also writes mono_to_aux_conv_mult and aux_to_mono_conv_mult
(8 unused bytes) into every ring-buffer record and ties the trace format
to an internal kernel struct layout.  Using individual scalar __field()
entries for the printed values would avoid both problems.

[ ... ]

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 2bccb7739cb4b..035e211008ff7 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -349,6 +349,9 @@ static void tk_aux_update_core_mono_conv(struct timek=
eeper *aux_tk, bool clock_w
>  	if (clock_valid)
>  		*mono_conv =3D updated_mono_conv;
>  	write_seqcount_end(&tk_core.seq);
> +
> +	trace_timekeeping_auxclock_conversion_update(tkid_to_clockid(aux_tk->id=
), clock_valid,
> +						     mono_conv);
>  }

[Severity: Medium]
Does the late increment of tks->mult_was_set_seq in __do_adjtimex()
(introduced in commit "timekeeping: Update the auxiliary to monotonic
clock conversion parameters on frequency change") cause auxiliary clock
frequency adjustments to miss updating tk_offsets.conv_aux[] and emitting
this tracepoint?

kernel/time/timekeeping.c:__do_adjtimex() {
	...
	if (adv_freq) {
		if (!aux_clock)
			tick_nohz_claim_do_timer();
		result->clock_set |=3D __timekeeping_advance(tkd, TK_ADV_FREQ);
		if (IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
			tks->mult_was_set_seq++;
	}

__timekeeping_advance() calls timekeeping_update_from_shadow() ->
tk_aux_update_core_mono_conv() and copies shadow_timekeeper into
timekeeper before mult_was_set_seq is incremented.  As a result,
aux_tk->mult_was_set_seq still equals core_tk->mult_was_set_seq during
TK_ADV_FREQ, leaving conversion parameters stale until the next tick or
deviation threshold.

Leaving shadow_timekeeper.mult_was_set_seq ahead of timekeeper also lets
an intervening timekeeping_restore_shadow() (e.g. a rejected
ADJ_SETOFFSET) discard the increment, or a core frequency adjustment
before the next tick advance core_tk->mult_was_set_seq to the same value
and cancel both updates.  In tk_aux_update_core_mono_conv(), syncing
aux_tk->mult_was_set_seq =3D core_tk->mult_was_set_seq only in the third
else-if branch similarly leaves it unsynced when clock_was_set or the
max-delta check triggers an update.

Incrementing tks->mult_was_set_seq before __timekeeping_advance() and
syncing aux_tk->mult_was_set_seq whenever do_update is true would avoid
these missed updates.

[Severity: Medium]
Can updating tk_offsets.clock_was_set_seq outside tk_core.seq in
timekeeping_update_from_shadow() (introduced in commit "timekeeping: Move
the clock_was_set sequence into tk_clock_offsets") race with readers of
tk_offsets?

For auxiliary timekeepers, timekeeping_update_from_shadow() holds
aux_tkd->seq, not tk_core.seq.  After tk_aux_update_core_mono_conv()
closes tk_core.seq, timekeeping_update_from_shadow() increments
tk_offsets.clock_was_set_seq when TK_CLOCK_WAS_SET is set:

CPU0 (aux clock update)             CPU1 (reader)
timekeeping_update_from_shadow()
  write_seqcount_begin(&aux_tkd->seq)
  tk_aux_update_core_mono_conv()
    write_seqcount_begin(&tk_core.seq)
    ...
    write_seqcount_end(&tk_core.seq)
                                    ktime_get_update_offsets_now()
                                      read_seqcount_begin(&tk_core.seq)
  tk_offsets.clock_was_set_seq++      if (clock_seq !=3D tk_offsets.clock_s=
eq)
                                        *tko =3D tk_offsets;  <-- data race
                                      read_seqcount_retry(&tk_core.seq, seq)

Because tk_offsets.clock_was_set_seq shares a union with the 64-bit
tk_offsets.clock_seq, a concurrent reader on 32-bit architectures can
observe a torn clock_seq or inconsistent tk_offsets copy without
retrying.  ktime_get_snapshot_id() and get_device_system_crosststamp()
similarly read tk_offsets.clock_was_set_seq under their own tkd->seq and
race with cross-timekeeper updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D24
