Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659888;
	b=WcuU9957TFM7F+8Hc/lMweQ/6FYUd1GCuil1bzd/ImcDTpHOmFeq8Fv6JAlwXMbnapss
	 +FWTZTq4FLkGVO9P0vM3X1kw7TZIv9UjO6xmm+l9TSOhGV2Og664IhiQjlfppPP64FrvQ
	 a963hs9laFhanxvKyGgMmZqbv6adoysi80lFye47UQIF817vb7p0gzSnsbarZU1+GV5CU
	 OPtSQVSzBmrK6he/qBJ1bsB6c5EZKivxL3cTSRkYT+XXGFv2SmrJsxy9pvrTvWtDAgZIx
	 EusUQ42/eTjJFzC4El70+0yOwA60dyGL2Qfak9xtJMAAT6kLpDfFEEHGGeZAV6iS/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659888;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=WZ8UPgd+wSX5fjXmjPKlzKjz6b6rAohn6t8BWXrurK4=;
	b=gYkjFcTX3qu3v4g+nRTQqxPyNWO53urDRoASbGWhPyDjgmWjnXv5MlC4Mmq8EWE4wHTX
	 6oZxc5ng2lWxABaXnDcPB5gbsO9pMaajmJrWHifVB/jKhX3/aopCJEq9I+uHOpyKqdly8
	 A/puZdpQso0RUtik7mlRfIf62OohySO7jdrRPjAUnfkNw/6rAhT7HKy8UsVEgInQ6+gDK
	 6cq36fjprR4HxxBnMR/LnhwueWqd0xno35+vmzn3GLAplwmRsFOFCsMWogFr0PBgaDRel
	 wC9FTsn5psf18Mb/XsqdPbv/4GCr3Rx+Xd8cUT6lLTvgJ6Pb8NWgrYR5VpfNrjF7d7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rudMzhoc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UKVOGaw9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB4D60A263B;
	Mon,  7 Dec 2026 16:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB4D60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rudMzhoc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UKVOGaw9
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659885;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WZ8UPgd+wSX5fjXmjPKlzKjz6b6rAohn6t8BWXrurK4=;
	b=rudMzhocuIDJWHNe/UZ1y9dcvBWh4BDl4pMZBgZQfntjHnVkNG8Wno5z5/5pi/4J6tiGNE
	Kl8r/c9wcVAsFxXaiIlM3U3qLWXEkO8xouM1q6e7j9yp1i2sJ3BYyt5drs3wCv19xYuds1
	dVXtQELLwtGGf33T3UTlB8og4Ky9o84TsG/l5jRy+eukytWZglpZM4NQ6J2h0gQ5jKAIvN
	8Uh8QFbwGS3aCHiQTjiW/4zZ38zgqEgfTgAV00m3TQ7lYlW9pWTT7qjZDilmuwOdZbCLas
	DV40T/7rnfHJjtdl2Ujsjv4KB/O7ok1IaoJG1WkNM7GXQnNrhii/D0/Y6I5WNw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659885;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WZ8UPgd+wSX5fjXmjPKlzKjz6b6rAohn6t8BWXrurK4=;
	b=UKVOGaw9b0DT3qgexfYC8FcklbBB7p47rrLinlG4iI2/cngzAVtfLWpOQNJ+gHDzhIptQV
	Ju/ob+kGzOxiRbDw==
Date: Mon, 07 Dec 2026 17:10:09 +0100
Subject: [PATCH 08/40] timekeeping: Introduce a struct for clock offsets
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
Message-Id: <20261207-auxclock-nanosleep-v1-8-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=6281;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=HSYkuSUBiT4PNr3+vDOoq7KNhtALEGkIm7zhmw4nQgk=;
 b=u8BYEnYM7jWTSahWxIm5wQxtjZnwCwDB3E05k48+K14HnDotQfu/FpyQbyOtblXMSn2nIkQvK
 WJ+5IesPBN4BKfFlvvW0mzes3qgZ2wP28gSx/zNu5FpQszFgeju1bA3
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The timekeeping and hrtimer subsystems pass around and store clock
offsets from the monotonic clock to the other clocks in various places.
With the introduction of hrtimers for auxiliary clocks and through some
upcoming refactorings, more will be added.

Introduce a struct to hold these offsets and use it in
ktime_get_update_offsets_now().

For now this requires some additional data copies in hrtimer_update_base().
These will go away with later refactorings.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 MAINTAINERS                       |  1 +
 include/linux/timekeeping_types.h | 19 +++++++++++++++++++
 kernel/time/hrtimer.c             | 22 ++++++++++++++--------
 kernel/time/timekeeping.c         | 15 ++++++---------
 kernel/time/timekeeping.h         |  8 ++++----
 5 files changed, 44 insertions(+), 21 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..ef346ed490cf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28196,6 +28196,7 @@ F:	include/linux/clocksource.h
 F:	include/linux/time.h
 F:	include/linux/timekeeper_internal.h
 F:	include/linux/timekeeping.h
+F:	include/linux/timekeeping_types.h
 F:	include/linux/timex.h
 F:	include/uapi/linux/time.h
 F:	include/uapi/linux/timex.h
diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeeping_types.h
new file mode 100644
index 000000000000..273ab4492180
--- /dev/null
+++ b/include/linux/timekeeping_types.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_TIMEKEEPING_TYPES_H
+#define _LINUX_TIMEKEEPING_TYPES_H
+
+#include <linux/types.h>
+
+/**
+ * struct tk_clock_offsets - clock offsets to CLOCK_MONOTONIC
+ * @offs_real:		Offset to CLOCK_REALTIME.
+ * @offs_boot:		Offset to CLOCK_BOOTTIME.
+ * @offs_tai:		Offset to CLOCK_TAI.
+ */
+struct tk_clock_offsets {
+	ktime_t			offs_real;
+	ktime_t			offs_boot;
+	ktime_t			offs_tai;
+};
+
+#endif /* _LINUX_TIMEKEEPING_TYPES_H */
diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 2e8623265a1b..d1a7e3cfeb99 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -684,16 +684,22 @@ static inline ktime_t hrtimer_update_base(struct hrtimer_cpu_base *base)
 {
 	lockdep_assert_held(&base->lock);
 
-	ktime_t *offs_real = &base->clock_base[HRTIMER_BASE_REALTIME]._offset;
-	ktime_t *offs_boot = &base->clock_base[HRTIMER_BASE_BOOTTIME]._offset;
-	ktime_t *offs_tai = &base->clock_base[HRTIMER_BASE_TAI]._offset;
+	struct tk_clock_offsets offsets = {
+		.offs_real = base->clock_base[HRTIMER_BASE_REALTIME]._offset,
+		.offs_boot = base->clock_base[HRTIMER_BASE_BOOTTIME]._offset,
+		.offs_tai = base->clock_base[HRTIMER_BASE_TAI]._offset,
+	};
 
-	ktime_t now = ktime_get_update_offsets_now(&base->clock_was_set_seq, offs_real,
-						   offs_boot, offs_tai);
+	ktime_t now = ktime_get_update_offsets_now(&base->clock_was_set_seq, &offsets);
 
-	base->clock_base[HRTIMER_BASE_REALTIME_SOFT]._offset = *offs_real;
-	base->clock_base[HRTIMER_BASE_BOOTTIME_SOFT]._offset = *offs_boot;
-	base->clock_base[HRTIMER_BASE_TAI_SOFT]._offset = *offs_tai;
+	base->clock_base[HRTIMER_BASE_REALTIME]._offset = offsets.offs_real;
+	base->clock_base[HRTIMER_BASE_REALTIME_SOFT]._offset = offsets.offs_real;
+
+	base->clock_base[HRTIMER_BASE_BOOTTIME]._offset = offsets.offs_boot;
+	base->clock_base[HRTIMER_BASE_BOOTTIME_SOFT]._offset = offsets.offs_boot;
+
+	base->clock_base[HRTIMER_BASE_TAI]._offset = offsets.offs_tai;
+	base->clock_base[HRTIMER_BASE_TAI_SOFT]._offset = offsets.offs_tai;
 
 	return now;
 }
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index e4457818f239..18948425d1ff 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3034,9 +3034,7 @@ void do_timer(unsigned long ticks)
 /**
  * ktime_get_update_offsets_now - hrtimer helper
  * @cwsseq:	pointer to check and store the clock was set sequence number
- * @offs_real:	pointer to storage for monotonic -> realtime offset
- * @offs_boot:	pointer to storage for monotonic -> boottime offset
- * @offs_tai:	pointer to storage for monotonic -> clock tai offset
+ * @tko:	Pointer to a timekeeper offset struct to store the offsets
  *
  * Returns current monotonic time and updates the offsets if the
  * sequence number in @cwsseq and timekeeper.clock_was_set_seq are
@@ -3044,8 +3042,7 @@ void do_timer(unsigned long ticks)
  *
  * Called from hrtimer_interrupt() or retrigger_next_event()
  */
-ktime_t ktime_get_update_offsets_now(u32 *cwsseq, ktime_t *offs_real,
-				     ktime_t *offs_boot, ktime_t *offs_tai)
+ktime_t ktime_get_update_offsets_now(u32 *cwsseq, struct tk_clock_offsets *tko)
 {
 	struct timekeeper *tk = &tk_core.timekeeper;
 	u32 cwsseq_orig = *cwsseq;
@@ -3062,14 +3059,14 @@ ktime_t ktime_get_update_offsets_now(u32 *cwsseq, ktime_t *offs_real,
 
 		if (cwsseq_orig != tk->clock_was_set_seq) {
 			*cwsseq = tk->clock_was_set_seq;
-			*offs_real = tk->offs_real;
-			*offs_boot = tk->offs_boot;
-			*offs_tai = tk->offs_tai;
+			tko->offs_real = tk->offs_real;
+			tko->offs_boot = tk->offs_boot;
+			tko->offs_tai = tk->offs_tai;
 		}
 
 		/* Handle leapsecond insertion adjustments */
 		if (unlikely(base >= tk->next_leap_ktime))
-			*offs_real = ktime_sub(tk->offs_real, ktime_set(1, 0));
+			tko->offs_real = ktime_sub(tk->offs_real, ktime_set(1, 0));
 
 	} while (read_seqcount_retry(&tk_core.seq, seq));
 
diff --git a/kernel/time/timekeeping.h b/kernel/time/timekeeping.h
index 4201f9e90813..7de3f5eac0df 100644
--- a/kernel/time/timekeeping.h
+++ b/kernel/time/timekeeping.h
@@ -1,13 +1,13 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 #ifndef _KERNEL_TIME_TIMEKEEPING_H
 #define _KERNEL_TIME_TIMEKEEPING_H
+
+#include <linux/timekeeping_types.h>
+
 /*
  * Internal interfaces for kernel/time/
  */
-extern ktime_t ktime_get_update_offsets_now(u32 *cwsseq,
-					    ktime_t *offs_real,
-					    ktime_t *offs_boot,
-					    ktime_t *offs_tai);
+extern ktime_t ktime_get_update_offsets_now(u32 *cwsseq, struct tk_clock_offsets *tko);
 
 bool ktime_expiry_to_cycles(enum clocksource_ids id, ktime_t expires_ns, u64 *cycles);
 

-- 
2.56.1

