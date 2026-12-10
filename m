Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926621;
	b=C6sDo8AF/Tchir9jzIXiaWB9CbYZhpbrjVheFtlSQfFYHu+O5S5b5X1jA5WjoKLSXQGY
	 f3y7EMuphDc8s1+ioA9pEiSN4kjVOVFy5zv+rHkzulGn6VlA1S3N75qPxxWSOyuzeNURI
	 aXlJB3cN/iF9NUd5f4aISgMgn9GeATaAmrSjX7xQJKR3bpO1K7zC5GUyDQkdv6h3cTnxj
	 K4GmmFQzh6KZteZTZblZ74LZDC/kwlDflvneVC0hLepHhIp65qVBiGa27036zaI+hcTj1
	 7dYhLBGOem660iKmeRCtsQqh38CydPAEDLCf/ig3fah/A2wvj98SY1LKZit5V6P8k0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
	b=3MSd7KatUixMj5GKBSzVAZUyUx+WggjwHVjOYoHMXXRbOBMykz9FlUEbIP462BjFsx7e
	 D36SyLZHkoIqyruWbTpLEYFV8Rp5FaM+hbwP5osw7GOVmwrmsPrz7MpgbOamgameqgpT4
	 l5R4jorShs5XlwZC57HpeRaQ4G1IX6ctiYpKahfbGSDWQGkrY0WGPIaweYNIS49V7kfVO
	 V4hBHY54lQ6KHwvSyzz0UGVX0ZaDb1I+FZcvCnwbu54pppcytp17A1YH2Ifdnja2NOCQO
	 77O1/csqwqtgm+HHtp8yW9ij9iBdD9N8P5L2zXyka+i0Mj2sybABFoo60I2xxOdxZdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsBKyEl5;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0AD606A690
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0AD606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsBKyEl5
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e647b688a3so758192b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926620; x=1797531420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
        b=NsBKyEl5QBStzoXZJe5ClqvkuFbJ4FDKH42sOc679oOtYD6HGaNUD6ROwlcJHHVlPq
         2BDR+ecyj4mgDAOOtGCIAOLmNMHXsLGiMG+VA6FrMSyeq2mmO9gzTwn5bdmojieeZ9wY
         39aBqv6Wpgyq1ZQc0EMhYI/u9J1UKoI9+L8ikxdqk8MizmizrkKO9u9bd1LuXlGqnOqE
         bi52OXJ9wt8f9K4zvpS5uxT5VNN9/0OMIPxo1RzgS8ePQpT2p1RKH7LeMgNtLuSbGWcB
         VQbtZh34E3tfyFTfo9Nqs/UST9tetJwPG1ZAFqpdHicAYtChwhS6zyiyfaJ3XBebC8oW
         rFGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926620; x=1797531420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/wUiL+9kNLVbQBf6+rZ3hB2lgjRDTNKViogEo4r+OQ=;
        b=m/9O5uFaDU1fMvywB5TW+WYsEpRgF3DA6ezzw+ki9CpBFFJPJfYAqYcD7DNqcLJ/KX
         AZRfiJOXLtVFOGOvS7AChS2ezMF6ZMRnl12kimIiyfUPVOai65fdrO1pbx067dCywE8S
         RxWj8eWqJKrQmUwVprP5jI7u4IL24F0DtHg0yqhIhttGwIVs2upY3rZeooIi1SCBSqHj
         3gqrkMn+TcQoCxRs3B6v90KGiEov8G+4zKi6Uru1NFS06daHVNkZTIZIhL3WEzQmaI4G
         x15OwmLb3+BeqnlFV1LmPR5vcYOhYfloUqNmrrXr0nH0w89mT2K/v0XiC8k03ltp0BGl
         8/sw==
X-Forwarded-Encrypted: i=1; AL+hErE8hw7N1WB1mvZr31BZZN6bTUbLWsiiNxvTK/Ri/FWY7zS3g8l57nDYlz4+gPuzUBaxqa8lhXkZNYRRG9BdV8w8res=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5vcOZEYrUSkIKxODxpwB8UJsbeYgvkVV4HUh2Tl5WDFgtnMS8
	J1plmsX+sWJt6otRX2Qw0w+8Tr+g/FGr3zHN5gX/LCBHY1zSTtgvPl0L
