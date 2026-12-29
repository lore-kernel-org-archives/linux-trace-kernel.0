Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578681;
	b=Wb+gnMFNWk8DrX34rGYoDvNug94EwX18tvmQ2D/w6uiKP6T3LudnP+u7GDb+JzZW19lZ
	 t6Yqz6S0GZDjYxvuaF6gjAY1XrBR3ocrIBeSLCvJa6hjRoHl4CmH9EoI14nisHhf5YPaa
	 QRBUMamKiEzPq/yiI1eTHZBcWmrYpbtf0M/rv1yx9gUg4mR4/gSsjod6sZSJwx6TcSwxM
	 2NTBkvOdlkvGZEepI/aEp6LUjAPGQWj6HhyuucFt+aZ582xWQ9fR2U91L+Bgxxnc7c7p0
	 cqNsbhQatyn/CQnGUlwxPupT402gnggdwq/TUpwokZSc3YycRepUtN6lOvSdbc+zUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LPGUbnLx83WyDI7MxjMPDFuots2VBDhjMUFuMxdnSaM=;
	b=WprxImaGnnDpXgkNYWdr1kYhMcL1s4/3fMtJi8apESWYI+0x62iYkW348TO5EKcj9KRF
	 4SMDh7X4QovWU0JfVp7vKwpIgcFFX9Hynu5P1P4Emwe1D569uxr7zvy8XRJsuXOj1K4uY
	 566s/hiWYH8nw90lpltVptk4BageEPetbKEvDATZoYegEaibNaBJCMenkNwgVUH/dbtDc
	 fI7FYu1vnNjcM/wcdG101z6hQ6BqSbro71nOVWeWRXiu+N0Y275iHfme+gcXIYgdStjC3
	 ZXlUnp13tlWdR9+2YtE4Doj0n38EB7VKzEDoTTZDgSNTODtqtfC1yjlCKgf956HNYRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqtQwQvs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB85D606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqtQwQvs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1D81F000D9;
	Tue, 29 Dec 2026 21:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798578681;
	bh=LPGUbnLx83WyDI7MxjMPDFuots2VBDhjMUFuMxdnSaM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DqtQwQvsfqdZGRZmpk2lPfEOOJX6/XIX2CiIQdoC/eJCeMGqlPSDQPCkaus5VElKd
	 8Nj4CfDBKgnCR/nHP0XjWS4S+4MPOPYEXX4gTPt2oYwqIf/ZPNIKk0/GlJFtEkJ4h1
	 3VhEbesaYF1DCEEczg6MP91m2C6GyXGWVRXTi4b5N5kS19uuGNlmWJCZmSHE7KwmFS
	 eBmuWCKAgSrcoE0oj3m/dgFG636kCV+c9CEVj8hgCjNmCQfqVng+6SzyXKUuuXAcrU
	 Pxrirqq8YKVOFIsl6aAa0Eqg3Isqg/sN3lYfdNZM3P21SEWgZ/BKP8q07j0ZKJJ5Ol
	 2ZqUgbMZcnTnw==
Message-ID: <sashiko-outbox-292099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2] tracing: Add panic event trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261229205447.317002-1-gpiccoli@igalia.com>
References: <20261229205447.317002-1-gpiccoli@igalia.com>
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
Date: Tue, 29 Dec 2026 21:11:20 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] tracing: panic_trigger() passes NULL regs to nmi_panic(),
  faulting x86 kdump
- [Medium] tracing: panic_trigger() reentrancy before panic_try_start()
  sets panic_cpu
- [Medium] tracing: panic_trigger_reg() checks current cred instead of
  file opener cred
- [Medium] tracing: event_triggers_post_call() does not defer ETT_PANIC
  to run last
- [Low] tracing: inaccurate bootconfig enable description for panic
  trigger
- [Low] tracing: panic_trigger_reg() ULONG_MAX sentinel bypasses :count
  rejection
- [Low] tracing: panic trigger unregistration lacks CAP_SYS_BOOT check
--

