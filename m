Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659908;
	b=ADrkzwL5bkLIR75gg3lJ8dS9knLxRT6FtZiLEJKoY6XDvedzOmB784Z88zQb6BvAyRRI
	 1NTR5kbabhylxrZzTZ3/oNVUu+2wg2QpWdaoQMTlhd92PCGB85+/EnBdA9qttXJ+BIeK/
	 oARFnBKMXrQkRGLaFm30APc/Jnx68hOXbRQHNiY1bLxm+FLk1HBrsYF0s+/U+0m1Fn+pm
	 aILwg28C0vCDe3UD5GZNzQKcUtxcXJpFJhlU4QIqU1/nNRUG6AB1ctmEZJZNplLARxUUa
	 PqBbUAUSYeBqtJNJTQzh+dVINevlExt3o/Gh9oT/O9d4YVUAa+XNPmTIN2LgwWPwJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659908;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=BT+9VL7K8lJ2Yz/aHG0a4aHlyTpai6BecS6mv2prO2A=;
	b=eZhWuULQCJXlolc7ZFiV4IgVIykoxkuO4Lc4uQNenmaIYaLqSALZzx/csn09cSZbX5Yg
	 RPDkvxD1OMMpTzOVmXOgISaTtzwjXoQ1Y/9i13+zbOTMihDss8N0UQ5RVyk++YrdkAXPg
	 OEkFmrbOLSUYX8qSCcAbMDp9JD1LnykfhbPxJIaR92RY451RKEJo5p0dqivRl4htOodoz
	 tX4L1qAz0dCwukn6Y3QJEGcAaeHOuDNbxHbc2ck4fu/fiPUQtGAqu7szDoJWkEYzJMISD
	 6acewigYY4TMoWbMDnZYatrfTsMdxbXxSXah09oeEO9e2VyRoGq6NeZ9lcUr6zvvCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RHQ2QA5f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aC8e4ytl;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68B760A2619;
	Mon,  7 Dec 2026 16:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68B760A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RHQ2QA5f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aC8e4ytl
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659906;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BT+9VL7K8lJ2Yz/aHG0a4aHlyTpai6BecS6mv2prO2A=;
	b=RHQ2QA5fHwTcrj0aGvxhfSMhLnl64s8JSto5yqWBtZFS9WP98e/ZA/Zcz6hZeRKXlBnjdh
	nkgdPcQ2kKJXZb3UY+fQNvjnK2yTJhNA2KYutyYFJnOc+J9sideSWR6TvTLE4jFsBRjGFB
	PpMiuqRMi76QOFan2oN6tYzSHxhK5Y78SB8AffWNnLNFOoI2w6e1OMhLAFVedYmH2QnhHU
	+BXt29ab6gDgLl8EBJcKaxK+5+LXeJ/kOqjdeY2Sc1hVqqw6EcHZkz2G41cV8x+24H1u3r
	75mv6Yn6oguPYmXVdz/s+IK1SY9sYKr4BZyze1WJBXUucMW9TyfLAV/Bfxi8Vg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659906;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BT+9VL7K8lJ2Yz/aHG0a4aHlyTpai6BecS6mv2prO2A=;
	b=aC8e4ytlNx6hDaFMs7GUarxTqZ27ITy098y6EDfdqrZBxTPcYU2Hcft2mMk+VqmoCpSII1
	z1FY/oEfzT8YzmDA==
Date: Mon, 07 Dec 2026 17:10:33 +0100
Subject: [PATCH 32/40] timekeeping: Use scoped_guard() in auxiliary clock
 management functions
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
Message-Id: <20261207-auxclock-nanosleep-v1-32-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=5313;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=C/BJQm615if3KOnyHpWkWCx9KtBg1Hkf+0GBg1cW5Zo=;
 b=AWRBl/gWTfQ3PCNZm2e9drEMv0TuqfIakyKyQXXkPLpJvTyywoTu++eA31Y5uYp0SWpsmcbU4
 LBqJy/3ccTPC/Z/IATWzxYEEwmFo53RsKCXnOMuK33jDGMAEB4kWcaY
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

A future patch will add more logic to the end of the functions which
should happen *without* the tk_core_lock being held.

Replace the guard() with a scoped_guard() to allow this.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>

---
Diff best viewed with 'git show -w'.
---
 kernel/time/timekeeping.c | 92 ++++++++++++++++++++++++-----------------------
 1 file changed, 48 insertions(+), 44 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 035e211008ff..3e65bfa4f162 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3744,33 +3744,35 @@ static int aux_clock_set(const clockid_t id, const struct timespec64 *tnew)
 
 	aux_tks = &aux_tkd->shadow_timekeeper;
 
