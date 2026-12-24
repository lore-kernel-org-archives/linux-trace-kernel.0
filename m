Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081134;
	b=bJLHQYX05ndp3yOpTK6zwzqzAJZztF82u8nUD8ReST8ujQq0c9FfKxPXeW2lWXs0B6mV
	 9qrxHqcURBouH58rO+Ji4sAehXZ+OlAb79YPsdzTPFWQVQGBlMJaG2i2tdamHxZ8eXpgi
	 4mVk6xlgkv7xgVDgcdOKSjn1dpfqQbbYrDJAsvxi5UwCRVVWBlz97bE+IGtoq1KZpSIDd
	 QfYYhXLeuYPwEaDoJ75H+8qqtb4suuRBTVyR+5EKFvom2RcVIpwXWofCtfDS8De5Uf/z3
	 unrSIX/cgjM87o9iPcU+J0CtlmiAVcMvPR7zrwRsElgj0SqUpcpPHfL0AMeZO6kFtQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081134;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=rLyPTVT8PEjDAVogzbcZa2qaK4B7XkCpaV+j3wty5Xo=;
	b=qR5y0IX+NlBIeysvWTop46gNwIndf7exHF3GYMslVD2UmOirptiFPLxu+3YOCGuLJQ/g
	 +Y7H3TdLDdIvxUin5aUaZXoTpUthR8Rp0tTKMLpuN2qvN8IPWBcK/6FNNqAdQ0BsnDHkN
	 4LHKBhCR5pkirTNfBcXGHrAyVWu7lYyKQk953PbiHfn+PtDiZpIIoUJnkWI/Ach8VW/GM
	 KTOd7eYSwJneUqJd3fEAoT2ixUURoR4kutfbCx1Q3JvEGVhs4kZbtCDgTdcN1tcKwXh/j
	 XOw13LGXcAB42oxunNaZgbr0eYCX3JHjrWbzzbfo82jk4BnlphVh7ac8/NJSDg0kiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ke7lkpx6;
	arc=none smtp.remote-ip=95.215.58.211
Received: from out-211.mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE19606A334
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE19606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ke7lkpx6
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3pHlRIDs3usSpGbg2hEsJI4ZYeHFfkM6m5N1Q3nTt9U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798081131; v=1; x=1798685931;
 b=ke7lkpx6f+vNhCwyzTRuBQsnBr79ejAzd3MhAoHwPDxbMj+YVaP6gyTxpNwPRFqNip8uRLVK
 jNHB8uLSkJrJgilxvdUiMQNzcmU4LiVTjrrRGq1yBruBtj/btlaAhOCh9rVcpqwCrbRg4UEAUTE
 4ZoZJlMIJC5e/67f2QsMP93c=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 59ccc4f1fe76df9f;
	Thu, 24 Dec 2026 02:58:50 +0000
X-Mizu-Trace-ID: 59ccc4f1fe76df9f
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 23 Dec 2026 21:58:45 -0500
Subject: [PATCH] tracing: Ignore NMI entry and exit in the irqsoff tracer
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-bug-irqsoff-nmi-v1-1-756ff0a9bf07@linux.dev>
X-B4-Tracking: v=1; b=H4sIAGSKLGsC/x3MTQ5AMBBA4avIrE3CVPxdRSyUac1C0YZIGnfXW
 H6L9yIE9sIB+iyC51uC7C6hzDOY18lZRlmSgQqqSyKF+rIo/gy7Meg2wXbmrqFC10pVkKrDs5H
 nPw7j+353kq27YQAAAA==
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

The irqsoff tracer times the sections that run with interrupts disabled.
NMI entry and exit report interrupts going off and on to it, so an NMI
that hits with interrupts enabled starts a section of its own.

NMI exit reports interrupts as on again only if lockdep saw them on before
the NMI. Without CONFIG_PROVE_LOCKING the section stays open after the NMI
returns, and the tracer reports a latency for code that ran with
interrupts enabled. With CONFIG_PROVE_LOCKING the section ends, but the
tracer takes max_trace_lock in NMI context to record it:

  WARNING: inconsistent lock state
  inconsistent {INITIAL USE} -> {IN-NMI} usage.
  (max_trace_lock){..-.}-{2:2}, at: check_critical_timing+0xa8/0x440

This is a false positive, since NMI exit doesn't call the tracer if the
NMI hit with interrupts disabled, as they are while the lock is held. But
it turns lockdep off and hides later problems.

Don't start or stop a section in NMI context. An NMI that hits with
interrupts disabled still counts towards the section it interrupts. The
preemptirqsoff tracer already behaves this way, as preempt_count() is
never zero in an NMI. Without lockdep, tracing_irq_cpu stays set after the
NMI, so record that an NMI set it and start the next section regardless.

The largest latency reported in 40 runs of 2 seconds each, with a busy
loop on all 32 CPUs, perf sampling cycles at 100 Hz and
CONFIG_PROVE_LOCKING disabled:

                              before   after   change
  median (us)                    995     301     -70%
  runs starting at NMI entry      36       0    -100%

Fixes: 3ffdfdcec1ba ("x86/entry: Move paranoid irq tracing out of ASM code")
Fixes: ba1f2b2eaa2a ("x86/entry: Fix NMI vs IRQ state tracking")
Cc: stable@vger.kernel.org
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
This leaves the irq_disable and irq_enable tracepoints of NMI entry and exit
alone. A change to those was discussed in [1].

