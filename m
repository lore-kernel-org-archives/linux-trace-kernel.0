Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659891;
	b=u+Wkpo5ZfIbGvNFe2Uz4DiphAAj14lSF+sQ7VUphTzR/graFobaZKAQgaYDOT7lKVAuO
	 HAkoWqR4OVqx/jP0I97nZOeyKHo9pTEISO18OqvHHaCHsFGXq7ttEfdYGfjZAZQOZOrc6
	 af0nG2CKqBY/xmEC/wnOeGqX4C4/+M2SVhoqsOImjoRkl1z7jv6zhJg+BUh1H5/KUeJLu
	 +RS5j2P4GOHol0/QCqSAUNminYmKuIYs9NfK4aYyqXsiMzbhYdCIY53njmjU5AnkNDWIv
	 EEtMt4/8jUpy4B0oz0kN/lLNkfcou4qeoNyeHBQRczA/T6Wss0cTcQGMsruE2xqiS8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659891;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=xIWwuU0aRwy1iB2M70DT+pQKxTAjYE1+J+CahCZKyVU=;
	b=5TF/zJ1/y1/2kFBEFjRG3OG9kGQoOX5VmwofVFcfKCrbHKySw/wwyrah6QUmc3LMMU2B
	 +HKxKziNRIJFUCS13gvupHF3YGddcYfZwjpzQWN/jIUZKq6FejO8elYkt58fFsYTJ66C3
	 ZZJ2v69uxisxkkVbPa3XEDE0vRbY2YB9mKTaICTZ9IDx7BZ2YBW5bKQbKhsbHRmohHKsb
	 sV2eUl7tc6O+O2v426NjwBt/i1ftkhYYvaIoQT57dTGx/c4zXMisS05cEfHExe+fMzdbh
	 kceHlX95PaTBaRLvlD4kMGYf6TkuYtIfGm0NhzyxO/bZfdGYS0DOQMWP7hAcHVyWjGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BHP7Gy+9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qJ4tJPpu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A8260A5BD3;
	Mon,  7 Dec 2026 16:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A8260A5BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BHP7Gy+9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qJ4tJPpu
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xIWwuU0aRwy1iB2M70DT+pQKxTAjYE1+J+CahCZKyVU=;
	b=BHP7Gy+96d4PQUZv4e71IntU8vJZhCRE0DFYozCHu0tfNVXj3bzdpkHTmZUFPWHJ/7Bugt
	er0LBf+g0k9Cr0DMbExK8Spoag3p7j8j5+KLM0dmQHb8zj/j370t6W5hquNOLEHb7BkiIG
	dq0tzmoDtBLBAUF9jRUa5R0f4zD7MmcFo0juaX+nsnUcdx7VtNfKxQVk1rg+eV8q7I5l+O
	43pknO8Fou3kUu/Oog7SstWf8WFktcDP6dJ8wJshV06UyTis11txP7q+VlpJBS3t9rmXSQ
	tlwG3ArERP2fIZSYNbJqSr1iJLdFjngbvmeej/T+4ib764dKFnnvCD3kWUXAkg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xIWwuU0aRwy1iB2M70DT+pQKxTAjYE1+J+CahCZKyVU=;
	b=qJ4tJPpujf8NcMxOpzZCpAxwGAKQTFWrx4fC7VECX5uCwax7fe11yu1T3t4Th2D2HDTe0i
	En9oSXhwGZyHHHBQ==
Date: Mon, 07 Dec 2026 17:10:13 +0100
Subject: [PATCH 12/40] hrtimer: Use the clock_was_set sequence counter in
 tk_offsets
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
Message-Id: <20261207-auxclock-nanosleep-v1-12-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=2933;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=u4+7pZBMmjsLMYk4fe6Z8o9LMkgMFqU9s8TzDGAgAgU=;
 b=poSUVUGlUuH1h/TRp9+HfCBp5g1cVsp6xVUQfetaGxKE7yUPwkd1H4mCHHUgwrVaeG6zCBZ1q
 97WqQk8JaHSA1Rn17v4Rzxspl630j6ZB9QfL3xAGDekDnHnGi2CEl4A
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

'struct tk_clock_offsets' already gained a sequence counter for the
timekeeping core.

Reuse the field in the hrtimer subsystem and drop the custom sequence
counter. Doing so enables some optimizations down the line.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/hrtimer_bases.h |  2 --
 kernel/time/hrtimer.c         | 10 +++++-----
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/include/linux/hrtimer_bases.h b/include/linux/hrtimer_bases.h
index 1c8db68ebd7e..c97d62c5ebca 100644
--- a/include/linux/hrtimer_bases.h
+++ b/include/linux/hrtimer_bases.h
@@ -54,7 +54,6 @@ enum hrtimer_base_type {
  * @lock:			lock protecting the base and associated clock bases and timers
  * @cpu:			cpu number
  * @active_bases:		Bitfield to mark bases with active timers
- * @clock_was_set_seq:		Sequence counter of clock was set events
  * @hres_active:		State of high resolution mode
  * @deferred_rearm:		A deferred rearm is pending
  * @deferred_needs_update:	The deferred rearm must re-evaluate the first timer
@@ -87,7 +86,6 @@ struct hrtimer_cpu_base {
 	raw_spinlock_t			lock;
 	unsigned int			cpu;
 	unsigned int			active_bases;
-	u32				clock_was_set_seq;
 	bool				hres_active;
 	bool				deferred_rearm;
 	bool				deferred_needs_update;
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index a0777155587e..c719a3567871 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -684,7 +684,7 @@ static inline ktime_t hrtimer_update_base(struct hrtimer_cpu_base *base)
 {
 	lockdep_assert_held(&base->lock);
 
-	return ktime_get_update_offsets_now(&base->clock_was_set_seq, &base->tk_offsets);
+	return ktime_get_update_offsets_now(&base->tk_offsets.clock_was_set_seq, &base->tk_offsets);
 }
 
 /*
@@ -914,14 +914,14 @@ static bool update_needs_ipi(struct hrtimer_cpu_base *cpu_base, unsigned int act
 	 * it will see it when it finishes the processing and reevaluates
 	 * the next expiring timer.
 	 */
-	seq = cpu_base->clock_was_set_seq;
+	seq = cpu_base->tk_offsets.clock_was_set_seq;
 	hrtimer_update_base(cpu_base);
 
 	/*
 	 * If the sequence did not change over the update then the
 	 * remote CPU already handled it.
 	 */
-	if (seq == cpu_base->clock_was_set_seq)
+	if (seq == cpu_base->tk_offsets.clock_was_set_seq)
 		return false;
 
 	/* If a deferred rearm is pending the remote CPU will take care of it */
@@ -2306,9 +2306,9 @@ void hrtimer_run_queues(void)
 	}
 
 	raw_spin_lock_irqsave(&cpu_base->lock, flags);
-	seq = cpu_base->clock_was_set_seq;
+	seq = cpu_base->tk_offsets.clock_was_set_seq;
 	now = hrtimer_update_base(cpu_base);
-	if (seq != cpu_base->clock_was_set_seq)
+	if (seq != cpu_base->tk_offsets.clock_was_set_seq)
 		hrtimer_update_next_event(cpu_base);
 
 	if (!ktime_before(now, cpu_base->softirq_expires_next)) {

-- 
2.56.1

