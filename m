Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659889;
	b=BXssKF9B3AaJb4g3FdBjZjSsvubrQlQZwr0TIBo5Rlowxvo99fbgwgtDzq0f5uUgizU+
	 Az7OXWmXlq1d1wp83K47kU2vMr7W59uVPurQoVkByU42NzM2pwrdieK5X8Bte7IGddbiW
	 C3KSMfMFM1sX+9JRgVE7eA7j+/9hhGsNBJwM2pYWauEo8nYdIy/lrSKDVQHqsmouFF/H1
	 IxaEvoHbrNQN3XfHUUnvQrMEYhFmIw6gzslZTzG90vSLxRrt1sJZ77+Kl+j0lrAYgCYJF
	 v2ixAOL1eKMLtsRAkKGIZ8Q/mS5pMfF8Kg6QVbRHDGiWvo/0e+BOm+x28Vo4pR0xY8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659889;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=9EviomYFhIfG11RkJ2EiJToHMenbY5zw2aYFtS5mGUE=;
	b=ulgYCHvNIlO/Ra6r22xPsQ/YWdNMro3Ug8wsCAFm2uspTROZ8c6tnk/HMTq7GZdNOkMG
	 mpJtRG2I08kmp1A2nAa51hV7um/anH8zMKtcypWiA9P4PPtcDrmRUxFI1yr5OViTTbqWA
	 zHWSM37z8u/cRcepUxg+UvkocjqZmXn7WQXbeBZAuOYv1yhWwY0PMANi/hTNEnn/7x2oM
	 lQnnkFWsTmikqNq9Jr/6gThnHkg8n8mCsYwmByB21btfsvAJo4GGxvBusVKBZ/XysiqV2
	 1hERy1ZaW8+pAix/GORWm57UT/h4OWycOMkm9qrqe+iZS6RNKKAEvPmY2gs61PBuYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=g0Q+60OH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2NkFeSdq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467E7606A6BF;
	Mon,  7 Dec 2026 16:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467E7606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=g0Q+60OH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2NkFeSdq
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9EviomYFhIfG11RkJ2EiJToHMenbY5zw2aYFtS5mGUE=;
	b=g0Q+60OHthqLO2lshD/AqodK/8LeYLCzqnOfbwib+9fiakwcwejfsyEmungPBp38NVAlWn
	tsTVXM8+ZVCouOn0qZ3hvScza3qU2HO1juOJyiEwMgfZbE+WNkYj4/uH3AXT7IkOpDMCir
	jQYewJdpjkQcDIpc9WeHtPJlta7QAreKTZcqxSm8+33Skl4QroqFJ2HDv7PINJ7AmL0xcD
	CE7N9iJ05VlyvNCEttgK68q8PL+YZNhIHMyyXk5k6rsP5ywYVlVMdOK+NkdyVZK3LpZuyd
	JCR61lXHHzx+Lf/AgsP/iGPJfkzno2HVGEWuhTmmjVJ+n9W2y3YZyBPNo+9Ivg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9EviomYFhIfG11RkJ2EiJToHMenbY5zw2aYFtS5mGUE=;
	b=2NkFeSdqp+ArSF0R17rDnVhf1vBQqE9LkdVGB8lys+G2/PmaX1X2lMV1Fu6YwpQuPjcV9P
	hWX+MdcrVyjdUgBw==
Date: Mon, 07 Dec 2026 17:10:12 +0100
Subject: [PATCH 11/40] timekeeping: Move the clock_was_set sequence into
 tk_clock_offsets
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
Message-Id: <20261207-auxclock-nanosleep-v1-11-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=4127;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=KBrF+nNQEhcAiZXXwNpL6iWyAL3PHHvO7bkVGnkLSJ0=;
 b=4nrUyow6NL4iGtRmbC0ICoURPfy/81PS+LqCwe4bJxUGQx2xnF0NoIxomHpPPCe/w/jSAQkDR
 9gtULSNX6IEDbO8zwzOsScfO/WJ9ryEapJe4A7laxq5QSg/rWfDgnGa
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The sequence counter protects the offsets, so it makes sense to have
it close to them.

