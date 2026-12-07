Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659902;
	b=FVsInwl8P7dzhqvITYJAW4Mr6ngqRlJL7uFp9THVOh7ciXFzNtwzyZq/3GNgxOSUtLuZ
	 IMIHaAUcMd2+y3qOqnP/D83FKI2L8aCyT/0BZHkpbZZKBlK1BhzuPeiqS04nLpGYVhjMd
	 ssyCiuBSi4v1no7amBm/obfSPeutw3hfD9/EhsZD8zdiuimGVT2n/ubFqYonVmp0GfKVE
	 SV/mhuJ36CK56D2kpx6y3z+R48Nx7DEsVv3P3E2RQUndB2WNMuchI0zhqY/y3T8LxQpi3
	 ORxSnKFI/FLpmpTDJV1MxYivW0aOdPF8Mx9pLnqyArQltiXsCEXB9VvK+9haVFFah7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659902;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=DUKfBZbgdEykAc1Dl2Hz0XTvvVTOt7cvzJw7/xObDN4=;
	b=HrNyXaYNHCV8UkT6bQ/5NXosNF1S04THdMYrh6O7ybMRZ4lcKuqW6ULOhY9IE6ktERgF
	 Ws5xQKpUDaR894ZYCTorj4OEnCGFz67a5bToo1/KbPyhlD0s/qNyRvuGEVvDmWvRt8JKC
	 mplbG6g3laWhOLPBwKnt2amvtyqYtO51eh5ZwNnG01tGnwQttHKQED4891EYTyE5gAXOq
	 9XvmBtIkKVOSEYfrMhdhtLPAShC3PpIZwhv7YkN0s687VW26ir38ad2j8PPGwopAA+1B4
	 JgN97+r82Mxm+SOnt3oJaG2tETOyim1AK05BZ6pe80vFuQ56FE+NS8NMc4fsfIfsYgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="NJ3b/uJB";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=g+zGGNOj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A99C606C0C1;
	Mon,  7 Dec 2026 16:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A99C606C0C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NJ3b/uJB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=g+zGGNOj
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659900;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DUKfBZbgdEykAc1Dl2Hz0XTvvVTOt7cvzJw7/xObDN4=;
	b=NJ3b/uJBW84HrjuANcwYHAx7ShTABBaHWa7cx/fH6IIoSGTxkuU3pzeEpbzawY6F6EX5V3
	FwgI+OHrjcjkFpUM+16Uk4zQk+FcZoPYBG4j666DZhee2e06cOIu03pj2+QhYze6rc93DV
	s/+PRkAmjht0K7r+dGg37OuOeN4IDUE4BrdryznSmQgXjwH4RfdURTtucupjCaQD7CdKzl
	3hEyi1p5r+OFNhRLdhjynElE9415nqc1hGLyKh6VHP7s0w0HyGXBOToSJgn0a6A8kBPryu
	keiA5xFZMTezzUy1VaPurBbfu1i6iheH/qrtw9nYlnpJN2qYr3G4W5ERlAD5LA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659900;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DUKfBZbgdEykAc1Dl2Hz0XTvvVTOt7cvzJw7/xObDN4=;
	b=g+zGGNOjUclPfYlZxN3CXGc0emCB/gkV6ejn2r12GypahygEG5jnCimB1YjXH6mZ3NOWoT
	t0ru2JGTj+QkIrBQ==
Date: Mon, 07 Dec 2026 17:10:28 +0100
Subject: [PATCH 27/40] hrtimer: Add timer abortion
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
Message-Id: <20261207-auxclock-nanosleep-v1-27-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=10269;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=6JzJyVK2ikC83tqQV6qn+EVmBcMC57Mmc1tqNnySJT8=;
 b=E6JyTgEtXLXwYShJ5kFEmUVVX54JygXeoYHpcaa39VQyfbpcRmNhl+ZBx5pOarUnXQQwK71J1
 3453qOA+VM+A67S4wDEQwbmx6EnNJZoKZkfhP3Syw3sYc/8q3CHfWBd
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

