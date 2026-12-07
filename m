Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659884;
	b=Tk9GZpNdCgzbwV42xPp1sIcay0WlwxLj2gq3MPvD3SUPGq6vk+P4fTe9ivVLz9bj968H
	 kDEcJCduKVRjz3NpJeqd35yvW6w16oMT4OBe1TWkLbkrJlfyNkBXn1CdpfYO1nPclGrbV
	 csiy6z0qrPazEI4MiDW3uUpl2zyFks3AAcUNpM6/R1igfSEseRVmjOO73AZ7UC2uE2HE5
	 Unem88FzfV/hIo8FfCcQkE4G5o1hWX5n8hLt1HnjmgktUQaFUyqcjva5DdJhdIk+gNQAc
	 dvxlf92fRXoXxixTMi1nnlL03rXvxJwFC4WDtKADiRhEN62SndNC1zrVr1jzRRc5jAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659884;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=H6yt4eeZRY5tqA/0OLKF/PbjmghxMufO0jKp/34PhOw=;
	b=FDOl0kOhaxdRbqsOry0WPgruN68wfD94+z30L/79CzZwiua0VkncI+4sUIhlCMAB+rus
	 3chHgOWcWd0H+Y/CMbrDnAC+wkXBJzs3BbAwlYXVuganvC1y599uSh9tPIoTVq+Qpl+VW
	 /2LepqVusbaUMgnsz+zmCDUc1dSaf9P3JZQpUe3ZmpamwsTCoHGsjkzl94xWBVvBYmm7r
	 n7fC3GBTZoyznQrKLrye+wSjfz98846Uv51BCnstCLnnu3mxjmrWtJBCJRZHrOrv9U4FU
	 mID/K+b3iQOWRC8XsHJP5IkT7bJnZZ4BTAf/o9qO5AaM+0KLBHPV49vAdhwh3G+G4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4PVXvy5g;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JxjpBWDp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCCA606A33E;
	Mon,  7 Dec 2026 16:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCCA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4PVXvy5g;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JxjpBWDp
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H6yt4eeZRY5tqA/0OLKF/PbjmghxMufO0jKp/34PhOw=;
	b=4PVXvy5gMn5o9uPXLs8PiTo0sKQct4Xt1AaHcOrHQQAhx+C//gfHHm4zyfCXhQsBt7Lsvi
	zNyjZOam1yP/ZCuPX1eApJTPpMlj4D4apCt3/qaH/fZHoWhN3MnQunWeMuXsRUAcPM3oGr
	k4HUl5E/NwE5iOwm2ZrwFV0cYawjdbw/lLBoxuKUNK5HhhqEIEFj8Kvp9atOGKGGikzHyw
	20EFcel3yxC0+19RsEsen5fqXq4nbe7QE3A7R36ieakFK0CNl76kmZULKk2FQRj3f8SGds
	1me/t2Sa6HAbHb+hBJqnpIC5vcrn8ctGyliH1o1hDNT5FYQjHjIjEMBaFg5PXA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H6yt4eeZRY5tqA/0OLKF/PbjmghxMufO0jKp/34PhOw=;
	b=JxjpBWDpzHLI5g+urTwkYJC8EV/lvVreOfQ+gcg+CdsGHLaw0wkq8lJZmDpTaX+MvyjMo/
	yVB1y+BDCiUhdrAw==
Date: Mon, 07 Dec 2026 17:10:04 +0100
Subject: [PATCH 03/40] timekeeping: Use the core timekeeper lock for
 auxiliary clock timekeepers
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
Message-Id: <20261207-auxclock-nanosleep-v1-3-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=6791;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=QkfqlUp9tjgtt8XDPhO4wm/z7XWW+qcsVFedERugGUg=;
 b=weHKj2WJrmF3u+XcVgwQmZt74Xjiw+Km7HkJnukQKDfGrNqgJSh/ryOjwfXYmJ3w0oXvEa2RP
 kJXx4GLGtCqALZQhfPiKcA5F8GT+bSvVKm4r+VmrkEH3tmu6W3o06Ip
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The implementation of hrtimers for auxiliary clocks will require the
synchronized readout of the core and auxiliary clock timekeepers.
For that both will update the same state data, requiring both of them
to be synchronized.
Switch over all uses of the auxiliary clock timekeeper locking to the
core timekeeper one, dropping the locking statements where the core
timekeeper locks are already held anyways.