Doing so also enables some cleanups down the line.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/linux/timekeeper_internal.h |  2 --
 include/linux/timekeeping_types.h   |  2 ++
 kernel/time/timekeeping.c           | 12 ++++++------
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/linux/timekeeper_internal.h b/include/linux/timekeeper_internal.h
index 164672ccbd45..4f3a30a10603 100644
--- a/include/linux/timekeeper_internal.h
+++ b/include/linux/timekeeper_internal.h
@@ -76,7 +76,6 @@ struct tk_read_base {
  * @cs_ns_to_cyc_mult:		Multiplicator for nanoseconds to cycles conversion
  * @cs_ns_to_cyc_shift:		Shift value for nanoseconds to cycles conversion
  * @cs_ns_to_cyc_maxns:		Maximum nanoseconds to cyles conversion range
- * @clock_was_set_seq:		The sequence number of clock was set events
  * @cs_was_changed_seq:		The sequence number of clocksource change events
  * @clock_valid:		Indicator for valid clock
  * @monotonic_to_boot:		CLOCK_MONOTONIC to CLOCK_BOOTTIME offset
@@ -176,7 +175,6 @@ struct timekeeper {
 	u32			cs_ns_to_cyc_mult;
 	u32			cs_ns_to_cyc_shift;
 	u64			cs_ns_to_cyc_maxns;
-	u32			clock_was_set_seq;
 	u8			cs_was_changed_seq;
 	u8			clock_valid;
 
diff --git a/include/linux/timekeeping_types.h b/include/linux/timekeeping_types.h
index 273ab4492180..192172a12949 100644
--- a/include/linux/timekeeping_types.h
+++ b/include/linux/timekeeping_types.h
@@ -6,11 +6,13 @@
 
 /**
  * struct tk_clock_offsets - clock offsets to CLOCK_MONOTONIC
+ * @clock_was_set_seq:	Sequence counter for clock updates.
  * @offs_real:		Offset to CLOCK_REALTIME.
  * @offs_boot:		Offset to CLOCK_BOOTTIME.
  * @offs_tai:		Offset to CLOCK_TAI.
  */
 struct tk_clock_offsets {
+	u32			clock_was_set_seq;
 	ktime_t			offs_real;
 	ktime_t			offs_boot;
 	ktime_t			offs_tai;
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 22e2f7034f05..4a0ed79f3e72 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -888,7 +888,7 @@ static void timekeeping_update_from_shadow(struct tk_data *tkd, unsigned int act
 	}
 
 	if (action & TK_CLOCK_WAS_SET)
-		tk->clock_was_set_seq++;
+		tk_offsets.clock_was_set_seq++;
 
 	/*
 	 * Update the real timekeeper.
@@ -1400,7 +1400,7 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct system_time_snapshot *syst
 		systime_snapshot->hw_csid = chs.hw_csid;
 
 		systime_snapshot->cs_was_changed_seq = tk->cs_was_changed_seq;
-		systime_snapshot->clock_was_set_seq = tk->clock_was_set_seq;
+		systime_snapshot->clock_was_set_seq = tk_offsets.clock_was_set_seq;
 
 		base_sys = tk->tkr_mono.base;
 		offs_sys = *offs;
@@ -1722,7 +1722,7 @@ int get_device_system_crosststamp(int (*get_time_fn)
 		now = tk_clock_read(&tk->tkr_mono);
 		interval_start = tk->tkr_mono.cycle_last;
 		if (!timestamp_in_interval(interval_start, now, cycles)) {
-			clock_was_set_seq = tk->clock_was_set_seq;
+			clock_was_set_seq = tk_offsets.clock_was_set_seq;
 			cs_was_changed_seq = tk->cs_was_changed_seq;
 			cycles = interval_start;
 			do_interp = true;
@@ -3044,7 +3044,7 @@ void do_timer(unsigned long ticks)
  * @tko:	Pointer to a timekeeper offset struct to store the offsets
  *
  * Returns current monotonic time and updates the offsets if the
- * sequence number in @cwsseq and timekeeper.clock_was_set_seq are
+ * sequence number in @cwsseq and tk_offsets.clock_was_set_seq are
  * different.
  *
  * Called from hrtimer_interrupt() or retrigger_next_event()
@@ -3064,8 +3064,8 @@ ktime_t ktime_get_update_offsets_now(u32 *cwsseq, struct tk_clock_offsets *tko)
 		nsecs = timekeeping_get_ns(&tk->tkr_mono);
 		base = ktime_add_ns(base, nsecs);
 
-		if (cwsseq_orig != tk->clock_was_set_seq) {
-			*cwsseq = tk->clock_was_set_seq;
+		if (cwsseq_orig != tk_offsets.clock_was_set_seq) {
+			*cwsseq = tk_offsets.clock_was_set_seq;
 			*tko = tk_offsets;
 		}
 

-- 
2.56.1

