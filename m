Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926615;
	b=hSrWcl1Wc6Uz572Z0TzqgyYVyihpJuDFGIykCqli+vfOqQJo7yUhXNNCRHPiEV1nmk6P
	 U7hJJpLtHh7yKA3qRjBoXKfR4przQ9tNSnK6jJCZ6WrhvhEpTPnM93/l/CqHt80ORbUVa
	 IjweIlYuNcdsSKM9IzHtx+/SKvi8URpEen/TsMr3ZhUS/GhoTjUPF+t/KMwUEqal8Ejx3
	 ckWUz8tkZueE2lQX348NvlZeB+yGUu4C9qyP3UQ+i73b37fnvZbdM54Fdlsy6Vye4EmHG
	 jlpe/jKqU5xQjRV6RLEQVU6rME8VuukwZsV55p/hWNH/arK+wSkOtD8RCrmE+60Ps8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZBLuLncm+eaf6Ahh0id/pXZULawO8q2eIxOP4WEdDk=;
	b=KQfLd6XesxMOavphHpzZHtsVo1lOt7m45MtpjVVfBD7SHQCCcz9NTc/qBaw/oDxBYdsY
	 Pf9yKGjR3pegDEQXWONMExntSP7Y99bKiuPyk2jcS9zxiAAHwR8ZMZN562BKjVgAPI6sL
	 OHXn73N2qi/vy6ic7Qm3MEj3ktVNGyKaUa9XgGXEpzwZWMykGiKfK9bujLq99ZWpjPy7I
	 LQlEG8mmgAx51hWhVQLwIvAxAHDjwIz8bYfxhUL6kUrDMt14KQ46R3i5p1FQOyV/ztoFt
	 JVSH1cFGtDxfngmg7zuoLvFoB1ZneYly/EjMBcDg3Z53h7iTVkZaWESwOfnTH61BK8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSjMF95Z;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D3A606A686
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D3A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSjMF95Z
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so806531b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926611; x=1797531411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZBLuLncm+eaf6Ahh0id/pXZULawO8q2eIxOP4WEdDk=;
        b=kSjMF95ZhI2u/l9tmKGvtQH/boNQbV/NBwg5M2RcMXZJKbi7riDbXLW/abCEYfpyCw
         XF/ZWMcgHWLwgTV5n8HEqhZubItK4h2E/ckON5scwrHe0H63AtMrD3eXTyxU+v1uyVyp
         0EDx558V3cnqAezjxvP7i4VRfUKEYC7hYidprJPaZlDdlK3t8cLHjB7KKDsgh7Wlt7nk
         wOck5RS2aTPlTDabaTONqsYD54IR1Z0X352sDiHl+tmX83ubnSFuVeIm9pG+6keGYump
         fNrpmCfLWMqkjYYmt273HrmTGSZqUk6QtpitKvQd54snGJzuDcqJ+mfVr5vQKk+fN9z3
         sJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926611; x=1797531411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZBLuLncm+eaf6Ahh0id/pXZULawO8q2eIxOP4WEdDk=;
        b=YLvjBXqajiwlMF4irHaTrwO6bgEQ43wgyeMEHkd+PBu6bkNy/U4yqMFOC6S4rLz8Ei
         IAVk4S2+7MpbHRV2uLgw/BGacqmAFmFwKBO8BaugC3SuSgrBpmh26tGLoOxOHHgRenbA
         lYTH6NHtpi15/Vg2ySm87lvd4eGa64w209INqnHJe1L3R2VZ5iv9L8MA+v4UXarLo1j+
         7M/EJV0Up1Ujjisqe1N481MeT8CxNP7nQpxPmgSzjE45atZ3zCcPcV8zvSFHKeqrf9FV
         Q8V9Ndlrtr2xrJ6cP6tR9BFGVABBdTop6vFhcuaa+AseiQwWQXrXkvVMnDsWJIUGlTr+
         vF9Q==
X-Forwarded-Encrypted: i=1; AL+hErEdI45a28XihuqODepDkTUBZXuXLfE0BqeUcX23HFqZCrPIUGqLPwBm4wuOUa8RWQT3NdxMWe5RjLeldKDYk7vT0F4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxj7Nq/oILRepKfvFbQYOsa5AzhcFb9RFiB1cTzP2JO9Ptq9Rh
	kXgjsUjD95gwuRpZ30EKx1KigO5+G39UXbHlZDxMI/370WlHoEbyPiLN
