Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349850;
	b=OQ8I8ieibnBaRaId5RtNiDW/DmkFrieL1dXYzWk+EpWa8qAMUqNxwKS+7YVKyre8NJn3
	 5RDgqezNUeE2Ca7SuGltAt/nln5V2H20dPBaVJi/DByIdKphBnfvVw/MxJhaJmq1IaUFS
	 xlqQvVclEqUF0uJ+sht/74OBdY3eGKAuxMmwGnXIz2mQrrzG493kjn8Sa6vRSpiEUJaHV
	 12396+1QPkMkWpk9vd3r0WAluEWUaMZjwlRpwm+vqA2OFf0mAmD+ZGGSxPreu1ansRWUb
	 FYnSRz+hoJqzrd3nK2qmtGBVZeSUpeHtzZI/uoo02jUPkwYCtkjXc1yhsk8m1EFcmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hk7PG8DVtlp3CRO5qZMK8UDb5wDwH9o5h5+82iDVcDw=;
	b=IFu8tmZSng2w9Ir9pYCMsJ6msW9sMbCexoa5sTPNnkIDMLssFZJQLG2D/MD2kd2GEXWW
	 ZWMDDRC6M0E7zn6m8vbQ4TZn9IvGOVYyLKLFrAeCW9Gtok7vDsunS4AwD1NXs+VFxXqF3
	 2UfXk+PcaV3D95EEMoT9O0cDJkXMh5Z09PHOIz7ZBmnCIPO/DNjMTpKRiaQSBybzJRQVP
	 1yy8UBeUrzROTcurX3vErkgn/8bxx8GyKjrdpN3xMf3JwXw43fIl0R5apFGSsrWV7ONSc
	 b6UMgf+Y5i3eBz6j0O5s+GFwV28jgUDkTo8xIKXzxq7K/WWSXlQKtU8Y3dHcNTHGRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILHk62+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6348B606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILHk62+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B681F00936;
	Tue, 15 Dec 2026 15:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349850;
	bh=hk7PG8DVtlp3CRO5qZMK8UDb5wDwH9o5h5+82iDVcDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ILHk62+0DwR2hY8YdLTMltDdQYeFAMDvla7VAZocUqKB4V7D4aAQIWgw9HtNKLh1+
	 gIoA8IIhg4f54xZJj8LaRafSl0hFBRLavxawIHRmKH07xOVvYxtfPi0nTQKC5rZmrd
	 KCcqQFrsIsW+GpqywN6nOki7bD/r91ZSjYi1BSfU84fck46Q6twbnE8xGdn/IMLVr7
	 c9ViOg7yehDEUMA26nSrcjKk/UtN1uzTH1ihyoKfukDFP35eQztFlfWQgVAHiCgfpI
	 +Mi0yWuBOnPs6aPPKjupWYrncslSfzJ1VYUTC+JUciUX8AYFUpQOK5eZAFVAJXPoGd
	 Ft/2LvXIHv1rg==
Message-ID: <sashiko-outbox-271011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 5/5] tracing: Batch tracepoint updates in
 ftrace_clear_events()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v1-5-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
 <20261215-tracepoint-batch-v1-5-ba652060c3f6@gmail.com>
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
Date: Tue, 15 Dec 2026 15:50:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: ftrace_event_batch_add() queues no-op events,
  fragmenting batches
- [Low] tracing: define and initialize __free(kfree) batch in one
  statement
--

commit 763cfe4ba48347ad3f9ca9eb0f62446b9e7925d1
Author: Jim Cromie <jim.cromie@gmail.com>

tracing: Batch tracepoint updates in ftrace_clear_events()

This commit extracts the 256-entry batch queueing and flushing logic from
__ftrace_set_clr_event_nolock() into ftrace_event_batch_add(), and uses it
in ftrace_clear_events() to batch tracepoint unregistrations when clearing
set_event.

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 9ef7f3a392fde..15033e2699f85 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -1065,6 +1065,26 @@ static int ftrace_event_enable_disable_batch(struc=
t trace_array *tr,
>  	return ret;
>  }
> =20
> +static int ftrace_event_batch_add(struct trace_array *tr,
> +				  struct trace_event_file **batch,
> +				  unsigned int *nr_batch,
> +				  struct trace_event_file *file, int set)
> +{
> +	struct trace_event_call *call =3D file->event_call;
> +
> +	if (!batch || !call->class || call->class->reg !=3D trace_event_reg)
> +		return ftrace_event_enable_disable(file, set);
> +
> +	batch[(*nr_batch)++] =3D file;
> +	if (*nr_batch =3D=3D EVENT_TP_BATCH_SIZE) {
> +		int ret =3D ftrace_event_enable_disable_batch(tr, batch,
> +							    *nr_batch, set);
> +		*nr_batch =3D 0;
> +		return ret;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can queueing already-disabled or soft-mode events here defeat batching
when a sparse set of events is enabled?

ftrace_clear_events() walks all of tr->events, and every trace_event_reg
entry takes a slot in batch[].  ftrace_event_enable_disable_batch() only
filters down to nr_todo after 256 entries trigger a flush, so sparse
enabled events still hit separate tracepoint_batch text-poke IPIs.

Filtering out no-op and flag-only entries before queueing would pack up
to 256 real tracepoint transitions into each flush.

[ ... ]

> @@ -1189,12 +1209,17 @@ static int cache_mod(struct trace_array *tr, cons=
t char *mod, int set,
> =20
>  static void ftrace_clear_events(struct trace_array *tr)
>  {
> +	struct trace_event_file **batch __free(kfree) =3D NULL;
>  	struct trace_event_file *file;
> +	unsigned int nr_batch =3D 0;
> +
> +	batch =3D kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL=
);

[Severity: Low]
Could batch be defined and initialized in a single statement here,
matching the recommendation in include/linux/cleanup.h for __free()
variables?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v1-0-ba652060c3f6@gmail.com?part=3D5
