Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659893;
	b=i2SeSqHnKpGp3vBvlCZKZS8UQjQJ2oWKh/wdAMg4/ghY+8mtYf/Qr9EMgDa4AYaP58J2
	 Ahur59/s0jvn9yyP52Ni+WHSUJdzJvLA6jtT6EpyEfT/wztpq2ENoerXVEhzVD7mYcD++
	 enZ9sVtRWs/WRhjL3y4luwXRXyNNMt8+RFiEdUZurFpFKfjP5++jvzhiknGLgp5z24LLu
	 XirNuKFw9d0se08zAv67EIHAxTQNxEd564G+QcbUf6ApeyIjZurub8S2v/sEl5a06Tnfm
	 3bvhMS/dI7e1KMPPBkhQXs+PZ4ZxW87SI1DDox6QwDHnJhxThYf3TJRuB0RBry2+uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659893;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=u/jW0N0KMxC+Ua96gNMlC1fQoQ79yM9lU++FzypSczo=;
	b=gd5s+dln/d5kAbX8nwiXttv1sPoMn/Wnid+mZVIO3VNSH/tnouxwJAB7l0Y2S1Tihc+f
	 wxIBzx7GLjXr0GwV1KZv9tS8qe/PAPD1SEF8ayoJGYXXCQDb/IlinQDa3RxmEiNTMNZua
	 v0+DTREIviqAJ6h2YGsPLjH42iMOuthwNO1r2CRfWV/Gl66KXWotFzy2p/qHpz59XnYpW
	 as48RTO6KJbRH/jtkuADamXoFPnbgBzW9pC1n1YMuYgAq5QH5Ipo59JwjDNnOj/xlvuWc
	 FzDC6iV66aqgXHEEh4kYPoP+2wMl0elhMYJaqpEdmLpP0JWGJMdT7l6C3t7G/ZN5N+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cNei8xyk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kblc2Uyw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F0260A6F53;
	Mon,  7 Dec 2026 16:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F0260A6F53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cNei8xyk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kblc2Uyw
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u/jW0N0KMxC+Ua96gNMlC1fQoQ79yM9lU++FzypSczo=;
	b=cNei8xykf47rj5Ogx3zaHdLZd28/YWHNuDxh+flgYZqpYFG6PUeDzDaNSWEK+U8Oy/DY7b
	KREJ1ueKdKXiaNQiv3ZGghFIzwvr1MR1wvPylnOvspN8aTlBv77cqdH4sBu+x6EJQ+J6er
	ztrmLlnOitl23FEuZKyCQKRCJp7f3rgWXPVG2wCuNQp0BYGHI0yRoY12rjVDU3iFal1gLJ
	Gh7wTH51QSYEIq1xzRxX+Cv4SCmnMXYvi6fKB7OX/dcG35msS05mqMAuaWSLz3QlMKDdGZ
	0niMpHRhybKLp/rBlVfzx5QubulMKnvHJ94gc6IhBrqsBkfHuKgFAJSaK848gw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u/jW0N0KMxC+Ua96gNMlC1fQoQ79yM9lU++FzypSczo=;
	b=kblc2Uyw6bw4qxGwFg8wvnBo1rhBs/WQLpax3RxcUw9y4quw2Q5y5Q6fSQBZTzOKD08dg/
	6xw7zG6GXUtdfnAg==
Date: Mon, 07 Dec 2026 17:10:17 +0100
Subject: [PATCH 16/40] timekeeping: Prepare for additional sequence
 counters in tk_clock_offsets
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-auxclock-nanosleep-v1-16-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
In-Reply-To: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Anna-Maria Behnsen <anna-maria@linutronix.de>, 
 Frederic Weisbecker <frederic@kernel.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=3923;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=LIor4tEzJS+ijeNRF5bBPeXaUcD2S1j9CqkHhLG4ooA=;
 b=Sv8P6HPFmla1p2HpBVCl5NRgOsrxSjM7x1yqiOLX8UXb4z+9qCdUS2i9xy6kE1tXC4M7LNXN0
 JjlnkWwFUR7AMzw4ajMI1pNH8wxks0Kyf+5/9EQAdnKsXNJUQGDuwF/
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The implementation of hrtimers for auxiliary clocks will require an
additional sequence counter in this structure. To prepare for that while
keeping the modification check fast introduce a union which will hold
both sequence counters.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/timekeeping_types.h |  8 +++++++-
 kernel/time/hrtimer.c             | 12 ++++++------
 kernel/time/timekeeping.c         |  4 ++--
 3 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeeping_types.h
