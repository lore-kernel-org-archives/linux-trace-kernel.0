Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659884;
	b=vo2TBmwgpeoUYeL3CbrekNJ8239Os2zNaPSbvCT85jQJW8TgxkM3QCJBYkMQNQqbDcnf
	 EAJErMN5knnwE1poRBwBGDsWIXaViXU2Zgw79u5eRafArrvXoz6aXW7h/a0/mjypDRl6f
	 g2nR6heyKQB20K2QXGp6su1bP6x+cQSBU5iTKEXZI6EP09HxAzHiiEZUfjLTBHAS2wgC4
	 X1NSqJvFZ9UErI3+Cc3UrZ78j6KKNrnVvmgfA7sfoizWWCAagIaT070Ij7Nklbk7Wk4wZ
	 BInNGuKhBT9FJ7sxS/fqg2vsBaeFzQc6R35gx9jqRqTB5Y2A/xkYh7LwRUjYxN5G8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659884;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=wBF5lr6qfwkKgrMqvvB88jvK9MV1zLbOnA9E28cSjXg=;
	b=pUPT9aBhqeJVXuFLm34K59fPTlLa4U/aI6yIa8pqpSuWvI2hAW2ua2NrCfM14AGD7eMS
	 /t4dZx6X9up3SinOUrFtn/Zd9hwF56DvZDR/xKO9ltotX82m1+cjRv944mtP42Qv2r/rF
	 zHiJzuo1JG8JjxpSaLLj7F7Jzslf28bI0QhulGhN6eAhUh41QPkq3XtYTp+8KjM2zzyPm
	 bZBqyXUbbx8N9nT8Z2O+7OHuPOw3EgWOiKAsfq53aKf4ANIfOCGH3DTFw4G4WVa7lG7YF
	 gOtOg9ke9NDJdDyMf6cEtA3mwCKwHURyRv5872aKNHrF1EZBRzR7lMm6thaXoZ6GfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3JX2JUep;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7eEDMYyK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEFB606A32D;
	Mon,  7 Dec 2026 16:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3JX2JUep;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7eEDMYyK
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wBF5lr6qfwkKgrMqvvB88jvK9MV1zLbOnA9E28cSjXg=;
	b=3JX2JUephPVGNKKlDxwqSV7K8SbdbQBtk4XpJbDCfq017ouA4MWaj4KerSSJBJQxgW7Zc+
	wADnQOhe1V1doknYc4yZizLmXU+PQt87TJBZgF3STnJd5iSNx1oTE4ZW9IwpIL32B7AM75
	IHuqj0z57pxq8knk1vbc3Oz3a3E7cc3g/wTfqsZ379cRUTaQx5JsxRjpED+RPItCajzvdC
	TYNzFCWcwbSJLCalu+2szSlh5PcfRJ9pRgevFVowZVFpFQq3IDqVYxtF6sHTtewLo8mKyi
	LHS/wAi6DctDHxRkakIXMEJxvpWz0OFX/yKbisT7oH/ipiqyRiz56J0sfJz7mw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wBF5lr6qfwkKgrMqvvB88jvK9MV1zLbOnA9E28cSjXg=;
	b=7eEDMYyKxbHcSJZKZtQsl34RM1AAJOrA6GiCdnlgrV6aDUH6ZuaqOMYxoBqKKG0imWe7gu
	i2MaWm7Y2M25TEAA==
Date: Mon, 07 Dec 2026 17:10:03 +0100
Subject: [PATCH 02/40] timekeeping: Introduce an alias for the core
 timekeeper lock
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
Message-Id: <20261207-auxclock-nanosleep-v1-2-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=6487;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=zN+SvFRlJ/2BDYCA445Dy+i7AxGUHzOj/Hbi3fx9654=;
 b=HCUTxGu83/KVkWS5NrQJ+SdnXc8AjraIQllskb+Npr5xKQ8crD4l5gc96CMdQiEONb3c/F0QP
 Ar8MtHF4EocD23+Unznwfxfd0KMijTaLH7PFi8BNtg/ax7OqWP9OQ3N
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The implementation of hrtimers for auxiliary clocks will require the
synchronized readout of the core and auxiliary clock timekeepers.
For that both will update the same state data, requiring both of them
to be synchronized. This will be done by switching the auxiliary clock
timekeepers also to the core timekeeping spinlock.

