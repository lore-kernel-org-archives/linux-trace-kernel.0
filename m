Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659909;
	b=g/ia4/x6MYfVfgjpM9769cABM55yPPMgRZbKMhGqiucMs3qiz9k1ByttGITTje5t+2qA
	 aTCdWWw9IVCiGKKonf3WMuipdSzn5CpOK+dGQUE1TipjawDMlHuDxVugpB0qSsPp0Kau9
	 2J43bQwvQo8hrSUL/W+Qt0NQ1C7i3jQltnwXKQ48JhRprdwqVG79ZD1Xk3lh5QRr3ICtJ
	 BQZWfM7Mb+eTEUJ0yVhQjTpa8XQH1XMZ1TbmyhGAIKgFQpu4WMWmNFItYvuN40daZcfNe
	 oDguc8PJ+VNmwUPpt828mr57kAX3utlZ0/YvTY+D3BZTdoauMkcvPQDBrBoVlPImcjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659909;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=2XOwPf4Yt0pjeWmEQPW22U6gFjQUb/MEWvrOC5QRTLQ=;
	b=NOedvgCLSt6hGvuS9ZZU8sfuJW4jVTvpVPWqFpdWfEL4JL2IrQKDfspJXZ0m2lZrG1xa
	 D43bhrh8RFlez3T/2msSj+taXhAKxbyPs2psgX3v669a4kxPix/RmYYCPB3wtm2MqGNgZ
	 8f7+G5BArbHxmFbCiQfDYBNND+0+OH7k28j4JI89FZroD22lftj4SPleHMmt68/f5wVP5
	 N0kUTQ6JrNZDqpfmlijgCfX8D/SGgMKqdx05LtGZJqdWt4mj1p0kVi0DZz+z3t5/Y8kM0
	 MOgAZ0fus5UjKJ8tfj1zjne7yX07fP3i2ZX4tQA7OaCme359kPCa1Wy7DvNkDrGUx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BPVe7TOP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QSuUE1DW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D05606D6C9;
	Mon,  7 Dec 2026 16:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D05606D6C9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BPVe7TOP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QSuUE1DW
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659907;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2XOwPf4Yt0pjeWmEQPW22U6gFjQUb/MEWvrOC5QRTLQ=;
	b=BPVe7TOPmGhKow2qUy6wtHCAkGMY64j3gRkdA/1nV9rEDO/eshtB4AnPJl53/F4mt4IgJ7
	7zzYzDN0m4eOhfkkvuXd0/a9vrMgBuNtnur6dHKA0nPTSQd/CvLvfmFU5fIZy/7rdsjumi
	fcyUeySwbM2gnKzm7aDQfGzQtznWgOzKH8kVxE6QjOXPG10T5cvNzQOZBIs17BpTHHwzZz
	y3W5bN14oW41y5EwkqZ27ZfYp6C3WIYZD9z5EUoeGiW4MzpvHTBUD95ztwO3eiZpvJFj8O
	PfpJjq7YLvLD8qbKdv0Je5gn/ibKfdAYKSqKCl0YCCyChu04m7BaKhzMifOXEQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659907;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2XOwPf4Yt0pjeWmEQPW22U6gFjQUb/MEWvrOC5QRTLQ=;
	b=QSuUE1DW0v6YvM+XGyRrI25L+BgLmG3aeqOzheFdnUE03m6/fCaw7fWSVCaJTuGKp8wvFw
	9KQgtjNYzbwjCNBg==
Date: Mon, 07 Dec 2026 17:10:34 +0100
Subject: [PATCH 33/40] timekeeping: Notify hrtimers about changes affecting
 auxiliary clocks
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
Message-Id: <20261207-auxclock-nanosleep-v1-33-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=3342;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=6u6A+WlOKaleBZQasEndGgWFUcHVqhFOfDlO0xgYeLc=;
 b=GEw+qfsuCc0R7s2W2ngLgcZbd0akb0142iVLaEX0j1amMsvEKxg2rtHctp4hvR6UODI9tJjIq
 g/Fs0+OjOSGDqwXfuJiDnLn2fyXJiSXY3V5aRHOxsq5hmPZr+L4A+WY
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Make sure that changes to auxiliary clocks or a frequency update of the
monotonic clock trigger a re-evaluation of armed hrtimers, like it is
done for regular clocks.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/tick-internal.h | 17 +++++++++++++++++
 kernel/time/timekeeping.c   | 23 +++++++++++++++++------
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/kernel/time/tick-internal.h b/kernel/time/tick-internal.h
index 343eda839c89..4a5d8e1a5817 100644
--- a/kernel/time/tick-internal.h
+++ b/kernel/time/tick-internal.h
@@ -221,6 +221,23 @@ void timer_clear_idle(void);
 #define CLOCK_SET_BOOT							\
 	(BIT(HRTIMER_BASE_BOOTTIME) | BIT(HRTIMER_BASE_BOOTTIME_SOFT))
 
