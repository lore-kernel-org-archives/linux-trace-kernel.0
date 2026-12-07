Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659887;
	b=ALp/dUOWwnPgqzneWHkBgc6Otz162jQr0SLp0rn4nYvNaVOGhl0J1FHftdWHW4TEyjKd
	 pU2v5cmi8Hd9BLe9KmM0mblS2TBFUSHbZ8QuDLzzQZ6XrXoJguvW91pvQM2nWWZinWHjD
	 DAQ/ctpV2ZjAt3NmjBO9KQGbn9MurskYOWL0z8uL7dkBOI1VMzQKR5xNoQynqDKpl16xu
	 XO4QbopLdj9SziqcOOVzY8tJ2fdYm3et/GZ/3AHxqw1SjppsO95RyIYGusKA5v39VxSha
	 NHElmYM4wT3zfJsyVJ+d86rLKNXX++VHI5dABxGYSxsS40Z2MO/MNqzYdUnxlbyeR7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659887;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=6JR4wFI7aCb046jz6JZ339RUTnxxcqoOOV/apWAAFm8=;
	b=pI8WgoVYtZEVBvpR+qAXfP61LQVA6ijhtALerevvWJlIysfSsJKopYTcEv9X3X4ZmIW9
	 DmaXcHWO1H3GrNRlZzdAookPt5GlqCaBnuE1S5jcbXWhrUNAl0JRKxggHf9I1W+TK1UGX
	 wwzhkPXbTQe/vXa6/u2dhV+eRvujU/E9XAvGX+khq9EU1IDER7KX68920UFNC6xaYHZuD
	 jhaf1O0+Y6VieT0uzr8hOv//QKRweNrgz4QDNJUzLUEnmRUsikPNk26gkRbP88WXJz24I
	 xLEa2BeWmIqN2et8srdkTo3grl441mvUhcqO8V7dbpJByMT3phsQ6H5ByoJxWDieCrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UrWUszOd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zKav7+Kw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF0460A262A;
	Mon,  7 Dec 2026 16:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF0460A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UrWUszOd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zKav7+Kw
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659885;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6JR4wFI7aCb046jz6JZ339RUTnxxcqoOOV/apWAAFm8=;
	b=UrWUszOdFHfFdx/76Nc1m0QMZmsKxM6ZQKsgKNUyNu+Y4IpYxl9so91sLmmh9b3LSI3D9r
	75F1jVWu/AUUA4vMTl8Xtio/h5gWJ/l1caV+Liz/tz0h6FfOf6OHLF6hoKuSBf14tJsuCG
	NftgO4NJsBkq+4PMMP+HzTydICY+Ypc1Pk9Z5oil1gwYZX/FahcToPB7GBuDMdVzXvQsYd
	DanAsHJYgH1LWXSZVd8BsaMLLCFQb7Dj6vxwD3nttNF64FZQUqn/OuuvkpXFHqVR40aH/g
	A6cxhekYWO/4jk6S8yFm0cjLPVWLtOK1jJSchWQyGFT2laT4FGTFDgtgebbxfg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659885;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6JR4wFI7aCb046jz6JZ339RUTnxxcqoOOV/apWAAFm8=;
	b=zKav7+KwB8B15qwksSYcLI1whNrN5DCgocQDJXRxAvqHk5Uo/EETM8bneLJ5PUZW/SbNqM
	eSBB/F9LG8hRz7DQ==
Date: Mon, 07 Dec 2026 17:10:08 +0100
Subject: [PATCH 07/40] hrtimer: Switch hrtimer_clock_base::offset to a
 pointer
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
Message-Id: <20261207-auxclock-nanosleep-v1-7-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=5432;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=SUPvovx6Jc/vteTX0+ZQP3j8bwkQgSVSEUBfaFDwREc=;
 b=kiZ4J/4BNeAajFXPUvQyvcB0RJMgS9dlRjB5gDLa7At03ymdqhNmaq6ABFl6BrdPG92kF7UXT
 hpOLryv8w9TARMOFZIdwIWlxhZ//GyA3oKU9nD9vBQLIDTPyx6jbOLu
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The storage of the clock offset is going to be moved from
hrtimer_clock_base into hrtimer_cpu_base. This will make the
offset synchronization between the timekeeping core and the hrtimer
subsystem easier. Especially as more complex conversion parameters will
be needed for auxiliary clock hrtimers.

To prepare for that make hrtimer_clock_base::offset a pointer and
adapt all users.

For now the actual storage stays in hrtimer_clock_base in a new field.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/hrtimer_bases.h  |  6 ++++--
 kernel/time/hrtimer.c          | 17 +++++++++--------
 kernel/time/timer_list.c       |  4 ++--
 scripts/gdb/linux/timerlist.py |  2 +-
 4 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/include/linux/hrtimer_bases.h b/include/linux/hrtimer_bases.h
index d4c83ec5c0f8..72a447ae78cb 100644
--- a/include/linux/hrtimer_bases.h
+++ b/include/linux/hrtimer_bases.h
@@ -23,7 +23,8 @@
  * @expires_next:	Absolute time of the next event in this clock base
  * @running:		pointer to the currently running hrtimer
  * @active:		red black tree root node for the active timers
