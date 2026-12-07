Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659910;
	b=O9pvkXu+fNFcDJ38AECJKuTirxyToWckzkVmGO4R0jUZ6P6WQYPv0ckgktjb4+tC178M
	 E5zqHD+3QA5IRN01gR10vrmd3rSXMp0/6ZXBogita3anvz1vZNEDX7KQyLRSN0kMQN2xj
	 IXt2yYJ2BZtNA6c5AdZNIdLI9eZFAzemc71pU2ESzy8i6WSTNO3stpsUAdE88YY/3vpTT
	 lB7UEVwkuNDybmK7bYFWPVp8r1t3jG+4VLNk7dgxV12Gf6ToRToMwnRLya1PhVMvc4vlh
	 vIXHOwDeUgQGw420zu7ulcLc4j+JKJpWYVNqPOM0eyAtoAnAjwqli/U8VP0Z1xv5Pkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659910;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=CjmGfkIcXA8D9H8yqdq/fFUwSOB5f0KUyfX6y8Yvqek=;
	b=uvBmHtPGxBisD/ekfcb0G2czyYqeNs5n47Efya18wBdfxoq8cwEwcXbiZjRpnIP1hkul
	 8hZqVcowZRsg6sE8kfxho/ziM5nxQ/jMfRedvcrwTGMv2Dorg+EWH9ybqRR+O5tWPk7mk
	 17CneBaOIaAvBdcWTH6nYh/e+QSnWMMPwbIw2JyLQh6C2lm/KUqYsyBW9xd+gF2L5LvY6
	 o17h4sROzJEdAnMH87mlG/lqfDjQTZDGZrvgku7uCC9HBYCdt9l6dzM341o9uwu9pFXBv
	 FaeLyP6aaM6EOqAi6Cu0Loocn5GjrlNTLB6RVqugYoZYr3/Uwy9yFEcAJhAdRUBzH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zSm4eglc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7rh1RyXg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF49606D6E5;
	Mon,  7 Dec 2026 16:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF49606D6E5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zSm4eglc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7rh1RyXg
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659908;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CjmGfkIcXA8D9H8yqdq/fFUwSOB5f0KUyfX6y8Yvqek=;
	b=zSm4eglcwhH8dZhPlJ5vDonj0KErvZy2udG724hlwZUQwn3ZB8wh5e5+kELM8E69koBF3n
	2lxdlicnsVP2wQNHzW7gOSygB2ErO7PQg2xSf5LvK4Fs6lDGOSPxwj6Hcy6A257kMZCSG+
	X/UhAfgZR+lG78xQokjEFrI6kiXreZweMNU+HgBXmWdjkgfyb46sRAqhzM5R8iNSm2DYP+
	Ia0KnYBGBUGpzPKMdbynLxqEd51bVe21HcFfWCJIs/PEvJXEqoGqhctxlVXJIEoACakAJS
	zV1jfxHdad5jwjAQlSI9RZIcgznZcfCSJ6aONbDWSvXHBkq6pDAubk9MUJSgmA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659908;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CjmGfkIcXA8D9H8yqdq/fFUwSOB5f0KUyfX6y8Yvqek=;
	b=7rh1RyXg2tDxDzVdNxjlYSBQqrbQ9k68BiiKiZVvWLI4v1czE3XWu+wDAtkOzjIe8vtggk
	QaUc5fVL84pAo8CQ==
Date: Mon, 07 Dec 2026 17:10:35 +0100
Subject: [PATCH 34/40] timer_list: Add auxiliary clock support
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
Message-Id: <20261207-auxclock-nanosleep-v1-34-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=2260;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=w6e3P83XOpSc+5QmgGMciwSUV6Ff9g9s1MwXA8/3oiU=;
 b=RzlZ6SDGaKFd/ferPs4XXgqNzJgkNeDP7x+bQGpuMibz7N+JVQ9uRkLiZgEEuDdCkI9fGRlvp
 J5qPJcNRytRAbfCnW2B3mFE3m8HyfEJYdHWQHwJqn0jvIOCPFDy8qWI
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Auxiliary clock timers do not only have a single offset but a more
complex conversion calculation.

Handle this in timer_list.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timer_list.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/kernel/time/timer_list.c b/kernel/time/timer_list.c
index ecea9cd6fcf2..fd2fedcf0e35 100644
--- a/kernel/time/timer_list.c
+++ b/kernel/time/timer_list.c
@@ -95,6 +95,18 @@ static void print_active_timers(struct seq_file *m, struct hrtimer_clock_base *b
 	raw_spin_unlock_irqrestore(&base->cpu_base->lock, flags);
 }
 
+static ktime_t base_now(const struct hrtimer_clock_base *base, ktime_t mono_now)
+{
+	if (clockid_is_aux_clock(base->clockid)) {
+		if (hrtimer_base_is_disabled(base))
+			return KTIME_MAX;
+
+		return ktime_mono_to_aux(base->aux_mono_conv, mono_now);
+	}
+
+	return ktime_add(mono_now, *base->offset);
+}
+
 static void
 print_base(struct seq_file *m, struct hrtimer_clock_base *base, ktime_t now)
 {
@@ -103,11 +115,23 @@ print_base(struct seq_file *m, struct hrtimer_clock_base *base, ktime_t now)
 
 	SEQ_printf(m, "  .resolution: %u nsecs\n", hrtimer_resolution);
 #ifdef CONFIG_HIGH_RES_TIMERS
-	SEQ_printf(m, "  .offset:     %lld nsecs\n",
-		   (long long) *base->offset);
+	if (clockid_is_aux_clock(base->clockid)) {
+		bool enabled = !hrtimer_base_is_disabled(base);
+		const struct tk_aux_mono_conv *conv = base->aux_mono_conv;
+
+		SEQ_printf(m, "  .enabled:      %d\n", enabled);
+		if (enabled) {
+			SEQ_printf(m, "    .mono_base:  %lld nsecs\n", (long long)conv->mono_base);
+			SEQ_printf(m, "    .aux_base:   %lld nsecs\n", (long long)conv->aux_base);
+			SEQ_printf(m, "    .mono_mult:  %u\n", conv->mono_mult);
+			SEQ_printf(m, "    .aux_mult:   %u\n", conv->aux_mult);
+		}
+	} else {
+		SEQ_printf(m, "  .offset:     %lld nsecs\n", (long long)*base->offset);
+	}
 #endif
 	SEQ_printf(m,   "active timers:\n");
-	print_active_timers(m, base, ktime_add(now, *base->offset));
+	print_active_timers(m, base, base_now(base, now));
 }
 
 static void print_cpu(struct seq_file *m, int cpu, ktime_t now)

-- 
2.56.1

