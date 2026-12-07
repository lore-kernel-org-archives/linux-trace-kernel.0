Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659896;
	b=gnRRU9OabmFWRv2Zy6u0PZsnXPPQy10ML9j7akkNwjrV+ct9LmXaAqgWojHR7EYiMAS1
	 QcOycmlbDwN1a1ZnLFbWGBXTnOMbBnwxiUZjVC3RDBsTXSVSunkytgBoHUbnAVOZf/OC2
	 9qHhMtlhX1ldBfd2FrRM3iOlxu+EHwhYpXoQ4tEM5w4PKeYUZe5k4um8PpWKdlY5Aa++l
	 bkf2BM59rN8R9iMqnwxm/4tJoc1/QmCNNHcfL5Lw/5QmtiCpP0+QYpKoFs4olSE2+OB9k
	 RgqCqSXP7sxBGxNJOYjKq0JFqBgMEeuMBSQh8X1oKmNg9RPjkrU/766PaNnvdSl9dWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659896;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=BxZcAMTc+3oMkDTCiu80y2W54AbHHeQPTQGCCXov/kg=;
	b=jk/h38mw+52OhB3Fu8qd+g+903bexlx5jwGm90u+/Dmisv2IIUCwL8Y6DOzlSlI/IVP7
	 nilJtrxNBn70DBG2Yd8l2vunTBS9w0GaLZ/H6ocPWDb7LPwBLJ/AHocTSF+WQ/0i94Ska
	 zOtAQEx2cKHNvVi2yPEoBjRAAIwhbgnhTsfpsRefd5akxqIPlHxEyR45cYtaEibk6lv8I
	 VMJRGDRPyeRMoiluJjxBC/jnfb4Mjf1kTIakxIXVtwtt8kHVsCCOvoKPN10RfkAlN+dOJ
	 S5iUDxaeZpryLfeHLvv7ltVP51y2umIFGjWktf3VVv8tvNPqTt3OPqjYpo5qkPePsIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H593Na5C;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LDC+YlLy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578F1607399E;
	Mon,  7 Dec 2026 16:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578F1607399E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H593Na5C;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LDC+YlLy
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BxZcAMTc+3oMkDTCiu80y2W54AbHHeQPTQGCCXov/kg=;
	b=H593Na5CznE1uwykaF22GnWQcvxEJnJ86o11RHsN3eVaxi5316tg6FK6ysKr+3+FhcUjt4
	GHUALdb7joxfugFFf76j60NleguLI8qqsf1ELiWu+KQa+vBXvei9Yu0eKEY7jg5QB5lMKT
	f1SqTXCQYY3oj3/TwI8ZoQiiV/VlIk8x8UDtE0BVhhjOegJKmWsnUip6RZ2UEIszE0y4ts
	RFgmTydLjB1cBvY9FB6Wg9ORo7m9K/wzKuoRf5E5meADlcqv/ebEr277VS45NP8K+2WLTY
	vxaJremZVSz6y3K2j01O/OaHsAkiQXR+1kPpSp+9koA0NLeVBIy0ZPOF6u2UbA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BxZcAMTc+3oMkDTCiu80y2W54AbHHeQPTQGCCXov/kg=;
	b=LDC+YlLytESddb1LXqdPuQQKi4Y4BasAatRDLQOH0sqJM+hVbHXJdPHPTBjWDRI+ApAv/F
	z8O35R3daiaQGZCw==
Date: Mon, 07 Dec 2026 17:10:20 +0100
Subject: [PATCH 19/40] timekeeping: Update the auxiliary to monotonic clock
 conversion parameters on frequency change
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
Message-Id: <20261207-auxclock-nanosleep-v1-19-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=2851;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=Wz+Uo0tJj8uzisTDXtIZZto8JwZh7yJOWXlMKgVKmZ4=;
 b=QBtpPl9IYtLagkHSffeVawv2G6jAyDXbW97cn3XX8x5Dgou78KgnAEoe02wltQr1wQj1SqAZ1
 ja08UfBu3r6BsICFI7ESgqSFpr8wpK3LMrp1mTd+vNjw5TP/BAMKc7Z
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Changes to the multipliers of either the core monotonic or auxiliary
clocks need to be reflected in the conversion parameters. Otherwise the
conversion will produce incorrect results.

Add a (pseudo-) sequence number which can detect if either timekeeper had
its multipliers updated. In that case also recalculate the conversion
parameters.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/timekeeper_internal.h | 2 ++
 kernel/time/timekeeping.c           | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/include/linux/timekeeper_internal.h b/include/linux/timekeeper_internal.h
index 4f3a30a10603..098d6f15a442 100644
--- a/include/linux/timekeeper_internal.h
+++ b/include/linux/timekeeper_internal.h
@@ -109,6 +109,7 @@ struct tk_read_base {
  *				clocksource's integer @cycle_interval (upscaled).
  * @skip_second_overflow:	Flag used to avoid updating NTP twice with same second
  * @tai_offset:			The current UTC to TAI offset in seconds
+ * @mult_was_set_seq:		The sequence number of multiplier changes
  *
  * Note: For timespec(64) based interfaces wall_to_monotonic is what
  * we need to add to xtime (or xtime corrected for sub jiffy times)
@@ -198,6 +199,7 @@ struct timekeeper {
 	u32			skip_second_overflow;
 	s64			skew_delta;
 	s32			tai_offset;
+	u32			mult_was_set_seq;
 };
 
 #endif /* _LINUX_TIMEKEEPER_INTERNAL_H */
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 06e3e515c277..5935ed69fe85 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -310,6 +310,11 @@ static void tk_aux_update_core_mono_conv(struct timekeeper *aux_tk, bool clock_w
 		 */
 		do_update = true;
 
+	} else if (aux_tk->mult_was_set_seq != core_tk->mult_was_set_seq) {
+		/* The core or auxiliary timekeeper had its multiplier changed explicitly. */
+		do_update = true;
+		aux_tk->mult_was_set_seq = core_tk->mult_was_set_seq;
+
 	} else {
 		/*
 		 * The scaled math used in the conversion of the timestamp deltas is imprecise.
@@ -3530,6 +3535,8 @@ static int __do_adjtimex(struct tk_data *tkd, struct __kernel_timex *txc,
 		if (!aux_clock)
 			tick_nohz_claim_do_timer();
 		result->clock_set |= __timekeeping_advance(tkd, TK_ADV_FREQ);
+		if (IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS))
+			tks->mult_was_set_seq++;
 	}
 
 	return ret;
@@ -3793,6 +3800,8 @@ static void aux_clock_enable(clockid_t id)
 	aux_tks->id = aux_tkd->timekeeper.id;
 	/* Setup the timekeeper based on the current system clocksource */
 	tk_setup_internals(aux_tks, tkr_raw->clock);
+	/* Reset to the core timekeeper sequence value */
+	aux_tks->mult_was_set_seq = tk_core.shadow_timekeeper.mult_was_set_seq;
 
 	/* Mark it valid and set it live */
 	aux_tks->clock_valid = true;

-- 
2.56.1

