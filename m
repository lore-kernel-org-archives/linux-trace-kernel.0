Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917530;
	b=Y2jQiIDuOsE9lDfAc7orY5KcXbFDOLaCnyCiE56GNzxyhKcUhzZ3tBL/WzTZabV+kiEZ
	 6CuvXsWMUbaHAwLSa4w3qXh3bjk0LsDsDo66Bxa8Voo2R1hK1Dq/9eQxv1lAnMq1HLMcy
	 R/JP8hOWDRAwjHS/6LHE4VtrD4emWYT/lQpFSZSvZjft5aOKv5fh+vDb5mRh5LS10Omrs
	 n2B8AQ/VfP+/lKxwtrhqy3qDnTpzyvnd/VTpHHWNXUFzZzv1lH6YMKCHHVOgzJowHIf+5
	 19vMmatt6p7vMFyxEVjPqLMSGrnV0G8VnNAmw+smijWHXfXKbphaRgPuzhkUCglMHLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VQbmCxdUY99FijGF9202PoWzkhDhQGeu+3BtijsERU=;
	b=ep8nwOpG7RC9hwjLFTjr5eTC7Ut8cT2Ojzosfk8gX9D1HQ2DEFyXnky0ox/Zxf5tvwq5
	 YWrghjTHcADOTgLz1nmC/FY+TZpezcapgkKDBgWCijUTlQyJoh0hDAxIPJvnCAsUH9bUg
	 zVX6rrC5ZU9mSV0QpppUrgBFVd9cbx7PNgY4cfpRY+ndXP0q6NW5gZCmFvoiT0bmwfsfp
	 dYtDIc+MJeNaL990x8AJRikjUn8JBrmWdNpzhCUSboBR4HIU2SFYn+Gf1cUUCSDzW6pLI
	 LQuJvRVZxGDHRSmo995Y9Sm1IS47zx7I7rnDsNYSGwtocMhMLaol7HYSOmkjPHjkN4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMbhe0Yb;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8068606A329
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8068606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMbhe0Yb
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso7471615ad.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917529; x=1797522329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VQbmCxdUY99FijGF9202PoWzkhDhQGeu+3BtijsERU=;
        b=xMbhe0Yb7IhZccSMiX8V3ydNevWxOAdRXGIrpUWDV2Y4DXYGdlgL/UoDM2jdfzbaY8
         jQ1eq8R9dv7Ltvxmp35yQLGFYmq6+wgak+Wj0HqQ438/PV2nZ/Nv18h4czh50abLRBgz
         q9tHnIfWNaDtfjp311NuMT4pQ0+5e7wQY70+2zxhR994itHpOF1K5pRn4Oo3wS67lUPw
         IT2TdCvnGorMtCZlXUVEGiWnsV2uSwhTPCY/MVcFqUJ7kHAn+FK10LADAXwRa43Qs1uU
         vwZCl7aZaTQijiJLB9mygRakZo8LTo8x3S/6mv4szSRvbOQ1D8wndl7TWMgYfowxZ4La
         D21Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917529; x=1797522329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VQbmCxdUY99FijGF9202PoWzkhDhQGeu+3BtijsERU=;
        b=sBXCHp6BdmCuGfVfTqtQPAUyttD5EXIZ3IJ/bSabSptjm49mX0O9FoR1SniWNvEKNY
         ZEtEXUatmOuLjeG1H7MAuJYvgNUQKztFaZ6d/d3fFdmBTlOWFDAh0ByG9ZwsN301DSdW
         s6drXizMAxEn5oWRmVVFF3Z9x1q+wY+SxKinizDNOFTDzqgYXjaG6IhujAmFbpjgBe2H
         bBhLYn/N5Iw9KJsfNYFbdOQg4u0gNnmqPiGL/9UQRvBkzZz/iEqyvl4xeJEuCFJwkQB7
         iI1rujZvpAFVP4CfjoqjSlgPD6TIOGIFq75aNZromN1U3Q4o1qc0aAsrk9cwqbpL8zFh
         TrLA==
X-Forwarded-Encrypted: i=1; AL+hErFbQ8ok7FIam7w7HkN4REFQ56S2i49NkNNK6y1uX36R/hq7Yxakgpyh94Si9bsXYOZmSPfxvMBNQ4l0M1/60LxtR7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHX+kkaYiICSqeu+MHnjJWgvYgAYYABj3k92E49GOxTxQNCrUv
	enpigYWLqhNrJdzajEDTxGU4d87DkGWSpMGuyj+oO7Z64gv60Xn0eYOO
