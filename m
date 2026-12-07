Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659905;
	b=LStlQFakh5LroSoCKXVFoFG/BnpiZ08qh+BWLEuWuPbD1BLOV//JtFqfiWFXTnE6VXnj
	 d4YFg5lTn9JAt2xeBA7zl76ij9PtDVY9B1zwXypBHako2VGzZXN7pDpXFTQiP/C+acgVD
	 7KUfQMl3lvVDKs3tfpgwFtamom91PIZ21q4uy6Ji8/fdIbezIKRWGB5K3kqvHosBT5XVb
	 GavAzB/e0q+ZAUCwURWj6atyYSsFehDz34WlDoQoTN9aQ/ra1v131uC4h7TUNzyXtzZS2
	 4cH5pupTpAQ5pL9wM/k3aasuxO2w4J8cTG7YBexOj9YSKBlucXAx7RLYb/f/2zqf2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659905;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=vnd9QYq5IGKqpr9y1r8UmPCL2Z6jzRTBuv8M7RLNKuw=;
	b=S6IIx4lMEsZ4BT4lWK6e7Ah1VuHKbkVDqTf0kp3wy7hrkql9lDKyvhuZDdA0vLdEDDvw
	 +brF7umbHSNsFECSnHfaqKhg6yjusr4Re6FMKU96TuC0b9SkCOhKQgxJXWVxop/KocCV+
	 tQ/Qx+BCYTt3ka0/pjFyj26jeQ3dUxzm3mw5b3Fhc7Q+ZkdXhdThxbjoXoIzKKoC8S332
	 pulYS6pYDichAcAILjebMH9DsmCZ6r0qoAqOgZ6DdpulT5TEAdZZv9nlXoETe/QU9YxEG
	 Fkenh6KtzJOC156w9l1HZyEB0RCJvGn68+ykfORxhEKihpFnAgHFhv1yeXrVluREadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RiZmYSWI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fGppFfYt;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D8B606CC48;
	Mon,  7 Dec 2026 16:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D8B606CC48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RiZmYSWI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fGppFfYt
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vnd9QYq5IGKqpr9y1r8UmPCL2Z6jzRTBuv8M7RLNKuw=;
	b=RiZmYSWI0bwHcCsbZ6zZkTLP2ga9sl+zABQs/xjJdCccfgGB3bc4vMmXhKmER3KpTJKaNA
	YIXgoljaJW+4HSdgqWjP4w8+pffjEBjhYyY3HlIV8h0vbBKbuLHNdFPy9S6MyyNhEUX2Jb
	pj0CJl7xRvaNJ2Qmwbc9odH9X7tUDRco/SO04In26QuixNyjQBBH1/URlzwsx9eY/zDKO2
	zwJEDknTP+A5eeTTIzbNQgH9atk+bFOaCYOEvEqXI9nLtDekrzyJmrLqiRTx0IDPQ1tzec
	upSqBhM/A6dmirf55dn2mNiBxE69tAx2SLCPTN7rC8Mx1ONxWbgnsjo+Z9XLOA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vnd9QYq5IGKqpr9y1r8UmPCL2Z6jzRTBuv8M7RLNKuw=;
	b=fGppFfYt2nr+0yybSfgNvTH9KaUu7uVuOipgJAx/LX4N19UxtgEgoNUNL1j3jzh6ZqE644
	Gv+czCbBrbmKjsDQ==
Date: Mon, 07 Dec 2026 17:10:31 +0100
Subject: [PATCH 30/40] hrtimer: Actually read clock when checking for
 future timer expiration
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
Message-Id: <20261207-auxclock-nanosleep-v1-30-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1657;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=O51ojLo7MAE4b+Uczd2MW8Dru5URa2x/v/Y0Z1msnBc=;
 b=F4VbpQ9ptXr5ivbMGmDFklMWy00Yt9rzYTL5K1baDZxyox2x/oS27aIE5dgTWzY+7xhgk/i0P
 Iypu8rz+h5TAZCgjiKkTeHdz0PLHSgeC2T3OnazgZ5wNJStEAGRZiUW
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The conversion of the timer's expiry time to clock monotonic is precise
for all system clocks. However it can be slightly incorrect for
auxiliary clocks because the conversion factors allow a small deviation
to avoid updating them on every tick.

To avoid wrong results in this case, compare the expiration against the
actual current time of the clock associated with the timer.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 437a8fbac2aa..a03b03488a38 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -1591,9 +1591,6 @@ static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 	 */
 	expires = hrtimer_get_softexpires(timer);
 
-	/* Convert to monotonic */
-	expires = hrtimer_expires_to_monotonic(base, expires);
-
 	/* An already aborted timer is never queued. */
 	if (unlikely(is_aborted))
 		; /* Fall through to expiration. */
@@ -1603,11 +1600,11 @@ static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 	 * the CPU base. If not, no further checks required as it's then
 	 * guaranteed to expire in the future.
 	 */
-	else if (expires >= cpu_base->expires_next)
+	else if (hrtimer_expires_to_monotonic(base, expires) >= cpu_base->expires_next)
 		return true;
 
 	/* Validate that the expiry time is in the future. */
-	else if (expires > ktime_get())
+	else if (expires > hrtimer_cb_get_time(timer))
 		return true;
 
 	debug_hrtimer_deactivate(timer);

-- 
2.56.1