X-Gm-Gg: AZFdTZdDTvcID2WlNnnpafJ7OWx/bwJgBUNLMcCm0zDF0ZcyGq7zLbfigTbuv6wylqs
	hLul01Skl5S9/Ls87Qp+TSDxMHINJXYDAd+RQ7CBz1RO/An0v8Xw6Z1qMdqfVndM1mJO6/G3Btf
	TTNRkKKZdDjmb9N2cW4npduvpaWd5F6KzCQ2aFT0NQgV85kcVbrDJolM8CCORx+QZjlyp67XRCO
	srpLsVTP6dxboySK/lY3rm8KMfUpV3QzlvOScKWPPs3PZk+FuDGCyesnj6RkzZKf1AJ5wZFe7gR
	2Te4Auh64TssI4JKcSJQdVs4CnWuNVaZdd2IwQ6zDW+t2ru5qJrwdXoZu0VrVVa2HNWiHIi4nF8
	Ndo3FBg8UtR2IBEHrlRXuxbJRIiaOYciSP5DV/J64kU/idRt0Vm2patAyg3kTLbD3Ytc0jRA9qG
	YKX5YqNDXwu//neIrXJmnCIqzPO1FoEpAOAd/q1Nvgfo5mOOOLFHToEHbPbRokM5ybHODTdaekq
	oAxFtXlh13vj4V6THT2SxY15zWD9OuSKKCR8i5f/Cqiu0h4eglvd8t7QVgFCKnt3uhROb5qYkGm
	wrrGUa132q50TLrjhqa8HNwu1+jV27OlDaKqQwpBvDfKY+jybqGhEYbXfbUdHQZXFiiqp1m8CbQ
	/vWqJiblG91yvZGTCTrBGO6W6QcvXJf16k+P0lVVpKh2nVrJ0reAyyZLtYLUVX7DE7rjjdY5V7A
	==
X-Received: by 2002:a05:6a00:2990:b0:8e1:d518:a2d6 with SMTP id d2e1a72fcca58-8e7c3fb2d8dmr410473b3a.7.1796926611185;
        Thu, 10 Dec 2026 10:16:51 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:50 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH v2 2/3] tracing: Skip CALLER_ADDR1 for untraced irq toggles
Date: Fri, 11 Dec 2026 02:16:24 +0800
Message-Id: <20261210181625.434538-3-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210181625.434538-1-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

trace_hardirqs_on/off() pass CALLER_ADDR1 to the irq_enable/irq_disable
tracepoint and the irqsoff tracer on every IRQ toggle, even when neither
is enabled. On arm64 CALLER_ADDR1 is return_address(), a stack walk.

Evaluate it only when a consumer needs it:
- irqs off: the tracepoint is enabled or the irqsoff tracer is running;
- irqs on: the tracepoint is enabled or this CPU has an open irqsoff
  section, which stop_critical_timing() must still close.

To tell irqsoff from preemptoff, tracer_enabled now holds the tracer type
mask instead of 1. On ARCH_WANTS_NO_INSTR the tracepoint check keeps the
lockdep rcu_is_watching() check.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 kernel/trace/trace.h            |  4 ++++
 kernel/trace/trace_irqsoff.c    | 26 ++++++++++++++++-------
 kernel/trace/trace_preemptirq.c | 37 ++++++++++++++++++++++++++-------
 3 files changed, 52 insertions(+), 15 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 32997b58a8a0a..77c8ab0508933 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2371,9 +2371,13 @@ static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
 #ifdef CONFIG_IRQSOFF_TRACER
+bool tracer_hardirqs_on_active(void);
+bool tracer_hardirqs_off_active(void);
 void tracer_hardirqs_on(unsigned long a0, unsigned long a1);
 void tracer_hardirqs_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_hardirqs_on_active(void) { return false; }
+static inline bool tracer_hardirqs_off_active(void) { return false; }
 static inline void tracer_hardirqs_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_hardirqs_off(unsigned long a0, unsigned long a1) { }
 #endif
diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
index 17673905907c0..4b81ababfec62 100644
--- a/kernel/trace/trace_irqsoff.c
+++ b/kernel/trace/trace_irqsoff.c
@@ -396,7 +396,7 @@ start_critical_timing(unsigned long ip, unsigned long parent_ip)
 	struct trace_array_cpu *data;
 	long disabled;
 
-	if (!tracer_enabled || !tracing_is_enabled())
+	if (!READ_ONCE(tracer_enabled) || !tracing_is_enabled())
 		return;
 
 	cpu = raw_smp_processor_id();
@@ -440,7 +440,7 @@ stop_critical_timing(unsigned long ip, unsigned long parent_ip)
 	else
 		return;
 
-	if (!tracer_enabled || !tracing_is_enabled())
+	if (!READ_ONCE(tracer_enabled) || !tracing_is_enabled())
 		return;
 
 	data = per_cpu_ptr(tr->array_buffer.data, cpu);
