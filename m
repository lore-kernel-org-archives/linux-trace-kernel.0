Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659902;
	b=3uZdDYI3+XEdFrQWfoyttPBP/eK4LF22FrP6BsZ/i6S1FWuQosu7vkqcjvOxxomvM4Cl
	 8JtsPJqm2bQUbSUyrTX2m31W4KiIAKDrJAdEPM6wKXYwxopdVhMupwZdy9rCr3mx+kO8r
	 jC+AgQqAY3+vjgf2JUZ4/LYUUDDjuUCmIGIF9C1jn0n9jkapCOGEZ92PLUbr03w4WmCWP
	 Y/E38NFHsGTQLUJ4IQENyCgd9xX+epwuvWeEdCC0yUU3d/y8TEdK1UuMbayeBsqFd7nMz
	 qWveVXwvFzhQ9cAb6ZWG7H2o1/Ksw5EZZyjAGSDNUKrBuYIFo79G8CJ88QJOooENeGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659902;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=AFmPXSlX+U+FEd/34/Eo9PRMGvC8XwfS6Am5+2V5FNg=;
	b=JccaTWGK1H3i7J8654LDCsSYq8gsdgoJQvFfoQA9t9lBJw7nBwFI0CZnq2LlT22FopS4
	 q+TM6azJjXfYt0d9ob9VwsIi4ti6g5eEqfs8aN4qvoX3d6xGrvOZZ7t5d+112Ey2NgQ4G
	 ckj/guW4I8aIOhfrGnG5V+rgRELxMIAu9V8PGn0P7Fli6ec9+qUREBrvQoFfyaBN/TTj4
	 umefidIZ3/IcrOPSRKKM//KyalfPKJC7lF9quhq8K6TVA61tLtNA217/IpStOBsBkNeTf
	 RK7fAmYsSRSdYFNNt/e7GdF22hVjb40R1tpU1Cfy+nmVxIWxfuBv94xi09qe4DNCpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qvgItYgC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Nb8P2tnm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FED60A6F57;
	Mon,  7 Dec 2026 16:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FED60A6F57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qvgItYgC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Nb8P2tnm
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659900;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AFmPXSlX+U+FEd/34/Eo9PRMGvC8XwfS6Am5+2V5FNg=;
	b=qvgItYgCBw0xa/++d3YFEdzqqMLw07xhLfJ3kvhx+1aE2VIVR2TuhB63kTjp3BZ6fWi/PN
	v2ECBJZaPpeTEZTh6LG/jvvrQ8NWnZ/gdKeZJh7VwJ2XpiUlKfmFRBvnUdhgTYLexQ8O2x
	mYuQqYPcRDRKcz4HFmN8KzIKPCP7HOuobbc1uLDG/+TIEf5zDFIkiuTPHuoH+l/Njg9P19
	95q8OyVHhUpcwUfl0BD9K5Z6Ri3aO3wAtWHC/pIhJfZx4rBg4BpuU4R28mTT8hIuPhUhIF
	LrLa/jnpflUc6fUxoWH4xhRgdJpRBzJqgfE9JhJwHhNpPf6ebeZuMDMR8YkNgQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659900;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AFmPXSlX+U+FEd/34/Eo9PRMGvC8XwfS6Am5+2V5FNg=;
	b=Nb8P2tnmszmorGSRNjxs4UYbLaIx409OkUFtTLqv6Ks7Z4mRpApHVuAiJSOSOLNnDLb1rf
	4rQmBuT0AL2HOtBg==
Date: Mon, 07 Dec 2026 17:10:27 +0100
Subject: [PATCH 26/40] hrtimer: Add a local clock base variable to
 hrtimer_check_user_timer()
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
Message-Id: <20261207-auxclock-nanosleep-v1-26-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1550;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=X+AQsd2vtBA2QN778xaX9zd3hw5zKpLHVXPNu5n7psk=;
 b=zRBghZOPBr4JXcddBasVg++FjJMuuYDLu7d4ZlbQqOT8lgf6ouo45VtLwtXSW9mw2wTgcG6kb
 Zox3JM0Q1kpDN17bWDRQnmyFBAn+3g8QgOgsOxlKiRadZ9ZQ0hIfY1R
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Currently two sites in the function access 'timer->base'. More are going
to be added.

Add a local variable to keep the code tidier.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 8b53e36b10fc..09530eaa9c88 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -1547,7 +1547,8 @@ EXPORT_SYMBOL_GPL(hrtimer_start_range_ns);
 
 static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 {
-	struct hrtimer_cpu_base *cpu_base = timer->base->cpu_base;
+	struct hrtimer_clock_base *base = timer->base;
+	struct hrtimer_cpu_base *cpu_base = base->cpu_base;
 	ktime_t expires;
 
 	/*
@@ -1558,7 +1559,7 @@ static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 	expires = hrtimer_get_softexpires(timer);
 
 	/* Convert to monotonic */
-	expires = hrtimer_expires_to_monotonic(timer->base, expires);
+	expires = hrtimer_expires_to_monotonic(base, expires);
 
 	/*
 	 * Check whether this timer will end up as the first expiring timer in
@@ -1573,7 +1574,7 @@ static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 		return true;
 
 	debug_hrtimer_deactivate(timer);
-	__remove_hrtimer(timer, timer->base, HRTIMER_STATE_INACTIVE, false);
+	__remove_hrtimer(timer, base, HRTIMER_STATE_INACTIVE, false);
 	trace_hrtimer_start_expired(timer);
 	return false;
 }

-- 
2.56.1