- * @offset:		offset of this clock to the monotonic base
+ * @offset:		Pointer to the offset of this clock to the monotonic base.
+ * @_offset:		offset of this clock to the monotonic base.
  */
 struct hrtimer_clock_base {
 	struct hrtimer_cpu_base		*cpu_base;
@@ -33,7 +34,8 @@ struct hrtimer_clock_base {
 	ktime_t				expires_next;
 	struct hrtimer			*running;
 	struct timerqueue_linked_head	active;
-	ktime_t				offset;
+	const ktime_t			*offset;
+	ktime_t				_offset;
 } __hrtimer_clock_base_align;
 
 enum hrtimer_base_type {
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 51e34ab35fb7..2e8623265a1b 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -130,7 +130,7 @@ static inline bool hrtimer_base_is_online(struct hrtimer_cpu_base *base)
 
 static ktime_t hrtimer_expires_to_monotonic(const struct hrtimer_clock_base *base, ktime_t t)
 {
-	return ktime_sub(t, base->offset);
+	return ktime_sub(t, *base->offset);
 }
 
 #ifdef CONFIG_HIGH_RES_TIMERS
@@ -684,16 +684,16 @@ static inline ktime_t hrtimer_update_base(struct hrtimer_cpu_base *base)
 {
 	lockdep_assert_held(&base->lock);
 
-	ktime_t *offs_real = &base->clock_base[HRTIMER_BASE_REALTIME].offset;
-	ktime_t *offs_boot = &base->clock_base[HRTIMER_BASE_BOOTTIME].offset;
-	ktime_t *offs_tai = &base->clock_base[HRTIMER_BASE_TAI].offset;
+	ktime_t *offs_real = &base->clock_base[HRTIMER_BASE_REALTIME]._offset;
+	ktime_t *offs_boot = &base->clock_base[HRTIMER_BASE_BOOTTIME]._offset;
+	ktime_t *offs_tai = &base->clock_base[HRTIMER_BASE_TAI]._offset;
 
 	ktime_t now = ktime_get_update_offsets_now(&base->clock_was_set_seq, offs_real,
 						   offs_boot, offs_tai);
 
-	base->clock_base[HRTIMER_BASE_REALTIME_SOFT].offset = *offs_real;
-	base->clock_base[HRTIMER_BASE_BOOTTIME_SOFT].offset = *offs_boot;
-	base->clock_base[HRTIMER_BASE_TAI_SOFT].offset = *offs_tai;
+	base->clock_base[HRTIMER_BASE_REALTIME_SOFT]._offset = *offs_real;
+	base->clock_base[HRTIMER_BASE_BOOTTIME_SOFT]._offset = *offs_boot;
+	base->clock_base[HRTIMER_BASE_TAI_SOFT]._offset = *offs_tai;
 
 	return now;
 }
@@ -2120,7 +2120,7 @@ static void __hrtimer_run_queues(struct hrtimer_cpu_base *cpu_base, ktime_t now,
 	struct hrtimer_clock_base *base;
 
 	for_each_active_base(base, cpu_base, active) {
-		ktime_t basenow = ktime_add(now, base->offset);
+		ktime_t basenow = ktime_add(now, *base->offset);
 		struct hrtimer *timer;
 
 		while ((timer = clock_base_next_timer(base))) {
@@ -2565,6 +2565,7 @@ int hrtimers_prepare_cpu(unsigned int cpu)
 		struct hrtimer_clock_base *clock_b = &cpu_base->clock_base[i];
 
 		clock_b->cpu_base = cpu_base;
+		clock_b->offset = &clock_b->_offset;
 		seqcount_raw_spinlock_init(&clock_b->seq, &cpu_base->lock);
 		timerqueue_linked_init_head(&clock_b->active);
 	}
diff --git a/kernel/time/timer_list.c b/kernel/time/timer_list.c
index 84275b6cd2c9..ecea9cd6fcf2 100644
--- a/kernel/time/timer_list.c
+++ b/kernel/time/timer_list.c
@@ -104,10 +104,10 @@ print_base(struct seq_file *m, struct hrtimer_clock_base *base, ktime_t now)
 	SEQ_printf(m, "  .resolution: %u nsecs\n", hrtimer_resolution);
 #ifdef CONFIG_HIGH_RES_TIMERS
 	SEQ_printf(m, "  .offset:     %lld nsecs\n",
-		   (long long) base->offset);
+		   (long long) *base->offset);
 #endif
 	SEQ_printf(m,   "active timers:\n");
-	print_active_timers(m, base, ktime_add(now, base->offset));
+	print_active_timers(m, base, ktime_add(now, *base->offset));
 }
 
 static void print_cpu(struct seq_file *m, int cpu, ktime_t now)
diff --git a/scripts/gdb/linux/timerlist.py b/scripts/gdb/linux/timerlist.py
index 744b032e4d38..36c947bde9c1 100644
--- a/scripts/gdb/linux/timerlist.py
+++ b/scripts/gdb/linux/timerlist.py
@@ -57,7 +57,7 @@ def print_base(base):
 
     text += " .resolution: {} nsecs\n".format(constants.LX_hrtimer_resolution)
     if constants.LX_CONFIG_HIGH_RES_TIMERS:
-        text += "  .offset:     {} nsecs\n".format(base['offset'])
+        text += "  .offset:     {} nsecs\n".format(base['offset'].dereference())
     text += "active timers:\n"
     text += "".join([x for x in print_active_timers(base)])
     return text

-- 
2.56.1