+#define CLOCK_SET_TIMERFD						\
+	(BIT(HRTIMER_BASE_REALTIME) | BIT(HRTIMER_BASE_REALTIME_SOFT) |	\
+	 BIT(HRTIMER_BASE_TAI) | BIT(HRTIMER_BASE_TAI_SOFT) |		\
+	 BIT(HRTIMER_BASE_BOOTTIME) | BIT(HRTIMER_BASE_BOOTTIME_SOFT))
+
+#define CLOCK_SET_AUX(clock_id)						\
+	(BIT(HRTIMER_BASE_AUX0 + clock_id - CLOCK_AUX) |		\
+	 BIT(HRTIMER_BASE_AUX0_SOFT + clock_id - CLOCK_AUX))
+
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+#define CLOCK_SET_AUX_ALL	(GENMASK(HRTIMER_BASE_AUX7, HRTIMER_BASE_AUX0) | \
+				 GENMASK(HRTIMER_BASE_AUX7_SOFT, HRTIMER_BASE_AUX0_SOFT))
+static_assert(CLOCK_AUX + 7 == CLOCK_AUX_LAST);
+#else
+#define CLOCK_SET_AUX_ALL      0
+#endif
+
 void clock_was_set(unsigned int bases);
 void clock_was_set_delayed(void);
 
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 3e65bfa4f162..d29768bf6d33 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3569,7 +3569,7 @@ int do_adjtimex(struct __kernel_timex *txc)
 	audit_ntp_log(&result.ad);
 
 	if (result.clock_set)
-		clock_was_set(CLOCK_SET_WALL);
+		clock_was_set(CLOCK_SET_WALL | CLOCK_SET_AUX_ALL);
 
 	ntp_notify_cmos_timer(result.delta.tv_sec != 0);
 
@@ -3773,6 +3773,7 @@ static int aux_clock_set(const clockid_t id, const struct timespec64 *tnew)
 		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
 	}
 
+	clock_was_set(CLOCK_SET_AUX(id));
 	return 0;
 }
 
@@ -3780,12 +3781,18 @@ static int aux_clock_adj(const clockid_t id, struct __kernel_timex *txc)
 {
 	struct tk_data *aux_tkd = aux_get_tk_data(id);
 	struct adjtimex_result result = { };
+	int ret;
 
-	/*
-	 * @result is ignored for now as there are neither hrtimers nor a
-	 * RTC related to auxiliary clocks for now.
-	 */
-	return __do_adjtimex(aux_tkd, txc, &result);
+	ret = __do_adjtimex(aux_tkd, txc, &result);
+	if (ret < 0)
+		return ret;
+
+	if (result.clock_set)
+		clock_was_set(CLOCK_SET_AUX(id));
+
+	/* No RTC related to auxiliary clocks for now. */
+
+	return ret;
 }
 
 const struct k_clock clock_aux = {
@@ -3828,6 +3835,8 @@ static void aux_clock_enable(clockid_t id)
 		 */
 		set_bit(id - CLOCK_AUX, &aux_timekeepers);
 	}
+
+	clock_was_set(CLOCK_SET_AUX(id));
 }
 
 static void aux_clock_disable(clockid_t id)
@@ -3838,6 +3847,8 @@ static void aux_clock_disable(clockid_t id)
 		aux_tkd->shadow_timekeeper.clock_valid = false;
 		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
 	}
+
+	clock_was_set(CLOCK_SET_AUX(id));
 }
 
 static DEFINE_MUTEX(aux_clock_mutex);

-- 
2.56.1

