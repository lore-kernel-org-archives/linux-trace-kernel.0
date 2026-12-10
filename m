Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917536;
	b=hmtSD5+Ke5flS0dcBC85ZYmCuscpGAgg1BMgJ0GU+HXLyxzrpRuujJlKc/zB820UWyBF
	 oxA5Q9gRFMLBOF9V5oicQ4Rzw/+rXjs33lVWow8afA0syWmCvyNip7wTFzxVIzdLJWxqo
	 svO8rgem9zMC8WnYRYzNnW+ZPNhZI3ctrl0d0f9TQ5OoM9D7HBJfF/P+pd4UPnD3szfNL
	 U9igJm+vfqw2MiEXcSGUGEjChCQ2uaguNQpsdtgKWEhfbR70YLdysV4Rsf0OAsR/eNzk9
	 a3zYSlPP5MxQ2qES7XoDYOKPcKRcYp7doR7jqQANK4mdZhRpvXcxut/+d43FO5GhTxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sG0SjTIYiLB213anoTcz27H4570vHLEpNG1HMw6Sis4=;
	b=cGuF9mWWFX+TF5ZPvraB1+SCZtMibgWnmLMlexSFDWWFrL2NwzFMXRMr+XjeDAU4IBBg
	 6VEvpQU6FyBcCJZi1yWJuwbelBHD7wXuoQXPEZqG/IBoxQoumjfpUDIXor2h74mI69oVG
	 QRZx47eGnnYwWev5ySU+FGvqjtal3fiAyeKen+tUypXZtZllrpkccfUtnG4TSa2IkGs2F
	 Mf8tdSEM3gGCQSJf86ZLJEapHGV8rSi9XrN2JKmqkpmppASjFSB/QMOqKe/o8TMLqHSFL
	 m1P2pRDV0ryzfVczxeCF/Mpmfm/NuOz3VqEEwtH6fCJiMvkswOsCrp4QJwEJQcC9Y0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IDiaLX5;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B701606A335
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B701606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IDiaLX5
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f11330e550so14980465ad.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917535; x=1797522335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sG0SjTIYiLB213anoTcz27H4570vHLEpNG1HMw6Sis4=;
        b=0IDiaLX5OYvpyeOmOR7iN94BwKUg5dcXnxcGsduoCCs+2O7cdqMWmEf0uhuC5kADKs
         TfMq16yTcVBxbIlBlyogEmQ41hawr3/NBdNo8iZIQUUpatho1VQ6Gt+sSm95AMLOeA9H
         nxOw2Ntg93p5bVZswlv23+KiNRq7GnuO+oLJ/YsNit/2Xk5tC3Cxygi4/9/hfXOqmN62
         w+zRX6iDxWK+aBDlk1biiiMUT5q21cmhoDh65f09NXEK1ighHRXvYUHorq9A96hsn4st
         EiqHbaxYqwWZJtuM8yDzqjsoA7aKkxMgGUWbvqlQKg28Bqzs+vaxZRrrJ9Yojv+kIMCw
         QWhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917535; x=1797522335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sG0SjTIYiLB213anoTcz27H4570vHLEpNG1HMw6Sis4=;
        b=fItFq1TErGbyNEoJ0oW4OJcFgcr88QB3MEnuI1TA3/+l5rQxO11ozvqBYye7GIYJi0
         JbtvVVA+ImbDj+sArnrxzk3WVm0ZMD/JPV8WynslCOhBxuuKyZ0z56BEEOZ/HaBCvhQ5
         HveFrEG2txQnm6YbC3KRqJoVdU7gzP4K+3jg479r+lfgeI+cKAodvSBXK4N59nm+/e3M
         wGLd+NmOuJIg1rZkmI/gZqu5ElT2yvwn/lC0XwGCr+7ka0SjHcb8t6Rw9rwcb9CZSiTy
         nuXwtVDk+RE1PHryxKCk5vAXpMWBm09aC3G6TTSbVNMZ/TTUR3PCCe8cy/2NzptWHTes
         uZ+w==
X-Forwarded-Encrypted: i=1; AL+hErEpvqYIo4kSulmGHjWnQJ5FPswr5DGhbd+lsfcgHGo4r85KlyUCXFLHaau7wOEndLVI504O0PfxtFpM8oIkhte9p3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcCznr5rosNurs/PK2HzxqlXHTr/2I3sSpLjutA4Yies9hTML7
	hjMrzUL8wSefhf79PasfVfW5pNk1P639XnEBQF/1UzGl5DJ53yx1pte/
X-Gm-Gg: AZFdTZdogjMDz4HonU6ONNzdIEioRXkd7u/RFd6DGQL/04+jZ9A3g3DbIvNCGbiPa7r
	ZT8X5gZebNqe0bNUdR/YvI38JLK3eu8wPK/josqf8Ig7YygR7ytGQRk9+o0zmI+Ydk4Gsctyzkn
	JsOYVoreewZ0PcmaPRhsRMU6OCbk9M0ls7TDeYXXVnrRZRvHA1ADm3avNSK1StifJaIx3SD/2b7
	TJysVn+2q29GZIozlLxFjLaq+0v5hHz/9FY0z9wwJYCleZqrZhTeRKep740yPMLRzDkpoH8iE0m
	MZnP1Mw8nDdv4ZXHeMCczETo4kLrsEouhY1hH++ZMQkEBBEgv6JnweAbSckV+B0wSafrUBpT+eb
	lPHVsyePeuMjjVxkwkvGjvDhOzaUejmQRkyeAxMejqoYnfyGYS+qM38yQv9e3Fcfv31Yu3/puf9
	YvcapG7QtiZkBZEEBVrZqt76+9zHnHw0EvPnDbU9vUL1wyMjb+bwbk7Feljrvu58tTFOZBsAkrq
	QAX0SDoKB/ld8JzHmDrNVfhpD5Inx7TSsFd5jBSCb1HPKd4FBqpB24WkytW9yr/Dt1yzlwjmotx
	G035/FcsADkmwrJr0/9tuAHIQkEHXVko/rJoeG6VmB1ytXjcbgVNgsgaqHhbbYNXraZ6ZDtNzX8
	kIOkDbhdQs+RJfChJna9fEyvndHDlRbVVai7iMVspz70h
