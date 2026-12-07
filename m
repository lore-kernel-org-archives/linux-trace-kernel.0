Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682874;
	b=xbhJMho/SesvcThfQriCzX951q/HhpCAPtInO9U34DT0G6BVrxURNiDb9zsuvxppWK5O
	 2g79w9KBORy6XuxtUuXvDGnin4aiYAlD9z7Tu8yDm2SvzjCRCbntsj7/GxGZilT6Koceb
	 rDG7j06bgk60OP1l9kp28LhaYPYB3/kcd6Cks5RWXCJ1LpECMT+IMdMYDg6yf6BJYr4HH
	 aeC9jtmbKm6Z/dnSeVvUmQRJJEeE1+sfFg4zYykqyhc+N0uNoX3KuJ6/BcBwIDC1BT7oS
	 l7E21MaMimVAk+P921Ki7t8ray81r/1h6Nl13t1asUR/Axfrzjo2RZUpGNxIRAeR4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jFt4Q3/RZpzUHicF2agKVH48gF+PqAVgRqoJvlTXy+A=;
	b=UMRIZSZQzSvDzS+wDHICvixi/nCeXOvYHtoU2vfb8QKzN8gwjRemn88zY9+7kO62Nace
	 Aqswrm1HzsuSXv85ry1vIXWRNzIop4oFlrP8lkilEHtRPEt0AGZ2sD60H1lRnG9Avrtox
	 YakNM0BVbUziuSbtY5MdU2ZZ3ukUU4WwhDZPVWsgV5a9dBxq8NfgUDfc4SBdLwTWrJEw/
	 VSnPAIVwQvK9zmx2Jtxwt6wmH3i6wJILK3BI2CLb6xNOlQpmT7gGDCpPhc2ODxGyJqZ0q
	 tKpce0HrsiUR4ufFqSH2SlZyddCf5ygG9usgT5DOnRVPdqY4JXTA65ElJjsfMhYQScg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4fRKf9V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C432606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4fRKf9V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B851F00936;
	Mon,  7 Dec 2026 22:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682873;
	bh=jFt4Q3/RZpzUHicF2agKVH48gF+PqAVgRqoJvlTXy+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T4fRKf9VsJX5khq6Y88KsUQcnqgaUV2UqwFvYn7F4rsDStsDMGZKykj0+bLw7T3RM
	 JzeMFU6Qnzcu/ekn4zX3jDrhDoZ4zQ4Bmu3FE9yRhRKgLb9IHvr+1VJ+xemmo8VzNt
	 iJy5joImUkSeCpr+beTEukDnmihvnqHBd4J9aU+VCxmnDUPe389SZoricrBZ/MsUY0
	 1/lUYsINPr5hQCMork2V+ZaDH1MWh75eMrKXr/sMnE9qRYfOKJiwFX/UTOpKpwqRS0
	 unHyGLEv0NZCMhsTrKazf8Cx0KEMX0oMnBYUbLqQ/jUo8CSW6DCx9EFTeCqMj/L0TV
	 d4xR2qDNSyZ1w==
Message-ID: <sashiko-outbox-255298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/40] tracing/timekeeping: Add a tracepoint for the
 deviation of auxiliary clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-23-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-23-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:34:33 +0000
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
- [Medium] tracing/timekeeping: trailing comma in decode_clockid()
  breaks print_fmt
- [Medium] timekeeping: mult_was_set_seq incremented after
  __timekeeping_advance()
- [Medium] timekeeping: tk_offsets.clock_was_set_seq updated outside
  tk_core.seq
- [Low] tracing/timekeeping: unused auxclock tracepoint when
  POSIX_AUX_CLOCKS is off
--

commit c525086b437af2d56c076e2d431e72819221d065
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

tracing/timekeeping: Add a tracepoint for the deviation of auxiliary clocks

This commit adds the timekeeping_auxclock_deviation tracepoint and emits it
from tk_aux_update_core_mono_conv() when checking auxiliary clock conversion
deviation.

> diff --git a/include/trace/events/timekeeping.h b/include/trace/events/ti=
mekeeping.h
> index e982bb179e616..e6fd73ff6741b 100644
> --- a/include/trace/events/timekeeping.h
> +++ b/include/trace/events/timekeeping.h
> @@ -6,6 +6,27 @@
>  #define _TRACE_TIMEKEEPING_H
> =20
>  #include <linux/tracepoint.h>
> +#include <trace/misc/timekeeping.h>
> +
> +TRACE_EVENT(timekeeping_auxclock_deviation,

[Severity: Low]
Should timekeeping_auxclock_deviation be guarded with
#ifdef CONFIG_POSIX_AUX_CLOCKS?

kernel/time/timekeeping.c defines CREATE_TRACE_POINTS and includes
trace/events/timekeeping.h unconditionally, while the sole caller in
tk_aux_update_core_mono_conv() is compiled only when CONFIG_POSIX_AUX_CLOCKS
is enabled.  With the default CONFIG_POSIX_AUX_CLOCKS=3Dn, this leaves a de=
ad
events/timekeeping/timekeeping_auxclock_deviation entry in tracefs, wastes
around 5 KB of kernel memory, and triggers an unused-tracepoint warning from
scripts/tracepoint-update under make UT=3D1.

[ ... ]

> +	TP_printk("clock=3D%s deviation=3D%lldns",
> +		  decode_clockid(__entry->clock), __entry->deviation)
> +);

