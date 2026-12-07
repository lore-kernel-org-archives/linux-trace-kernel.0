Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659907;
	b=VtEI8I7+p2NS7rQQwNbdIvtvlBSoTR6gAZkgFDoOql0hBecaz243p4tfQAEJTOE4ATib
	 GvbxxqRyNGqDbNiOve9zE+bwAe214+xqwTPSv1LNr5FexOuEN07Zb2ZQOQUt5u48tXVWR
	 av5yMn/NjqatJsudD6wsvqT9ds7noCvfXPF4z0L1isxTAdYPh+h9M2hRYamGDebKEk43d
	 fSQoLSay/hPnvMBsh6BrUOMM7azr05eem2Ad7dhOGDGFmeSaV+uY4Lkjl1AkPwq+nscoX
	 l1yMvTqMCLv+SnaXUEJxwWX5osyJDUv+cRWINGYXuIoMjab8xfxenJrGceIFdXEclxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659907;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=G5w8hk5UZpviJFEWdQK6ODKV8nOtnxOMIf23qdZ92NM=;
	b=xeoGaaSHdESFNKKVx0RN+DgM0IWwA6/kalBZjcMZS/Rl7OMmYtt7AKVNtgcZ7pZyykKK
	 ttwfGqXjykQwwB4rlXpeoopkq5NzdSd77q3EGzah1oAzWUizAsSvWVt/PPd9jmSIqrblO
	 HRSMPJMBnRoMtbT+Oi82X9k30b7BWVhxzJQU21V1trQnP+ROxzl50xEvt0uW/iYsM0Wfe
	 zaAg5CA3Hh4AgllqFSxKNpyvOF/UjEYtwXiA+Sf+bTNKJsNwoXcF+p0WlcBb+UvhbNmUZ
	 uXn6DqPbav4UNAmB8i7Pb3nmyF8Y5rORiPJVrIGienQViHuiIjpX08NjebJp4OFQa9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xoDdI89V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oJN7wQym;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EC4606CC73;
	Mon,  7 Dec 2026 16:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0EC4606CC73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xoDdI89V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oJN7wQym
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G5w8hk5UZpviJFEWdQK6ODKV8nOtnxOMIf23qdZ92NM=;
	b=xoDdI89VK3vZcSLrZc0gMpnf6EDq71XWXU0OFw5SpujxzkQFuF8O4LDn1VynLESv4Q0IoK
	4ukRErGQlOTzKMTZ6XqOqdQNPvvjW5GHbtJFTAYheGYVTZyhcCltGK3XtdRiYQBwqeNqJu
	isFHZ6TQY2SVqxs56YytoJS5jQdqjV7TsF35h3KGNDYAxIAWYPZycsjIf8xOeNzmZjKl5N
	g3IH4a1DyFYXdAGjILxQnQGeO/H1fcmRRQTma962twalVKtGF1Mao5xlHSG9etr287Wg9s
	hJUzJKgRMukTnxAe0uDUkIqOcFFfUPTeJaeGdYhENSSnroT3qqlHcRLdvj17kA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G5w8hk5UZpviJFEWdQK6ODKV8nOtnxOMIf23qdZ92NM=;
	b=oJN7wQymPNadooSdrmCPFcNg+4JWw7j0xDr00c++cbPyNDEpyoINnveQnvZxPuTfkGTH9a
	2w74a+5hqHHSIIAQ==
Date: Mon, 07 Dec 2026 17:10:32 +0100
Subject: [PATCH 31/40] hrtimer: Add support for auxiliary clocks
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
Message-Id: <20261207-auxclock-nanosleep-v1-31-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=9612;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=5AMV8F6ktPJqlNPzaDWV0K7qtRr6iIrso7+mOG3/wbg=;
 b=9L2pE5qkNt1fgnZRoClfgEHgJD3Hek4uz/fXZ1TJ4PO30M61plAyNoVUzw+jYzn5BtaHYQdgz
 EOJpLKF4KAHDyK26Sxx9mlw3LXTu9pFCrsepiIX6RqqvPzVkROnLQNM
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Extend the hrtimer subsystem to also handle auxiliary clocks if those
are enabled.

These hrtimers will be used to implement clock_nanosleep() for
auxiliary clocks in a later patch.

In contrast to the regular clocks, auxiliary clocks can be disabled at
runtime. Queued timers for disabled clocks will be aborted.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/hrtimer_bases.h |  31 +++++++++++-
 kernel/time/hrtimer.c         | 114 ++++++++++++++++++++++++++++++++++++++++--
 2 files changed, 141 insertions(+), 4 deletions(-)