X-Received: by 2002:a17:903:22d0:b0:2ef:e130:1505 with SMTP id d9443c01a7336-2f42c421e60mr71667575ad.10.1796917534645;
        Thu, 10 Dec 2026 07:45:34 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm43375905ad.30.2026.12.10.07.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:45:34 -0800 (PST)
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
Subject: [PATCH 2/2] tracing: compute get_lock_parent_ip() only when a preempt toggle consumer is enabled
Date: Thu, 10 Dec 2026 23:45:05 +0800
Message-Id: <20261210154505.50598-3-s921975628@gmail.com>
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

The preempt_count 0 <-> non-zero paths in kernel/sched/core.c and
kernel/softirq.c always evaluate get_lock_parent_ip() before calling
trace_preempt_on/off(). It calls in_lock_functions() and may walk up to
CALLER_ADDR2, a stack walk on arm64, even when no consumer is enabled.

Add trace_preempt_active() and skip the call unless the preempt tracepoints
or the preemptoff tracer are enabled. CONFIG_DEBUG_PREEMPT still computes
the ip for current->preempt_disable_ip.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 include/linux/ftrace.h          | 6 ++++--
 kernel/sched/core.c             | 8 ++++++--
 kernel/softirq.c                | 5 +++--
 kernel/trace/trace.h            | 9 ++++++++-
 kernel/trace/trace_preemptirq.c | 7 +++++++
 5 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index bdb6ee6bc3b9e..1af1ca06056ed 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -1187,9 +1187,11 @@ static __always_inline unsigned long get_lock_parent_ip(void)
 }
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
-  extern void trace_preempt_on(unsigned long a0, unsigned long a1);
-  extern void trace_preempt_off(unsigned long a0, unsigned long a1);
+extern bool trace_preempt_active(void);
+extern void trace_preempt_on(unsigned long a0, unsigned long a1);
+extern void trace_preempt_off(unsigned long a0, unsigned long a1);
 #else
+# define trace_preempt_active() false
 /*
  * Use defines instead of static inlines because some arches will make code out
  * of the CALLER_ADDR, when we really want these to be a real nop.
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e1..b8e3f1f227c53 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6063,7 +6063,11 @@ static inline void sched_tick_stop(int cpu) { }
 static inline void preempt_latency_start(int val)
 {
 	if (preempt_count() == val) {
-		unsigned long ip = get_lock_parent_ip();
+		unsigned long ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_active())
+			return;
+		ip = get_lock_parent_ip();
 #ifdef CONFIG_DEBUG_PREEMPT
 		current->preempt_disable_ip = ip;
 #endif
@@ -6104,7 +6108,7 @@ NOKPROBE_SYMBOL(preempt_count_add);
  */
 static inline void preempt_latency_stop(int val)
 {
-	if (preempt_count() == val)
+	if (preempt_count() == val && trace_preempt_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 }
 
diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200392cdf..946522d8250fd 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -417,7 +417,8 @@ void __local_bh_disable_ip(unsigned long ip, unsigned int cnt)
 #ifdef CONFIG_DEBUG_PREEMPT
 		current->preempt_disable_ip = get_lock_parent_ip();
 #endif
-		trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
+		if (trace_preempt_active())
+			trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
 	}
 }
 EXPORT_SYMBOL(__local_bh_disable_ip);
@@ -427,7 +428,7 @@ static void __local_bh_enable(unsigned int cnt)
 {
 	lockdep_assert_irqs_disabled();
 
-	if (preempt_count() == cnt)
+	if (preempt_count() == cnt && trace_preempt_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 
 	if (softirq_count() == (cnt & SOFTIRQ_MASK))
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index c786faf9ed912..e10a54e86b59e 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2363,15 +2363,22 @@ static inline void do_allocate_snapshot(const char *name) { }
 static inline int register_snapshot_cmd(void) { return 0; }
 #endif /* CONFIG_TRACER_SNAPSHOT */
 
+#if defined(CONFIG_IRQSOFF_TRACER) || defined(CONFIG_PREEMPT_TRACER)
+extern int irqsoff_tracer_enabled;
+#endif
 #ifdef CONFIG_PREEMPT_TRACER
+static inline bool tracer_preempt_active(void)
+{
+	return READ_ONCE(irqsoff_tracer_enabled);
+}
 void tracer_preempt_on(unsigned long a0, unsigned long a1);
 void tracer_preempt_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_preempt_active(void) { return false; }
 static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
 #ifdef CONFIG_IRQSOFF_TRACER
-extern int irqsoff_tracer_enabled;
 static inline bool tracer_hardirqs_active(void)
 {
 	return READ_ONCE(irqsoff_tracer_enabled);
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index 5d1a09b6d203b..6aeedf5939b68 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -134,6 +134,13 @@ NOKPROBE_SYMBOL(trace_hardirqs_off);
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
 
+bool trace_preempt_active(void)
+{
+	return __trace_preempt_enable_enabled() ||
+	       __trace_preempt_disable_enabled() ||
+	       tracer_preempt_active();
+}
+
 void trace_preempt_on(unsigned long a0, unsigned long a1)
 {
 	trace(preempt_enable, TP_ARGS(a0, a1));
-- 
2.34.1