hrtimers based on auxililary clocks (CLOCK_AUX) are about to be added.

In contrast to the existing clocks used by hrtimers the auxiliary clocks
can be disabled at runtime. Users of hrtimers will need a way to be
notified about the disablement to handle it.

Introduce the basic infrastructure in the hrtimer core to allow timers
to be aborted. On abortion the timers callback will run and
hrtimer_is_aborted() will return 'true'. This also works for timers
which fail hrtimer_check_user_timer() and are never queued.

For now this functionality is only expected to be used for auxiliary
clocks and gated behind their kconfig knob.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/hrtimer.h       | 14 ++++++++++++
 include/linux/hrtimer_bases.h |  4 ++++
 include/linux/hrtimer_types.h |  2 ++
 kernel/time/hrtimer.c         | 53 ++++++++++++++++++++++++++++++++++++++-----
 kernel/time/tick-internal.h   | 15 ++++++++++++
 5 files changed, 82 insertions(+), 6 deletions(-)

diff --git a/include/linux/hrtimer.h b/include/linux/hrtimer.h
index acfc5f93d967..2c5b70fae81b 100644
--- a/include/linux/hrtimer.h
+++ b/include/linux/hrtimer.h
@@ -123,6 +123,20 @@ static inline ktime_t hrtimer_expires_remaining(const struct hrtimer *timer)
 	return ktime_sub(timer->node.expires, hrtimer_cb_get_time(timer));
 }
 
+/**
+ * hrtimer_is_aborted() - Test if an hrtimer has been aborted.
+ * @timer:	The timer to test.
+ *
+ * Context: From @timer's callback or on a stopped timer.
+ */
+static inline bool hrtimer_is_aborted(const struct hrtimer *timer)
+{
+	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
+		return false;
+
+	return ACCESS_PRIVATE(timer, is_aborted);
+}
+
 #ifdef CONFIG_HIGH_RES_TIMERS
 extern unsigned int hrtimer_resolution;
 struct clock_event_device;