To prepare for this, introduce an aliases for the core timekeeper lock
and use it where the core timekeeper lock is used already.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 35 ++++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index c5fe88f32076..7e388300151f 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -59,6 +59,7 @@ static struct tk_data timekeeper_data[TIMEKEEPERS_MAX];
 
 /* The core timekeeper */
 #define tk_core		(timekeeper_data[TIMEKEEPER_CORE])
+#define tk_core_lock	(tk_core.lock)
 
 #ifdef CONFIG_POSIX_AUX_CLOCKS
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
@@ -167,13 +168,13 @@ unsigned long timekeeper_lock_irqsave(void)
 {
 	unsigned long flags;
 
-	raw_spin_lock_irqsave(&tk_core.lock, flags);
+	raw_spin_lock_irqsave(&tk_core_lock, flags);
 	return flags;
 }
 
 void timekeeper_unlock_irqrestore(unsigned long flags)
 {
-	raw_spin_unlock_irqrestore(&tk_core.lock, flags);
+	raw_spin_unlock_irqrestore(&tk_core_lock, flags);
 }
 
 /*
@@ -295,7 +296,7 @@ static DEFINE_STATIC_KEY_FALSE(clocksource_read_inlined);
  * the tkr's clocksource may change between the read reference, and the
  * clock reference passed to the read function.  This can cause crashes if
  * the wrong clocksource is passed to the wrong read function.
- * This isn't necessary to use when holding the tk_core.lock or doing
+ * This isn't necessary to use when holding the tk_core_lock or doing
  * a read of the fast-timekeeper tkrs (which is protected by its own locking
  * and update logic).
  */
@@ -721,7 +722,7 @@ int pvclock_gtod_register_notifier(struct notifier_block *nb)
 	struct timekeeper *tk = &tk_core.timekeeper;
 	int ret;
 
-	guard(raw_spinlock_irqsave)(&tk_core.lock);
+	guard(raw_spinlock_irqsave)(&tk_core_lock);
 	ret = raw_notifier_chain_register(&pvclock_gtod_chain, nb);
 	update_pvclock_gtod(tk, true);
 
@@ -736,7 +737,7 @@ EXPORT_SYMBOL_GPL(pvclock_gtod_register_notifier);
  */
 int pvclock_gtod_unregister_notifier(struct notifier_block *nb)
 {
-	guard(raw_spinlock_irqsave)(&tk_core.lock);
+	guard(raw_spinlock_irqsave)(&tk_core_lock);
 	return raw_notifier_chain_unregister(&pvclock_gtod_chain, nb);
 }
 EXPORT_SYMBOL_GPL(pvclock_gtod_unregister_notifier);
@@ -1800,7 +1801,7 @@ int do_settimeofday64(const struct timespec64 *ts)
 	if (!timespec64_valid_settod(ts))
 		return -EINVAL;
 
