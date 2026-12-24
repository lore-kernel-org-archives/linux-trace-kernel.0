Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082150;
	b=Oqvund9ucMivqkLeTsSsxhuZhSlh/khJykzWZv3k5EfJX6RIDhPxBxKQ8inFQsDTGx3W
	 mmpiGdECXl/8bM+6YfZfq+3FEnDYV5L33A824mOGbl2Xq+ZsuwRcEBcAdOl9TmN93ob9g
	 CNJiWNh6BgTv0IVE/I41oo8rn1WtVn/o33Lb/eZcBdInweo8wWaZbnN3rEzQApdR1DtLA
	 IKndmrhOjaL/hKi/bqwBNkk/mo1n0KGLuKUFn5Neg0s1FY3M8Xvalm/DVcUwFdtSkUHKk
	 +o9IdeuircPYEzrzb+mKD0Mmrku2HNk83yGblUa87VjEQ7SG+LNEwrb6+Xxr1CkyvUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H5VCXzfibcwSJYPE0QT99KCK+DE2Ea68989CqqDNsP0=;
	b=joX6Lw7r8gYwwnOSoKWTJm3POPqlGRGS6A4qli4GBx89G+aKqrtpbjycBiu5z0sXKrsE
	 YE3A21UnOcvTi52pvLanbrgZXx4L3wUzyUB3ule9FkK2+K5/csyN7k7sxx+2BbAT2S0zv
	 7T7Wa95JYHes6rNhv1TZP0CQykR5GOuL3mo/9CmdvA9apGXoP6bSEkLT3S8aFts7gnRQp
	 8PV7Z1huh/xG3lqIUf2PcKMfLtDdTZ4sHMJCRttXZEG0TxvTGZ41Mn0a1cUCZpJ+NCyGa
	 nk/Q4EP3VSCSSezBbq5d2zG2erEgqhPte1xklNHQcRZSOOwcY8uiJKI6PcWpZ1lccCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjGJLA2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487C8606A333
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjGJLA2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 606031F000DC;
	Thu, 24 Dec 2026 03:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082149;
	bh=H5VCXzfibcwSJYPE0QT99KCK+DE2Ea68989CqqDNsP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AjGJLA2dUtmMU2liTG/TGJj7V3nY2NY8jZJld/lwTGUv0fkkYb3wuQEX/Gmf7bRx2
	 BxOxisKbSSpPijqOTpiLOG64mR7sGxsr8CwqKf1MQ5PUiCCd6/2fVVoVYYtAK1CL61
	 DtzrJS7kSCNWwDKb2kn2jLDsQKq2XLs1/bYpzgpMbNheptM0ISE3YZzlUs0MFEqh/b
	 8JsazOkZUs2X+lRLjbljS2oO5WxWJIdeCl2TPGTF3JTQViSgmXn/G+PO5IW7yXhRI4
	 5PlcU3ROmVU+aSnTvIvMPJfEHrlNuQO1y1P67f8X3kwgS1OYu9NbzfrvZxZzRmdf5U
	 42jMGlM2Q7K8g==
Message-ID: <sashiko-outbox-286794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Ignore NMI entry and exit in the irqsoff
 tracer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261223-bug-irqsoff-nmi-v1-1-756ff0a9bf07@linux.dev>
References: <20261223-bug-irqsoff-nmi-v1-1-756ff0a9bf07@linux.dev>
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
Date: Thu, 24 Dec 2026 03:15:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] tracing: tracing_irqs_off() evaluates CALLER_ADDR1 before
  fast-path return
- [Medium] tracing: trace_hardirqs_off() evaluates CALLER_ADDR1 before
  state check
- [Low] tracing: NMI exit clears TRACING_IRQS_OFF when debug_locks is
  zero
--

commit d617e8b7d6834309e8ccabca51256f524050d644
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

tracing: Ignore NMI entry and exit in the irqsoff tracer

This commit updates tracer_hardirqs_on() and tracer_hardirqs_off() to
ignore NMI context, and tracks NMI-originated IRQ-off state separately in
tracing_irq_cpu via a new tracing_irqs_off() helper.

> diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preempt=
irq.c
> index b63e3558948f7..060567e1e158b 100644
> --- a/kernel/trace/trace_preemptirq.c
> +++ b/kernel/trace/trace_preemptirq.c

[ ... ]

> @@ -61,7 +85,7 @@ void trace_hardirqs_on_prepare(void)
>  	if (this_cpu_read(tracing_irq_cpu)) {
>  		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
>  		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
> -		this_cpu_write(tracing_irq_cpu, 0);
> +		this_cpu_write(tracing_irq_cpu, TRACING_IRQS_ON);
>  	}
>  }

[Severity: Low]
Can an NMI exit clear TRACING_IRQS_OFF here and leave the irqsoff tracer
out of sync with tracing_irq_cpu when debug_locks is zero?