diff --git a/include/linux/hrtimer_bases.h b/include/linux/hrtimer_bases.h
index c97d62c5ebca..ec51c877c338 100644
--- a/include/linux/hrtimer_bases.h
+++ b/include/linux/hrtimer_bases.h
@@ -67,6 +67,7 @@ enum hrtimer_base_type {
  * @softirq_expiry_lock:	Lock which is taken while softirq based hrtimer are expired
  * @online:			CPU is online from an hrtimers point of view
  * @timer_waiters:		A hrtimer_cancel() waiters for the timer callback to finish.
+ * @disabled_bases:		Bitfield to mark disabled bases
  * @expires_next:		Absolute time of the next event, is required for remote
  *				hrtimer enqueue; it is the total first expiry time (hard
  *				and soft hrtimer are taken into account)
@@ -101,6 +102,9 @@ struct hrtimer_cpu_base {
 #ifdef CONFIG_PREEMPT_RT
 	spinlock_t			softirq_expiry_lock;
 	atomic_t			timer_waiters;
+#endif
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+	unsigned int			disabled_bases;
 #endif
 	ktime_t				expires_next;
 	struct hrtimer			*next_timer;
diff --git a/include/linux/hrtimer_types.h b/include/linux/hrtimer_types.h
index b5dacc8271a4..e56c5c139139 100644
--- a/include/linux/hrtimer_types.h
+++ b/include/linux/hrtimer_types.h
@@ -35,6 +35,7 @@ enum hrtimer_restart {
  *		even on RT.
  * @is_lazy:	Set if the timer is frequently rearmed to avoid updates
  *		of the clock event device
+ * @is_aborted: Set if the timer was aborted since the last queuing.
  *
  * The hrtimer structure must be initialized by hrtimer_setup()
  */
@@ -46,6 +47,7 @@ struct hrtimer {
 	bool				is_soft;
 	bool				is_hard;
 	bool				is_lazy;
+	bool				__private is_aborted;
 	ktime_t				_softexpires;
 	enum hrtimer_restart		(*__private function)(struct hrtimer *);
 };
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 09530eaa9c88..a0ae798acdee 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -128,6 +128,12 @@ static inline bool hrtimer_base_is_online(struct hrtimer_cpu_base *base)
 		return likely(base->online);
 }
 
+static __always_inline
+bool hrtimer_clock_base_has_active_disabled(const struct hrtimer_cpu_base *base)
+{
+	return hrtimer_cpubase_disabled_bases(base) & base->active_bases;
+}
+
 static ktime_t hrtimer_expires_to_monotonic(const struct hrtimer_clock_base *base, ktime_t t)
 {
 	return ktime_sub(t, *base->offset);
@@ -556,6 +562,9 @@ static ktime_t hrtimer_bases_next_event_without(struct hrtimer_cpu_base *cpu_bas
 
 	lockdep_assert_held(&cpu_base->lock);
 
+	if (hrtimer_clock_base_has_active_disabled(cpu_base))
+		return 0;
+
 	for_each_active_base(base, cpu_base, active) {
 		expires = hrtimer_expires_to_monotonic(base, base->expires_next);
 		if (expires >= expires_next)
@@ -594,8 +603,16 @@ static void hrtimer_bases_first(struct hrtimer_cpu_base *cpu_base,unsigned int a
 				ktime_t *expires_next, struct hrtimer **next_timer)
 {
 	struct hrtimer_clock_base *base;
+	unsigned int active_disabled;
 	ktime_t expires;
 
+	active_disabled = active & hrtimer_cpubase_disabled_bases(cpu_base);
+	for_each_active_base(base, cpu_base, active_disabled) {
+		*expires_next = 0;
+		*next_timer = clock_base_next_timer(base);
+		return;
+	}
+
 	for_each_active_base(base, cpu_base, active) {
 		expires = hrtimer_expires_to_monotonic(base, base->expires_next);
 		if (expires < *expires_next) {
@@ -930,6 +947,10 @@ static bool update_needs_ipi(struct hrtimer_cpu_base *cpu_base, unsigned int act
 		return false;
 	}
 
+	/* A clock was disabled, expire its timers right away. */
+	if (hrtimer_clock_base_has_active_disabled(cpu_base))
+		return true;
+
 	/*
 	 * Walk the affected clock bases and check whether the first expiring
 	 * timer in a clock base is moving ahead of the first expiring timer of
@@ -1545,11 +1566,22 @@ void hrtimer_start_range_ns(struct hrtimer *timer, ktime_t tim, u64 delta_ns,
 }
 EXPORT_SYMBOL_GPL(hrtimer_start_range_ns);
 
+static void hrtimer_set_aborted(struct hrtimer *timer, bool is_aborted)
+{
+	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
+		return;
+
+	ACCESS_PRIVATE(timer, is_aborted) = is_aborted;
+}
+
 static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 {
 	struct hrtimer_clock_base *base = timer->base;
 	struct hrtimer_cpu_base *cpu_base = base->cpu_base;
 	ktime_t expires;
+	bool is_aborted;
+
+	is_aborted = hrtimer_base_is_disabled(base);
 
 	/*
 	 * This uses soft expires because that's the user provided
@@ -1561,20 +1593,25 @@ static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 	/* Convert to monotonic */
 	expires = hrtimer_expires_to_monotonic(base, expires);
 
+	/* An already aborted timer is never queued. */
+	if (unlikely(is_aborted))
+		; /* Fall through to expiration. */
+
 	/*
 	 * Check whether this timer will end up as the first expiring timer in
 	 * the CPU base. If not, no further checks required as it's then
 	 * guaranteed to expire in the future.
 	 */
-	if (expires >= cpu_base->expires_next)
+	else if (expires >= cpu_base->expires_next)
 		return true;
 
 	/* Validate that the expiry time is in the future. */
-	if (expires > ktime_get())
+	else if (expires > ktime_get())
 		return true;
 
 	debug_hrtimer_deactivate(timer);
 	__remove_hrtimer(timer, base, HRTIMER_STATE_INACTIVE, false);
+	hrtimer_set_aborted(timer, is_aborted);
 	trace_hrtimer_start_expired(timer);
 	return false;
 }
@@ -2031,7 +2068,7 @@ EXPORT_SYMBOL_GPL(hrtimer_active);
  * __run_hrtimer() invocations.
  */
 static void __run_hrtimer(struct hrtimer_cpu_base *cpu_base, struct hrtimer_clock_base *base,
-			  struct hrtimer *timer, ktime_t now, unsigned long flags)
+			  struct hrtimer *timer, ktime_t now, unsigned long flags, bool is_aborted)
 	__must_hold(&cpu_base->lock)
 {
 	enum hrtimer_restart (*fn)(struct hrtimer *);
@@ -2063,6 +2100,8 @@ static void __run_hrtimer(struct hrtimer_cpu_base *cpu_base, struct hrtimer_cloc
 	if (IS_ENABLED(CONFIG_TIME_LOW_RES))
 		timer->is_rel = false;
 
+	hrtimer_set_aborted(timer, is_aborted);
+
 	/*
 	 * The timer is marked as running in the CPU base, so it is
 	 * protected against migration to a different CPU even if the lock
@@ -2104,7 +2143,8 @@ static void __run_hrtimer(struct hrtimer_cpu_base *cpu_base, struct hrtimer_cloc
 }
 
 static void hrtimer_run_base(struct hrtimer_cpu_base *cpu_base, struct hrtimer_clock_base *base,
-			     ktime_t basenow, unsigned long flags, unsigned int active_mask)
+			     ktime_t basenow, unsigned long flags, unsigned int active_mask,
+			     bool is_aborted)
 {
 	struct hrtimer *timer;
 
@@ -2124,7 +2164,7 @@ static void hrtimer_run_base(struct hrtimer_cpu_base *cpu_base, struct hrtimer_c
 		if (basenow < hrtimer_get_softexpires(timer))
 			break;
 
-		__run_hrtimer(cpu_base, base, timer, basenow, flags);
+		__run_hrtimer(cpu_base, base, timer, basenow, flags, is_aborted);
 		if (active_mask == HRTIMER_ACTIVE_SOFT)
 			hrtimer_sync_wait_running(cpu_base, flags);
 	}
@@ -2137,7 +2177,8 @@ static void __hrtimer_run_queues(struct hrtimer_cpu_base *cpu_base, ktime_t now,
 	struct hrtimer_clock_base *base;
 
 	for_each_active_base(base, cpu_base, active)
-		hrtimer_run_base(cpu_base, base, ktime_add(now, *base->offset), flags, active_mask);
+		hrtimer_run_base(cpu_base, base, ktime_add(now, *base->offset), flags, active_mask,
+				 /* is_aborted= */ false);
 }
 
 static __latent_entropy void hrtimer_run_softirq(void)
diff --git a/kernel/time/tick-internal.h b/kernel/time/tick-internal.h
index 9328582b1eb7..343eda839c89 100644
--- a/kernel/time/tick-internal.h
+++ b/kernel/time/tick-internal.h
@@ -195,6 +195,21 @@ static inline void timers_update_nohz(void) { }
 
 DECLARE_PER_CPU(struct hrtimer_cpu_base, hrtimer_bases);
 
+static __always_inline
+unsigned int hrtimer_cpubase_disabled_bases(const struct hrtimer_cpu_base *base)
+{
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+	return base->disabled_bases;
+#else
+	return 0;
+#endif
+}
+
+static __always_inline bool hrtimer_base_is_disabled(const struct hrtimer_clock_base *base)
+{
+	return hrtimer_cpubase_disabled_bases(base->cpu_base) & (1 << base->index);
+}
+
 extern u64 get_next_timer_interrupt(unsigned long basej, u64 basem);
 u64 timer_base_try_to_set_idle(unsigned long basej, u64 basem, bool *idle);
 void timer_clear_idle(void);

-- 
2.56.1

