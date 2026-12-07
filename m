Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659894;
	b=eaN4jpPEFZ1IxUMw4HTEsmBKs/C2QRvQkD3gUN38SedSoj+3UowehjnxWaP2iJU1c2WD
	 +KzhXNGfz6T9Kp0vLjIW70xtmzIPcIPezitn6R0VMUhx37clI1QCzDR935pCs5l5g1pax
	 GTsMCHYdlXKOT/LKNF4wABC90QTZ4kUPjAj7OvsrWRwK4iaEzElcLDyEZN/+rYW9sL1LU
	 HiFqelU57D/tWqp3IOkuXLYfA+DgADw7pBdLRHYlaekM3DG2WsHlSWbUhXzOI/vGoizhf
	 vHIOYg4Pml9jyOKJwS7kANmiPcRG4jONC/BfIv5379ordg6yXyxXAQrvLSNHnINjJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659894;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=vHHFTWcQaH0MCjTayPh3eBZqVMOpvrFwc+OOzsqVDyE=;
	b=sSnmc41u/Oek9FDRUBOyGHI7t2rDm5gRfDcvoF0N/UtV2EgvNHVBQtwHhsDI3ZpvV0vE
	 VRap4bSHTXndOw2DtkBffys2D3Tk14LIQQfLTH3YkwHtyZvb6FSF78xMv9ok5uN/5PgOg
	 tem55elA98T+OMrG9eWeSmSkRUKfF262sIa6TPj1UUBnZ8b9aKPFMXNBiQGSjSebHF4A/
	 wPpM1sUy74s2OrClrnc/3CIlQyhnyyyvWT8tOgrJJr27wl+kT9amuNNSH3yAP7uht8PaB
	 xHlfLQPijChSNRRhv5dgaaHlSBtBgDdg9ZrJbCr6sGExuTBD0czUyJEr1kiHLikUyhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ulNlevki;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QDvwJpnA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B3D606A6B3;
	Mon,  7 Dec 2026 16:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B3D606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ulNlevki;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QDvwJpnA
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659890;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vHHFTWcQaH0MCjTayPh3eBZqVMOpvrFwc+OOzsqVDyE=;
	b=ulNlevkiNk8c34dOqAE813AFn+DiMK4ZtqvVDWIypdLvj1fEFriXPDosU1qmpSuCoZ+9oW
	jLdJCgXezdnFhL6eEGNEQHKX1YzwopQhAk3pXrkMqjZxlG9hD470Fmknzn4uewyiD74IH0
	SEQjFly3swhSLg4iGDgQi8t8JHs3FA+M2cgcvYA8aBJnbru2YgJYZhKkZ9F1JbJoOYCPwI
	+laY49WCnP64Ek3X/dwclhrB6l1gIkl+NCt3RMdQklzZMLSzGqDVWogbqT51OXrDbI6sBj
	dc1Ki4HaWKDXLTv7l5BQbOMwdmeazqfXjsAjrTrKMM/bSYUiT3MYmbq9BZrbtQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659890;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vHHFTWcQaH0MCjTayPh3eBZqVMOpvrFwc+OOzsqVDyE=;
	b=QDvwJpnArCGORrjcf03RMv2gdtnOta7UVX7bquo3MdTBWkSPTYg0W+2OqPG6FDnR96gBTK
	OOnNMsb0rhp70KBw==
Date: Mon, 07 Dec 2026 17:10:15 +0100
Subject: [PATCH 14/40] timekeeping: Add facilities to convert between
 monotonic and auxiliary clock timestamps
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
Message-Id: <20261207-auxclock-nanosleep-v1-14-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=10489;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=MyzhlDcTRflFeb4Ab8IpfBq3N8pjGFmoZIlqPWbtmSY=;
 b=b1WyC9KzwzyihfbmdVWEf7sLcd0TuExSrtYO60rAJv2atVWJIOUlU4PI0N5GRoz82ovDRGZUK
 skVagUiLEhiDB38Gfk57HSAYhZrJfbUDRsJDxyBfxRBOeSgSNW2YQBQ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