With CONFIG_PROVE_LOCKING enabled, a prior lockdep splat clears
debug_locks without resetting per-CPU hardirqs_enabled.  Because
lockdep_hardirqs_off() returns early when !debug_locks, a CPU that had
IRQs enabled at the time keeps hardirqs_enabled =3D=3D 1 permanently.  If an
NMI later hits an IRQs-disabled section on that CPU:

local_irq_disable()
  trace_hardirqs_off()
    tracing_irq_cpu =3D TRACING_IRQS_OFF
    start_critical_timing() -> tracing_cpu =3D 1
  <NMI>
    irqentry_nmi_enter() -> irq_state.lockdep =3D 1 (stale, !debug_locks)
    irqentry_nmi_exit()
      trace_hardirqs_on_prepare()
        tracer_hardirqs_on()  /* skipped: in_nmi() */
        tracing_irq_cpu =3D TRACING_IRQS_ON  <-- tracing_cpu still 1
  local_irq_enable()
    trace_hardirqs_on()  /* TRACING_IRQS_ON: skips stop */

Because tracer_hardirqs_on() now skips stop_critical_timing() in NMI
context while trace_hardirqs_on_prepare() still clears tracing_irq_cpu,
the section stays open across interrupts-enabled execution and later
reports bogus inflated latencies.  In NMI context, should
trace_hardirqs_on_prepare() only clear tracing_irq_cpu when its state is
TRACING_IRQS_OFF_NMI?

[ ... ]

> @@ -89,12 +113,7 @@ NOKPROBE_SYMBOL(trace_hardirqs_on);
>   */
>  void trace_hardirqs_off_finish(void)
>  {
> -	if (!this_cpu_read(tracing_irq_cpu)) {
> -		this_cpu_write(tracing_irq_cpu, 1);
> -		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
> -		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
> -	}
> -
> +	tracing_irqs_off(CALLER_ADDR0, CALLER_ADDR1);
>  }
>  EXPORT_SYMBOL(trace_hardirqs_off_finish);
>  NOKPROBE_SYMBOL(trace_hardirqs_off_finish);

[Severity: Medium]
Does passing CALLER_ADDR1 as an argument to tracing_irqs_off() force an
unconditional stack walk on redundant calls even when tracing_irq_cpu is
already TRACING_IRQS_OFF?

Even though tracing_irqs_off() is __always_inline, C evaluates its
arguments before the state =3D=3D TRACING_IRQS_OFF fast-path return.  On
architectures such as arm64, arm, and riscv, CALLER_ADDR1 expands to an
external non-pure return_address(1) call that performs a multi-frame
stack walk (arch_stack_walk() on arm64), so the compiler cannot sink it
past the check.

On arm64 with CONFIG_TRACE_IRQFLAGS enabled, every syscall and exception
exit to user mode runs local_irq_disable() followed by local_daif_mask(),
which calls trace_hardirqs_off() while tracing_irq_cpu is already
TRACING_IRQS_OFF and now pays for a stack walk on every exit.  Computing
CALLER_ADDR0 and CALLER_ADDR1 inside tracing_irqs_off() after the
TRACING_IRQS_OFF check would keep the fast path free of unwinding.

> @@ -102,12 +121,7 @@ NOKPROBE_SYMBOL(trace_hardirqs_off_finish);
>  void trace_hardirqs_off(void)
>  {
>  	lockdep_hardirqs_off(CALLER_ADDR0);
> -
> -	if (!this_cpu_read(tracing_irq_cpu)) {
> -		this_cpu_write(tracing_irq_cpu, 1);
> -		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
> -		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
> -	}
> +	tracing_irqs_off(CALLER_ADDR0, CALLER_ADDR1);
>  }

[Severity: Medium]
Can evaluating CALLER_ADDR1 before checking or updating tracing_irq_cpu
also trigger infinite kprobe recursion on 32-bit ARM?

With CONFIG_KPROBES, CONFIG_TRACE_IRQFLAGS, and frame-pointer unwinding,
return_address() and its stack-walk callees on ARM are not excluded from
kprobes.  When a kprobe on return_address() fires, the trap enters
__und_svc -> svc_entry -> trace_hardirqs_off() before kprobe_handler()
runs:

return_address()  /* kprobe hits */
  __und_svc
    svc_entry
      trace_hardirqs_off()
        return_address(1)  <-- re-enters __und_svc until stack overflow

Before this patch, tracing_irq_cpu was checked and set before evaluating
CALLER_ADDR1, so the nested call returned immediately.  On SuperH with
CONFIG_DWARF_UNWINDER and CONFIG_PREEMPTION, ret_from_exception ->
resume_kernel similarly calls trace_hardirqs_off() while KPROBE_HIT_SS
is active, re-entering return_address() and corrupting single-step
state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-bug-irqsof=
f-nmi-v1-1-756ff0a9bf07@linux.dev?part=3D1
