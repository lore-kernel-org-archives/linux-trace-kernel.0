Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344807;
	b=b2XCFdjdY3gNL/Vv8U3qY0v9onvm/tuzeROrajuMMdVaGRDNC3NcjeU5hMe1jHQcQ/an
	 dUB1WCU95WojQtiLZDr6lvzMoR0e4mVS54FgHOxyn4c3dkbP78JU0utjEWZW4qC6LAk4H
	 LAfojvdq+4/oCh+mAa/J8qDIeKo2JGLddFr4YYGiewAf1aYvAYDu9rWjTu1fxN3zxo8dq
	 kDCSqjY7I8O+3SH0KLiImTkn+1YaAyvR6CUJOtfx4EC8Ds+ufeEVtcmZkUtPacScMJONB
	 nI7IHMi3O19Op+0QTqhNaHavXppdG+uh+rhDg07eu6V1oYJF+Lbepf3QinS8QRRyvjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vdAgfpAl3MoOYaeqUJtCTgtuqeHbruAQPk1KorvbC2Q=;
	b=kFEb+yRo+SBCAEOWGuCm7nG5nH+xeaKOpKrslRfR4qXt4OeHNOsAAlE039w65YSTUIHA
	 MJkfr8M5vgmYr70l/xhAbm4LVEQHDxoqj8RHH75FnSe1Be6T9NM9lzzpcftmWi3QkduRQ
	 I66MWIr65sGKXe/zzuDALGABAr7ZL5u3gbCJx928mcL5xvF8JXdvYrfZfjvvhUJqgIdbk
	 qVc8hajUUYN4eaRVT1Me7K+imMDctK6X0/UNkD107W7dg7jFHEYvsq1qWQ6yy+/7w+Zg3
	 pzyG3CtMcSvT9fiLyVQKZ2LYaKHVv48O0oGkAteFqopCpdkFfMpHquks3drzfpV9J/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+fB9SXF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2B2606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+fB9SXF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EF51F00936;
	Tue, 15 Dec 2026 14:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344807;
	bh=vdAgfpAl3MoOYaeqUJtCTgtuqeHbruAQPk1KorvbC2Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n+fB9SXFO0cY0h3OTAqoMNlXAX/G2c1FesGP85uedxJlPT8YrJliQ+nu6o5r3FM8y
	 XMFT+bRBUrJ5N9giBtVHUAAn6ujpAB/XLNCxYijhZ15L4lWTi8vVGMdC5PHLF5cuBb
	 IZ4WqEH7TsjabPF2cDC8NL1zp1dQOQlMO9gICoNbUnB3T6PmqweLOxO65nxBwHnbvc
	 62ESkxzPDHf1OXZAKNBVyOTTRqT5n/xwoY0142AgP/RsOYTZy+Qlk/RxOU6wKUm21l
	 NrmnlBIunYUjbQgmAk8wE5OjPORKbOkjRtawhtfx931pP1MRyT1KOdnWKnDt4cwtRQ
	 lrF1iOA+ZnlVg==
Message-ID: <sashiko-outbox-270805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: show tracepoint_string() strings from modules
 in printk_formats
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chaosheng Qu" <quchaosheng000406@163.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <1797343937.113119.213280381830014@163.com>
References: <1797343937.113119.213280381830014@163.com>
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
Date: Tue, 15 Dec 2026 14:26:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] tracing: sleeping btrace_mutex lock in
  trace_is_tracepoint_string()
- [Medium] tracing: hold_module_tracepoint_str() nulls pointers on alloc
  failure
- [Medium] tracing: global btrace_mutex contention in
  trace_is_tracepoint_string()
- [Low] tracing: hold_module_tracepoint_str() duplicates bprintk format
  helper
- [Low] tracing: missing Fixes trailer for tracepoint_string() module
  support
--

commit 1feb9913842df70a6406ce9a790ef6ef13af48e5
Author: Chaosheng Qu <quchaosheng000406@163.com>

> tracing: show tracepoint_string() strings from modules in printk_formats
>
> tracepoint_string() stores the string pointer in the __tracepoint_str
> section so that userspace can map the pointer in a trace event back to
> the text.  For built-in code the section is walked when printk_formats
> is generated, but a module's __tracepoint_str section is never recorded:
> its tracepoint strings are missing from printk_formats, and
> trace_is_tracepoint_string() does not recognise them either.
>
> Record the module section in struct module and handle it the same way as
> __trace_printk_fmt: copy the strings when the module is loaded so they
> stay valid, add them to the format list and mark them as tracepoint
> strings.
>
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D217196
> Signed-off-by: Chaosheng Qu <quchaosheng000406@163.com>