diff --git a/include/linux/hrtimer_bases.h b/include/linux/hrtimer_bases.h
index ec51c877c338..620e3786cb3c 100644
--- a/include/linux/hrtimer_bases.h
+++ b/include/linux/hrtimer_bases.h
@@ -25,6 +25,7 @@
  * @running:		pointer to the currently running hrtimer
  * @active:		red black tree root node for the active timers
  * @offset:		Pointer to the offset of this clock to the monotonic base.
+ * @aux_mono_conv:	Conversion parameters between CLOCK_AUX and CLOCK_MONOTONIC.
  */
 struct hrtimer_clock_base {
 	struct hrtimer_cpu_base		*cpu_base;
@@ -34,7 +35,10 @@ struct hrtimer_clock_base {
 	ktime_t				expires_next;
 	struct hrtimer			*running;
 	struct timerqueue_linked_head	active;
-	const ktime_t			*offset;
+	union {
+		const ktime_t			*offset;
+		const struct tk_aux_mono_conv	*aux_mono_conv;
+	};
 } __hrtimer_clock_base_align;
 
 enum hrtimer_base_type {
@@ -42,13 +46,38 @@ enum hrtimer_base_type {
 	HRTIMER_BASE_REALTIME,
 	HRTIMER_BASE_BOOTTIME,
 	HRTIMER_BASE_TAI,
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+	HRTIMER_BASE_AUX0,
+	HRTIMER_BASE_AUX1,
+	HRTIMER_BASE_AUX2,
+	HRTIMER_BASE_AUX3,
+	HRTIMER_BASE_AUX4,
+	HRTIMER_BASE_AUX5,
+	HRTIMER_BASE_AUX6,
+	HRTIMER_BASE_AUX7,
+#endif
 	HRTIMER_BASE_MONOTONIC_SOFT,
 	HRTIMER_BASE_REALTIME_SOFT,
 	HRTIMER_BASE_BOOTTIME_SOFT,
 	HRTIMER_BASE_TAI_SOFT,
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+	HRTIMER_BASE_AUX0_SOFT,
+	HRTIMER_BASE_AUX1_SOFT,
+	HRTIMER_BASE_AUX2_SOFT,
+	HRTIMER_BASE_AUX3_SOFT,
+	HRTIMER_BASE_AUX4_SOFT,
+	HRTIMER_BASE_AUX5_SOFT,
+	HRTIMER_BASE_AUX6_SOFT,
+	HRTIMER_BASE_AUX7_SOFT,
+#endif
 	HRTIMER_MAX_CLOCK_BASES
 };
 
+#ifndef CONFIG_POSIX_AUX_CLOCKS
+/* Unresolvable dummy symbols */
+extern int HRTIMER_BASE_AUX0, HRTIMER_BASE_AUX0_SOFT;
+#endif
+
 /**
  * struct hrtimer_cpu_base - the per cpu clock bases
  * @lock:			lock protecting the base and associated clock bases and timers
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index a03b03488a38..60b7c5d5d0a0 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -89,6 +89,18 @@
 #define HRTIMER_ACTIVE_SOFT	(HRTIMER_ACTIVE_HARD << MASK_SHIFT)
 #define HRTIMER_ACTIVE_ALL	(HRTIMER_ACTIVE_SOFT | HRTIMER_ACTIVE_HARD)
 
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+#define HRTIMER_ACTIVE_SYSTEM	(BIT(HRTIMER_BASE_MONOTONIC) | BIT(HRTIMER_BASE_MONOTONIC_SOFT) | \
+				 BIT(HRTIMER_BASE_REALTIME) | BIT(HRTIMER_BASE_REALTIME_SOFT) |   \
+				 BIT(HRTIMER_BASE_BOOTTIME) | BIT(HRTIMER_BASE_BOOTTIME_SOFT) |   \
+				 BIT(HRTIMER_BASE_TAI) | BIT(HRTIMER_BASE_TAI_SOFT))
+#define HRTIMER_ACTIVE_AUX	(GENMASK(HRTIMER_BASE_AUX7, HRTIMER_BASE_AUX0) | \
+				 GENMASK(HRTIMER_BASE_AUX7_SOFT, HRTIMER_BASE_AUX0_SOFT))
+#else
+#define HRTIMER_ACTIVE_SYSTEM	(~0)
+#define HRTIMER_ACTIVE_AUX	0
+#endif
+
 static void retrigger_next_event(void *arg);
 static ktime_t __hrtimer_cb_get_time(clockid_t clock_id);
 
@@ -112,14 +124,38 @@ DEFINE_PER_CPU(struct hrtimer_cpu_base, hrtimer_bases) =
 		BASE_INIT(HRTIMER_BASE_REALTIME,	CLOCK_REALTIME),
 		BASE_INIT(HRTIMER_BASE_BOOTTIME,	CLOCK_BOOTTIME),
 		BASE_INIT(HRTIMER_BASE_TAI,		CLOCK_TAI),
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+		BASE_INIT(HRTIMER_BASE_AUX0,		CLOCK_AUX + 0),
+		BASE_INIT(HRTIMER_BASE_AUX1,		CLOCK_AUX + 1),
+		BASE_INIT(HRTIMER_BASE_AUX2,		CLOCK_AUX + 2),
+		BASE_INIT(HRTIMER_BASE_AUX3,		CLOCK_AUX + 3),
+		BASE_INIT(HRTIMER_BASE_AUX4,		CLOCK_AUX + 4),
+		BASE_INIT(HRTIMER_BASE_AUX5,		CLOCK_AUX + 5),
+		BASE_INIT(HRTIMER_BASE_AUX6,		CLOCK_AUX + 6),
+		BASE_INIT(HRTIMER_BASE_AUX7,		CLOCK_AUX + 7),
+#endif /* CONFIG_POSIX_AUX_CLOCKS */
 		BASE_INIT(HRTIMER_BASE_MONOTONIC_SOFT,	CLOCK_MONOTONIC),
 		BASE_INIT(HRTIMER_BASE_REALTIME_SOFT,	CLOCK_REALTIME),
 		BASE_INIT(HRTIMER_BASE_BOOTTIME_SOFT,	CLOCK_BOOTTIME),
 		BASE_INIT(HRTIMER_BASE_TAI_SOFT,	CLOCK_TAI),
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+		BASE_INIT(HRTIMER_BASE_AUX0_SOFT,	CLOCK_AUX + 0),
+		BASE_INIT(HRTIMER_BASE_AUX1_SOFT,	CLOCK_AUX + 1),
+		BASE_INIT(HRTIMER_BASE_AUX2_SOFT,	CLOCK_AUX + 2),
+		BASE_INIT(HRTIMER_BASE_AUX3_SOFT,	CLOCK_AUX + 3),
+		BASE_INIT(HRTIMER_BASE_AUX4_SOFT,	CLOCK_AUX + 4),
+		BASE_INIT(HRTIMER_BASE_AUX5_SOFT,	CLOCK_AUX + 5),
+		BASE_INIT(HRTIMER_BASE_AUX6_SOFT,	CLOCK_AUX + 6),
+		BASE_INIT(HRTIMER_BASE_AUX7_SOFT,	CLOCK_AUX + 7),
+#endif /* CONFIG_POSIX_AUX_CLOCKS */
 	},
 	.csd = CSD_INIT(retrigger_next_event, NULL)
 };
 
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+static_assert(HRTIMER_BASE_MONOTONIC_SOFT - HRTIMER_BASE_AUX0 == MAX_AUX_CLOCKS);
+#endif
+
 static inline bool hrtimer_base_is_online(struct hrtimer_cpu_base *base)
 {
 	if (!IS_ENABLED(CONFIG_HOTPLUG_CPU))
@@ -134,9 +170,20 @@ bool hrtimer_clock_base_has_active_disabled(const struct hrtimer_cpu_base *base)
 	return hrtimer_cpubase_disabled_bases(base) & base->active_bases;
 }
 
