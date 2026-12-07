Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659910;
	b=Ugd895sGqpEY/0IfoMDelwJoQMkWkSJm7OcobvqwOHUy4pM54vgAFvt47eYP8o0PT50F
	 3l9yIs1gW4w7snznLICCW3RoolIRU00R0Bwg+vl0iXBakvpTboBmLzkhrnSSsLKhdS316
	 BpeVopqPVdSk3cXjmqRBosxjuq4Sfy51gKybrTcZcK3HXHj9Gv467nigB4gscRW6bkEdW
	 /9QCem14drTyAwEEIBHfUOejQATEwvE8fccCK+WRyc1saoX3cu1FoPPfJ1zYRrsIpQKwY
	 ColeOHxFR46nmFOhtYdk/S5D73Sa5UrSI7GVrQ/ZoyA5Oyh7p5t8N0EgclKLlWOubJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659910;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=ryX6VUE0jFn0PJoYgc/5UQa3F4//Et3DVi/xsdHBYEM=;
	b=rIJPePhUxW8sxVQC+HpvX5sFfSxqTNJbgOmDxeR91Cxkns0JL7SprycySW0pJ8o+hi1P
	 sfYHjRpzsm3f1Pzb/paBUGvCslmfWhR4aOksaLgstlX+kJatjPwBgfsONkfVMyOqzChqF
	 A0ZZkcrns2eqbcU/MiJqrG6Ws2lcOSZ96Oq/mmLnx/hR/ov5Xxb5/db6Vw3rWIjht6FQK
	 0Kah9wdc/ayoOPIu3CQAoYxy1+j3JERDS8/CQf7QGVUwIy23NC4A62wzs7J9d/8OkKeRl
	 REkglsj41YBDhBWbRinhoyWD4ig7nmlIoIZqEnn0YkHgHtRr93IBlrsUP9oDxWzxZ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hGC+OBZj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XO2Mw6wM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7DA606D6FA;
	Mon,  7 Dec 2026 16:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7DA606D6FA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hGC+OBZj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XO2Mw6wM
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659908;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ryX6VUE0jFn0PJoYgc/5UQa3F4//Et3DVi/xsdHBYEM=;
	b=hGC+OBZjvGAE758LLLKhcBwSkivcCK1WFCvB2fqh1hS//VdgJKCtVdYTrFuMT/QJTqnrEF
	nxijmcvTYrI4MVhWjStdwBnIFqEzO0s6aZexfAAv1EeR23IIJeaKaSZkmXKVOt9CxUfsuU
	3rMwGZDV+AVEysyrc+sMwNRWZ4N/NUSUh5pyQ1TkZ8/pIOOW4ZajSMaa7TcRZBwKwvxrzm
	Hy9UpxqAkDXei63CcrVfTj7v3M8AQYfPkyWCEBz1H5i5Cxg8nnnD3rPxCNVrJ4IfScdiXn
	TV6zsK58HybzfJYe1DVdOrwCO18gaIM9tP2tedo5PKxrfvyE/qQjvDKotQukNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659908;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ryX6VUE0jFn0PJoYgc/5UQa3F4//Et3DVi/xsdHBYEM=;
	b=XO2Mw6wMo9721QkmDEbJihMCF9jAsmHd+YP98X4R/l17JXYmTdFaEx8TcAqEfvqTsVH48k
	VZADumK8l+QSJCAA==
Date: Mon, 07 Dec 2026 17:10:36 +0100
Subject: [PATCH 35/40] hrtimer: Return ENODEV on timer abort during
 hrtimer_nanosleep()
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
Message-Id: <20261207-auxclock-nanosleep-v1-35-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=797;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=LkYIvlv71Qoht+ZJuuTly5ryDnSl6b8egR34OH/pqo0=;
 b=hNcYR4dgwGL+RN5VhfKW2BVIPOM7zksoDzCEOZQ5uJMc1/MGc35xe59sudg7TNrf2k9AyzB1Z
 tYzz/XmPVvCC+BRJqFX6u9WR0Uil/vrmtyvsUrRkTmZKcpIH8lJOoNU
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

clock_nanosleep() for auxiliary clock timers should return ENODEV when
the clock is disabled. A disabled clock is signalled through a timer
abort.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 60b7c5d5d0a0..6cc9549ffd09 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -2595,6 +2595,11 @@ static int __sched do_nanosleep(struct hrtimer_sleeper *t, enum hrtimer_mode mod
 
 	__set_current_state(TASK_RUNNING);
 
+	if (hrtimer_is_aborted(&t->timer)) {
+		/* Disabled auxiliary clock. */
+		return -ENODEV;
+	}
+
 	if (!hrtimer_sleeper_task_get(t))
 		return 0;
 

-- 
2.56.1

