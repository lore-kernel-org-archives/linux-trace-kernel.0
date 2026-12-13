Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199480;
	b=NQef5D2D2n22RtUOKB2BgYUhiGs+fRxd1mO3mDYN2Sdg5X49xAbKyQxrYIivnd0t+yT5
	 SLyBPlMEYU1dNFu5QzRBAMfFyC36bp+kOz2pgfJVRC6n0OvX86xe+uqt+5ODTHE9Omh69
	 D+gXY5ueNTodzZOTZaB3yJpXcrozpC+lfT2cis0/BA2GGYQHPQ+2rdJeBxflg6cn7h/WV
	 U5x6MEHNuTePxcbaiRgdPO3oUGiPx0S35SQOCjCypNxq58d/L3iGDN7xr15KoFeJHQJj5
	 LKLBRkJ8uD3liGSLXNnB+dv2r4h+ikc8gTii7Vc90b55LVNys+Kz+xyv2rDzuA+Bukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SllXf5ux0mLlV1rZZd3PgBVZCoOqQL5p6oFTwYWI4mI=;
	b=FcwrpaXrdk5sUIwPqM5d7PWv6nyBY1UoqRzyRGnviI73qvz4uyuLLwbVkubrvSvDmRov
	 Mf9guY7X/CTrfIaNx5RxOwqaqnA4rTN1M6iYgpWatr/4PRdWk/H2g7z0MqKF9LLw8LaU+
	 5eNJBuoepFGHRe6RrrpeuSwm9lKxcyH99H9+cOaRs4oLSfRj7z5gTcmdtuObPZxvEtOwC
	 GZOtjJolQXJX+7UpuyhHBR2XlLNBgg71q0ICu5WFhqwVH66rohXnD7hAp2GRXTG8sxQ75
	 xmnU5deVIV443dA6OrytuCRwEULcnB3R06iWerousma+jv3CrS40qVyMvyURXFIOnzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="coLzQ/ur";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3F0606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coLzQ/ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E7D1F00936;
	Sun, 13 Dec 2026 22:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797199480;
	bh=SllXf5ux0mLlV1rZZd3PgBVZCoOqQL5p6oFTwYWI4mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=coLzQ/urmC1/QdRKKs2B13H7WnChk5VC2n5zgA0ChxmPHeYzBeP1BzopmVYECiI8a
	 KXihUKVIV8tWGMRHfoPhrPqoIhBnJN7YclQ53WV2TWSaxKOzO5JpCMPZLmpIlqRah9
	 2FSS1uDE5I8Ye+J9PiYiqSNwG8a/mGvSj6Xoesy56RTMKIyGGYD7kzCayxQXSLufVW
	 954mFPOxGw6FpTnoKS4xbWPGf2kK6iKqgD8feQorlzzSFsuHDyf4BRzuP4yCBpBwlZ
	 30JHmKX9QEI55xWc+mz7aSox2EkslrsYesGWiazscs53a4KeY2cbEH0/qVWMz1AAxU
	 qiVgRmHj4b/TQ==
Message-ID: <sashiko-outbox-267337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Close the tracer iterator after ftrace_dump()
 and kdb ftdump
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Carlier" <devnexen@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261213215505.166179-1-devnexen@gmail.com>
References: <20261213215505.166179-1-devnexen@gmail.com>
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
Date: Sun, 13 Dec 2026 22:04:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: ftrace_dump_one() calls trace_close_iter() under
  local_irq_save()
- [Medium] tracing: kdb_ftdump() calls trace_close_iter() under raw
  dbg_slave_lock
--

commit 42efd97c6437855582b99a17a13feb24c671d046
Author: David Carlier <devnexen@gmail.com>

tracing: Close the tracer iterator after ftrace_dump() and kdb ftdump

This commit adds trace_close_iter() to invoke the active tracer's
close() callback and calls it at the end of ftrace_dump_one() and
kdb_ftdump().

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index 8014ac23a404b..b2846fc349760 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c

[ ... ]

> @@ -9540,6 +9546,8 @@ static void ftrace_dump_one(struct trace_array *tr,=
 enum ftrace_dump_mode dump_m
>  	else
>  		printk(KERN_TRACE "---------------------------------\n");
> =20
> +	trace_close_iter(&iter);
> +
>  	tr->trace_flags |=3D old_userobj;
> =20
>  	tracer_tracing_enable(tr);

[Severity: Medium]
Can trace_close_iter() sleep in atomic context or deadlock on pcpu_lock
here?

ftrace_dump_one() runs with interrupts disabled under local_irq_save(),
and callers such as SysRq-z or oops can also enter from hardirq, NMI, or
raw_spinlock contexts.

With function_graph active, trace_close_iter() calls graph_trace_close()
-> free_percpu() and kfree(), which acquire the non-raw spinlocks
pcpu_lock and SLUB's list_lock.

On CONFIG_PREEMPT_RT this sleeps in atomic context.  On non-RT kernels it
triggers CONFIG_PROVE_RAW_LOCK_NESTING splats and can deadlock if the
interrupted CPU already holds either lock.

[ ... ]

> diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
> index b30795f340793..e135a9eaca1d9 100644
> --- a/kernel/trace/trace_kdb.c
> +++ b/kernel/trace/trace_kdb.c
> @@ -130,6 +130,8 @@ static int kdb_ftdump(int argc, const char **argv)
> =20
>  	ftrace_dump_buf(skip_entries, cpu_file);
> =20
> +	trace_close_iter(&iter);
> +
>  	tracer_tracing_enable(iter.tr);
> =20
>  	kdb_trap_printk--;

[Severity: Medium]
Is it safe to call trace_close_iter() while dbg_slave_lock is held and
secondary CPUs are halted?

kgdb_cpu_enter() acquires raw_spin_lock(&dbg_slave_lock) and stops all
other online CPUs in kgdb_wait() before invoking kdb_stub() ->
kdb_ftdump() with interrupts disabled.

With function_graph active, trace_close_iter() calls graph_trace_close()
-> free_percpu() and kfree(), which acquire non-raw spinlocks (pcpu_lock,
SLUB's list_lock, and workqueue pool locks via
pcpu_schedule_balance_work()).

Nesting a non-raw spinlock inside dbg_slave_lock triggers
CONFIG_PROVE_RAW_LOCK_NESTING splats and sleeps in atomic context on
CONFIG_PREEMPT_RT.  If any halted secondary CPU already holds one of
those locks, the machine deadlocks permanently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213215505.1661=
79-1-devnexen@gmail.com?part=3D1