+static __always_inline bool hrtimer_base_is_aux_clock(const struct hrtimer_clock_base *base)
+{
+	return clockid_is_aux_clock(base->clockid);
+}
+
 static ktime_t hrtimer_expires_to_monotonic(const struct hrtimer_clock_base *base, ktime_t t)
 {
-	return ktime_sub(t, *base->offset);
+	if (likely(!hrtimer_base_is_aux_clock(base)))
+		return ktime_sub(t, *base->offset);
+
+	/* Disabled auxiliary clocks should have been handled by the caller. */
+	WARN_ON_ONCE(hrtimer_base_is_disabled(base));
+
+	return ktime_aux_to_mono(base->aux_mono_conv, t);
 }
 
 #ifdef CONFIG_HIGH_RES_TIMERS
@@ -697,11 +744,29 @@ static ktime_t hrtimer_update_next_event(struct hrtimer_cpu_base *cpu_base)
 	return expires_next;
 }
 
+static inline void hrtimer_update_disabled_bases(struct hrtimer_cpu_base *base)
+{
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+	unsigned int enabled_bases;
+
+	enabled_bases = base->tk_offsets.conv_aux_valid[0];
+	enabled_bases = enabled_bases << HRTIMER_BASE_AUX0 |
+			enabled_bases << HRTIMER_BASE_AUX0_SOFT;
+
+	base->disabled_bases = ~enabled_bases & HRTIMER_ACTIVE_AUX;
+#endif
+}
+
 static inline ktime_t hrtimer_update_base(struct hrtimer_cpu_base *base)
 {
+	ktime_t now;
+
 	lockdep_assert_held(&base->lock);
 
-	return ktime_get_update_offsets_now(&base->tk_offsets);
+	now = ktime_get_update_offsets_now(&base->tk_offsets);
+	hrtimer_update_disabled_bases(base);
+
+	return now;
 }
 
 /*
@@ -1908,6 +1973,11 @@ static inline int hrtimer_clockid_to_base(clockid_t clock_id)
 		return HRTIMER_BASE_BOOTTIME;
 	case CLOCK_TAI:
 		return HRTIMER_BASE_TAI;
+	case CLOCK_AUX ... CLOCK_AUX_LAST:
+		if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
+			break;
+
+		return HRTIMER_BASE_AUX0 + clock_id - CLOCK_AUX;
 	}
 
 	WARN(1, "Invalid clockid %d. Using MONOTONIC\n", clock_id);
@@ -1925,6 +1995,20 @@ static ktime_t __hrtimer_cb_get_time(clockid_t clock_id)
 		return ktime_get_boottime();
 	case CLOCK_TAI:
 		return ktime_get_clocktai();
+	case CLOCK_AUX ... CLOCK_AUX_LAST:
+		if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
+			break;
+
+		ktime_t kt;
+
+		if (ktime_get_aux(clock_id, &kt))
+			return kt;
+
+		/*
+		 * Timers for disabled clocks expire instantly.
+		 * Make sure that their expiration is in the past.
+		 */
+		return KTIME_MAX;
 	}
 
 	WARN(1, "Invalid clockid %d. Using MONOTONIC\n", clock_id);
