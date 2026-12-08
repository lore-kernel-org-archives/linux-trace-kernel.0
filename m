Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748293;
	b=mbxSdf+F/MCWShebvnuNgFV7qa1rapiTIJDrwArea7fV9fCpopDj5fp67rako72iqOXx
	 bDp/xeSl4VdxtzPtTtUq1iaw1z4A3dO5eQuqhMSO/nH59Va5UsgWqeSMR5yxa4BEqvfqX
	 sf6Muqn/Ehi2pxKm1jdTRV7sB8ubNmzZ3mF97sb02wV3z0NHUamGucdvjo39lK+D9cJAy
	 jHCkLTkxZSd3+fwt2XhCLDQLQB9s1pKxF915Tphx5FDUO7iLH/qB0PjO6yCyFox7N2hMg
	 MaA6Lo7ztocUw/T/L1AKBGqpbkoKHRAdLXo+zZSOFKC6MgXmIX53Ra2QLGaWdu/9Opg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XAFGTXJ7+YH6L1Iy8nIyEvaPizPkDYLkAyAh3aOfydg=;
	b=tog17pZIHfxKqAcJQFX09QJ3R2RXI/CK+AirlqpomGT64irJEA6lt7Z90HAvTuzkt0Uu
	 12A4IDnIFgAsGHWistEu420YN7LLSJTsdunhB0V1o0i4wXxV9JA/qam3zFaSv1et+lgeE
	 pfxSlmWWz6FfFGd2egt7IkMOiBROHEATFAg61KSiZScgzr/st5RPQ0FsyWJk71Sk8kEnH
	 3bYpU1Ru/VpBk9WyrusP5bLZN0SREGjraou8mjONsKXBmNEEF1UKK7Zt/cKnSS7CCUgnz
	 kMyYquskG05EMyUV0fR73IkaRPkhe75OBZfCQ0Cpm4isxO4Ond4akLbz4nZyX+l6g5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf7xQEfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE12606A336
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kf7xQEfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A51E1F00A04;
	Tue,  8 Dec 2026 16:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748293;
	bh=XAFGTXJ7+YH6L1Iy8nIyEvaPizPkDYLkAyAh3aOfydg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Kf7xQEflCTttZ4EDhoIOOKPGxxQQ5zNNIDB0JDpa8ks2DrVFk2ivXmFZ6j68ysra/
	 CF2AvdGHh5tuwk4HfM1+ZetmppX67Q4zZUv5fEvtKumzcrb4RYl4TJfMoo19n6F9WF
	 m6U4ZNUXJVsYdICgPaBwtCQ3yky9MzIWlbP6gkTb5i1dd6/exoGmK/KflGlH3TqbXy
	 9Q6zXiQKmNTpQzWeDZ7rkOVMeJgvWb9cxcc5UabPI85WYffv4AOPAkg1RNSxC+su79
	 7Q2pl93ACKdafhLSyAsb6eBPW5OyZt/411AlMxV2DhRLcA41Y8P6pfj7pnwCOL+i9N
	 vFE+z01oNzXhQ==
Message-ID: <sashiko-outbox-257066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] rv: Add rb_head tracing monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208154602.828769-3-vdonnefort@google.com>
References: <20261208154602.828769-1-vdonnefort@google.com>
 <20261208154602.828769-3-vdonnefort@google.com>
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
Date: Tue, 08 Dec 2026 16:44:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ring-buffer: trace_rb_head_page_set_tp() called when RCU is not
  watching
- [Medium] rv: NMI reset in handle_rb_head_page_set() races with outer
  da_event()
- [Medium] rv: rb_head.o lacks ftrace exclusion and re-enters ring
  buffer recursively
- [Medium] ring-buffer: rb_head_page_set() uses instrumented
  guard(irqsave)()
--

commit 493a44f4089febc71c3a7c10b316513427816cf8
Author: Vincent Donnefort <vdonnefort@google.com>