X-Gm-Gg: AZFdTZfdWDON0tteTdEmWarD3hqtuxPJcppaRbC616BOOJiJS2P/DzK9mmwXeMQ9GWu
	WoR5PNBNjEs1M14SOH1QpwkE+0fxSOBVJ/p5A1hWnchZHwYUhJekXYl+B75DxBEV0bPZ7n+y9d/
	Yjqz6k1x5ZNALBg4vBhfALLsbdd+2CU/l2aGBsHeoIGuMsK05Hawok71/2aBogFgYYQryX6eKM5
	WehL87wZHmEJRmu96/H6Z7sbQ3Nzjni6UBxwvMi7mBIltz5XcrSkiE4DDh77lrLARJJb4iFegQt
	BQtEu/YCq3ewocpGIjYBKyObgCvQxshm7FBo6I+DCfSKjltphPrr8WA0r0GVKknm8iDgVQ4wv3l
	NFGRk/yMvBulNCkNye7yzLCeGEBkJgfesdwcvq0+XaOnnxiYeLmJ9ywjIFu32zANgDYIPxA1+wo
	8KqEXjOOcUtcEFTkKNbLjrigT7Ins7fLa2NOMKPtUtAG4XP1bS7Hmg9YExVIcABh3RGPSZDrHSk
	fcSEeWbTa50HHxfksc7xEF/rSL1lIIsR10idgx+bwjsnjjxuwEffHfJuExYnFxOK3iAN5AtCtJL
	aavjC437LxiUqiw7JWfpwnyDnt8M+eaU/NROVk0wTvbrVzzVF4dDbQL6ddMc64hcN7iwbk9zQt/
	bP/s1wn+vE+5UyCZZtjYaBOl3pAcShPKlfpZt2dWUc2zMxkTMqa8oJCcM/xQ+Ln1n7g==
X-Received: by 2002:a17:903:2ec4:b0:2f1:8fcd:80e5 with SMTP id d9443c01a7336-2f4573d12b7mr23111165ad.27.1796917529153;
        Thu, 10 Dec 2026 07:45:29 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm43375905ad.30.2026.12.10.07.45.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:45:28 -0800 (PST)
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
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH 1/2] tracing: evaluate CALLER_ADDR1 only when an irq toggle consumer is enabled
Date: Thu, 10 Dec 2026 23:45:04 +0800
Message-Id: <20261210154505.50598-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210154505.50598-1-s921975628@gmail.com>
References: <20261210154505.50598-1-s921975628@gmail.com>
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

trace_hardirqs_on/off() and the _prepare/_finish variants pass CALLER_ADDR1
to both the irq_enable/irq_disable tracepoint and tracer_hardirqs_on/off().
Both are function calls, so the argument is evaluated on every IRQ toggle
even when neither is enabled. On arm64 CALLER_ADDR1 is return_address(),
a stack walk.

Check the tracepoint static key and the irqsoff tracer flag (made global as
irqsoff_tracer_enabled) first, and evaluate CALLER_ADDR1 once inside.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 kernel/trace/trace.h            |  6 ++++++
 kernel/trace/trace_irqsoff.c    | 16 +++++++--------
 kernel/trace/trace_preemptirq.c | 35 +++++++++++++++++++++++++--------
 3 files changed, 41 insertions(+), 16 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 32997b58a8a0a..c786faf9ed912 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2371,9 +2371,15 @@ static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
 #ifdef CONFIG_IRQSOFF_TRACER
+extern int irqsoff_tracer_enabled;
+static inline bool tracer_hardirqs_active(void)
+{
+	return READ_ONCE(irqsoff_tracer_enabled);
+}
 void tracer_hardirqs_on(unsigned long a0, unsigned long a1);
 void tracer_hardirqs_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_hardirqs_active(void) { return false; }
 static inline void tracer_hardirqs_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_hardirqs_off(unsigned long a0, unsigned long a1) { }
 #endif
diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
index 17673905907c0..04cde1bd186b8 100644
--- a/kernel/trace/trace_irqsoff.c
+++ b/kernel/trace/trace_irqsoff.c
@@ -22,7 +22,7 @@
 
 #if defined(CONFIG_IRQSOFF_TRACER) || defined(CONFIG_PREEMPT_TRACER)
 static struct trace_array		*irqsoff_trace __read_mostly;
