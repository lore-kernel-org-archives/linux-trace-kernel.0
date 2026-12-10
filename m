Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918920;
	b=j+1relTamvvrNDLAOXoaYSvByi9p7e6/cgDV8z3VNwOYTc4Skym0Uvg1A5rZgv5RAQRD
	 m2ii93sl1hGhceT1V+Hjphqz6qdZLlsbSPavOSTqrsNXl2hsH3Q5BOcuxDXAJ9AohY9wq
	 n5m2R8IFuulkhwL1NB3sasB0QTRsmI9Es3MUFEpmdP3XfYskjLLDOhNdj6Sarm+Q6gpnB
	 uiJ0p/TVIJgnPbZk+R1fY+OAxK3jrZLsNibzyVV9yNi2Yg2sGnw26gcZ0c+41MMfDmxcN
	 QUfY1XbxKgfZMEI94tAmYpVERU5aQQCbHoEXRyHEb4rgTqo2VDrJ8g7oMA5D2m0Ljjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x802Gt9XpyFFVdEj3nAEmdO7NEF2O5PCo5S86TNjins=;
	b=xHhRNLet2HVTxCNI/ZFv5tShv01JpJA49tBAGiqjI7rWALwTNNRRrPxovtfKOu3yWEUL
	 SeWNzA5LSh8ZJzyPoOzWyOPa+q6o9Os5HeasLIwtNltudz7B68Jw7S/zal8M4pRmnzrxg
	 4WMU5Sfv/FBPhkPbENqg6MpBvKRqolxXqqrd8Epv317+3jiKa+ewuihR/8w1HH6tIheeI
	 qga3rTsmZMGun0wj8/G+bFCmKTU2G7saO6QY9Zofk7glV1L0vuI6vCqTlavpzVmAo921e
	 ByS2ae9XmWCts8hKNNocqVi2VhpW5nVzzaWR3ZgDDEbOc2FbVLwWlrnOuA2DL8bZGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9p0Kz+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF43606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9p0Kz+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982261F00936;
	Thu, 10 Dec 2026 16:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918920;
	bh=x802Gt9XpyFFVdEj3nAEmdO7NEF2O5PCo5S86TNjins=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f9p0Kz+Kj/ddkaObsfFC+OhMLEFNO/xy/52ADCyS/3l+6qdCFrAtIBS0aAYbYk0eB
	 qhQxR9UPTFjmuQQZCwEsZSRtAdyYUUgN9CG4G7DeuJuBP/LrW0x0kK1O+3r5lkDwBI
	 4jopAcJBvp5tHvfdcA5IfxdMs+hxcxGujtAYDaN/PT1Xro1JO9XSCxOYgO/i2J/ytS
	 UYFycDQR/hO6jvb/IspFtBpzdNzh04p9nTzj4BAjjhoOFS8PZay+wsj1Nn/xgN4uY6
	 UimUcg6xIHOW0yGmbmXRQalqVq33u6kBBloceSV5oWCr90ibTO22bLtbMGF/C0X2g4
	 N6aazahuQ1wYg==
Message-ID: <sashiko-outbox-261547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] tracing: compute get_lock_parent_ip() only when a
 preempt toggle consumer is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210154505.50598-3-s921975628@gmail.com>
References: <20261210154505.50598-1-s921975628@gmail.com>
 <20261210154505.50598-3-s921975628@gmail.com>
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
Date: Thu, 10 Dec 2026 16:08:40 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] tracing: stale tracing_cpu when trace_preempt_on() is skipped
- [Medium] tracing: trace_preempt_active() conflates consumers and adds
  hot-path call
- [Medium] tracing: skipping trace_preempt_on() leaves tracing_cpu stuck
  at 1
- [Low] tracing: tracer_preempt_active() ignores trace_type for irqsoff
- [Low] tracing: trace_preempt_active() bypasses lockdep
  rcu_is_watching() check
- [Low] tracing: skipping trace_preempt_on/off() breaks
  samples/bpf/lathist
--

commit ed5182206a851b1b8ccad671ccd03f7281d87ebd
Author: Yiwei Lin <s921975628@gmail.com>

