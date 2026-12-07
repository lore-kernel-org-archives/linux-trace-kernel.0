Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659895;
	b=yzy5kFJrrOmYYmyu7AEFrh0VyELo0DV8c8KpTORUOj16mRf2PhyUmYEcWZAnfhFEN9Rh
	 dqjJTNWSRKJHirqJE6JnXVGWfnjTFLmMxRQhdrxCAKe3X0GAAO0ckRVqtxnO6Eb3VF1J1
	 EYVSouKzioXt75njIVjKMo03/B/jacTpnAaNNU9j4JCVAs6G08UDAHXpt/tBl7yClAkav
	 vBwL0RA6utlVivStzgPRV8xlD6gby3TLo5lVRR0ZoLrA1Zi3vZ5aYbrG46D/f1ORqz5JF
	 C0fyZZ9oggZ+6SDeHFM5V9SvNS6d9UQrgyYIXBa6vH8RC0gNKS4w/BkPB4QKoVb73TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659895;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=koI2neNqJy8CnYqiXTRfI7PAesqjSX+gd+ZhNyslLSA=;
	b=bbftqRS1D00OruWUJwZ9A9ej4d+mDF+USlNzriWtd/+JmBe8IixMdD2/eQIefkHRH0fj
	 t0KqMyJBAz86PJhd3RCRpuQlrtEJ31gr9YJkgNsrFO0X4526IqQIztf1K6Yd+7cLFpgnB
	 swqSOrckIAxQONbPCidntdlHtgBZVYEmw/bnrJoA9ugr0AGK27vOAePQF9ZaQp4BH90uP
	 Dl5uUr695Un5X8GO04Q+ejHn324HqdyERJCySXuw7AsNCsqiiFQRDQCf/JU2nXUC+S/7A
	 dnUKiPA/xBRCPQGMhwRbdTio7VrAWvNH9bJSV2fKBfr4GhNl2J0rRBu5JOdjht9tXlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xaXKFvHv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="Y8Q/5wj0";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A860B60A6F5F;
	Mon,  7 Dec 2026 16:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A860B60A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xaXKFvHv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Y8Q/5wj0
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659892;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=koI2neNqJy8CnYqiXTRfI7PAesqjSX+gd+ZhNyslLSA=;
	b=xaXKFvHvPzFqv+aGtTmogV4Il2KZXXhk2gOxsEwObmy+kkOcTiFxO1dhW20/RYNIZZqra0
	WhqeSj/GkXGVTzDmC4ItvrF/by2x3YxQd4ErSrLIeTSlx9UgwG6YXO6VXCAF+X7/Lm9yMl
	oEtzqYe0+ckNc5Wgv7q6nZOwESWJnRvmtCkPObN8A3l3BbtKtrcj4O/1W+xnUxPBMIxIin
	8L9MTAr6yTwXPr2s+lfYoPuM6gTuykEGJPXDzpNbV5y8/BTNhlWTpZED2ga5QWG5v1QX9n
	8VIafyMqj+zspHGxjpx60kD47BhXEk82B1KJNI1EUX2QF2wgypvi7KTXmeBgdA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659892;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=koI2neNqJy8CnYqiXTRfI7PAesqjSX+gd+ZhNyslLSA=;
	b=Y8Q/5wj0F8yzNC1kgQX8Y/cQ3CwDaCLa7ccIS2R9G4O/P8CTubxaRAzkc2WAqYJ/KxDq5S
	0slcYvss/i/TDDDQ==
Date: Mon, 07 Dec 2026 17:10:18 +0100
Subject: [PATCH 17/40] timekeeping: Maintain conversion parameters between
 auxiliary and the system monotonic clock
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
Message-Id: <20261207-auxclock-nanosleep-v1-17-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=7034;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=d1cXvzvR/jbVu/RDC2LK7mm+hhGLyJzGWpjYgGNAQ7c=;
 b=4m/hq5u24uhJGSXUG1bld1L5zuIMCN/fckHjKgXbKi/PVkSKml8LR+sIMghMnOyXRkwfahWRJ
 eB+KFBEPX3ZDZSgU/RX/s7tmeG1s4pbSxSelibie37EeqfJo1zNCWf0
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The implementation of hrtimers for auxiliary clocks will require
conversions between auxiliary clock timestamp and system monotonic ones.