@@ -2171,12 +2255,33 @@ static void hrtimer_run_base(struct hrtimer_cpu_base *cpu_base, struct hrtimer_c
 static void __hrtimer_run_queues(struct hrtimer_cpu_base *cpu_base, ktime_t now,
 				 unsigned long flags, unsigned int active_mask)
 {
-	unsigned int active = cpu_base->active_bases & active_mask;
 	struct hrtimer_clock_base *base;
+	unsigned int active;
 
+	active = cpu_base->active_bases & active_mask & HRTIMER_ACTIVE_SYSTEM;
 	for_each_active_base(base, cpu_base, active)
 		hrtimer_run_base(cpu_base, base, ktime_add(now, *base->offset), flags, active_mask,
 				 /* is_aborted= */ false);
+
+	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
+		return;
+
+	active_mask &= HRTIMER_ACTIVE_AUX;
+
+	active = cpu_base->active_bases & ~hrtimer_cpubase_disabled_bases(cpu_base) & active_mask;
+	for_each_active_base(base, cpu_base, active) {
+		ktime_t basenow = ktime_mono_to_aux(base->aux_mono_conv, now);
+
+		hrtimer_run_base(cpu_base, base, basenow, flags, active_mask,
+				 /* is_aborted= */ false);
+	}
+
+	active = cpu_base->active_bases & hrtimer_cpubase_disabled_bases(cpu_base) & active_mask;
+	for_each_active_base(base, cpu_base, active) {
+		/* Force all timers to expire */
+		hrtimer_run_base(cpu_base, base, KTIME_MAX, flags, active_mask,
+				 /* is_aborted= */ true);
+	}
 }
 
 static __latent_entropy void hrtimer_run_softirq(void)
@@ -2602,6 +2707,9 @@ static void hrtimer_clock_base_setup_offset(const struct hrtimer_cpu_base *cpu_b
 	else if (base->clockid == CLOCK_TAI)
 		base->offset = &cpu_base->tk_offsets.offs_tai;
 
+	else if (hrtimer_base_is_aux_clock(base))
+		base->aux_mono_conv = &cpu_base->tk_offsets.conv_aux[base->clockid - CLOCK_AUX];
+
 	else
 		WARN_ON(1);
 }

-- 
2.56.1