commit bca2c50a8ca2539ae4e0e4d7c147b87b9bfe00e8
Author: Guilherme G. Piccoli <gpiccoli@igalia.com>

tracing: Add panic event trigger

This commit adds a "panic" trace event post-trigger command that calls
panic() or nmi_panic() when an event fires, gated by CAP_SYS_BOOT and
rejecting explicit :count parameters.

> diff --git a/Documentation/trace/events.rst b/Documentation/trace/events.=
rst
> index 88a9099f16886..31ad1c9093b3c 100644
> --- a/Documentation/trace/events.rst
> +++ b/Documentation/trace/events.rst

[ ... ]

> +  The "enable" line below both enables the event and arms the trigger::
> +
> +	  ftrace.event.fprobes.myprobe {
> +		  probes  =3D "some_func%return ret=3D$retval"
> +		  actions =3D "panic if ret =3D=3D 0"
> +		  enable
> +	  }

[Severity: Low]
Does the "enable" line actually arm the trigger here?

In trace_boot_init_one_event(), the "actions" entries are applied first
via trigger_process_regex(), which already arms the panic trigger in
soft-disabled mode even if "enable" is omitted.  The "enable" key only
turns on normal event recording so the event appears in the ring buffer.

> diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_eve=
nts_trigger.c
> index 34943c648fa88..d3c8512681897 100644
> --- a/kernel/trace/trace_events_trigger.c
> +++ b/kernel/trace/trace_events_trigger.c
> @@ -1666,6 +1666,96 @@ static __init int register_trigger_stacktrace_cmd(=
void)
>  static __init int register_trigger_stacktrace_cmd(void) { return 0; }
>  #endif /* CONFIG_STACKTRACE */
> =20
> +static void
> +panic_trigger(struct event_trigger_data *data,
> +	      struct trace_buffer *buffer, void *rec,
> +	      struct ring_buffer_event *event)
> +{
> +	/*
> +	 * Avoid recursing into panic() if the triggering event fired again
> +	 * from within the panic path on this same CPU (e.g. the console
> +	 * tracepoint hit by panic()'s own pr_emerg() calls) - vpanic() only
> +	 * guards against *other* CPUs, not a reentrant call on the panicking
> +	 * CPU itself. Also, if we got here from NMI context use nmi_panic()
> +	 * instead so that path is handled correctly.
> +	 */
> +	if (panic_on_this_cpu())
> +		return;

[Severity: Medium]
Can panic_trigger() still re-enter on the same CPU before panic_cpu is
set?

Both vpanic() and nmi_panic() call panic_try_force_cpu() before
panic_try_start() claims panic_cpu.  If the panic trigger is attached to
printk:console on a system using panic_force_cpu=3D, the printk calls inside
panic_try_force_cpu() re-enter panic_trigger() while panic_on_this_cpu()
is still false:

panic_trigger()
  panic() -> vpanic()
    panic_try_force_cpu()            (panic_cpu not set yet)
      panic_redirect_cpu =3D this_cpu
      pr_emerg()
        vprintk_store() -> printk_sprint()
          trace_console()
            panic_trigger()          (panic_on_this_cpu() is false)
              panic() -> vpanic()
                panic_try_force_cpu()  (old_cpu =3D=3D this_cpu -> false)
                panic_try_start()      <-- panics on wrong CPU

When panic_force_cpu is offline, pr_warn() instead recurses until
PRINTK_MAX_RECURSION is exceeded, leaving subsequent vpanic() output
silently dropped.  A per-CPU reentrancy guard (such as this_cpu_xchg() on
a per-CPU bool) in panic_trigger() would close this window.

> +
> +	if (in_nmi())
> +		nmi_panic(NULL, "event trigger\n");
> +	else
> +		panic("event trigger\n");
> +}

[Severity: High]
Does passing NULL regs to nmi_panic() cause a NULL pointer dereference on
x86 during kdump?