@@ -558,16 +558,16 @@ static int start_irqsoff_tracer(struct trace_array *tr, int graph)
 	ret = register_irqsoff_function(tr, graph, 0);
 
 	if (!ret && tracing_is_enabled())
-		tracer_enabled = 1;
+		WRITE_ONCE(tracer_enabled, trace_type);
 	else
-		tracer_enabled = 0;
+		WRITE_ONCE(tracer_enabled, 0);
 
 	return ret;
 }
 
 static void stop_irqsoff_tracer(struct trace_array *tr, int graph)
 {
-	tracer_enabled = 0;
+	WRITE_ONCE(tracer_enabled, 0);
 
 	unregister_irqsoff_function(tr, graph);
 }
@@ -621,12 +621,12 @@ static void __irqsoff_tracer_reset(struct trace_array *tr)
 
 static void irqsoff_tracer_start(struct trace_array *tr)
 {
-	tracer_enabled = 1;
+	WRITE_ONCE(tracer_enabled, trace_type);
 }
 
 static void irqsoff_tracer_stop(struct trace_array *tr)
 {
-	tracer_enabled = 0;
+	WRITE_ONCE(tracer_enabled, 0);
 }
 
 #ifdef CONFIG_IRQSOFF_TRACER
@@ -647,6 +647,18 @@ void tracer_hardirqs_off(unsigned long a0, unsigned long a1)
 }
 NOKPROBE_SYMBOL(tracer_hardirqs_off);
 
+bool tracer_hardirqs_on_active(void)
+{
+	return this_cpu_read(tracing_cpu);
+}
+NOKPROBE_SYMBOL(tracer_hardirqs_on_active);
+
+bool tracer_hardirqs_off_active(void)
+{
+	return READ_ONCE(tracer_enabled) & TRACER_IRQS_OFF;
+}
+NOKPROBE_SYMBOL(tracer_hardirqs_off_active);
+
 static int irqsoff_tracer_init(struct trace_array *tr)
 {
 	trace_type = TRACER_IRQS_OFF;
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index b63e3558948f7..8bd51fd4ae511 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -27,7 +27,9 @@
  */
 #ifdef CONFIG_ARCH_WANTS_NO_INSTR
 #define trace(point, args)	trace_##point(args)
+#define tp_enabled(point)	trace_##point##_enabled()
 #else
+#define tp_enabled(point)	__trace_##point##_enabled()
 #define trace(point, args)					\
 	do {							\
 		if (__trace_##point##_enabled()) {		\
@@ -47,6 +49,9 @@
 #endif
 
 #ifdef CONFIG_TRACE_IRQFLAGS
+#define irq_toggle_traced(point, tracer)	\
+	(tp_enabled(point) || tracer##_active())
+
 /* Per-cpu variable to prevent redundant calls when IRQs already off */
 static DEFINE_PER_CPU(int, tracing_irq_cpu);
 
@@ -59,8 +64,12 @@ static DEFINE_PER_CPU(int, tracing_irq_cpu);
 void trace_hardirqs_on_prepare(void)
 {
 	if (this_cpu_read(tracing_irq_cpu)) {
-		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
+		if (irq_toggle_traced(irq_enable, tracer_hardirqs_on)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
+			tracer_hardirqs_on(CALLER_ADDR0, a1);
+		}
 		this_cpu_write(tracing_irq_cpu, 0);
 	}
 }
@@ -70,8 +79,12 @@ NOKPROBE_SYMBOL(trace_hardirqs_on_prepare);
 void trace_hardirqs_on(void)
 {
 	if (this_cpu_read(tracing_irq_cpu)) {
-		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
+		if (irq_toggle_traced(irq_enable, tracer_hardirqs_on)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
+			tracer_hardirqs_on(CALLER_ADDR0, a1);
+		}
 		this_cpu_write(tracing_irq_cpu, 0);
 	}
 
@@ -91,8 +104,12 @@ void trace_hardirqs_off_finish(void)
 {
 	if (!this_cpu_read(tracing_irq_cpu)) {
 		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
+		if (irq_toggle_traced(irq_disable, tracer_hardirqs_off)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			tracer_hardirqs_off(CALLER_ADDR0, a1);
+			trace(irq_disable, TP_ARGS(CALLER_ADDR0, a1));
+		}
 	}
 
 }
@@ -105,8 +122,12 @@ void trace_hardirqs_off(void)
 
 	if (!this_cpu_read(tracing_irq_cpu)) {
 		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
+		if (irq_toggle_traced(irq_disable, tracer_hardirqs_off)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			tracer_hardirqs_off(CALLER_ADDR0, a1);
+			trace(irq_disable, TP_ARGS(CALLER_ADDR0, a1));
+		}
 	}
 }
 EXPORT_SYMBOL(trace_hardirqs_off);
-- 
2.34.1