-	guard(raw_spinlock_irq)(&tk_core_lock);
-	if (!timekeeper_is_clock_valid(aux_tks))
-		return -ENODEV;
+	scoped_guard(raw_spinlock_irq, &tk_core_lock) {
+		if (!timekeeper_is_clock_valid(aux_tks))
+			return -ENODEV;
 
-	/* Forward the timekeeper base time */
-	timekeeping_forward_now(aux_tks);
-	/*
-	 * Get the updated base time. tkr_mono.base has not been
-	 * updated yet, so do that first. That makes the update
-	 * in timekeeping_update_from_shadow() redundant, but
-	 * that's harmless. After that @tnow can be calculated
-	 * by using tkr_mono::cycle_last, which has been set
-	 * by timekeeping_forward_now().
-	 */
-	tk_update_ktime_data(aux_tks);
-	nsecs = timekeeping_cycles_to_ns(&aux_tks->tkr_mono, aux_tks->tkr_mono.cycle_last);
-	tnow = ktime_add(aux_tks->tkr_mono.base, nsecs);
+		/* Forward the timekeeper base time */
+		timekeeping_forward_now(aux_tks);
+		/*
+		 * Get the updated base time. tkr_mono.base has not been
+		 * updated yet, so do that first. That makes the update
+		 * in timekeeping_update_from_shadow() redundant, but
+		 * that's harmless. After that @tnow can be calculated
+		 * by using tkr_mono::cycle_last, which has been set
+		 * by timekeeping_forward_now().
+		 */
+		tk_update_ktime_data(aux_tks);
+		nsecs = timekeeping_cycles_to_ns(&aux_tks->tkr_mono, aux_tks->tkr_mono.cycle_last);
+		tnow = ktime_add(aux_tks->tkr_mono.base, nsecs);
 
-	/*
-	 * Calculate the new AUX offset as delta to @tnow ("monotonic").
-	 * That avoids all the tk::xtime back and forth conversions as
-	 * xtime ("realtime") is not applicable for auxiliary clocks and
-	 * kept in sync with "monotonic".
-	 */
-	tk_update_aux_offs(aux_tks, ktime_sub(timespec64_to_ktime(*tnew), tnow));
+		/*
+		 * Calculate the new AUX offset as delta to @tnow ("monotonic").
+		 * That avoids all the tk::xtime back and forth conversions as
+		 * xtime ("realtime") is not applicable for auxiliary clocks and
+		 * kept in sync with "monotonic".
+		 */
+		tk_update_aux_offs(aux_tks, ktime_sub(timespec64_to_ktime(*tnew), tnow));
+
+		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
+	}
 
-	timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
 	return 0;
 }
 
@@ -3805,35 +3807,37 @@ static void aux_clock_enable(clockid_t id)
 	struct timekeeper *aux_tks = &aux_tkd->shadow_timekeeper;
 
 	/* Prevent the core timekeeper from changing. */
-	guard(raw_spinlock_irq)(&tk_core_lock);
+	scoped_guard(raw_spinlock_irq, &tk_core_lock) {
 
-	/* Remove leftovers of a previous registration */
-	memset(aux_tks, 0, sizeof(*aux_tks));
-	/* Restore the timekeeper id */
-	aux_tks->id = aux_tkd->timekeeper.id;
-	/* Setup the timekeeper based on the current system clocksource */
-	tk_setup_internals(aux_tks, tkr_raw->clock);
-	/* Reset to the core timekeeper sequence value */
-	aux_tks->mult_was_set_seq = tk_core.shadow_timekeeper.mult_was_set_seq;
+		/* Remove leftovers of a previous registration */
+		memset(aux_tks, 0, sizeof(*aux_tks));
+		/* Restore the timekeeper id */
+		aux_tks->id = aux_tkd->timekeeper.id;
+		/* Setup the timekeeper based on the current system clocksource */
+		tk_setup_internals(aux_tks, tkr_raw->clock);
+		/* Reset to the core timekeeper sequence value */
+		aux_tks->mult_was_set_seq = tk_core.shadow_timekeeper.mult_was_set_seq;
 
-	/* Mark it valid and set it live */
-	aux_tks->clock_valid = true;
-	timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
+		/* Mark it valid and set it live */
+		aux_tks->clock_valid = true;
+		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
 
-	/*
-	 * Mark it active before tk_core.lock is dropped, so that any later
-	 * clocksource change rebinds it in tk_aux_update_clocksource().
-	 */
-	set_bit(id - CLOCK_AUX, &aux_timekeepers);
+		/*
+		 * Mark it active before tk_core.lock is dropped, so that any later
+		 * clocksource change rebinds it in tk_aux_update_clocksource().
+		 */
+		set_bit(id - CLOCK_AUX, &aux_timekeepers);
+	}
 }
 
 static void aux_clock_disable(clockid_t id)
 {
 	struct tk_data *aux_tkd = aux_get_tk_data(id);
 
-	guard(raw_spinlock_irq)(&tk_core_lock);
-	aux_tkd->shadow_timekeeper.clock_valid = false;
-	timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
+	scoped_guard(raw_spinlock_irq, &tk_core_lock) {
+		aux_tkd->shadow_timekeeper.clock_valid = false;
+		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
+	}
 }
 
 static DEFINE_MUTEX(aux_clock_mutex);

-- 
2.56.1