tracing: compute get_lock_parent_ip() only when a preempt toggle consumer i=
s enabled

This commit adds trace_preempt_active() and gates the get_lock_parent_ip()
and trace_preempt_on/off() calls in kernel/sched/core.c and kernel/softirq.c
on it so the parent IP lookup is skipped when no preempt tracepoint or
preemptoff tracer is active.

[ ... ]

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 515b9d0353ce9..f150640765152 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c

[ ... ]

> @@ -6073,7 +6077,7 @@ NOKPROBE_SYMBOL(preempt_count_add);
>   */
>  static inline void preempt_latency_stop(int val)
>  {
> -	if (preempt_count() =3D=3D val)
> +	if (preempt_count() =3D=3D val && trace_preempt_active())
>  		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
>  }
> =20

[Severity: Medium]
Can skipping trace_preempt_on() here leave per_cpu(tracing_cpu, cpu) stuck
at 1 when the preemptoff or preemptirqsoff tracer is stopped?

stop_critical_timing() explicitly clears per_cpu(tracing_cpu, cpu) before
checking irqsoff_tracer_enabled, because neither irqsoff_tracer_stop() nor
stop_irqsoff_tracer() resets it across CPUs:

kernel/trace/trace_irqsoff.c:stop_critical_timing() {
    ...
	/* Always clear the tracing cpu on stopping the trace */
	if (unlikely(per_cpu(tracing_cpu, cpu)))
		per_cpu(tracing_cpu, cpu) =3D 0;
	else
		return;

	if (!irqsoff_tracer_enabled || !tracing_is_enabled())
		return;
    ...
}

When tracing is stopped while another CPU has preemption disabled, the exit
path now skips stop_critical_timing():

CPU0                              CPU1
                                  preempt_disable()
                                    start_critical_timing()
                                      per_cpu(tracing_cpu, 1) =3D 1
irqsoff_tracer_stop()
  irqsoff_tracer_enabled =3D 0
                                  preempt_enable()
                                    preempt_latency_stop()
                                      trace_preempt_active() =3D=3D false
                                      <-- skips stop_critical_timing()

While tracing is paused, func_prolog_dec() still sees tracing_cpu set on
CPU1.  When tracing is later resumed or switched to irqsoff,
start_critical_timing() returns early because tracing_cpu is already 1, so
the next stop_critical_timing() computes a bogus max_latency from the stale
preempt_timestamp spanning the entire disabled interval.

Note that commit "tracing: evaluate CALLER_ADDR1 only when an irq toggle
consumer is enabled" has the symmetric issue for tracer_hardirqs_on().

[Severity: Low]
Does gating trace_preempt_on() and trace_preempt_off() on
trace_preempt_active() break samples/bpf/lathist?

samples/bpf/lathist_kern.c attaches kprobes to trace_preempt_off and
trace_preempt_on without enabling the preempt tracepoints or the preemptoff
tracer.  With trace_preempt_active() returning false, kprobe/trace_preempt_=
on
never fires and the sample silently records empty histograms.

> diff --git a/kernel/softirq.c b/kernel/softirq.c
> index 7fc2200392cdf..946522d8250fd 100644
> --- a/kernel/softirq.c
> +++ b/kernel/softirq.c

[ ... ]