When another CPU is already panicking (or panic_force_cpu redirects the
panic), nmi_panic() calls nmi_panic_self_stop(NULL).  On x86 SMP, that
polls run_crash_ipi_callback(NULL) -> crash_nmi_callback() ->
kdump_nmi_callback() -> crash_save_cpu(NULL, cpu) ->
elf_core_copy_regs(), which dereferences regs unconditionally in NMI
context before disabling virtualization or decrementing
waiting_for_crash_ipi.

Obtaining valid registers (for example via get_irq_regs() with a fallback
to crash_setup_regs()) avoids faulting the kdump shootdown path.

[ ... ]

> +static int
> +panic_trigger_reg(char *glob, struct event_trigger_data *data,
> +		  struct trace_event_file *file)
> +{
> +	/*
> +	 * Reject an explicit :count - see panic_trigger_print() above.
> +	 * The function trigger_data_alloc() leaves data->count at its
> +	 * "unlimited" default, so any other value here means :count was
> +	 * given.
> +	 */
> +	if (data->count !=3D -1)
> +		return -EINVAL;

[Severity: Low]
Can an explicit :count of ULONG_MAX bypass this check?

Because data->count is unsigned long, -1 equals ULONG_MAX, so writing
"panic:0xffffffffffffffff" (or "panic:0xffffffff" on 32-bit) parses
successfully in event_trigger_parse_num() and satisfies data->count =3D=3D =
-1,
arming the trigger instead of returning -EINVAL.  Rejecting any non-NULL
param in a dedicated parse helper (or in event_trigger_parse() when
!cmd_ops->count_func) avoids this sentinel collision.

> +
> +	/*
> +	 * Unlike every other trigger command, panic brings the whole
> +	 * host down immediately. Given that tracefs supports delegating
> +	 * eventfs files to non-root users, let's require the same
> +	 * capability reboot(2)/kexec_load(2) do, otherwise unprivileged
> +	 * tracing users could crash the machine.
> +	 */
> +	if (!capable(CAP_SYS_BOOT))
> +		return -EPERM;

[Severity: Medium]
Can an unprivileged user with delegated write access to a trigger file
bypass this CAP_SYS_BOOT check via a confused-deputy writer?

capable(CAP_SYS_BOOT) checks current_cred() at write() time rather than
file->f_cred from open().  A non-root user who can open the trigger file
for writing could pass that fd as stdout or stderr to a setuid or
privileged helper that outputs "panic", arming the trigger under the
writer's capabilities.  Checking file_ns_capable(file, &init_user_ns,
CAP_SYS_BOOT) in event_trigger_regex_write() (or passing struct file into
the parse/reg path) prevents this.

> +
> +	return register_trigger(glob, data, file);
> +}

[Severity: Medium]
Should event_triggers_post_call() defer ETT_PANIC until after other post
triggers finish?

register_trigger() prepends new entries to file->triggers with
list_add_rcu(), so registering stacktrace or traceoff before panic (the
natural interactive order, and sequential bootconfig "actions" order)
puts panic first and silently skips the other post triggers.  Following
the documented workaround of registering panic first still leaves a race
window on live events, because register_trigger() immediately arms the
trigger before the remaining post triggers can be attached.

Deferring ETT_PANIC in event_triggers_post_call() so returning post
triggers always run first avoids both the skipped triggers and the live
registration race.

> +
> +static struct event_command trigger_panic_cmd =3D {
> +	.name			=3D "panic",
> +	.trigger_type		=3D ETT_PANIC,
> +	.flags			=3D EVENT_CMD_FL_POST_TRIGGER,
> +	.parse			=3D event_trigger_parse,
> +	.reg			=3D panic_trigger_reg,
> +	.unreg			=3D unregister_trigger,

[Severity: Low]
Can a user without CAP_SYS_BOOT disarm an administrator-armed or
boot-armed panic trigger on a delegated trigger file?

Writing "!panic" takes the remove branch in event_trigger_parse() and
calls unregister_trigger() directly, bypassing panic_trigger_reg() and
returning 0 without checking CAP_SYS_BOOT.  Checking CAP_SYS_BOOT in a
custom .parse callback before event_trigger_unregister() would enforce
the same permission on removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229205447.3170=
02-1-gpiccoli@igalia.com?part=3D1