[1] https://lore.kernel.org/r/20250625120823.60600-1-gmonaco@redhat.com
---
 kernel/trace/trace_irqsoff.c    |  8 +++++---
 kernel/trace/trace_preemptirq.c | 42 +++++++++++++++++++++++++++--------------
 2 files changed, 33 insertions(+), 17 deletions(-)

diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
index 17673905907c0..487ef5c825529 100644
--- a/kernel/trace/trace_irqsoff.c
+++ b/kernel/trace/trace_irqsoff.c
@@ -631,18 +631,20 @@ static void irqsoff_tracer_stop(struct trace_array *tr)
 
 #ifdef CONFIG_IRQSOFF_TRACER
 /*
- * We are only interested in hardirq on/off events:
+ * We are only interested in hardirq on/off events. Skip those from NMI
+ * entry and exit: they are not always paired, and max_trace_lock must not
+ * be taken in NMI context.
  */
 void tracer_hardirqs_on(unsigned long a0, unsigned long a1)
 {
-	if (!preempt_trace(preempt_count()) && irq_trace())
+	if (!preempt_trace(preempt_count()) && irq_trace() && !in_nmi())
 		stop_critical_timing(a0, a1);
 }
 NOKPROBE_SYMBOL(tracer_hardirqs_on);
 
 void tracer_hardirqs_off(unsigned long a0, unsigned long a1)
 {
-	if (!preempt_trace(preempt_count()) && irq_trace())
+	if (!preempt_trace(preempt_count()) && irq_trace() && !in_nmi())
 		start_critical_timing(a0, a1);
 }
 NOKPROBE_SYMBOL(tracer_hardirqs_off);
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index b63e3558948f7..060567e1e158b 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -47,9 +47,33 @@
 #endif
 
 #ifdef CONFIG_TRACE_IRQFLAGS
+enum {
+	TRACING_IRQS_ON,
+	TRACING_IRQS_OFF,
+	TRACING_IRQS_OFF_NMI,
+};
+
 /* Per-cpu variable to prevent redundant calls when IRQs already off */
 static DEFINE_PER_CPU(int, tracing_irq_cpu);
 
+static __always_inline void tracing_irqs_off(unsigned long a0, unsigned long a1)
+{
+	int state = this_cpu_read(tracing_irq_cpu);
+
+	if (state == TRACING_IRQS_OFF)
+		return;
+
+	/*
+	 * NMI exit may leave the state set. The irqsoff tracer ignores NMIs,
+	 * so call it again the next time IRQs go off.
+	 */
+	this_cpu_write(tracing_irq_cpu,
+		       in_nmi() ? TRACING_IRQS_OFF_NMI : TRACING_IRQS_OFF);
+	tracer_hardirqs_off(a0, a1);
+	if (state == TRACING_IRQS_ON)
+		trace(irq_disable, TP_ARGS(a0, a1));
+}
+
 /*
  * Like trace_hardirqs_on() but without the lockdep invocation. This is
  * used in the low level entry code where the ordering vs. RCU is important
@@ -61,7 +85,7 @@ void trace_hardirqs_on_prepare(void)
 	if (this_cpu_read(tracing_irq_cpu)) {
 		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
 		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
-		this_cpu_write(tracing_irq_cpu, 0);
+		this_cpu_write(tracing_irq_cpu, TRACING_IRQS_ON);
 	}
 }
 EXPORT_SYMBOL(trace_hardirqs_on_prepare);
@@ -72,7 +96,7 @@ void trace_hardirqs_on(void)
 	if (this_cpu_read(tracing_irq_cpu)) {
 		trace(irq_enable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
 		tracer_hardirqs_on(CALLER_ADDR0, CALLER_ADDR1);
-		this_cpu_write(tracing_irq_cpu, 0);
+		this_cpu_write(tracing_irq_cpu, TRACING_IRQS_ON);
 	}
 
 	lockdep_hardirqs_on_prepare();
@@ -89,12 +113,7 @@ NOKPROBE_SYMBOL(trace_hardirqs_on);
  */
 void trace_hardirqs_off_finish(void)
 {
-	if (!this_cpu_read(tracing_irq_cpu)) {
-		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-	}
-
+	tracing_irqs_off(CALLER_ADDR0, CALLER_ADDR1);
 }
 EXPORT_SYMBOL(trace_hardirqs_off_finish);
 NOKPROBE_SYMBOL(trace_hardirqs_off_finish);
@@ -102,12 +121,7 @@ NOKPROBE_SYMBOL(trace_hardirqs_off_finish);
 void trace_hardirqs_off(void)
 {
 	lockdep_hardirqs_off(CALLER_ADDR0);
-
-	if (!this_cpu_read(tracing_irq_cpu)) {
-		this_cpu_write(tracing_irq_cpu, 1);
-		tracer_hardirqs_off(CALLER_ADDR0, CALLER_ADDR1);
-		trace(irq_disable, TP_ARGS(CALLER_ADDR0, CALLER_ADDR1));
-	}
+	tracing_irqs_off(CALLER_ADDR0, CALLER_ADDR1);
 }
 EXPORT_SYMBOL(trace_hardirqs_off);
 NOKPROBE_SYMBOL(trace_hardirqs_off);

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-bug-irqsoff-nmi-8ce9720b6334

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