To support hrtimers for auxiliary clocks, the hrtimer subsystem needs to
convert back and forth between monotonic and auxiliary clock timestamps.
As auxiliary clocks can run at a different rate than the monotonic one,
as simple offset is not sufficient to express this.

Add the necessary infrastructure to convert between the different
clocks based on scaled math.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/timekeeping_types.h |  21 +++++
 kernel/time/timekeeping.c         | 186 ++++++++++++++++++++++++++++++++++++++
 kernel/time/timekeeping.h         |   3 +
 3 files changed, 210 insertions(+)

diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeeping_types.h
index 192172a12949..25d40839a073 100644
--- a/include/linux/timekeeping_types.h
+++ b/include/linux/timekeeping_types.h
@@ -4,6 +4,27 @@
 
 #include <linux/types.h>
 
+/**
+ * struct tk_aux_mono_conv - Conversion parameters between CLOCK_AUX and CLOCK_MONOTONIC
+ * @mono_base:			Timestamp of CLOCK_MONOTONIC when the parameters were captured.
+ * @aux_base:			Timestamp of CLOCK_AUX when the parameters were captured.
+ * @mono_mult:			Clocksource multiplicator of CLOCK_MONOTONIC.
+ * @aux_mult:			Clocksource multiplicator of CLOCK_AUX.
+ * @mono_to_aux_conv_mult:	CLOCK_MONOTONIC to CLOCK_AUX conversion multiplicator.
+ *				Use together with %TK_AUX_MONO_CONV_SHIFT.
+ * @aux_to_mono_conv_mult:	Inverse of @mono_to_aux_conv_mult.
+ *
+ * See the comment on tk_aux_capture_mono_conv() for details.
+ */
+struct tk_aux_mono_conv {
+	ktime_t mono_base;
+	ktime_t aux_base;
+	u32     mono_mult;
+	u32     aux_mult;
+	u32	mono_to_aux_conv_mult;
+	u32	aux_to_mono_conv_mult;
+};
+
 /**
  * struct tk_clock_offsets - clock offsets to CLOCK_MONOTONIC
  * @clock_was_set_seq:	Sequence counter for clock updates.
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 8421502cde34..328b3f17a768 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -71,6 +71,192 @@ static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
 }
 
 static inline struct tk_data *aux_get_tk_data(clockid_t id);
+
+/*
+ * We need to convert between auxiliary and monotonic clock timestamps.
+ *
+ * ktime_mono_to_aux() and ktime_aux_before_mono_and_convert() utilize conversion
+ * factors for converting from one clock to another. These conversion factors are
+ * updated periodically and are based on a common base time stamp derived
+ * from a clocksource readout:
+ *
+ *     cs_base	   = read_clock()
+ *     mono_base_ns  = tk_cs_to_ns(MONO, cs_base)
+ *     aux_base_ns   = tk_cs_to_ns(AUX, cs_base)
+ *
+ * The progression of the clocks relative to the base time is determined
+ * by their conversion factors, which are constant for a given conversion
+ * period:
+ *
+ *     cs_delta = read_clock() - cs_base
+ *     delta_mono_ns = cs_delta * fMONO
+ *     delta_aux_ns  = cs_delta * fAUX
+ *
+ * Ergo:
+ *
+ *     delta_mono_ns - delta_aux_ns = cs_delta * (fMONO - fAUX)
+ *
+ * Substituting cs_delta yields:
+ *                                                    fMONO - fAUX
+ *     delta_mono_ns - delta_aux_ns = delta_mono_ns * ------------
+ *                                                       fMONO
+ * Resolving to delta_aux_ns:
+ *                                                    fMONO - fAUX
+ *     delta_aux_ns = delta_mono_ns - delta_mono_ns * ------------
+ *                                                       fMONO
+ * Which simplifies to:
+ *                                    fAUX
+ *     delta_aux_ns = delta_mono_ns * -----
+ *                                    fMONO
+ *
+ * So a MONOTONIC time value can be converted to an AUX time value by:
+ *
+ *                                                 fAUX
+ *     aux_ts = aux_base + (mono_ts - mono_base) * -----
+ *                                                 fMONO
+ * The opposite conversion is:
+ *                                                 fMONO
+ *     mono_ts = mono_base + (aux_ts - aux_base) * -----
+ *                                                 fAUX
+ *
+ * To avoid expensive divisions and overflow problems in the multiplication,
+ * the ratios are converted to scaled math. As both factors are guaranteed to have the
+ * same scaled math shift value the ratio is the ratio of the scaled math multipliers:
+ *
+ *     conv_mult_aux = (AUX_mult << conv_shift) / MONO_mult
+ *     conv_mult_mono = (MONO_mult << conv_shift) / AUX_mult
+ *
+ * The actual conversions become:
+ *
+ *     aux_ts = aux_base + (((mono_ts - mono_base) * conv_mult_aux) >> conv_shift)
+ *     mono_ts = mono_base + (((aux_ts - aux_base) * conv_mult_mono) >> conv_shift)
+ *
+ * The multiplicators of both the auxiliary and monotonic clock are guaranteed to be
+ * within +-11% of their shared nominal value. So the maximum factor is 1.11 / 0.89 = ~1.247.
+ * We use 1.5 instead for ease of use and to include a safety margin.
+ * The value of conv_shift can be chosen freely, balancing between the covered
+ * range of input values without overflow and the accuracy of the conversion.
+ * The static worst-case bounds avoid the need to recompute any bounds at runtime.
+ *
+ * For the chosen shift value of 26, this gives the following bounds:
+ *
+ * conv_mult_max = 1.5 << 26 = 0x6000000
+ * conv_range_max = (U64_MAX ns) / conv_mult_max = ~183s
+ * conv_error = 1 / (1 << 24) = ~1.4e-8
+ * conv_range_max_error = ~2.7us
+ *
+ * Increasing the shift value by one halves conv_range_max and conv_error
+ * and quarters conv_range_max_error.
+ */
+
+#define TK_AUX_MONO_CONV_SHIFT			26
+#define TK_AUX_MONO_CONV_MAX_DELTA_NS		(180LL * NSEC_PER_SEC)
+
+static inline u32 tk_aux_calc_conv_mult(u32 this_mult, u32 other_mult)
+{
+	return div_u64(((u64)1 << TK_AUX_MONO_CONV_SHIFT) * other_mult, this_mult);
+}
+
+static inline
+void tk_aux_capture_mono_conv(struct tk_aux_mono_conv *conv,
+			      ktime_t mono_now, u32 mono_mult,
+			      ktime_t aux_now, u32 aux_mult)
+{
+	conv->mono_base = mono_now;
+	conv->aux_base = aux_now;
+
+	if (mono_mult != conv->mono_mult || aux_mult != conv->aux_mult) {
+		conv->aux_to_mono_conv_mult = tk_aux_calc_conv_mult(aux_mult, mono_mult);
+		conv->mono_to_aux_conv_mult = tk_aux_calc_conv_mult(mono_mult, aux_mult);
+
+		conv->mono_mult = mono_mult;
+		conv->aux_mult = aux_mult;
+	}
+}
+
+static __always_inline
+u64 tk_aux_mono_conv_mul_shr_ns(u64 delta, u32 conv_mult)
+{
+	lockdep_assert(delta <= TK_AUX_MONO_CONV_MAX_DELTA_NS);
+
+	return (delta * conv_mult) >> TK_AUX_MONO_CONV_SHIFT;
+}
+
+static __always_inline
+ktime_t tk_aux_mono_conv_mul_shr_ktime(ktime_t delta, u32 conv_mult)
+{
+	if (delta >= 0)
+		return tk_aux_mono_conv_mul_shr_ns(delta, conv_mult);
+
+	/*
+	 * The converted time is expected to be rounded down due to the scaled math.
+	 * Due to the negation, a rounded down value will now be effectively rounded up.
+	 * Correct for this by subtracting 1.
+	 */
+	return -tk_aux_mono_conv_mul_shr_ns(-delta, conv_mult) - 1;
+}
+
+/**
+ * ktime_mono_to_aux() - Convert a monotonic timestamp to an auxiliary clock one.
+ * @c:		Conversion parameters.
+ * @mono:	Timestamp of the monotonic clock to convert.
+ *
+ * Return: The time of the auxiliary clock at @mono.
+ *
+ * Only values around the current time can be converted. This is defined by the interval
+ * [c->mono_base - %TK_AUX_MONO_CONV_MAX_DELTA_NS, c->mono_base + %TK_AUX_MONO_CONV_MAX_DELTA_NS].
+ * Other input values produce undefined results.
+ */
+ktime_t ktime_mono_to_aux(const struct tk_aux_mono_conv *c, ktime_t mono)
+{
+	ktime_t aux_delta, mono_delta;
+
+	mono_delta = ktime_sub(mono, c->mono_base);
+
+	lockdep_assert(mono_delta >= -TK_AUX_MONO_CONV_MAX_DELTA_NS);
+	lockdep_assert(mono_delta <= TK_AUX_MONO_CONV_MAX_DELTA_NS);
+
+	aux_delta = tk_aux_mono_conv_mul_shr_ktime(mono_delta, c->mono_to_aux_conv_mult);
+
+	return ktime_add(c->aux_base, aux_delta);
+}
+
+/**
+ * ktime_aux_to_mono() - Convert an auxiliary clock timestamp to a monotonic clock one.
+ * @c:		Conversion parameters.
+ * @aux:	Timestamp of the auxiliary clock to convert.
+ *
+ * Return: The time of the monotonic clock at @aux.
+ *
+ * Only values around the current time can be converted accurately. This is defined by the interval
+ * [c->aux_base - %TK_AUX_MONO_CONV_MAX_DELTA_NS, c->aux_base + %TK_AUX_MONO_CONV_MAX_DELTA_NS].
+ * Other input values are clamped.
+ */
+ktime_t ktime_aux_to_mono(const struct tk_aux_mono_conv *c, ktime_t aux)
+{
+	ktime_t aux_delta, mono_delta;
+
+	aux_delta = ktime_sub(aux, c->aux_base);
+
+	/*
+	 * Clamp to avoid overflows in the scaled math multiplication and not
+	 * having to fall back to a slow mul_u64_u32_shr() fallback.
+	 *
+	 * This works for the lower bound as for the hrtimer subsystem timers the exact expiration
+	 * in the past does not matter. Only the order in the timerqueue needs to be consistent.
+	 *
+	 * The upper cutoff might introduce spurious wakeups if no other timer fires before the
+	 * upper bound. But this is unlikely, can only happen on NOHZ cpus, only affects CPUs
+	 * running auxiliary clock timers and is still preferable to expensive conversions all
+	 * over the hrtimer subsystem.
+	 */
+	aux_delta = clamp(aux_delta, -TK_AUX_MONO_CONV_MAX_DELTA_NS, TK_AUX_MONO_CONV_MAX_DELTA_NS);
+
+	mono_delta = tk_aux_mono_conv_mul_shr_ktime(aux_delta, c->aux_to_mono_conv_mult);
+
+	return ktime_add(c->mono_base, mono_delta);
+}
+
 #else
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
 {
diff --git a/kernel/time/timekeeping.h b/kernel/time/timekeeping.h
index f85053cec3f4..936e189fd1dd 100644
--- a/kernel/time/timekeeping.h
+++ b/kernel/time/timekeeping.h
@@ -11,6 +11,9 @@ extern ktime_t ktime_get_update_offsets_now(struct tk_clock_offsets *tko);
 
 bool ktime_expiry_to_cycles(enum clocksource_ids id, ktime_t expires_ns, u64 *cycles);
 
+ktime_t ktime_mono_to_aux(const struct tk_aux_mono_conv *c, ktime_t mono);
+ktime_t ktime_aux_to_mono(const struct tk_aux_mono_conv *c, ktime_t aux);
+
 extern int timekeeping_valid_for_hres(void);
 extern u64 timekeeping_max_deferment(void);
 extern void timekeeping_warp_clock(void);

-- 
2.56.1