[Severity: Medium]
Does decode_clockid() emit a trailing comma in print_fmt that breaks
userspace parsers?

In include/trace/misc/timekeeping.h, decode_clockid() leaves a trailing com=
ma
before ')' both when CONFIG_POSIX_AUX_CLOCKS is enabled and when it is
disabled:

include/trace/misc/timekeeping.h:
	...
		{ CLOCK_AUX + 7,	"CLOCK_AUX7"		},
	...
#define decode_clockid(type)						\
	__print_symbolic(type,						\
		...
		{ CLOCK_TAI,		"CLOCK_TAI"		},	\
		_aux_clock_clockid_symbols				\
	)

Because TP_printk() stringifies __print_symbolic() verbatim into the tracefs
format file, libtraceevent-based tools such as perf and trace-cmd report a
parse error on the trailing comma.  Omitting the comma after CLOCK_TAI and
putting leading commas on the _aux_clock_clockid_symbols entries avoids it =
in
both configurations.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index ef73c7cfa6dd5..2bccb7739cb4b 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c

[ ... ]

> @@ -327,6 +328,7 @@ static void tk_aux_update_core_mono_conv(struct timek=
eeper *aux_tk, bool clock_w
>  		 */
>  		deviation =3D ktime_sub(ktime_mono_to_aux(mono_conv, mono_now), aux_no=
w);
>  		do_update =3D abs(deviation) >=3D TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS;
> +		trace_timekeeping_auxclock_deviation(tkid_to_clockid(aux_tk->id), devi=
ation);
>  	}
> =20
>  	if (!do_update)

[Severity: Medium]
Can an auxiliary clock frequency adjustment reach this deviation tracepoint
instead of updating the conversion parameters?

In __do_adjtimex() (from commit "timekeeping: Update the auxiliary to
monotonic clock conversion parameters on frequency change"),
tks->mult_was_set_seq is incremented after __timekeeping_advance():

kernel/time/timekeeping.c:__do_adjtimex() {
	...
	if (adv_freq) {
		if (!aux_clock)
			tick_nohz_claim_do_timer();
		result->clock_set |=3D __timekeeping_advance(tkd, TK_ADV_FREQ);
		if (IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
			tks->mult_was_set_seq++;
	}
}

When clock_adjtime() changes an auxiliary clock's frequency,
__timekeeping_advance() -> timekeeping_update_from_shadow() ->
tk_aux_update_core_mono_conv() sees aux_tk->mult_was_set_seq =3D=3D
core_tk->mult_was_set_seq, skips updating tk_offsets.conv_aux[], and emits
trace_timekeeping_auxclock_deviation() against stale parameters.  If the co=
re
clock frequency is also adjusted before the next tick, both counters
increment by one and match again, leaving the conversion parameters stale
until the deviation hits 25ns or half of TK_AUX_MONO_CONV_MAX_DELTA_NS
elapses.  Incrementing tks->mult_was_set_seq before __timekeeping_advance()
would update the parameters immediately.

[Severity: Medium]
Is tk_offsets.clock_was_set_seq updated without holding tk_core.seq when
timekeeping_update_from_shadow() runs for an auxiliary clock?

When an auxiliary clock undergoes a TK_CLOCK_WAS_SET update (for example fr=
om
aux_clock_set()), timekeeping_update_from_shadow() holds aux_tkd->seq and
calls tk_aux_update_core_mono_conv(), which closes tk_core.seq before
returning.  The subsequent tk_offsets.clock_was_set_seq++ then races with
lockless readers of tk_offsets.clock_seq (which shares a 64-bit union with
clock_was_set_seq):

CPU0                                CPU1
timekeeping_update_from_shadow()
  write_seqcount_begin(&aux_tkd->seq)
  tk_aux_update_core_mono_conv()
    write_seqcount_begin(&tk_core.seq)
    write_seqcount_end(&tk_core.seq)
                                    ktime_get_update_offsets_now()
                                      read_seqcount_begin(&tk_core.seq)
  tk_offsets.clock_was_set_seq++;     if (clock_seq !=3D tk_offsets.clock_s=
eq)
    <-- data race on clock_seq

ktime_get_snapshot_id() and get_device_system_crosststamp() also read
tk_offsets.clock_was_set_seq under tkd->seq rather than tk_core.seq, so they
do not serialize against updates from another timekeeper either.  This can
trigger KCSAN data race warnings and torn or inconsistent reads of
tk_offsets.clock_seq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D23