-	scoped_guard (raw_spinlock_irqsave, &tk_core.lock) {
+	scoped_guard (raw_spinlock_irqsave, &tk_core_lock) {
 		struct timekeeper *tks = &tk_core.shadow_timekeeper;
 
 		timekeeping_forward_now(tks);
@@ -1881,7 +1882,7 @@ static int timekeeping_inject_offset(const struct timespec64 *ts)
 {
 	int ret;
 
-	scoped_guard (raw_spinlock_irqsave, &tk_core.lock)
+	scoped_guard (raw_spinlock_irqsave, &tk_core_lock)
 		ret = __timekeeping_inject_offset(&tk_core, ts);
 
 	/* Signal hrtimers about time change */
@@ -1956,7 +1957,7 @@ static int change_clocksource(void *data)
 		return 0;
 	}
 
-	scoped_guard (raw_spinlock_irqsave, &tk_core.lock) {
+	scoped_guard (raw_spinlock_irqsave, &tk_core_lock) {
 		struct timekeeper *tks = &tk_core.shadow_timekeeper;
 
 		timekeeping_forward_now(tks);
@@ -2181,7 +2182,7 @@ void __init timekeeping_init(void)
 	if (clock->enable)
 		clock->enable(clock);
 
-	guard(raw_spinlock_irqsave)(&tk_core.lock);
+	guard(raw_spinlock_irqsave)(&tk_core_lock);
 
 	ntp_init();
 
@@ -2277,7 +2278,7 @@ bool timekeeping_rtc_skipsuspend(void)
  */
 void timekeeping_inject_sleeptime64(const struct timespec64 *delta)
 {
-	scoped_guard(raw_spinlock_irqsave, &tk_core.lock) {
+	scoped_guard(raw_spinlock_irqsave, &tk_core_lock) {
 		struct timekeeper *tks = &tk_core.shadow_timekeeper;
 
 		suspend_timing_needed = false;
@@ -2308,7 +2309,7 @@ void timekeeping_resume(void)
 	clockevents_resume();
 	clocksource_resume();
 
-	raw_spin_lock_irqsave(&tk_core.lock, flags);
+	raw_spin_lock_irqsave(&tk_core_lock, flags);
 
 	/*
 	 * After system resumes, we need to calculate the suspended time and
@@ -2345,7 +2346,7 @@ void timekeeping_resume(void)
 	tks->err_drain = 0;
 	timekeeping_suspended = 0;
 	timekeeping_update_from_shadow(&tk_core, TK_CLOCK_WAS_SET);
-	raw_spin_unlock_irqrestore(&tk_core.lock, flags);
+	raw_spin_unlock_irqrestore(&tk_core_lock, flags);
 
 	touch_softlockup_watchdog();
 
@@ -2381,7 +2382,7 @@ int timekeeping_suspend(void)
 
 	suspend_timing_needed = true;
 
-	raw_spin_lock_irqsave(&tk_core.lock, flags);
+	raw_spin_lock_irqsave(&tk_core_lock, flags);
 	timekeeping_forward_now(tks);
 	timekeeping_suspended = 1;
 
@@ -2418,7 +2419,7 @@ int timekeeping_suspend(void)
 
 	timekeeping_update_from_shadow(&tk_core, 0);
 	halt_fast_timekeeper(tks);
-	raw_spin_unlock_irqrestore(&tk_core.lock, flags);
+	raw_spin_unlock_irqrestore(&tk_core_lock, flags);
 
 	tick_suspend();
 	clocksource_suspend();
@@ -2855,7 +2856,7 @@ static bool __timekeeping_advance(struct tk_data *tkd, enum timekeeping_adv_mode
 
 static bool timekeeping_advance(enum timekeeping_adv_mode mode)
 {
-	guard(raw_spinlock_irqsave)(&tk_core.lock);
+	guard(raw_spinlock_irqsave)(&tk_core_lock);
 	return __timekeeping_advance(&tk_core, mode);
 }
 
@@ -3298,7 +3299,7 @@ long ktime_get_ntp_seconds(unsigned int id)
  */
 void hardpps(const struct timespec64 *phase_ts, const struct timespec64 *raw_ts)
 {
-	guard(raw_spinlock_irqsave)(&tk_core.lock);
+	guard(raw_spinlock_irqsave)(&tk_core_lock);
 	__hardpps(phase_ts, raw_ts);
 }
 EXPORT_SYMBOL(hardpps);
@@ -3498,7 +3499,7 @@ static void aux_clock_enable(clockid_t id)
 	struct timekeeper *aux_tks = &aux_tkd->shadow_timekeeper;
 
 	/* Prevent the core timekeeper from changing. */
-	guard(raw_spinlock_irq)(&tk_core.lock);
+	guard(raw_spinlock_irq)(&tk_core_lock);
 
 	/*
 	 * Setup the auxiliary clock assuming that the raw core timekeeper

-- 
2.56.1