index 25d40839a073..f4212ac23403 100644
--- a/include/linux/timekeeping_types.h
+++ b/include/linux/timekeeping_types.h
@@ -28,12 +28,18 @@ struct tk_aux_mono_conv {
 /**
  * struct tk_clock_offsets - clock offsets to CLOCK_MONOTONIC
  * @clock_was_set_seq:	Sequence counter for clock updates.
+ * @clock_seq:		Combined sequence counter.
  * @offs_real:		Offset to CLOCK_REALTIME.
  * @offs_boot:		Offset to CLOCK_BOOTTIME.
  * @offs_tai:		Offset to CLOCK_TAI.
  */
 struct tk_clock_offsets {
-	u32			clock_was_set_seq;
+	union {
+		struct {
+			u32	clock_was_set_seq;
+		};
+		u64		clock_seq;
+	};
 	ktime_t			offs_real;
 	ktime_t			offs_boot;
 	ktime_t			offs_tai;
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 30f2c7d09122..9b6a688737e0 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -902,7 +902,7 @@ static bool update_needs_ipi(struct hrtimer_cpu_base *cpu_base, unsigned int act
 {
 	struct hrtimer_clock_base *base;
 	ktime_t expires;
-	u32 seq;
+	u64 seq;
 
 	/*
 	 * Update the base offsets unconditionally so the following
@@ -914,14 +914,14 @@ static bool update_needs_ipi(struct hrtimer_cpu_base *cpu_base, unsigned int act
 	 * it will see it when it finishes the processing and reevaluates
 	 * the next expiring timer.
 	 */
-	seq = cpu_base->tk_offsets.clock_was_set_seq;
+	seq = cpu_base->tk_offsets.clock_seq;
 	hrtimer_update_base(cpu_base);
 
 	/*
 	 * If the sequence did not change over the update then the
 	 * remote CPU already handled it.
 	 */
-	if (seq == cpu_base->tk_offsets.clock_was_set_seq)
+	if (seq == cpu_base->tk_offsets.clock_seq)
 		return false;
 
 	/* If a deferred rearm is pending the remote CPU will take care of it */
@@ -2288,7 +2288,7 @@ void hrtimer_run_queues(void)
 	struct hrtimer_cpu_base *cpu_base = this_cpu_ptr(&hrtimer_bases);
 	unsigned long flags;
 	ktime_t now;
-	unsigned int seq;
+	u64 seq;
 
 	if (hrtimer_hres_active(cpu_base))
 		return;
@@ -2306,9 +2306,9 @@ void hrtimer_run_queues(void)
 	}
 
 	raw_spin_lock_irqsave(&cpu_base->lock, flags);
-	seq = cpu_base->tk_offsets.clock_was_set_seq;
+	seq = cpu_base->tk_offsets.clock_seq;
 	now = hrtimer_update_base(cpu_base);
-	if (seq != cpu_base->tk_offsets.clock_was_set_seq)
+	if (seq != cpu_base->tk_offsets.clock_seq)
 		hrtimer_update_next_event(cpu_base);
 
 	if (!ktime_before(now, cpu_base->softirq_expires_next)) {
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 47c5877e2a30..167c0e29e9f8 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3242,7 +3242,7 @@ void do_timer(unsigned long ticks)
 ktime_t ktime_get_update_offsets_now(struct tk_clock_offsets *tko)
 {
 	struct timekeeper *tk = &tk_core.timekeeper;
-	u32 cwsseq_orig = tko->clock_was_set_seq;
+	u64 clock_seq = tko->clock_seq;
 	unsigned int seq;
 	ktime_t base;
 	u64 nsecs;
@@ -3254,7 +3254,7 @@ ktime_t ktime_get_update_offsets_now(struct tk_clock_offsets *tko)
 		nsecs = timekeeping_get_ns(&tk->tkr_mono);
 		base = ktime_add_ns(base, nsecs);
 
-		if (cwsseq_orig != tk_offsets.clock_was_set_seq)
+		if (clock_seq != tk_offsets.clock_seq)
 			*tko = tk_offsets;
 
 		/* Handle leapsecond insertion adjustments */

-- 
2.56.1