X-Gm-Gg: AZFdTZf5y7FeD1ajrEbcMxt3Q2BDofuynvCkcU1ohoEZstQnzgWifeQdVeaUQ4teo1U
	kiHLPJWgGEoxPxcXAs8D0Je1DmRT6LHmQ/lc+gVDV0Mb4TUnjzC1Lclt/3iIqMHcFGIXwYDDLHl
	Cw1lHUuqCVJaXp8hBHFuzmCEGYyuLzSl3ciVFuRM5N0FxAiewJdl2sRTpMypaQR0mXwBwNOm9aa
	RfvK66ArSYPIdstdPemSymW2gVQCtMbdXwV6y24BMbhVRi841QGOabvKFeSSZBLNiOLv2EajeOE
	LEbhowo1634WCJVy5+Og5MgomxDGiohtCVYwjxXhx71drcKATGb+XE33KWQJ0eK/fBbmzGofr0R
	4wcrvbOvZ/3dXQaOQC08yS7fKEI+JG/aD9UwaiVHqljQqoY/6jei7Q6RQXqOkos1q7nnbz+5pUv
	E1pm9CEHLaHGkIPVsRFskGJM+N5QoWsvvjotUDYuL+M8Y2GiyizI1PWJp2HN3zM/fGKmgNZlm3b
	3yXYtvBHD4lIr0eYEO5jWPdJP/HQZCRScm3gEcN5r11Xzyb+M/o1sNOiZe5SPXtFl2RrYeQ44W8
	q5wO6k0q4Ei55noVj5pO9ls96QNr4U5RsrmbFaPVKaoZFCzfqViHKyhLOn7wCnqBr9pjbpoCvtG
	6xd0mMQxm3/ggOFLbX7pv/yz0ixDsXe0ajLj9BvuVDLQQ311M/ME+cM5igF88Y9TwIRsjmoEw0w
	==
X-Received: by 2002:a17:90b:33cb:b0:3b7:d30f:9ca with SMTP id 98e67ed59e1d1-3b89d1bb8eamr2810878a91.20.1796926620380;
        Thu, 10 Dec 2026 10:17:00 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:59 -0800 (PST)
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
Subject: [PATCH v2 3/3] tracing: Skip get_lock_parent_ip() for untraced preempt toggles
Date: Fri, 11 Dec 2026 02:16:25 +0800
Message-Id: <20261210181625.434538-4-s921975628@gmail.com>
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

The preempt toggle paths in kernel/sched/core.c and kernel/softirq.c call
get_lock_parent_ip() for trace_preempt_on/off() on every toggle, even when
nothing consumes it. It may walk the stack up to CALLER_ADDR2.

Skip it unless trace_preempt_on/off_active() reports a consumer, with the
same rules as for irq toggles. CONFIG_DEBUG_PREEMPT still computes the ip
for current->preempt_disable_ip.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 include/linux/ftrace.h          |  8 ++++++--
 kernel/sched/core.c             |  8 ++++++--
 kernel/softirq.c                | 11 ++++++++---
 kernel/trace/trace.h            |  4 ++++
 kernel/trace/trace_irqsoff.c    | 10 ++++++++++
 kernel/trace/trace_preemptirq.c | 15 +++++++++++++++
 6 files changed, 49 insertions(+), 7 deletions(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index bdb6ee6bc3b9e..34f4568e64fca 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -1187,9 +1187,13 @@ static __always_inline unsigned long get_lock_parent_ip(void)
 }
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
-  extern void trace_preempt_on(unsigned long a0, unsigned long a1);
-  extern void trace_preempt_off(unsigned long a0, unsigned long a1);
+extern bool trace_preempt_on_active(void);
+extern bool trace_preempt_off_active(void);
+extern void trace_preempt_on(unsigned long a0, unsigned long a1);
+extern void trace_preempt_off(unsigned long a0, unsigned long a1);
 #else