rv: Add rb_head tracing monitor

This commit adds a per-CPU runtime verification hybrid automaton monitor
(rb_head) under a new tracing container to verify ring-buffer head page
flag transitions in rb_head_page_set().

> diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
> index f9283aca24680..44fcb5e0618a5 100644
> --- a/kernel/trace/ring_buffer.c
> +++ b/kernel/trace/ring_buffer.c

[ ... ]

> @@ -1428,8 +1434,31 @@ static int rb_head_page_set(struct ring_buffer_per=
_cpu *cpu_buffer,
> =20
>  	val &=3D ~RB_FLAG_MASK;
> =20
> -	ret =3D cmpxchg((unsigned long *)&list->next,
> -		      val | old_flag, val | new_flag);
> +	if (unlikely(__trace_rb_head_page_set_tp_enabled())) {
> +		bool interrupted;
> +		local_t *active;
> +
> +		/*
> +		 * The tracepoint must always be paired with the cmpxchg.
> +		 * Disable interrupts and mitigate NMIs and recursive tracing
> +		 * with a counter.
> +		 */
> +		guard(irqsave)();

[Severity: Medium]
Should this use raw_local_irq_save() and raw_local_irq_restore() instead of
guard(irqsave)()?

guard(irqsave)() expands to local_irq_save()/local_irq_restore(), which
call trace_hardirqs_off()/trace_hardirqs_on() under CONFIG_TRACE_IRQFLAGS
whenever hardware IRQs are enabled on entry, as is common in lockless
ring-buffer writers like ring_buffer_lock_reserve().

In __schedule(), trace_sched_entry_tp() transitions the sts RV monitor into
scheduling_sts and emits rv:event_sts before local_irq_disable().  If that
write wraps a page in overwrite mode, rb_head_page_set() emits a spurious
irq_disable/irq_enable pair that moves sts into enable_to_exit_sts, causing
the later sched_switch event to hit INVALID_STATE and fire a false-positive
reaction.

This also injects spurious irqsoff latency timings and recursive
ring_buffer_lock_reserve() writes when the irqsoff tracer or preemptirq
tracepoints are active.

> +		active =3D this_cpu_ptr(&rb_head_set_active);
> +		interrupted =3D local_inc_return(active) > 1;
> +
> +		ret =3D cmpxchg((unsigned long *)&list->next,
> +			      val | old_flag, val | new_flag);
> +		if (ret =3D=3D (val | old_flag))
> +			trace_rb_head_page_set_tp(cpu_buffer, old_flag, new_flag,
> +						  local_read(&cpu_buffer->committing),
> +						  interrupted);

[Severity: High]
Can trace_rb_head_page_set_tp() be called here when RCU is not watching?

Ring-buffer writers such as function_trace_call() (registered via
global_ops, which omits FTRACE_OPS_FL_RCU) reach rb_head_page_set() even
when !rcu_is_watching().  Because rb_head_page_set is declared with
DECLARE_TRACE(), it enters guard(srcu_fast_notrace)(&tracepoint_srcu),
which requires rcu_is_watching() for read-side safety.

Calling it from an RCU extended quiescent state breaks synchronization with
tracepoint_synchronize_unregister(), allowing a use-after-free of the
tp_probes array when the monitor is disabled, and triggers
WARN_ONCE(!rcu_is_watching(), "RCU not watching for tracepoint") under
CONFIG_LOCKDEP (both here and in the RV trace events inside
handle_rb_head_page_set()).

Simply skipping the tracepoint when !rcu_is_watching() would drop a
transition and desynchronize the state machine unless a missed transition
is recorded so the monitor resets on the next observed update.

[ ... ]

> diff --git a/kernel/trace/rv/Makefile b/kernel/trace/rv/Makefile
> index c895d81dfdad9..cdc1c3eb63672 100644
> --- a/kernel/trace/rv/Makefile
> +++ b/kernel/trace/rv/Makefile
> @@ -21,6 +21,8 @@ obj-$(CONFIG_RV_MON_STALL) +=3D monitors/stall/stall.o
>  obj-$(CONFIG_RV_MON_DEADLINE) +=3D monitors/deadline/deadline.o
>  obj-$(CONFIG_RV_MON_NOMISS) +=3D monitors/nomiss/nomiss.o
>  obj-$(CONFIG_RV_MON_WAKEUP) +=3D monitors/wakeup/wakeup.o
> +obj-$(CONFIG_RV_MON_TRACING) +=3D monitors/tracing/tracing.o
> +obj-$(CONFIG_RV_MON_RB_HEAD) +=3D monitors/rb_head/rb_head.o

[Severity: Medium]
Does monitors/rb_head/rb_head.o need $(CC_FLAGS_FTRACE) stripped?

The ccflags-remove-$(CONFIG_FUNCTION_TRACER) setting in
kernel/trace/Makefile does not propagate into kernel/trace/rv/Makefile, and
none of handle_rb_head_page_set(), ha_verify_constraint(), or ha_get_env()
are marked notrace.

When a non-ftrace trace event fills tail_page and enters rb_head_page_set()
with function tracing enabled (or when events/rv/event_rb_head is enabled
on the same buffer), the monitor callback recursively invokes
ring_buffer_lock_reserve() on the same cpu_buffer.  trace_recursive_lock()
permits one recursive entry via RB_CTX_TRANSITION, so the nested write
re-enters rb_handle_head_page() with interrupted =3D=3D true and resets the
rb_head monitor on every head-page update cycle.

[ ... ]

> diff --git a/kernel/trace/rv/monitors/rb_head/rb_head.c b/kernel/trace/rv=
/monitors/rb_head/rb_head.c
> new file mode 100644
> index 0000000000000..681b1bd962ad3
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/rb_head/rb_head.c

[ ... ]

> +static void handle_rb_head_page_set(void *data,
> +				    struct ring_buffer_per_cpu *cpu_buffer,
> +				    int old_flag, int new_flag,
> +				    unsigned long committing, bool interrupted)
> +{
> +	struct rb_head_cpu *cpu =3D this_cpu_ptr(&rb_head_cpu);
> +
> +	if (!da_monitor_enabled())
> +		return;
> +
> +	/*
> +	 * An NMI or recursive tracing re-entered rb_head_page_set().
> +	 * Ignore it, and reset if it hit the monitored cpu_buffer.
> +	 */
> +	if (unlikely(interrupted)) {
> +		if (cpu->cpu_buffer =3D=3D cpu_buffer)
> +			da_monitor_reset(da_get_monitor());
> +		return;
> +	}

[Severity: Medium]
Can an NMI calling da_monitor_reset() here race with an interrupted outer
da_event() on the same CPU and trigger a false-positive RV violation?

handle_rb_head_page_set(..., interrupted =3D false)
  __da_handle_event()
    da_monitoring(da_mon) =3D=3D true
    da_event()
      curr_state =3D READ_ONCE(da_mon->curr_state)
      <NMI>
        rb_head_page_set()
          handle_rb_head_page_set(..., interrupted =3D true)
            da_monitor_reset(da_get_monitor())
              da_mon->monitoring =3D 0
              da_mon->curr_state =3D head_rb_head
      try_cmpxchg(&da_mon->curr_state, ...) fails
      reloads curr_state =3D head_rb_head
      model_get_next_state(head_rb_head, event) =3D=3D INVALID_STATE
        react(head_rb_head, event)  <-- false-positive violation

guard(irqsave)() in rb_head_page_set() does not block NMIs, and da_event()
never re-checks da_monitoring(da_mon) after entering its retry loop.  For
any valid transition other than set_update_rb_head, observing the reset
head_rb_head state maps to INVALID_STATE and invokes react(), logging a
false violation or panicking under RV_REACT_PANIC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208154602.8287=
69-1-vdonnefort@google.com?part=3D2
