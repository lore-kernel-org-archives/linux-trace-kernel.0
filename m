Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438307;
	b=yo148RAlsSbYjer9iCo6gYkFfx0hVI2tdpziBm4dgN6eYnBBqIvA65cYdnc32axaZyyk
	 GRoAtN7YVZJAzxhnPBcG4Iuf/ddbfXKtbWqQLRvMv/9xKn1G+X7UzhXKMZ7ZKlOOj5Hun
	 3ZxWOVaOGgq1q9R5CbcdSKhXN06FRMPyFHwtPGO1zuodtr+AKecnGpPDZszgm3u/1OB3y
	 UOnrYnTBJDKgHVu/zYvSN55RO/YA+7k4jG1xn1vbgszu9dvrNSUB56qUGJcS8IQD3PJnl
	 cimBId6K8+EUQ8nZCfKgyKQvbTxiaOU5+ADnSuC8/VPz01lbQZ5Lt4RwXkY/7dNFlQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iDXmm9DfXiFKPNFqzcAOTuOxCujeL2epPFOyfEnRVGQ=;
	b=BWCujL6E9npmTOgdA2V6oI4Mc7TPHERB+xDYxnlZLNEqNLu7fsXnPD+7GvClt8rqn+hL
	 TKIT+QC7MPgFxsgL9sk3qM+tu+i8UI96OklCDXAalllx/mBTA3BYeWv3dmmoY8M7vo3Vf
	 Nv8D9w52/9ln+s1fT2SMX9KaCN/Co3K7PfRGYO9SW9t6rTryOPKfOcYyBPG+wr51pbydw
	 q8T2Xw9bivJRPVJ25vnEanMcq//d0/Jo7MCa6EDv37qEy+dIRE86dDffRmigxr2SSkCVy
	 U4DtxRzVq8g0+Ebrj/5YF1/Iit37LdPbWNL9G9br7odj+cupesBtF0ZffCzQmXTtxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkCDRFn3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3808606A33C
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkCDRFn3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D87D1F0156A;
	Wed, 16 Dec 2026 16:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438307;
	bh=iDXmm9DfXiFKPNFqzcAOTuOxCujeL2epPFOyfEnRVGQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PkCDRFn3AMsxCqpoNZZ76GzvhUuV8vm7XLqk5nCUJ8D4RvIRzav5H52NgjVB7x7pr
	 ipZq4Eltrqgg4kg4n9mvwRLiLK+MJ/O9w3JDdeL/rfI7P+BB5UcRRrnPJVrknNnrcW
	 xn+b/4/Hwoehjivhhrc+BXAjyBbmnGiYS3m9S06aHNe3sZMqlAsrYpehODXzTacQZ0
	 Jnh+9tsLFATtT/VQBrGPHFue79GHoxzCOVrv7yF3tFgKMA38SrZ44W02b2YNxm0V8x
	 T7oxSNzGM20TLTlOIXeTNFtBnTnjuouRQql60tyRxPpl6HjJbKG5d5Fled86+WXC5e
	 TH9KBbGTPOF+g==
Message-ID: <sashiko-outbox-273464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] tracing: Publish trace_buffered_event with
 release barrier
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216144524.46878-3-mhiramat@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
 <20261216144524.46878-3-mhiramat@kernel.org>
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
Date: Wed, 16 Dec 2026 16:25:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: hot-path overhead from READ_ONCE(*this_cpu_ptr()) on
  commit paths
--

commit ff40d6cb7bd0ecaa33738b5462dcada8efad4e1c
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing: Publish trace_buffered_event with release barrier

This commit allocates per-CPU trace_buffered_event pages with __GFP_ZERO,
publishes them with smp_store_release(), clears them with WRITE_ONCE()
before freeing, and switches reader fast paths to
READ_ONCE(*this_cpu_ptr(&trace_buffered_event)).

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index bfe405f1fbe9f..c37a5f3e58e90 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c

[ ... ]

> @@ -6613,7 +6619,7 @@ static int tracing_time_stamp_mode_open(struct inod=
e *inode, struct file *file)
> =20
>  u64 tracing_event_time_stamp(struct trace_buffer *buffer, struct ring_bu=
ffer_event *rbe)
>  {
> -	if (rbe =3D=3D this_cpu_read(trace_buffered_event))
> +	if (rbe =3D=3D READ_ONCE(*this_cpu_ptr(&trace_buffered_event)))
>  		return ring_buffer_time_stamp(buffer);
> =20
>  	return ring_buffer_event_time_stamp(buffer, rbe);
> diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> index 0211db62d6a12..f01ffe4e5fd4d 100644
> --- a/kernel/trace/trace.h
> +++ b/kernel/trace/trace.h
> @@ -1693,7 +1693,7 @@ __buffer_unlock_commit(struct trace_buffer *buffer,=
 struct ring_buffer_event *ev
>  	__this_cpu_write(trace_taskinfo_save, true);
> =20
>  	/* If this is the temp buffer, we need to commit fully */
> -	if (this_cpu_read(trace_buffered_event) =3D=3D event) {
> +	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) =3D=3D event) {
>  		/* Length is in event->array[0] */
>  		ring_buffer_write(buffer, event->array[0], &event->array[1]);
>  		/* Release the temp buffer */
> @@ -1708,7 +1708,7 @@ static inline void
>  __trace_event_discard_commit(struct trace_buffer *buffer,
>  			     struct ring_buffer_event *event)
>  {
> -	if (this_cpu_read(trace_buffered_event) =3D=3D event) {
> +	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) =3D=3D event) {
>  		/* Simply release the temp buffer and enable preemption */
>  		this_cpu_dec(trace_buffered_event_cnt);
>  		preempt_enable_notrace();

[Severity: Medium]
Does replacing this_cpu_read(trace_buffered_event) with
READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) add unnecessary hot-path
overhead on these comparison-only paths?

__buffer_unlock_commit() is inlined into trace_function() and every
tracepoint commit, even when no filters or buffered events are active.  On
x86_64, *this_cpu_ptr() replaces a single %gs-relative load with two
dependent loads (this_cpu_off plus dereference).

On arm64 with CONFIG_LTO, READ_ONCE() emits an ldar/ldapr acquire load with
a memory clobber, and on CONFIG_DEBUG_PREEMPT kernels, this_cpu_ptr() adds
an out-of-line debug_smp_processor_id() call.

Only trace_event_buffer_lock_reserve() dereferences the loaded pointer in
trace_event_setup(), so only that site needs an address-dependency chain
paired with smp_store_release().  The three comparison-only sites never
dereference the pointer, and this_cpu_read() is already single-copy-atomic.

Can these three sites keep using this_cpu_read(trace_buffered_event), and
trace_event_buffer_lock_reserve() use raw_cpu_ptr() since preemption is
already disabled there?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216144524.4687=
8-1-mhiramat@kernel.org?part=3D2
