Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659912;
	b=GIRwyqOmfI9VuzD2q+mLkHjUC/bHcRR9KwTOLe+hTeUqhCtgjrFDZXeMOr0eKxVMkCVF
	 I4zQkxT97DQdS6jtoMLBj5Wb2FOvd0dcknUnsoxfEWwNsfzdBzEQNk8koiSZh6aJWgZOz
	 ithi2XAHIN5f/7Z99QeXpS11SBsVStAzqAPKNH1oPyDgye2rG9Ys/ev6WTCIUdbHNDsLU
	 nB3mzWXAcmKjPExUci1Pd6/QBc8beFLB8auukNEwQkIyguVdDK+TgBY/+LJ/dcGqhN3Bt
	 uYZWW5U3fCqqXjFaEtyK3tiXnx3JeLrEQcIQaM9OwlKDMTpoMFTotUI3M6VnxC1y97Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659912;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=GP4TE7J79GPdJbANu77cvT2laZqj12f4e4auq2McDRk=;
	b=YAzZzXVobvB3BuoRO9xxXrsR6EXCE1/ycMGjOzd4s1yvZHX8bMyX4sThcEzubNeizjmZ
	 q0NA3udKWIinzQZV2z+/4HBGGXWfvpUoR3OiGnRhrM0LGSh+QBFvgLTCbPZVdfZVQK7L3
	 OeKsSOqebrWcBSHJGZYFmXLXYfVsYoYckG/7ffG7IyLoWNFZMGSnef/fVCISwW9jgiARS
	 I/1W4VFWHv/kTXrL8e9TVsrj3zDwx9ob4tkcnRgLMnR1WRIL7oIOKcGdG4cmSmImVX/Nz
	 I4Itwk1YO/cCKRFioK359l/a2QbLisXvekAF6yKRQPTYMo+zGG5Ezd2M1aLA8TmY1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mwSZgaxN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FgD7eWUE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443D7606E4B7;
	Mon,  7 Dec 2026 16:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443D7606E4B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mwSZgaxN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FgD7eWUE
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GP4TE7J79GPdJbANu77cvT2laZqj12f4e4auq2McDRk=;
	b=mwSZgaxNcPoxf66HqRNGEQcrsTKq3y9AiKKh6w6NnzP0vyKUeG9KST9kbSfJokwObl3Ihq
	dGm99IKca6uyrPvBIM1ciuyagnTtaK2gTFEhw90E499u8O/fzUosY9K8oVGAzxLVdp509v
	3CuElAK1yP/glBhEnY073pLLhCz1w/dAb7lZgiYKZp2Unlq7pNvv27GHEyRYiSOBKoi5Nh
	LxHZAlA0kCskPGrJP80vKPihS2hC+6dRY0SpuvycWRdXTX5zMeCS47EXq1Vzi5LXJVpTEF
	pNuj3gLCP9jXLc8tsxWIdtl8Ip+j/JIAhq+TAG77IiRlUNiP1S5Nxiq+hHB4CA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GP4TE7J79GPdJbANu77cvT2laZqj12f4e4auq2McDRk=;
	b=FgD7eWUEf9aXL4OdYnu2kIPP0g3UhfXJUyec34dktnS4bmjp+QSNRL4S8uafT5V9WxqYoP
	bQjz5rJ8FFi1J0AQ==
Date: Mon, 07 Dec 2026 17:10:39 +0100
Subject: [PATCH 38/40] selftests: timers: nsleep-lat: Test auxiliary clocks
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
Message-Id: <20261207-auxclock-nanosleep-v1-38-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=810;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=tCciTlW4NfIaxReWEi0yJhIlEMg33A41Gjvhbdg3VAI=;
 b=dqT2wVc9yZMKjFrXNo5Zc+J7QiXbmFxC3eSl9eUlZwNg9xlLACneR4rld9bBPUfbWsKCqd8a3
 D867ZeNFm4/C1R6UoqatPAxZYLuxSEmIar7qlXKZnd7zUjRLeEvCKmq
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Extend the tests to also handle auxiliary clocks.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 tools/testing/selftests/timers/nsleep-lat.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/timers/nsleep-lat.c b/tools/testing/selftests/timers/nsleep-lat.c
index 5de0051ac8e3..3f02d3ea787b 100644
--- a/tools/testing/selftests/timers/nsleep-lat.c
+++ b/tools/testing/selftests/timers/nsleep-lat.c
@@ -113,6 +113,14 @@ int main(int argc, char **argv)
 		CLOCK_BOOTTIME_ALARM,
 		CLOCK_REALTIME_ALARM,
 		CLOCK_TAI,
+		CLOCK_AUX + 0,
+		CLOCK_AUX + 1,
+		CLOCK_AUX + 2,
+		CLOCK_AUX + 3,
+		CLOCK_AUX + 4,
+		CLOCK_AUX + 5,
+		CLOCK_AUX + 6,
+		CLOCK_AUX + 7,
 	};
 
 	ksft_print_header();

-- 
2.56.1