Maintain those parameters during regular timekeeping, so they can be
read out by the hrtimer subsystem. The core timekeeper sequence lock
is only taken in the unlikely case that an update is necessary to
avoid interfering with the readouts.

Also store if the clock is enabled at all, so timers for disabled
clocks can be expired early. Store this information in a bitmask
to enable some optimizations for the upcoming hrtimer implementation.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/timekeeping_types.h |  9 ++++
 kernel/time/timekeeping.c         | 86 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 94 insertions(+), 1 deletion(-)

diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeeping_types.h
index f4212ac23403..790eef8eeff1 100644
--- a/include/linux/timekeeping_types.h
+++ b/include/linux/timekeeping_types.h
@@ -3,6 +3,7 @@
 #define _LINUX_TIMEKEEPING_TYPES_H
 
 #include <linux/types.h>
+#include <uapi/linux/time.h>
 
 /**
  * struct tk_aux_mono_conv - Conversion parameters between CLOCK_AUX and CLOCK_MONOTONIC
@@ -25,24 +26,32 @@ struct tk_aux_mono_conv {
 	u32	aux_to_mono_conv_mult;
 };
 
+#define __TK_POSSIBLE_AUX_CLOCKS	(IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) ? MAX_AUX_CLOCKS : 0)
+
 /**
  * struct tk_clock_offsets - clock offsets to CLOCK_MONOTONIC
  * @clock_was_set_seq:	Sequence counter for clock updates.
+ * @clock_aux_conv_seq:	Sequence counter for auxiliary clock conversion adjustments.
  * @clock_seq:		Combined sequence counter.
  * @offs_real:		Offset to CLOCK_REALTIME.
  * @offs_boot:		Offset to CLOCK_BOOTTIME.
  * @offs_tai:		Offset to CLOCK_TAI.
+ * @conv_aux_valid:	The conversion parameter structure contains valid values.
+ * @conv_aux:		Conversion parameters to CLOCK_AUX.
  */
 struct tk_clock_offsets {
 	union {
 		struct {
 			u32	clock_was_set_seq;
+			u32	clock_aux_conv_seq;
 		};
 		u64		clock_seq;
 	};
 	ktime_t			offs_real;
 	ktime_t			offs_boot;
 	ktime_t			offs_tai;
+	DECLARE_BITMAP(conv_aux_valid, __TK_POSSIBLE_AUX_CLOCKS);
+	struct tk_aux_mono_conv	conv_aux[__TK_POSSIBLE_AUX_CLOCKS];
 };
 
 #endif /* _LINUX_TIMEKEEPING_TYPES_H */
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 167c0e29e9f8..5f4c707e2dc0 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -151,6 +151,7 @@ static inline struct tk_data *aux_get_tk_data(clockid_t id);
 
 #define TK_AUX_MONO_CONV_SHIFT			26
 #define TK_AUX_MONO_CONV_MAX_DELTA_NS		(180LL * NSEC_PER_SEC)
+#define TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS	25
 
 static inline u32 tk_aux_calc_conv_mult(u32 this_mult, u32 other_mult)
 {
@@ -262,6 +263,84 @@ ktime_t ktime_aux_to_mono(const struct tk_aux_mono_conv *c, ktime_t aux)
 }
 EXPORT_SYMBOL_FOR_TIME_TEST(ktime_aux_to_mono);
 
