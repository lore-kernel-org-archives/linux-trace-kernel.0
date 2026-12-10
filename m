Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918305;
	b=vdMrlyetNbz6K72ElGcwNtIxLb8uSo+IdOM/jCUptIToiQfwL7DjpinA+PJrr1wHv1OA
	 I/Yf7y9ezx0t8QqRAqRXcsq88IcCarB9tt6Bt9BsZfXI2KiOaDxIQnTKQloP601RM5Isf
	 vjEdUcN/s+u6hX63nGLno9z5Rxejag1YDOAScJMNB66KiQAg049Vbn9XPOeert4FqffsQ
	 3bPk/MQZUcHJrWGAUDm8WL/PA6BqUpZeYwY42wd+uP1qr/jOu1GHvtx4iKdAE5nTF+wIT
	 plr5DZ19TJKkns6bnBoDyRmDPB9PKsf+dsX1YjhOOLx3mPtYUpzFdgBIeuicRGOinLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bTIfrMJSTzY68l3PRA+AFKmA6s0vX8V5c4Ci5RWZhng=;
	b=NHIHG2QMsqEQodIUy6bVXG7v1HN8kmeN4LU7HXN46vhFB63u/ezokfP3wEE3DYQ2XSyL
	 vnyIyaeCFyf2Wb5xRek1gBZt2898SXWXIWXpxry8s/I/+Jk19rtEAg6juWqH0ZMxoBswX
	 FuPSGywwvQGyfekLv855EavLRg60L8Rm/huM0w1OpQaQAMyubrdISQjfNyNkEtnF+eAV4
	 KczyTf33Yyv4zapdg42Aybhijk/XAPNb8tqjHtUtPUqQieyxuNcBHENFIOTpuRSGSuvpD
	 fyxE844ZNFecIM3I2jsS7RQg6hckqvw0aIS8Yvkr5TXacLugGCUHv17MgLWGS79RyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ3oiSau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCE8606A329
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ3oiSau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF2E1F00936;
	Thu, 10 Dec 2026 15:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918305;
	bh=bTIfrMJSTzY68l3PRA+AFKmA6s0vX8V5c4Ci5RWZhng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fQ3oiSauHCgWH/PDHZMMjA82cY0ycYmEw4SvdnGpfPUrQ0+LUbGALlLuTRWdUHL3C
	 T9Ueh85i1mkOEGuMN+warpao3eI3F7bfGcmTF2h+P05D205ppwUphFDISsjv9McSii
	 SwXY90ID4MrkcqeggbixEyWqMBbke0aosEVto4ptVB5cqp51Nnx3pL4IQ0ogy1EbGm
	 mg1NHlhIVdow1uFJJX6v/xHgClIYQEuOHnzd/XIbwt4s0cSa3lJcZ5T795AUDaU51n
	 +mYIDmYPDbNCSrVoEUns0r29gsOSt6hGv+8OQNpG4J5EXz4HE2CR61seSt0GVaKO1u
	 UHByyAHLcF3jw==
Message-ID: <sashiko-outbox-261528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] tracing: evaluate CALLER_ADDR1 only when an irq
 toggle consumer is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210154505.50598-2-s921975628@gmail.com>
References: <20261210154505.50598-1-s921975628@gmail.com>
 <20261210154505.50598-2-s921975628@gmail.com>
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
Date: Thu, 10 Dec 2026 15:58:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] tracing: tracer_hardirqs_active() returns true under
  preemptoff tracer
- [Medium] tracing: gating tracer_hardirqs_on() leaves tracing_cpu stuck
  at 1
- [Low] tracing: plain stores to irqsoff_tracer_enabled race with
  READ_ONCE()
- [Low] tracing: irq_toggle_traced() bypasses lockdep rcu_is_watching()
  check
--

commit d9ec79f2f3ddb779b65aaa0c42c9099352e0289b
Author: Yiwei Lin <s921975628@gmail.com>

tracing: evaluate CALLER_ADDR1 only when an irq toggle consumer is enabled

This commit exposes irqsoff_tracer_enabled and guards the CALLER_ADDR1
evaluation, irq_enable/irq_disable tracepoints, and
tracer_hardirqs_on/off() calls behind a check that either the tracepoint
or the irqsoff tracer is active.

> diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> index ff08474d6e798..975980e8521cd 100644
> --- a/kernel/trace/trace.h
> +++ b/kernel/trace/trace.h
> @@ -2370,9 +2370,15 @@ static inline void tracer_preempt_on(unsigned long=
 a0, unsigned long a1) { }
>  static inline void tracer_preempt_off(unsigned long a0, unsigned long a1=
) { }
>  #endif
>  #ifdef CONFIG_IRQSOFF_TRACER
> +extern int irqsoff_tracer_enabled;
> +static inline bool tracer_hardirqs_active(void)
> +{
> +	return READ_ONCE(irqsoff_tracer_enabled);
> +}

[Severity: Medium]
Does tracer_hardirqs_active() still return true when only the preemptoff
tracer is running?

preemptoff_tracer_init() sets trace_type =3D TRACER_PREEMPT_OFF without
TRACER_IRQS_OFF, then calls __irqsoff_tracer_init() ->
start_irqsoff_tracer(), which sets irqsoff_tracer_enabled =3D 1.  While
preemptoff is active on a kernel with CONFIG_IRQSOFF_TRACER enabled,
irq_toggle_traced() evaluates true on every IRQ toggle, running
CALLER_ADDR1 and calling tracer_hardirqs_on()/tracer_hardirqs_off() even
though irq_trace() immediately bails out because TRACER_IRQS_OFF is clear.
That defeats the optimization under preemptoff and inflates measured
preemptoff latencies whenever IRQs are toggled while preemption is
disabled.

> diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
> index 17673905907c0..04cde1bd186b8 100644
> --- a/kernel/trace/trace_irqsoff.c
> +++ b/kernel/trace/trace_irqsoff.c

[ ... ]

> @@ -558,16 +558,16 @@ static int start_irqsoff_tracer(struct trace_array =
*tr, int graph)
>  	ret =3D register_irqsoff_function(tr, graph, 0);
> =20
>  	if (!ret && tracing_is_enabled())
> -		tracer_enabled =3D 1;
> +		irqsoff_tracer_enabled =3D 1;
>  	else
> -		tracer_enabled =3D 0;
> +		irqsoff_tracer_enabled =3D 0;
> =20
>  	return ret;
>  }
> =20
>  static void stop_irqsoff_tracer(struct trace_array *tr, int graph)
>  {
> -	tracer_enabled =3D 0;
> +	irqsoff_tracer_enabled =3D 0;
> =20
>  	unregister_irqsoff_function(tr, graph);
>  }

[Severity: Low]
Should these stores to irqsoff_tracer_enabled (and the ones in
irqsoff_tracer_start() and irqsoff_tracer_stop()) use WRITE_ONCE()?

tracer_hardirqs_active() now reads irqsoff_tracer_enabled concurrently on
every IRQ toggle with READ_ONCE(), so leaving these writes unmarked causes
a KCSAN data race when starting or stopping latency tracing.

> diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preempt=
irq.c
> index b63e3558948f7..5d1a09b6d203b 100644
> --- a/kernel/trace/trace_preemptirq.c
> +++ b/kernel/trace/trace_preemptirq.c
> @@ -47,6 +47,9 @@
>  #endif
> =20
>  #ifdef CONFIG_TRACE_IRQFLAGS
> +#define irq_toggle_traced(point)	\
> +	(__trace_##point##_enabled() || tracer_hardirqs_active())
> +

[Severity: Low]
Does using __trace_##point##_enabled() here bypass the CONFIG_LOCKDEP
rcu_is_watching() check on CONFIG_ARCH_WANTS_NO_INSTR architectures?

Previously, trace() expanded directly to trace_##point() under
CONFIG_ARCH_WANTS_NO_INSTR, which unconditionally ran
WARN_ONCE(!rcu_is_watching(), ...) even when the tracepoint was disabled.
Because __trace_##point##_enabled() skips that check, neither
trace_##point() nor trace_##point##_enabled() runs when tracing is
inactive, hiding calls to trace_hardirqs_on/off() from RCU-not-watching
contexts during lockdep testing.  Using trace_##point##_enabled() under
CONFIG_ARCH_WANTS_NO_INSTR would preserve the check.

> @@ -59,8 +62,12 @@ static DEFINE_PER_CPU(int, tracing_irq_cpu);
>  void trace_hardirqs_on_prepare(void)
>  {
>  	if (this_cpu_read(tracing_irq_cpu)) {
> -		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
> -		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
> +		if (irq_toggle_traced(irq_enable)) {
> +			unsigned long a1 =3D CALLER_ADDR1;
> +
> +			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
> +			tracer_hardirqs_on(CALLER_ADDR0, a1);
> +		}
>  		this_cpu_write(tracing_irq_cpu, 0);
>  	}
>  }
> @@ -70,8 +77,12 @@ NOKPROBE_SYMBOL(trace_hardirqs_on_prepare);
>  void trace_hardirqs_on(void)
>  {
>  	if (this_cpu_read(tracing_irq_cpu)) {
> -		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
> -		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
> +		if (irq_toggle_traced(irq_enable)) {
> +			unsigned long a1 =3D CALLER_ADDR1;
> +
> +			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
> +			tracer_hardirqs_on(CALLER_ADDR0, a1);
> +		}
>  		this_cpu_write(tracing_irq_cpu, 0);
>  	}

[Severity: Medium]
Can gating tracer_hardirqs_on() leave per_cpu(tracing_cpu, cpu) stuck at 1
when tracing is paused or switched while another CPU has IRQs disabled?

CPU0                                CPU1
trace_hardirqs_off()
  tracer_hardirqs_off()
    start_critical_timing()
      per_cpu(tracing_cpu, 0) =3D 1
                                    irqsoff_tracer_stop()
                                      irqsoff_tracer_enabled =3D 0
trace_hardirqs_on()
  irq_toggle_traced() -> false
  /* skips tracer_hardirqs_on() */  <-- tracing_cpu stays 1

stop_critical_timing() intentionally clears per_cpu(tracing_cpu, cpu)
before checking irqsoff_tracer_enabled, because neither
irqsoff_tracer_stop() nor stop_irqsoff_tracer() clears it across CPUs.

While paused via tracing_on =3D 0, func_prolog_dec() only checks
per_cpu(tracing_cpu, cpu), so CPU0 continues incurring function/graph
tracing overhead.  When tracing later resumes, start_critical_timing()
returns early because tracing_cpu is already 1, leaving stale
data->preempt_timestamp and data->critical_start; the next
stop_critical_timing() then reports a bogus max_latency spanning the
entire stopped interval and overwrites the max trace snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210154505.5059=
8-1-s921975628@gmail.com?part=3D1