> @@ -427,7 +428,7 @@ static void __local_bh_enable(unsigned int cnt)
>  {
>  	lockdep_assert_irqs_disabled();
> =20
> -	if (preempt_count() =3D=3D cnt)
> +	if (preempt_count() =3D=3D cnt && trace_preempt_active())
>  		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
> =20
>  	if (softirq_count() =3D=3D (cnt & SOFTIRQ_MASK))

[Severity: Medium]
Can __local_bh_enable() also leak per_cpu(tracing_cpu, cpu) =3D 1 if
irqsoff_tracer_enabled is cleared while a CPU is inside a BH-disabled
section?

If CPU0 disables tracing via tracing_on or switches current_tracer while
CPU1 is between __local_bh_disable_ip() and __local_bh_enable(),
trace_preempt_active() becomes false before stop_critical_timing() runs.
That leaves tracing_cpu stuck at 1 along with stale preempt_timestamp and
critical_start, causing bogus max_latency and mismatched max-latency
snapshots once tracing is re-enabled.

> diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> index 975980e8521cd..2ceab562cc1b5 100644
> --- a/kernel/trace/trace.h
> +++ b/kernel/trace/trace.h
> @@ -2362,15 +2362,22 @@ static inline void do_allocate_snapshot(const cha=
r *name) { }
>  static inline int register_snapshot_cmd(void) { return 0; }
>  #endif /* CONFIG_TRACER_SNAPSHOT */
> =20
> +#if defined(CONFIG_IRQSOFF_TRACER) || defined(CONFIG_PREEMPT_TRACER)
> +extern int irqsoff_tracer_enabled;
> +#endif
>  #ifdef CONFIG_PREEMPT_TRACER
> +static inline bool tracer_preempt_active(void)
> +{
> +	return READ_ONCE(irqsoff_tracer_enabled);
> +}
>  void tracer_preempt_on(unsigned long a0, unsigned long a1);
>  void tracer_preempt_off(unsigned long a0, unsigned long a1);
>  #else

[Severity: Low]
Should tracer_preempt_active() check that trace_type includes
TRACER_PREEMPT_OFF rather than only reading irqsoff_tracer_enabled?

irqsoff_tracer_init() sets trace_type =3D TRACER_IRQS_OFF and sets
irqsoff_tracer_enabled =3D 1.  When only the irqsoff tracer is active,
tracer_preempt_active() still returns true, so every preempt and BH toggle
still computes get_lock_parent_ip() and calls trace_preempt_on/off() only
for tracer_preempt_on/off() to return immediately.

> diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preempt=
irq.c
> index 5d1a09b6d203b..6aeedf5939b68 100644
> --- a/kernel/trace/trace_preemptirq.c
> +++ b/kernel/trace/trace_preemptirq.c
> @@ -134,6 +134,13 @@ NOKPROBE_SYMBOL(trace_hardirqs_off);
> =20
>  #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
> =20
> +bool trace_preempt_active(void)
> +{
> +	return __trace_preempt_enable_enabled() ||
> +	       __trace_preempt_disable_enabled() ||
> +	       tracer_preempt_active();
> +}
> +
>  void trace_preempt_on(unsigned long a0, unsigned long a1)
>  {
>  	trace(preempt_enable, TP_ARGS(a0, a1));

[Severity: Medium]
Why does trace_preempt_active() combine both tracepoint directions in an
out-of-line helper instead of checking each direction separately?

Because __trace_preempt_enable_enabled() and
__trace_preempt_disable_enabled() are ORed together, enabling only
preempt_disable still runs get_lock_parent_ip() and calls trace_preempt_on()
as a no-op on every preempt_latency_stop() and __local_bh_enable(), and vice
versa.  When any preempt consumer is active, every toggle also pays two
out-of-line calls (trace_preempt_active() and trace_preempt_on/off())
instead of one, unlike commit "tracing: evaluate CALLER_ADDR1 only when an
irq toggle consumer is enabled".

[Severity: Low]
Does calling __trace_preempt_enable_enabled() and
__trace_preempt_disable_enabled() here bypass the CONFIG_LOCKDEP
rcu_is_watching() check on CONFIG_ARCH_WANTS_NO_INSTR architectures?

On CONFIG_ARCH_WANTS_NO_INSTR, trace(point, args) expands directly to
trace_##point(args), which runs WARN_ONCE(!rcu_is_watching(), ...) under
CONFIG_LOCKDEP even when the tracepoint is disabled.  Using the
no-RCU-check __trace_*_enabled() helpers skips that check whenever preempt
tracepoints and the preemptoff tracer are off, regressing commit
9764e731ef6a ("tracepoint: Add lockdep rcu_is_watching() check to
trace_##name##_enabled()") and commit 1e67bb60bb03 ("tracing: Add a
no-rcu-check version of trace_##event##_enabled()").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210154505.5059=
8-1-s921975628@gmail.com?part=3D2
