Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070427;
	b=dL60CnVGP4lU8N5ueOEQWutu/8U+SJS8wUssqE5pJjrisPyOsM60ZFlpYyMsCtuCVcZr
	 0Y6FjCK/M+Sw9EfcfOpLxCh44TDG98oA03pGqriSwA70W8Qgmvlokf8ED3p2oGd3RTz3A
	 NR+1WSsgab01twYNaYho9znpMHCOMz4S1Ymgs/qYWNNziEUF3vY/uXKKsrn0NU4tXABeR
	 Abtm5pSsIHCkWpTSQM/n+vmqf810lIvzAHHWFvJlq809tuoioRsLtA2iUtfd5iE9oijJF
	 fQ8nDKVdGYoGMmm3mVwC7bZxEKwuWg2U8ke5mWSXXt+4Q1qTpQAoShiSOs+2h+dmWAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RfTpoI2z4kKg4LmY2RJQPC9r24DpHRE0vZBR5AKY7sA=;
	b=3WzflyA3jNIOYsH5MrctRJxcCzwpurfGqFxodLi45k5iMnpqEUZe9sv4qdTKKQaVmxVE
	 Yfe4OEnxcfMDmRD0voXxfc46wmiPxRost23xo7QLjLDTRWNSU1c+s15snyWDxuJUqKxAX
	 0STiZip2AzkipgADhZ1uGqHI9Q6H+qGldU8LdLheUMHa6QOjRNUMYVj7wzuuy9sqcsfVg
	 jLaivNfA1O6gb2aEV8jbwmur8TxdboDqw48ezNaHi2A4yFhK6VpDaP2RWbV8Z8xfXqTCL
	 dGEakFt+8sdQOiwVTrWVmPjWirhSqoO3F5SMxnlp4XMw3Z+nyz4vwbW8TK/9YgY9yrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEJgklkv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED49C606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEJgklkv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D39E1F000D9;
	Thu, 24 Dec 2026 00:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798070426;
	bh=RfTpoI2z4kKg4LmY2RJQPC9r24DpHRE0vZBR5AKY7sA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DEJgklkvLfckeLAGOTkIK9/WMDlc9YJMKKbWVUwyPNkHCTrUEHGIGL2lt3ySuUAPW
	 YCaaDY0Df7PzWBGNGokb9mShPLxB0ou0zti4SWugX+kPk2ImzQGPkR5Uqq/wJR/bwl
	 VcM0nfgewjKMlXD4w2g9+BK6ulWPaVXC4eOF+r46sq+XQwvKzjT5H+7qJzTFtliSMS
	 LVCqdKnOk2bJMVjF6lE6OQ1oXwcl+IUFQjkmwzfe/M73W64DRKctPScVE0OpAiPqQG
	 QPeXSZqrlmIEcQ/CO+yjlJ81T4dj+kCpYiQ5zpav2/7ED5+SAyEXe4UD4VoTOayyID
	 CkmkFbO+K4EyA==
Message-ID: <sashiko-outbox-286661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Add panic event trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261223234849.118957-1-gpiccoli@igalia.com>
References: <20261223234849.118957-1-gpiccoli@igalia.com>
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
Date: Thu, 24 Dec 2026 00:00:26 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] tracing: panic_trigger() recurses in vpanic() and breaks NMI
  kdump
- [Medium] tracing: panic trigger docs claim commit for soft-disabled
  events
- [Medium] tracing: trigger_panic_cmd inherits broken :count UAPI
  semantics
- [Medium] tracing: panic trigger skips co-registered post-triggers in
  LIFO list
- [Medium] tracing: trigger_panic_cmd lacks capability check in
  delegated tracefs
- [Low] tracing: broken ftrace_dump_on_oops doc reference in events.rst
- [Low] tracing: panic trigger missing from tracefs readme_msg in
  trace.c
--

commit b1c03449482c968b6b9f0411e79c5cea2eca451c
Author: Guilherme G. Piccoli <gpiccoli@igalia.com>

tracing: Add panic event trigger

This commit adds a "panic" post-trigger command to trace events and
documents its runtime, kernel command-line, and bootconfig usage.

> diff --git a/Documentation/trace/events.rst b/Documentation/trace/events.=
rst
> index 88a9099f16886..ba1db9f5bc325 100644
> --- a/Documentation/trace/events.rst
> +++ b/Documentation/trace/events.rst
> @@ -604,6 +604,51 @@ The following commands are supported:

[ ... ]

> +  This is a "post" trigger: the triggering event is committed to the ring
> +  buffer before the panic, so it is present in any trace dumped on panic

[Severity: Medium]
Is the triggering event actually committed to the ring buffer when only
the panic trigger is armed?

register_trigger() calls trace_event_trigger_enable_disable(), which
enables the event in soft mode and leaves EVENT_FILE_FL_SOFT_DISABLED set
unless the event is also explicitly enabled.  When the event fires,
trace_event_buffer_commit() calls __event_trigger_test_discard(), which
discards the buffered record via __trace_event_discard_commit() before
event_triggers_post_call() invokes panic_trigger().

