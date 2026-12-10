Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927351;
	b=pwnVza6NrOXS6hrwMCVZ4I4uoc1cNwVMYxnHJ0fldnWBvrC2OIPYGlGotBAghtH44yCd
	 TUuu5r+f+opEuey1ksV6EfjsbpQC6V8yiX6CJF0wdVS5wt3hJ1Rgc/PegaFQtsDqDxYbb
	 RymlEt605iMJKTBZyKFK8l5kXoR9ztSXl++MuBFm7jVX3C0Y4+pePM458Vj0oVbFV7vID
	 RYxe03kTSEGYpc4k4Opky3C713Q1Wt5JcwluSqq6vyB/WorpPUZjNNTF9FryQmxRkjs3a
	 svhftZPYvJzuiSRkQEJQTx5zmu/Qasp++B4mlDe7kxoryjxZiQIu4E5K02mTC563Qkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3en2TPbGUcw2LIeMLqUjL44xcFJlwksmz0mzC5gbk88=;
	b=MEFY56BeLcsF0YPAtl8NNmPG/CMpXv18JDVjgZSVllH10JUlj+GbN9s2cm+NL07pBJl0
	 MgnX1/Tw7eeWgO9C3yV9i1AMchK44628f/pNeN+6ZtRtOtM5wt3YiNp9CCWSA/zGEy3G1
	 pTn0pGY/nuDd1ShgmvOXqUAlDW+PC6j9IO++ZIoRqpIuKQ67YEj0tZI9YAlCOOFXT4WUz
	 YjA/rT4mR7GBSvyviAVsLIHCgYMbCv3cvbiHaO3SH05LIZiJiiB/lYoMeG4WBhn5AFfut
	 uNZy6t40L9UOELGL0s7q0heYqwdpLrGlHfNEhe6ZDImMD2sx+RAB51i+lkBlc22bhwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYChGB9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ACE606A31A;
	Thu, 10 Dec 2026 18:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYChGB9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58EBE1F00936;
	Thu, 10 Dec 2026 18:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927350;
	bh=3en2TPbGUcw2LIeMLqUjL44xcFJlwksmz0mzC5gbk88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dYChGB9S8QLmgoA+TN2KbHSMMbzDObY/hd02cPqr1WFwkwNR7Xyqt7VGNOChnvt3f
	 5Frf9d4JfMd6M7JIXGQy3ZMye9MD+4xTuJIQbRobCvFZADuyx1PMSRrj0iCs+RjWbx
	 A5wjsVrQ3YtmjB+4WI5ldu4muC5AnHhWqEsMVEYX6shllLyQh64vWEp3Q27WLIkUpJ
	 Rq6bn7WnGAeJqQfJFKcpkICpqClK9efpnG8yuKF4ZxGPmLp5rgjhhDOnhBYyFMA4hT
	 c0R9b3KzjNf1DKYTefam+an6tuYS4Ke4bCgUAEzNomR0k6GELgn6m5P+GhoZDhnFmX
	 dj5v3nUNDGoWg==
Message-ID: <sashiko-outbox-261850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] tracing: Skip CALLER_ADDR1 for untraced irq
 toggles
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261210181625.434538-3-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
 <20261210181625.434538-3-s921975628@gmail.com>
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
Date: Thu, 10 Dec 2026 18:29:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: tracer_hardirqs_on_active() triggers CALLER_ADDR1
  under preemptoff
--

commit fe20f36799ca6de5beca508640ff1e422cac4fc1
Author: Yiwei Lin <s921975628@gmail.com>

tracing: Skip CALLER_ADDR1 for untraced irq toggles

This commit defers evaluating CALLER_ADDR1 in trace_hardirqs_on/off()
until either the irq_enable/irq_disable tracepoint or the irqsoff tracer
needs it, and stores the tracer type mask in tracer_enabled to
distinguish irqsoff from preemptoff.

> diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
> index 17673905907c0..4b81ababfec62 100644
> --- a/kernel/trace/trace_irqsoff.c
> +++ b/kernel/trace/trace_irqsoff.c
[ ... ]
> @@ -647,6 +647,18 @@ void tracer_hardirqs_off(unsigned long a0, unsigned =
long a1)
>  }
>  NOKPROBE_SYMBOL(tracer_hardirqs_off);
> =20
> +bool tracer_hardirqs_on_active(void)
> +{
> +	return this_cpu_read(tracing_cpu);
> +}
> +NOKPROBE_SYMBOL(tracer_hardirqs_on_active);

[Severity: Medium]
Does tracer_hardirqs_on_active() still trigger CALLER_ADDR1 on every IRQ
re-enable while the preemptoff tracer is active?

The per-CPU tracing_cpu flag is shared with preemptoff, which sets it for
a preempt-disabled section.  When IRQs are re-enabled inside it (e.g.,
spin_unlock_irqrestore()), trace_hardirqs_on() runs CALLER_ADDR1, which
tracer_hardirqs_on() discards because irq_trace() is false.

On architectures where CALLER_ADDR1 performs a stack walk, that wasted
work directly inflates the preemptoff latencies being measured.

Checking this_cpu_read(tracing_cpu) && (READ_ONCE(trace_type) &
TRACER_IRQS_OFF) (with WRITE_ONCE() on trace_type updates, and optionally
!preempt_trace(preempt_count()) to match tracer_hardirqs_on()) would skip
CALLER_ADDR1 under preemptoff while still closing open irqsoff sections.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210181625.4345=
38-1-s921975628@gmail.com?part=3D2
