Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659903;
	b=FN9KKE+VwOdeRpMXVwRpKvfPvYu6FB3Jhc67LjTZd8W09LFdWzwvP2v4f7V26vVY5E/P
	 UzrgmXIP4c5YkSxKEnoiLcFsd62pnbKZH3qT3Esnd7aPI62nmx5B95Aav2HVD3BXborTQ
	 JO9Uruwjk2/b6KmAsnD9Thdws9okQFBoGKHOgNXID6/71nZ2oJCigarxuoQT+VyD1uzgP
	 9ruclRp9OwNhE4hrEFLy9SSTkwbre4f666wJva+DhDhWYnWP/9aqZ6WULk/fA1mFDROOA
	 DuOHUw5sx2YORDC83uZCdTK9eHKSLlmXEPI+YI1FhXEililFEqXCQDr1CWLp5n4E7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659903;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=REijNmBbXb0q8baqLso0Gk474Kdk3agcMYltp22tu3Q=;
	b=JUf1mKE+Xp7VzAENZhcG/NJlB753+WV2AHPQlLxQ+OQd3dssqBfi8InZgD91Vl2CynuR
	 lyP6k7l6dvRl6fb/RLRC3oi6Fts7f44v06SlqoaynVmS0FK5izuHfZ/HdxrRVpbw5uk1y
	 88+heF5eTCNT4scyGPuL0QltGmN1hnHiSBSOt1E+qhsM/zIDRm2/9v8vdONVdhdpGUtNk
	 Q2RbihiyjM3qfgvmiiKoxynUreJm+w8C/ss0PCv7hDLdaKeBsKgr/rnNpSuZdpFxjtb47
	 9Y47djiaKFf9v/bPxy2x4r2LTGh9EbyKI91ul+KAgtGYN0OiUipsfbpEvvW+0ki1BIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qDMRFh87;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="aJc/T0C8";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02388606C0DC;
	Mon,  7 Dec 2026 16:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02388606C0DC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qDMRFh87;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aJc/T0C8
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659901;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=REijNmBbXb0q8baqLso0Gk474Kdk3agcMYltp22tu3Q=;
	b=qDMRFh87e+Fj2CFesetohKfFxVVQKc797doONRvm+XMjpyyJczlPv4iRZfaAnLajBQmpsB
	JuaIg8P8dN3WPBeP9q9b8CijX7PdwcbeHz8NeI5b0GB/PPzh/x+IR1rgh6GR3eWgZ2GsoM
	hcybeXKO5C22gEkKWjfQheVY9bqu6eyzhxErodMR0XubHMfCupHQOSa9vje2VObr//Ln3N
	QzeHLVPbQtZy4KTs+5ggw+MHRMCRBfinzFIMfg0TAWO384gXQIirzNnySEIXW/6BdTQoJM
	ZWtSq6C0vpg4gwnzM8vBI5JsIDr8NtQqOCJYoHGfOJiRK3LGVr1qJJogOcJLGA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659901;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=REijNmBbXb0q8baqLso0Gk474Kdk3agcMYltp22tu3Q=;
	b=aJc/T0C8ss/JKvptZfy1YhRVqqetpTdFysxAi440tSBj0kPNyBFkA/ZxGQvmSKB2BfQQR/
	Mr6hnmUYwj7Ef5Cw==
Date: Mon, 07 Dec 2026 17:10:29 +0100
Subject: [PATCH 28/40] hrtimer: Only notify timerfd subsystem for relevant
 clock changes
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
Message-Id: <20261207-auxclock-nanosleep-v1-28-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1031;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=FBnkFZX8v+YTD4AszH6O7+XCXC5PspQIvBB5CH8AHCw=;
 b=14IAajRE2yJsufbg357L1p4tiW15oC9YqhooS1qqtFY8hGr1OK/wPntj3lFT9kEH1fgCaI5iU
 2or+VQTU5NODIPEvpbY0C5a8pjcBje36bhtKDqHvQmJe7HGqBPUSg89
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The timerfd subsystem only cares about changes to CLOCK_REALTIME,
CLOCK_BOOTTIME and CLOCK_TAI. Currently all calls of clock_was_set() affect
one of these, so the unconditional call is fine. However upcoming changes
will introduce clock_was_set() calls which do not affecter timerfd.

Add a condition to avoiding the calls into timerfd if unnecessary.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index a0ae798acdee..6fe5c636d52e 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -1021,7 +1021,8 @@ void clock_was_set(unsigned int bases)
 	free_cpumask_var(mask);
 
 out_timerfd:
-	timerfd_clock_was_set();
+	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || bases & (CLOCK_SET_WALL | CLOCK_SET_BOOT))
+		timerfd_clock_was_set();
 }
 
 static void clock_was_set_work(struct work_struct *work)

-- 
2.56.1