This does not affect the vDSO write-side critical section as that uses
different sequence locks altogether. It also does not affect the
readout, as each timekeeper still has its own sequence lock.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 51 ++++++++++++++++++++++++++---------------------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 7e388300151f..c551714cf21d 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -761,7 +761,7 @@ static void tk_update_leap_state_all(struct tk_data *tkd)
 {
 	struct timekeeper *tks = &tkd->shadow_timekeeper;
 
-	lockdep_assert_held(&tkd->lock);
+	lockdep_assert_held(&tk_core_lock);
 
 	tk_update_leap_state(tks);
 	if (tkd->timekeeper.next_leap_ktime == tks->next_leap_ktime)
@@ -840,7 +840,7 @@ static inline void tk_update_ns_to_cyc(struct timekeeper *tks, struct timekeeper
  */
 static void timekeeping_restore_shadow(struct tk_data *tkd)
 {
-	lockdep_assert_held(&tkd->lock);
+	lockdep_assert_held(&tk_core_lock);
 	memcpy(&tkd->shadow_timekeeper, &tkd->timekeeper, sizeof(tkd->timekeeper));
 }
 
@@ -848,7 +848,7 @@ static void timekeeping_update_from_shadow(struct tk_data *tkd, unsigned int act
 {
 	struct timekeeper *tk = &tkd->shadow_timekeeper;
 
-	lockdep_assert_held(&tkd->lock);
+	lockdep_assert_held(&tk_core_lock);
 
 	/*
 	 * Block out readers before running the updates below because that
@@ -1964,9 +1964,9 @@ static int change_clocksource(void *data)
 		old = tks->tkr_mono.clock;
 		tk_setup_internals(tks, new);
 		timekeeping_update_from_shadow(&tk_core, TK_UPDATE_ALL);
-	}
 
-	tk_aux_update_clocksource();
+		tk_aux_update_clocksource();
+	}
 
 	if (old) {
 		if (old->disable)
@@ -2125,7 +2125,7 @@ read_persistent_wall_and_boot_offset(struct timespec64 *wall_time,
 static __init void tkd_basic_setup(struct tk_data *tkd, enum timekeeper_ids tk_id, bool valid)
 {
 	raw_spin_lock_init(&tkd->lock);
-	seqcount_raw_spinlock_init(&tkd->seq, &tkd->lock);
+	seqcount_raw_spinlock_init(&tkd->seq, &tk_core_lock);
 	tkd->timekeeper.id = tkd->shadow_timekeeper.id = tk_id;
 	tkd->timekeeper.clock_valid = tkd->shadow_timekeeper.clock_valid = valid;
 }
@@ -2854,9 +2854,8 @@ static bool __timekeeping_advance(struct tk_data *tkd, enum timekeeping_adv_mode
 	return !!clock_set;
 }
 
-static bool timekeeping_advance(enum timekeeping_adv_mode mode)
+static inline bool timekeeping_advance(enum timekeeping_adv_mode mode)
 {
-	guard(raw_spinlock_irqsave)(&tk_core_lock);
 	return __timekeeping_advance(&tk_core, mode);
 }
 
@@ -2867,9 +2866,15 @@ static bool timekeeping_advance(enum timekeeping_adv_mode mode)
  */
 void update_wall_time(void)
 {
-	if (timekeeping_advance(TK_ADV_TICK))
+	bool cws;
+
+	scoped_guard(raw_spinlock_irqsave, &tk_core_lock) {
+		cws = timekeeping_advance(TK_ADV_TICK);
+		tk_aux_advance();
+	}
+
+	if (cws)
 		clock_was_set_delayed();
-	tk_aux_advance();
 }
 
 /**
@@ -3197,7 +3202,7 @@ static int __do_adjtimex(struct tk_data *tkd, struct __kernel_timex *txc,
 
 	add_device_randomness(&ts, sizeof(ts));
 
-	guard(raw_spinlock_irqsave)(&tkd->lock);
+	guard(raw_spinlock_irqsave)(&tk_core_lock);
 
 	if (!timekeeper_is_clock_valid(tks))
 		return -ENODEV;
@@ -3312,7 +3317,7 @@ EXPORT_SYMBOL(hardpps);
  * Bitmap for the activated auxiliary timekeepers to allow lockless quick
  * checks in the hot paths without touching extra cache lines. If set, then
  * the state of the corresponding timekeeper has to be re-checked under
- * timekeeper::lock.
+ * tk_core_lock.
  */
 static unsigned long aux_timekeepers;
 
@@ -3334,11 +3339,12 @@ static void tk_aux_update_clocksource(void)
 	unsigned long active = READ_ONCE(aux_timekeepers);
 	unsigned int id;
 
+	lockdep_assert_held(&tk_core_lock);
+
 	for_each_set_bit(id, &active, BITS_PER_LONG) {
 		struct tk_data *tkd = &timekeeper_data[id + TIMEKEEPER_AUX_FIRST];
 		struct timekeeper *tks = &tkd->shadow_timekeeper;
 
-		guard(raw_spinlock_irqsave)(&tkd->lock);
 		if (!timekeeper_is_clock_valid(tks))
 			continue;
 
@@ -3353,11 +3359,12 @@ static void tk_aux_advance(void)
 	unsigned long active = READ_ONCE(aux_timekeepers);
 	unsigned int id;
 
+	lockdep_assert_held(&tk_core_lock);
+
 	/* Lockless quick check to avoid extra cache lines */
 	for_each_set_bit(id, &active, BITS_PER_LONG) {
 		struct tk_data *aux_tkd = &timekeeper_data[id + TIMEKEEPER_AUX_FIRST];
 
-		guard(raw_spinlock)(&aux_tkd->lock);
 		if (timekeeper_is_clock_valid(&aux_tkd->shadow_timekeeper))
 			__timekeeping_advance(aux_tkd, TK_ADV_TICK);
 	}
@@ -3443,7 +3450,7 @@ static int aux_clock_set(const clockid_t id, const struct timespec64 *tnew)
 
 	aux_tks = &aux_tkd->shadow_timekeeper;
 
-	guard(raw_spinlock_irq)(&aux_tkd->lock);
+	guard(raw_spinlock_irq)(&tk_core_lock);
 	if (!timekeeper_is_clock_valid(aux_tks))
 		return -ENODEV;
 
@@ -3492,6 +3499,11 @@ const struct k_clock clock_aux = {
 	.clock_adj		= aux_clock_adj,
 };
 
+/*
+ * Setup the auxiliary clock assuming that the raw core timekeeper clock
+ * frequency conversion is close enough. Userspace has to adjust for the
+ * deviation via clock_adjtime(2).
+ */
 static void aux_clock_enable(clockid_t id)
 {
 	struct tk_read_base *tkr_raw = &tk_core.timekeeper.tkr_raw;
@@ -3501,13 +3513,6 @@ static void aux_clock_enable(clockid_t id)
 	/* Prevent the core timekeeper from changing. */
 	guard(raw_spinlock_irq)(&tk_core_lock);
 
-	/*
-	 * Setup the auxiliary clock assuming that the raw core timekeeper
-	 * clock frequency conversion is close enough. Userspace has to
-	 * adjust for the deviation via clock_adjtime(2).
-	 */
-	guard(raw_spinlock_nested)(&aux_tkd->lock);
-
 	/* Remove leftovers of a previous registration */
 	memset(aux_tks, 0, sizeof(*aux_tks));
 	/* Restore the timekeeper id */
@@ -3530,7 +3535,7 @@ static void aux_clock_disable(clockid_t id)
 {
 	struct tk_data *aux_tkd = aux_get_tk_data(id);
 
-	guard(raw_spinlock_irq)(&aux_tkd->lock);
+	guard(raw_spinlock_irq)(&tk_core_lock);
 	aux_tkd->shadow_timekeeper.clock_valid = false;
 	timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
 }

-- 
2.56.1