+# define trace_preempt_on_active() false
+# define trace_preempt_off_active() false
 /*
  * Use defines instead of static inlines because some arches will make code out
  * of the CALLER_ADDR, when we really want these to be a real nop.
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e1..98374908705a9 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6063,7 +6063,11 @@ static inline void sched_tick_stop(int cpu) { }
 static inline void preempt_latency_start(int val)
 {
 	if (preempt_count() == val) {
-		unsigned long ip = get_lock_parent_ip();
+		unsigned long ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_off_active())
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
+	if (preempt_count() == val && trace_preempt_on_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 }
 
diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200392cdf..f4f61505c70aa 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -414,10 +414,15 @@ void __local_bh_disable_ip(unsigned long ip, unsigned int cnt)
 	raw_local_irq_restore(flags);
 
 	if (preempt_count() == cnt) {
+		unsigned long parent_ip;
+
+		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_off_active())
+			return;
+		parent_ip = get_lock_parent_ip();
 #ifdef CONFIG_DEBUG_PREEMPT
-		current->preempt_disable_ip = get_lock_parent_ip();
+		current->preempt_disable_ip = parent_ip;
 #endif
-		trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
+		trace_preempt_off(CALLER_ADDR0, parent_ip);
 	}
 }
 EXPORT_SYMBOL(__local_bh_disable_ip);
@@ -427,7 +432,7 @@ static void __local_bh_enable(unsigned int cnt)
 {
 	lockdep_assert_irqs_disabled();
 
-	if (preempt_count() == cnt)
+	if (preempt_count() == cnt && trace_preempt_on_active())
 		trace_preempt_on(CALLER_ADDR0, get_lock_parent_ip());
 
 	if (softirq_count() == (cnt & SOFTIRQ_MASK))
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 77c8ab0508933..ded1ac37db6b6 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -2364,9 +2364,13 @@ static inline int register_snapshot_cmd(void) { return 0; }
 #endif /* CONFIG_TRACER_SNAPSHOT */
 
 #ifdef CONFIG_PREEMPT_TRACER
+bool tracer_preempt_on_active(void);
+bool tracer_preempt_off_active(void);
 void tracer_preempt_on(unsigned long a0, unsigned long a1);
 void tracer_preempt_off(unsigned long a0, unsigned long a1);
 #else
+static inline bool tracer_preempt_on_active(void) { return false; }
+static inline bool tracer_preempt_off_active(void) { return false; }
 static inline void tracer_preempt_on(unsigned long a0, unsigned long a1) { }
 static inline void tracer_preempt_off(unsigned long a0, unsigned long a1) { }
 #endif
diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
index 4b81ababfec62..1bc26b3d744c8 100644
--- a/kernel/trace/trace_irqsoff.c
+++ b/kernel/trace/trace_irqsoff.c
@@ -705,6 +705,16 @@ void tracer_preempt_off(unsigned long a0, unsigned long a1)
 		start_critical_timing(a0, a1);
 }
 
+bool tracer_preempt_on_active(void)
+{
+	return this_cpu_read(tracing_cpu);
+}
+
+bool tracer_preempt_off_active(void)
+{
+	return READ_ONCE(tracer_enabled) & TRACER_PREEMPT_OFF;
+}
+
 static int preemptoff_tracer_init(struct trace_array *tr)
 {
 	trace_type = TRACER_PREEMPT_OFF;
diff --git a/kernel/trace/trace_preemptirq.c b/kernel/trace/trace_preemptirq.c
index 8bd51fd4ae511..009ff0622bf98 100644
--- a/kernel/trace/trace_preemptirq.c
+++ b/kernel/trace/trace_preemptirq.c
@@ -136,6 +136,21 @@ NOKPROBE_SYMBOL(trace_hardirqs_off);
 
 #ifdef CONFIG_TRACE_PREEMPT_TOGGLE
 
+/*
+ * Whether trace_preempt_on/off() has a consumer, so callers can skip computing
+ * its arguments (get_lock_parent_ip() may walk the stack). The "on" side also
+ * covers a preemptoff section this CPU started, which must still be closed.
+ */
+bool trace_preempt_on_active(void)
+{
+	return tp_enabled(preempt_enable) || tracer_preempt_on_active();
+}
+
+bool trace_preempt_off_active(void)
+{
+	return tp_enabled(preempt_disable) || tracer_preempt_off_active();
+}
+
 void trace_preempt_on(unsigned long a0, unsigned long a1)
 {
 	trace(preempt_enable, TP_ARGS(a0, a1));
-- 
2.34.1