-static int				tracer_enabled __read_mostly;
+int					irqsoff_tracer_enabled __read_mostly;
 
 static DEFINE_PER_CPU(int, tracing_cpu);
 
@@ -396,7 +396,7 @@ start_critical_timing(unsigned long ip, unsigned long parent_ip)
 	struct trace_array_cpu *data;
 	long disabled;
 
-	if (!tracer_enabled || !tracing_is_enabled())
+	if (!irqsoff_tracer_enabled || !tracing_is_enabled())
 		return;
 
 	cpu = raw_smp_processor_id();
@@ -440,7 +440,7 @@ stop_critical_timing(unsigned long ip, unsigned long parent_ip)
 	else
 		return;
 
-	if (!tracer_enabled || !tracing_is_enabled())
+	if (!irqsoff_tracer_enabled || !tracing_is_enabled())
 		return;
 
 	data = per_cpu_ptr(tr->array_buffer.data, cpu);
@@ -558,16 +558,16 @@ static int start_irqsoff_tracer(struct trace_array *tr, int graph)
 	ret = register_irqsoff_function(tr, graph, 0);
 
 	if (!ret && tracing_is_enabled())
-		tracer_enabled = 1;
+		irqsoff_tracer_enabled = 1;
 	else
-		tracer_enabled = 0;
+		irqsoff_tracer_enabled = 0;
 
 	return ret;
 }
 
 static void stop_irqsoff_tracer(struct trace_array *tr, int graph)
 {
-	tracer_enabled = 0;
+	irqsoff_tracer_enabled = 0;
 
 	unregister_irqsoff_function(tr, graph);
 }
@@ -621,12 +621,12 @@ static void __irqsoff_tracer_reset(struct trace_array *tr)
 
 static void irqsoff_tracer_start(struct trace_array *tr)
 {
-	tracer_enabled = 1;
+	irqsoff_tracer_enabled = 1;
 }
 
 static void irqsoff_tracer_stop(struct trace_array *tr)
 {
-	tracer_enabled = 0;
+	irqsoff_tracer_enabled = 0;
 }
 
 #ifdef CONFIG_IRQSOFF_TRACER
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index b63e3558948f7..5d1a09b6d203b 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -47,6 +47,9 @@
 #endif
 
 #ifdef CONFIG_TRACE_IRQFLAGS
+#define irq_toggle_traced(point)	\
+	(__trace_##point##_enabled() || tracer_hardirqs_active())
+
 /* Per-cpu variable to prevent redundant calls when IRQs already off */
 static DEFINE_PER_CPU(int, tracing_irq_cpu);
 
@@ -59,8 +62,12 @@ static DEFINE_PER_CPU(int, tracing_irq_cpu);
 void trace_hardirqs_on_prepare(void)
 {
 	if (this_cpu_read(tracing_irq_cpu)) {
-		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
+		if (irq_toggle_traced(irq_enable)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
+			tracer_hardirqs_on(CALLER_ADDR0, a1);
+		}
 		this_cpu_write(tracing_irq_cpu, 0);
 	}
 }
@@ -70,8 +77,12 @@ NOKPROBE_SYMBOL(trace_hardirqs_on_prepare);
 void trace_hardirqs_on(void)
 {
 	if (this_cpu_read(tracing_irq_cpu)) {
-		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
+		if (irq_toggle_traced(irq_enable)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			trace(irq_enable, TP_ARGS(CALLER_ADDR0, a1));
+			tracer_hardirqs_on(CALLER_ADDR0, a1);
+		}
 		this_cpu_write(tracing_irq_cpu, 0);
 	}
 
@@ -91,8 +102,12 @@ void trace_hardirqs_off_finish(void)
 {
 	if (!this_cpu_read(tracing_irq_cpu)) {
 		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
+		if (irq_toggle_traced(irq_disable)) {
+			unsigned long a1 = CALLER_ADDR1;
+
+			tracer_hardirqs_off(CALLER_ADDR0, a1);
+			trace(irq_disable, TP_ARGS(CALLER_ADDR0, a1));
+		}
 	}
 
 }
@@ -105,8 +120,12 @@ void trace_hardirqs_off(void)
 
 	if (!this_cpu_read(tracing_irq_cpu)) {
 		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
+		if (irq_toggle_traced(irq_disable)) {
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