+static __always_inline u64 tk_clock_read(const struct tk_read_base *tkr);
+static __always_inline u64 timekeeping_cycles_to_ns(const struct tk_read_base *tkr, u64 cycles);
+
+static void tk_aux_update_core_mono_conv(struct timekeeper *aux_tk, bool clock_was_set)
+{
+	struct tk_aux_mono_conv *mono_conv, updated_mono_conv;
+	const struct timekeeper *core_tk;
+	bool clock_valid, do_update;
+	ktime_t mono_base, aux_base;
+	ktime_t mono_now, aux_now;
+	u64 mono_nsecs, aux_nsecs;
+	u32 mono_mult, aux_mult;
+	ktime_t deviation;
+	u64 cycles;
+
+	lockdep_assert_held(&tk_core_lock);
+
+	core_tk = &tk_core.shadow_timekeeper;
+	mono_conv = &tk_offsets.conv_aux[aux_tk->id - TIMEKEEPER_AUX_FIRST];
+
+	/* Both timekeepers are guaranteed to use the same clocksource. */
+	cycles = tk_clock_read(&core_tk->tkr_mono);
+
+	/* Take synchronized current monotonic and auxiliary timestamps. */
+	mono_base = core_tk->tkr_mono.base;
+	mono_nsecs = timekeeping_cycles_to_ns(&core_tk->tkr_mono, cycles);
+	mono_now = ktime_add_ns(mono_base, mono_nsecs);
+	mono_mult = core_tk->tkr_mono.mult;
+
+	aux_base = ktime_add(aux_tk->tkr_mono.base, aux_tk->offs_aux);
+	aux_nsecs = timekeeping_cycles_to_ns(&aux_tk->tkr_mono, cycles);
+	aux_now = ktime_add_ns(aux_base, aux_nsecs);
+	aux_mult = aux_tk->tkr_mono.mult;
+
+	if (clock_was_set) {
+		/* When the clock was set or enabled, the existing parameters are wrong. */
+		do_update = true;
+
+	} else if (ktime_sub(mono_now, mono_conv->mono_base) > TK_AUX_MONO_CONV_MAX_DELTA_NS / 2) {
+		/*
+		 * The conversions are only accurate in a limited range around mono_base.
+		 * Make sure the base time is not too old for this to become an issue.
+		 * Checking this for the monotonic clock delta is sufficient,
+		 * as the auxiliary clock delta can not be much larger.
+		 */
+		do_update = true;
+
+	} else {
+		/*
+		 * The scaled math used in the conversion of the timestamp deltas is imprecise.
+		 * For larger deltas the error also becomes larger. To avoid the errors becoming
+		 * observable for the user, update the conversion parameters when the deviation
+		 * becomes too big.
+		 */
+		deviation = ktime_sub(ktime_mono_to_aux(mono_conv, mono_now), aux_now);
+		do_update = abs(deviation) >= TK_AUX_UPDATE_DEVIATION_THRESHOLD_NS;
+	}
+
+	if (!do_update)
+		return;
+
+	clock_valid = aux_tk->clock_valid;
+
+	if (clock_valid) {
+		updated_mono_conv = *mono_conv;
+		/* Perform the divisions outside of the tk_core.seq critical section. */
+		tk_aux_capture_mono_conv(&updated_mono_conv,
+					 mono_now, mono_mult, aux_now, aux_mult);
+	}
+
+	write_seqcount_begin(&tk_core.seq);
+	tk_offsets.clock_aux_conv_seq++;
+	__assign_bit(aux_tk->id - TIMEKEEPER_AUX_FIRST, tk_offsets.conv_aux_valid, clock_valid);
+	if (clock_valid)
+		*mono_conv = updated_mono_conv;
+	write_seqcount_end(&tk_core.seq);
+}
+
 #else
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
 {
@@ -272,6 +351,10 @@ static inline struct tk_data *aux_get_tk_data(clockid_t id)
 {
 	return NULL;
 }
+
+static inline void tk_aux_update_core_mono_conv(const struct timekeeper *tk, bool clock_was_set)
+{
+}
 #endif
 
 static inline void tk_update_aux_offs(struct timekeeper *tk, ktime_t offs)
@@ -1076,6 +1159,7 @@ static void timekeeping_update_from_shadow(struct tk_data *tkd, unsigned int act
 		tk_offsets.offs_tai = tk->offs_tai;
 	} else {
 		vdso_time_update_aux(tk);
+		tk_aux_update_core_mono_conv(tk, action & TK_CLOCK_WAS_SET);
 	}
 
 	if (action & TK_CLOCK_WAS_SET)
@@ -3235,7 +3319,7 @@ void do_timer(unsigned long ticks)
  *
  * Returns current monotonic time and updates the offsets if the sequence
  * numbers in @tko and tk_offsets differ. The latter are updated when the clock
- * was set.
+ * was set or when the AUX clock conversion parameters have changed.
  *
  * Called from hrtimer_interrupt() or retrigger_next_event()
  */

-- 
2.56.1

