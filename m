Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659904;
	b=bqHiWgy5WAXGS/yIs4oi4dDqpmlqGHWyS3wvs+K+UQNykmdfMlobAQvnPKzeQIOPvCYX
	 y47G74BYQ3MH/PsALdLzEw+BnBYn+o2h7Dhy+A+tp4cBqqm7DDXHl5JWQ5SvPs383b05N
	 GoV4EA51NiTPv8cflJFVEBLGAW6wZLSuHjVb1PblMbXFMuzPz2BBmKHxboj/fJRncQGHN
	 YwV3jCuXXWPuicVNihC1UJUrB+D7JZvk2KVBceWflLAeoRRg0MTO0A9aWCN3gWX2ygze5
	 NUcJhwPSyZFOw5QI5xCLdEHhPk5EdBM4KeeA/cWOzsCv1zcezAw2WNKGTv7nrHMiZqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659904;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=93hnii9rk23W6EuJeBuU/OSr9//G5xqcpolv346Ytng=;
	b=2AJUzBt7qrtbGzXhi+W6lj5eURT1TnPMY3qstUDeHKEP2IcO1GHIziTzy/fKYZ3WkbQ0
	 IcpWwL7wkI4RZxH9AMpgYuJvFLaFwHMJ3fUIuyyTbdTBgo1Alqz6AzShx8/obgQQ28z07
	 IhxwgluiWWBVF6euQtB7JOXKL/78u3Ii8mto674x490vUCLILYnB+OUeCeg2qJPPRk+2C
	 O1WLRUlRxG+R1g0WLrg1a0BzkYbHneWNgSA0BJhMCwhpftUQxLzWN4vgjtyfvr3v8dhWh
	 I6QjGnRicn/rPwjJ0ShxFpTssqzgxEv4kEwIIsjpYo9BXUj/XlD8uSNbdMTzNbKsV1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jKprzRfl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ij9FmC7y;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6358260A2606;
	Mon,  7 Dec 2026 16:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6358260A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jKprzRfl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ij9FmC7y
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659902;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=93hnii9rk23W6EuJeBuU/OSr9//G5xqcpolv346Ytng=;
	b=jKprzRflJcAoBNjAstzaCmzftJASD5C1aXEwH7Lin99rbTbT/acQSU5cZroZflbbk1OmVJ
	KGg0eRrO/UW3nPRT7/P++X+kEd7Abc/cpZo+pUR8yNfHj2GBKCtd5U98uy29KUubHhDhQU
	JNIXZNgGahZLPwjPl2g9gO55LeFZkvyOX56is+korCzoj2XtDs/KXX0VcJfWWhjbnUijWC
	X1Cc9lGYN2X+vCuta6ohWHLMtUcB7YbkUrU1hlWyyJ2jlQZuCjiqi64siOkT+ZatksiaH3
	DjCX/5VW3FUaKqYxrvJ1xGrDOc1KXjtWMGepKAZIFZB3dqKNYcSHWEL1NeH/NA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659902;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=93hnii9rk23W6EuJeBuU/OSr9//G5xqcpolv346Ytng=;
	b=ij9FmC7yU62lzDbuKKWfC7bn+pZvaGZ7JHtcP27IECMcz507MvkUCUqoYYU+bTVyHOzwUg
	3AF9PNaUgWWkRiAQ==
Date: Mon, 07 Dec 2026 17:10:30 +0100
Subject: [PATCH 29/40] hrtimer: Move invalid clock id handling out of the
 switch statement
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
Message-Id: <20261207-auxclock-nanosleep-v1-29-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1495;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=eqQMNcWrse71xujm2jrfcTzkAa/YzKWeW8Yuztcv9Fo=;
 b=uUmOyANzyS6KW3ADGGQXJobv61jUUsQXS+1W5vp4M4R5YpWB+ywahO7+ebZ5TtLXA6YYM/NUD
 7AccpDaSYAQDnoQwzb+oc49pj7KUfgw7nGZ2PdVFxX88SsJkNKXG65E
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

New entries for auxiliary clocks are about the be added to these switch
statements. Moving the default out of the switch statement will allow
the new code to 'break' out of the switch into the default handling when
auxiliary clocks are not enabled.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 6fe5c636d52e..437a8fbac2aa 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -1911,10 +1911,10 @@ static inline int hrtimer_clockid_to_base(clockid_t clock_id)
 		return HRTIMER_BASE_BOOTTIME;
 	case CLOCK_TAI:
 		return HRTIMER_BASE_TAI;
-	default:
-		WARN(1, "Invalid clockid %d. Using MONOTONIC\n", clock_id);
-		return HRTIMER_BASE_MONOTONIC;
 	}
+
+	WARN(1, "Invalid clockid %d. Using MONOTONIC\n", clock_id);
+	return HRTIMER_BASE_MONOTONIC;
 }
 
 static ktime_t __hrtimer_cb_get_time(clockid_t clock_id)
@@ -1928,10 +1928,10 @@ static ktime_t __hrtimer_cb_get_time(clockid_t clock_id)
 		return ktime_get_boottime();
 	case CLOCK_TAI:
 		return ktime_get_clocktai();
-	default:
-		WARN(1, "Invalid clockid %d. Using MONOTONIC\n", clock_id);
-		return ktime_get();
 	}
+
+	WARN(1, "Invalid clockid %d. Using MONOTONIC\n", clock_id);
+	return ktime_get();
 }
 
 ktime_t hrtimer_cb_get_time(const struct hrtimer *timer)

-- 
2.56.1

