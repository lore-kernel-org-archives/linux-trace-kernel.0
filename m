Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659901;
	b=DuhvuJy7oDcgVh7rElzdYWDsBclr9DGukjL3MUwYNKY2qpWNF9r66Bv6t78oSNhnRebt
	 NtIQ8BgH30dIdRYDr/eEfCuMtIOcRB5FefY/IQr1mqT/hSfRFb2yKT9OzAizTeY8e2ppx
	 IPVx4PFU7q0yzRGtidq92N3ChPtnj7s708N7CBssApxxsQwlBf48Iu6Bpvp4qW+5J/2jx
	 2yCn+X6sY0CMPAoJc/D8u2QfLzSx7d998Km30HfWAG1QILP0Wbsk2wVRdTnuuxMK/693h
	 q/LUmIQkdJk6cafSR7fdvt14qdlb7xG9uB6H8Mx2IpeoMdAcJ1sIc6wBc9cNxJf6muQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659901;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=StLsB8KdrExAE+mkqSDnku0AJgYVHkzXfkg/91gqCC8=;
	b=EAZqcgA3QdOIUS6TYR805VvXYNxANWjer/BQ84nAW7gHAjHLb9PuTzWbVzmIOHiBlZ0G
	 OttLb+c5jFqAfXBZJYeRcaUJAn6ojT4xPMz9lw45o90/UwxA5n8+DaW0n+QqAkeVwASA6
	 tS2SKKEDXxG+40+n4UZD4mRwKQBlUdQWfF6/vgm2c1txdjuwGfDO2hLp5wEHU76g+iW0F
	 Aml+foD7D9g5UfwrIZLG7Gb713mg4g5msurM2736XaFhGu19XM/EtxxPPnZRqRW4fjcCG
	 dv8nTDCim/mlJpGM+iCo1vBjZjav4SKZxhoV+JTgWWYYTF9bJmySHFhrEBb1bE+7IWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cDXMLXvv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sK35LiOg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B9D607399A;
	Mon,  7 Dec 2026 16:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B9D607399A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cDXMLXvv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sK35LiOg
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659899;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=StLsB8KdrExAE+mkqSDnku0AJgYVHkzXfkg/91gqCC8=;
	b=cDXMLXvvgxmZjjUhWhBY9sykcYnyU2YIJMDE9sSK2YeJiuPJLy2kFL6Tl1G7EjJsX564pA
	iLPyC+wwxq+9sZwoai0pGIKgZXI5EZ+cD26BcS35F7p9yGHr1E4DqShGg+kIZGUoJZDxV+
	L3PmeuswhWVCmVEqdH/i1UDS/M3Koq9OYiVYxo0mCHT6Fhw1Tf77wsuSoaXNCsa3KSN2tU
	3rlHdhU4eL7P9oKX0KrEHQit9CV6BEms+7FJ9yuj7syqpVJ1GZdWDditTexKqr2usQTzkg
	NuK1rOxl3wzGwo6pNSgSLdXJ5ZLlDC98+Em5F87A9DmVkKZZi8Ki/23nbxQiZA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659899;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=StLsB8KdrExAE+mkqSDnku0AJgYVHkzXfkg/91gqCC8=;
	b=sK35LiOg6oGG4qIbeNcmZ0EOVpstIwUWnwwwWhRJOGETj8P3U8LhklNaTw/y+Q4At9xZZW
	8GbjAX3kDOyczABg==
Date: Mon, 07 Dec 2026 17:10:26 +0100
Subject: [PATCH 25/40] hrtimer: Split up __hrtimer_run_queues()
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
Message-Id: <20261207-auxclock-nanosleep-v1-25-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=3187;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=R7p2DqLIPw0qoktweWxTpmerAwMy25QNNzv38+mUJVU=;
 b=jxKHzYzMJeXwqYTJ0tte/yEcKoHWMAfy8+VPGiuv8b0/vfFmUtWk/JZTu8S+8G70ETMgbMcks
 Y48mF6hwo8GDevKHSVS/HkcnsVGfqOqzMmsBLLbpny/MhRnQ8U87aKq
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

hrtimers for auxiliary clocks are about to be added. They will require
special handling in __hrtimer_run_queues() to calculate 'basenow'.

Split up the function to make upcoming changes to it cleaner.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 54 +++++++++++++++++++++++++++------------------------
 1 file changed, 29 insertions(+), 25 deletions(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 9b6a688737e0..8b53e36b10fc 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -2102,37 +2102,41 @@ static void __run_hrtimer(struct hrtimer_cpu_base *cpu_base, struct hrtimer_cloc
 	WRITE_ONCE(base->running, NULL);
 }
 
+static void hrtimer_run_base(struct hrtimer_cpu_base *cpu_base, struct hrtimer_clock_base *base,
+			     ktime_t basenow, unsigned long flags, unsigned int active_mask)
+{
+	struct hrtimer *timer;
+
+	while ((timer = clock_base_next_timer(base))) {
+		/*
+		 * The immediate goal for using the softexpires is
+		 * minimizing wakeups, not running timers at the
+		 * earliest interrupt after their soft expiration.
+		 * This allows us to avoid using a Priority Search
+		 * Tree, which can answer a stabbing query for
+		 * overlapping intervals and instead use the simple
+		 * BST we already have.
+		 * We don't add extra wakeups by delaying timers that
+		 * are right-of a not yet expired timer, because that
+		 * timer will have to trigger a wakeup anyway.
+		 */
+		if (basenow < hrtimer_get_softexpires(timer))
+			break;
+
+		__run_hrtimer(cpu_base, base, timer, basenow, flags);
+		if (active_mask == HRTIMER_ACTIVE_SOFT)
+			hrtimer_sync_wait_running(cpu_base, flags);
+	}
+}
+
 static void __hrtimer_run_queues(struct hrtimer_cpu_base *cpu_base, ktime_t now,
 				 unsigned long flags, unsigned int active_mask)
 {
 	unsigned int active = cpu_base->active_bases & active_mask;
 	struct hrtimer_clock_base *base;
 
-	for_each_active_base(base, cpu_base, active) {
-		ktime_t basenow = ktime_add(now, *base->offset);
-		struct hrtimer *timer;
-
-		while ((timer = clock_base_next_timer(base))) {
-			/*
-			 * The immediate goal for using the softexpires is
-			 * minimizing wakeups, not running timers at the
-			 * earliest interrupt after their soft expiration.
-			 * This allows us to avoid using a Priority Search
-			 * Tree, which can answer a stabbing query for
-			 * overlapping intervals and instead use the simple
-			 * BST we already have.
-			 * We don't add extra wakeups by delaying timers that
-			 * are right-of a not yet expired timer, because that
-			 * timer will have to trigger a wakeup anyway.
-			 */
-			if (basenow < hrtimer_get_softexpires(timer))
-				break;
-
-			__run_hrtimer(cpu_base, base, timer, basenow, flags);
-			if (active_mask == HRTIMER_ACTIVE_SOFT)
-				hrtimer_sync_wait_running(cpu_base, flags);
-		}
-	}
+	for_each_active_base(base, cpu_base, active)
+		hrtimer_run_base(cpu_base, base, ktime_add(now, *base->offset), flags, active_mask);
 }
 
 static __latent_entropy void hrtimer_run_softirq(void)

-- 
2.56.1