With the runtime and trace_trigger=3D examples below, the triggering event
will be missing from a panic trace dump unless the event is also enabled.
The documentation and commit message should note that requirement.

> +  (see ftrace_dump_on_oops in Documentation/trace/ftrace.rst).

[Severity: Low]
Does Documentation/trace/ftrace.rst document ftrace_dump_on_oops?  In the
tracing documentation it is covered in Documentation/trace/debugging.rst
instead.

[ ... ]

> diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_eve=
nts_trigger.c
> index 34943c648fa88..1bb92b639fef3 100644
> --- a/kernel/trace/trace_events_trigger.c
> +++ b/kernel/trace/trace_events_trigger.c
> @@ -1666,6 +1666,46 @@ static __init int register_trigger_stacktrace_cmd(=
void)
>  static __init int register_trigger_stacktrace_cmd(void) { return 0; }
>  #endif /* CONFIG_STACKTRACE */
> =20
> +static void
> +panic_trigger(struct event_trigger_data *data,
> +	      struct trace_buffer *buffer, void *rec,
> +	      struct ring_buffer_event *event)
> +{
> +	panic("event trigger\n");
> +}

[Severity: High]
Can panic_trigger() recurse infinitely inside vpanic() if the trigger
fires on a CPU that is already panicking?

vpanic() checks panic_try_start() and panic_on_other_cpu(), but falls
through when panic_on_this_cpu() is already true.  If a panic trigger is
attached to a tracepoint hit during panic, such as printk:console, it
re-enters vpanic() until the kernel stack overflows:

vpanic()
  panic_try_start()  (succeeds)
  pr_emerg()
    ...
      trace_console()
        event_triggers_post_call()
          panic_trigger()
            panic()
              vpanic()  <-- panic_on_this_cpu() falls through, recurses

This prevents kdump, pstore, ftrace dump, and reboot from completing.

Separately, if panic_trigger() fires in NMI context (such as
nmi:nmi_handler) while another CPU is panicking, calling panic() enters
panic_smp_self_stop() instead of nmi_panic_self_stop(), which on x86
stalls kdump shootdown and loses that CPU's crash notes because NMIs
remain blocked.

Returning early when panic_on_this_cpu() is true and using nmi_panic()
when in_nmi() is true avoids both issues.

[ ... ]

> +static struct event_command trigger_panic_cmd =3D {
> +	.name			=3D "panic",
> +	.trigger_type		=3D ETT_PANIC,
> +	.flags			=3D EVENT_CMD_FL_POST_TRIGGER,
> +	.parse			=3D event_trigger_parse,

[Severity: Medium]
Should arming the panic trigger require CAP_SYS_ADMIN or CAP_SYS_BOOT?

tracefs supports delegating instances and eventfs files to non-root users
via mount options or chown/chmod, and every instance exposes per-event
trigger files.

Because trigger_panic_cmd reuses event_trigger_parse() with no capability
check, any deployment that delegates a tracefs instance to a non-root
tracing service silently grants it the ability to panic the host kernel.

> +	.reg			=3D register_trigger,

[Severity: Medium]
Does registering trigger_panic_cmd via register_trigger() cause it to
skip co-registered post-triggers such as stacktrace or traceoff?

register_trigger() prepends entries to file->triggers in LIFO order via
list_add_rcu(), and event_triggers_post_call() runs matching
post-triggers from head to tail.

When stacktrace or traceoff is added before panic (either interactively or
via a bootconfig actions list), panic sits ahead of them and never
returns, dropping the requested stacktrace or traceoff before the crash.

Deferring ETT_PANIC in event_triggers_post_call() until after other
post-triggers finish would avoid this.

[ ... ]

> +	.count_func		=3D event_trigger_count,
> +	.print			=3D panic_trigger_print,

[Severity: Medium]
Should trigger_panic_cmd accept and print :count parameters when panic()
can only fire once?

Reusing event_trigger_parse(), event_trigger_count(), and
event_trigger_print() exposes broken tracefs UAPI: panic:0 silently
installs an inert trigger, panic:5 prints panic:count=3D5 yet panics on the
first hit, and plain panic prints panic:unlimited.

Rejecting a non-NULL param in a dedicated parse helper, omitting
.count_func, and printing without a count suffix would avoid locking in
misleading count semantics.

[ ... ]

> @@ -1998,6 +2038,7 @@ __init int register_trigger_cmds(void)
>  	register_trigger_traceon_traceoff_cmds();
>  	register_trigger_snapshot_cmd();
>  	register_trigger_stacktrace_cmd();
> +	register_trigger_panic_cmd();

[Severity: Low]
Should "panic" also be added to readme_msg in kernel/trace/trace.c?

readme_msg (/sys/kernel/tracing/README) lists every other command
registered in register_trigger_cmds(), and userspace tools and ftrace
kselftests parse it to discover supported triggers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223234849.1189=
57-1-gpiccoli@igalia.com?part=3D1
