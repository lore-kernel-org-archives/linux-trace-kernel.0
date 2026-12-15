Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349500;
	b=Clwx7P5XsloL3akb7UN2NeTZVYyO8EBcSjIhkP/6skUPufjR6Jox7gr3B/e7OqZsn44f
	 gmqJUA4eRcAfCy7FpALdO/LM9muxVIwubEqAttCvm8gmiAmv8hrbp14zfm85uz5DWOkpu
	 D6AOj7A5kg9VGBkJygYeMhzH/ps9HHvm4r1x3p+HXw0kVPWo5+/ekoIwV1wjKh1RaSLnV
	 YrgrLzspY/WapgbdpraX83g7bzG6/W4SOKpB+yxccgP3L9crMo02hOW4YcH+C+gTHevxf
	 5jvB5aAV1Atj2IzxGargiCoUz1yTmMwZ1uQfLWnF8rHob2K12OodJ4n02ycqd/VQkNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QfAYTlhjp/1V5RmSu+9w81d24LwHHDr8tFWA/f6aIgY=;
	b=s4FhNuTQ+5pU2c7+uzUS5+uoWz0rxaw5Js48QysTp8OKe9alxSLzP2vOk2HHXNYw1HeA
	 RE9APd+SRMqlFcoIpQXrFkoSQl7uwv9HoqQwQBJYtl3zXKBaIaHlsZt9HxTgP0Pngrb75
	 n3WFGj5XTASNZerCByltZGZ2VRrBfIPck+QDFZ13+3KWXPUdHdIMKupKilTh8dMNqdVDm
	 afelFQh6riXQIGwO3IFgfpbDPV0X6JVQqb5JPFUUB2qRbeF6JOjBRQ893q0THN3vT1Pgx
	 1xGghdQRwpuBl5cOjiqdSyn5YyJyAOZWh0OvSlbO4jafNNk5b+O69m5qdbEsvq9ahPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3Lf7S6H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF4A606A322
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3Lf7S6H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B671F0156E;
	Tue, 15 Dec 2026 15:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349500;
	bh=QfAYTlhjp/1V5RmSu+9w81d24LwHHDr8tFWA/f6aIgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V3Lf7S6HpmAWB7C+zgDaKw/qqOrxR9qxXuGEQY/z5u4fK7SetAN1aGJDWWA5IizkX
	 zI73W0ZYooRjhbsjetZrk4wqHBboBnsw5+ULzMqSRpsuuq1qyPYJGspsv8Epj/KBHF
	 2WqATrrZICs9pei/hQMLri4HUip7ncJ+sT7csP3LZzlIlfwyyTaEpi1DLN+6tBFaTK
	 PY6/u1WpnzCX6V4suPvKKrISRH7Dzpkz5Bhv/QV4B7OLAf2q76tmP8u0+YFAsVWpng
	 phmQVBI7d26Mc/PX9Z+yrp21xIu+VUbQixlpgxVR/FNRJfRWNEEsQsvu6RNjgj0v1X
	 av9ymvr4P0CPw==
Message-ID: <sashiko-outbox-270997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 4/5] tracing: Batch tracepoint updates across mass
 event enable/disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v1-4-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
 <20261215-tracepoint-batch-v1-4-ba652060c3f6@gmail.com>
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
Date: Tue, 15 Dec 2026 15:44:59 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] tracing: __ftrace_set_clr_event_nolock() queues no-op files
  into batches
- [Low] tracing: split __free(kfree) init of batch in
  __ftrace_set_clr_event_nolock()
- [Low] tracing: mixing guard(tracepoint_batch) with goto in
  tracing_sched_register()
- [Low] tracing: split __free(kfree) init in
  __ftrace_set_clr_event_nolock()
--

commit f64877bb28a9c7ae4f012e09250b00489d48f1da
Author: Jim Cromie <jim.cromie@gmail.com>

tracing: Batch tracepoint updates across mass event enable/disable

This commit batches tracepoint registrations and unregistrations in
tracing_sched_register(), tracing_sched_unregister(), and
__ftrace_set_clr_event_nolock() using tracepoint_batch.

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 394d7cde1a703..9ef7f3a392fde 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c

[ ... ]

> @@ -1371,12 +1493,16 @@ __ftrace_set_clr_event_nolock(struct trace_array =
*tr, const char *match,
>  			      const char *mod, char *filter)
>  {
>  	struct trace_event_file *file;
> +	struct trace_event_file **batch __free(kfree) =3D NULL;
>  	struct trace_event_call *call;
>  	char *module __free(kfree) =3D NULL;
>  	const char *name;
> +	unsigned int nr_batch =3D 0;
>  	int ret =3D -EINVAL;
>  	int eret =3D 0;
> =20
> +	batch =3D kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL=
);
> +
>  	if (mod) {
>  		char *p;

[Severity: Low]
This isn't a bug, but batch is unconditionally allocated before any
control flow, so it can be defined and initialized in a single statement
instead of declaring it as NULL and assigning it below.

> @@ -1421,8 +1547,20 @@ __ftrace_set_clr_event_nolock(struct trace_array *=
tr, const char *match,
>  		if (filter)
>  			ret =3D apply_event_filter(file, filter);
> =20
> -		if (!filter || !ret)
> -			ret =3D ftrace_event_enable_disable(file, set);
> +		if (!filter || !ret) {
> +			if (batch && call->class->reg =3D=3D trace_event_reg) {
> +				batch[nr_batch++] =3D file;
> +				if (nr_batch =3D=3D EVENT_TP_BATCH_SIZE) {
> +					ret =3D ftrace_event_enable_disable_batch(tr, batch,
> +										nr_batch, set);
> +					nr_batch =3D 0;
> +				} else {
> +					ret =3D 0;
> +				}
> +			} else {
> +				ret =3D ftrace_event_enable_disable(file, set);
> +			}
> +		}
> =20
>  		/*
>  		 * Save the first error and return that. Some events

[Severity: Medium]
Does queueing every matching file into batch[] before filtering no-ops
split sparse updates into multiple text-poke IPI flushes?

ftrace_event_enable_disable_batch() drops already-disabled, soft-mode, and
already-enabled files only after batch[] hits EVENT_TP_BATCH_SIZE.  When
disabling a few dozen active events across ~1,500-2,500 events, no-ops
fill the chunks and force a flush per 256-event window instead of one.

Filtering on enabled and soft_mode state (and updating
EVENT_FILE_FL_SOFT_DISABLED_BIT) before queueing into batch[] would ensure
every slot is a real tracepoint update.

[ ... ]

> diff --git a/kernel/trace/trace_sched_switch.c b/kernel/trace/trace_sched=
_switch.c
> index 1bd351c1fbfb5..c1ca71797dd95 100644
> --- a/kernel/trace/trace_sched_switch.c
> +++ b/kernel/trace/trace_sched_switch.c
> @@ -53,6 +53,8 @@ static int tracing_sched_register(void)
>  {
>  	int ret;
> =20
> +	guard(tracepoint_batch)();
> +
>  	ret =3D register_trace_sched_wakeup(probe_sched_wakeup, NULL);
>  	if (ret) {
>  		pr_info("wakeup trace: Couldn't activate tracepoint"

[Severity: Low]
This isn't a bug, but tracing_sched_register() still uses goto-based error
unwinding (fail_deprobe and fail_deprobe_wake_new), so adding
guard(tracepoint_batch)() mixes scope-based cleanup with goto labels in
the same function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v1-0-ba652060c3f6@gmail.com?part=3D4