[Severity: Low]
This looks like a bug fix for missing module __tracepoint_str support.
Should this include:

  Fixes: 102c9323c35a ("tracing: Add __tracepoint_string() to export string=
 pointers")

and optionally:

  Fixes: 9a6944fee68e ("tracing: Add a verifier to check string pointers fo=
r trace events")

[ ... ]

> diff --git a/kernel/trace/trace_printk.c b/kernel/trace/trace_printk.c
> index 98171a2398e41..76fb7d0bdf003 100644
> --- a/kernel/trace/trace_printk.c
> +++ b/kernel/trace/trace_printk.c

[ ... ]

> @@ -84,6 +86,39 @@ void hold_module_trace_bprintk_format(const char **sta=
rt, const char **end)
>  	mutex_unlock(&btrace_mutex);
>  }
> =20
> +static void hold_module_tracepoint_str(const char **start, const char **=
end)
> +{
> +	const char **iter;
> +	char *str;
> +
> +	mutex_lock(&btrace_mutex);
> +	for (iter =3D start; iter < end; iter++) {
> +		struct trace_bprintk_fmt *tb_fmt =3D lookup_format(*iter);
> +
> +		if (tb_fmt) {
> +			if (!IS_ERR(tb_fmt)) {
> +				tb_fmt->tracepoint_str =3D true;
> +				*iter =3D tb_fmt->fmt;
> +			}
> +			continue;
> +		}
> +
> +		str =3D NULL;
> +		tb_fmt =3D kmalloc_obj(*tb_fmt);
> +		if (tb_fmt) {
> +			str =3D kstrdup(*iter, GFP_KERNEL);
> +			if (str) {
> +				tb_fmt->fmt =3D str;
> +				tb_fmt->tracepoint_str =3D true;
> +				list_add_tail(&tb_fmt->list, &trace_bprintk_fmt_list);
> +			} else
> +				kfree(tb_fmt);
> +		}
> +		*iter =3D str;

[Severity: Medium]
Does this overwrite valid __tracepoint_str pointers with NULL when
kmalloc_obj() or kstrdup() fails?

module_trace_bprintk_format_notify() ignores the failure and returns
NOTIFY_OK, so the module finishes loading with NULL in its
__tracepoint_str entries.  Unlike __trace_bprintk(), tracepoint_string()
returns ___tp_str directly with no NULL check.

Modular callers such as mhi_update_channel_state() pass TPS("Updating")
straight into trace events; a NULL pointer then fails trace_safe_str(),
triggers WARN_ONCE() in ignore_event() and drops the event, or causes a
NULL pointer dereference if a caller or probe dereferences it.  On
allocation failure, either return notifier_from_errno(-ENOMEM) to abort
module loading or leave *iter unchanged.

> +	}
> +	mutex_unlock(&btrace_mutex);
> +}

[Severity: Low]
hold_module_tracepoint_str() duplicates almost all of
hold_module_trace_bprintk_format() right above it; the only differences
are calling trace_printk_init_buffers() and setting tracepoint_str to
true.  Factoring the shared loop into a helper parameterized by a bool
would avoid duplicating the locking and list management.

[ ... ]

> @@ -259,7 +301,24 @@ bool trace_is_tracepoint_string(const char *str)
>  		if (str =3D=3D *ptr)
>  			return true;
>  	}
> +#ifdef CONFIG_MODULES
> +	{
> +		struct trace_bprintk_fmt *p;
> +		bool found =3D false;
> +
> +		mutex_lock(&btrace_mutex);

[Severity: High]
Can trace_is_tracepoint_string() sleep in atomic context or deadlock on
btrace_mutex here?

output_printk() (under tp_printk) holds
raw_spin_lock_irqsave(&tracepoint_iter_lock) across
event_call->event.funcs->trace() -> trace_event_printf() ->
ignore_event() -> trace_safe_str() -> trace_is_tracepoint_string().
ftrace_dump_one() (panic/oops/sysrq) and KDB's ftrace_dump_buf() also
call print_trace_line() with IRQs disabled.

In addition, hold_module_tracepoint_str() and
hold_module_trace_bprintk_format() hold btrace_mutex across GFP_KERNEL
allocations, so a tp_printk event or oops dump firing while btrace_mutex
is held will self-deadlock.  Since trace_bprintk_fmt_list is append-only,
entries can be published with list_add_tail_rcu() (using
WRITE_ONCE()/READ_ONCE() for tracepoint_str) and traversed under RCU
instead of taking btrace_mutex.

> +		list_for_each_entry(p, &trace_bprintk_fmt_list, list) {
> +			if (p->tracepoint_str && str =3D=3D p->fmt) {
> +				found =3D true;
> +				break;
> +			}
> +		}
> +		mutex_unlock(&btrace_mutex);

[Severity: Medium]
Does taking the global btrace_mutex and scanning trace_bprintk_fmt_list
here regress trace reading scalability?

trace_safe_str() calls trace_is_tracepoint_string() before checking
within_module_core(), so every module trace event with a %s field enters
this path even when the module does not use tracepoint_string().

Concurrent per-CPU trace_pipe readers (which otherwise run in parallel
under all_cpu_access_lock read lock and per-CPU cpu_access_lock) are
serialized on btrace_mutex, can stall behind printk_formats reads or
module-load GFP_KERNEL allocations, and walk an append-only list that
grows over uptime.  Walking a dedicated tracepoint string list under RCU
would avoid this contention and these stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1797343937.113119.2=
13280381830014@163.com?part=3D1
