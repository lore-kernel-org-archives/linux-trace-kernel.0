Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659884;
	b=D5azTkwe3ZfRs5Eh3HgAzh3KrBXk2BsHS5zdxWOh5kTik+ZOb2WHTRUGkAn8nRQBzDtn
	 OwnGrdLfY4iI4SpWVnSGmy55/KzeAdKzt15D9Off4fQAiiPjm5L9PhsH4/0RSM35PW7eV
	 vgyJpS6RyKDzQbyv26FwjR8zUHY7X1FB0c3yw09Oi8xRRhTnkEJ6TDghV59iEbXuCT5kG
	 y1Mzwl+yQqM87b1qtvFDPgXMpRZ93/yYt+PkEN2QJ7K7SlnIVjbuEkj+VrWiGn3rbASvO
	 gHPf4A0jKYcR0O7imff832JyEL1UBN6X8y+C8f9IS78Lqu+9PN/dAVOg0XJukdxnbHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659884;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=WHenx+IRIuVoC1b8DJo4nxN7C1pZ7LUF1UfTmUtZpOE=;
	b=aJL3zhbI/Xtmt6xbwRroNDJXDmxyHYdOo77XOQYxS837WD5McAOHqkp3UJFSBOyve/JN
	 rvISgd6LGc/azgIA00dZF6Vy02yrHAYCb5eev40AUK/HMTdYEVf/q94beh7bfpL9l28Km
	 5//58Vn+yCSxs1JfG2L5oUSW8tcoRDQxAPN1WBfnpXxykOIw716YiKoQKcCL+nWIUGj8k
	 SlAy+7uLUuA6W/KBYIZUtBDZRDsv5q1MKhmIKBU7j3JGFezqD+DqUO95UyqicCPVIDQV7
	 rPzphAK35pSOFJAjvDUWXHSxouIhxu/NPLlbYUNQZnXSoWbglXDq6Wp7IAS9HYAL/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=E5QauD+B;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zNe0TwZy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A32606A322;
	Mon,  7 Dec 2026 16:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=E5QauD+B;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zNe0TwZy
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659881;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WHenx+IRIuVoC1b8DJo4nxN7C1pZ7LUF1UfTmUtZpOE=;
	b=E5QauD+BzqjoLXBOXbp4Sb6bmQurJXpImMjIR2LNLxaGPgVh9Q9+pRDg6dEjoE4kjPKuvR
	jWZdmXu+iGjHUR5QCPLHwjXcfnOU7GeSPb8KFNyumJJfLujiCzWGh3Ndn4cLVr6+DYSA9/
	gjN5A14wSV3MjFbK6Yk92lDqvbf6ilAIJAeomrX/zbUBnBjFT1Xrh4HXLQxTvoZblkP87J
	QPTJB95RHZuoyFAQEnGmVSwbKUTOYPAt5AdTXPyTvbCgKGRuPylH9gjxqctSnOJaD5dpB4
	vnC0hsvqLi1G1jg4T0TvU6Kvairdt2+5WbtP8emAqqdJngsj4CFiYsSJwmZIwA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659881;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WHenx+IRIuVoC1b8DJo4nxN7C1pZ7LUF1UfTmUtZpOE=;
	b=zNe0TwZyKmOdrvDFRxhztBD6nYG4Yci4zKgtvKBpssQm4TzPY+Pe7ey2nCbtmm6pItxdp7
	9P3pYDXBNetM7yBA==
Date: Mon, 07 Dec 2026 17:10:02 +0100
Subject: [PATCH 01/40] hrtimer: Push down the negative expiration
 normalization in hrtimer_reprogram()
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
Message-Id: <20261207-auxclock-nanosleep-v1-1-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1294;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=BUZcNKcN7k4i6z27uE1fW5XfMgtOFjJo5um7IA+ZLeY=;
 b=nN5mGVCGkMLaGOKchWtNZZ5a7axp+a92XbXPEOrCk8gkigHOR40kCSmvhM4OcKN+wb8OgNm/x
 osxsHSzwXVNAlANRvM/lLSr6d+la6QUHxxxfbx1n1F+/l72wWlCzaVW
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Negative expiration values are only a problem for __hrtimer_reprogram().

Push the normalization just before the call to __hrtimer_reprogram(),
so it is not performed unnecessarily.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index d48ffa4946ee..7b91a2c085d5 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -854,12 +854,6 @@ static void hrtimer_reprogram(struct hrtimer *timer, bool reprogram)
 	WARN_ON_ONCE(expires < 0);
 
 	expires = ktime_sub(expires, base->offset);
-	/*
-	 * CLOCK_REALTIME timer might be requested with an absolute
-	 * expiry time which is less than base->offset. Set it to 0.
-	 */
-	if (expires < 0)
-		expires = 0;
 
 	if (timer->is_soft) {
 		/*
@@ -900,6 +894,13 @@ static void hrtimer_reprogram(struct hrtimer *timer, bool reprogram)
 
 	cpu_base->next_timer = timer;
 
+	/*
+	 * CLOCK_REALTIME timer might be requested with an absolute
+	 * expiry time which is less than base->offset. Set it to 0.
+	 */
+	if (expires < 0)
+		expires = 0;
+
 	__hrtimer_reprogram(cpu_base, expires);
 }
 

-- 
2.56.1

