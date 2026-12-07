Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659886;
	b=n/HAJ+tGKSG+eOlZ1TOZWOecpS3lbgo31ep9GHBoLu5IgLtYhN6PdPkcSfq1Qh1Y42ee
	 D/HzadrwGUfrpAGnbqr/b2hwSJIMKtjjqCz840PADPqrM7xY6BGuixXTjJ7QRBMtN4oA2
	 cAulVj+Od77QpX/ghsV8IoIzVIjlcWtdME3gmPvQ7HT8GOuluUL8w3jN0AwWPW0wKmoWR
	 BaJYoOdLhmdHybHMS+JzFh61s9VAQkrMOMdeHahFgly1DkZdKNU4Boa/JD0FjcD2LuJqI
	 cN1Gn9sM2UB7UTi2Xtk0zGtccMZGOh6+F/GwksKmlL4qsqfbQo3c9jn+wrNqRGmho8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659886;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=iEiztBlS/XPn2/zuriOsiOBdiX63LB7Fz48Gds7u64I=;
	b=UdzZu4qxMVWgWN75qgLPLH1fwOC71PWA40t/RSa7gccciv6wHRQVOp43olK/65Y0CoNP
	 ao3hV74hV2YKo8DtzBpTB15NN84c8ZK+Ik75DQWScKhw6eo9uf9zgfvvt/QaoXRd5tWU6
	 1YuTs6Q2wxdswF5Xx1MdXCBD6VWnE79LPDLKX+6tNsxAURB1OUBO1xOJNn5hU5R03Pyfr
	 sE5FX9YjqtmuOTIeLrGKpGzLXt8MFOP9zT2+CND5QTdvlsboaeniwOkmXjhQQNgPDgN52
	 7gvEDZZQlNhTgrpKQOtKYwqJBhA28CiBFLgK0fAtdSc2PJdPPABmXD023nK8v4QHIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZEM4WmQJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=56DdeYPp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F368060A260F;
	Mon,  7 Dec 2026 16:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F368060A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZEM4WmQJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=56DdeYPp
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iEiztBlS/XPn2/zuriOsiOBdiX63LB7Fz48Gds7u64I=;
	b=ZEM4WmQJk7tu2+pF4AOP2aWl0YU/yB/+QcC/QY8u5ffzdZygUnxlRXd08bPao0Z1/Nwf7q
	Oj0ujXkGConikxZcnZ+aFKY/F7UXd/JQiXYwMr5EEZrAax655UZAYX/FAAjbJP7idrFcle
	vSTMd1yW31XGvsqBvr7QqgBPl187x/O96DvPw4xG3TMcoZULbd7HzGnNagdQbUkt6q0ASA
	itcZ6JoNRvRvWdLniWtbuY2b6qdPxKDC2OLTEY5VtIJUfo9cfv0Cct0gGYNXMm7FSL/Yz4
	rFbfw+kKmCmqoOQlsr7IaWb2/0ZJ9nvW3y17+Z6BOcLGgd/GFD/YsRG5LWKntw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iEiztBlS/XPn2/zuriOsiOBdiX63LB7Fz48Gds7u64I=;
	b=56DdeYPpyJuQM4LEr93kEo93PlcwrKgE3Uq6LGCyioW46LelZnodoQsfLkTmImGd11d88R
	CjiIX2zNHPi8mJBw==
Date: Mon, 07 Dec 2026 17:10:07 +0100
Subject: [PATCH 06/40] hrtimer: Introduce a helper to convert from
 clockbase to monotonic expiration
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
Message-Id: <20261207-auxclock-nanosleep-v1-6-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=3469;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=dYMRovzBNDAFoEvx0pe9tEGesnLaGj75yZLWXXY6ePo=;
 b=QjRRDfEqrNE1uiJwRlZLX46ChG/TZn+6CN6vxzb147g6k+4bWbpY8oCwRc6/UnU9yg6A8Nt0V
 NVc9ID0YkuzDmI+nSjDA6gSaNgTX4piyTvSYFY0RD/2MCjy+K0jfpqG
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The details of the conversion between clockbase expiration and their
corresponding monotonic expiration is about to change.

Add a helper to make these changes in a single place.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index 7b91a2c085d5..51e34ab35fb7 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -128,6 +128,11 @@ static inline bool hrtimer_base_is_online(struct hrtimer_cpu_base *base)
 		return likely(base->online);
 }
 
+static ktime_t hrtimer_expires_to_monotonic(const struct hrtimer_clock_base *base, ktime_t t)
+{
+	return ktime_sub(t, base->offset);
+}
+
 #ifdef CONFIG_HIGH_RES_TIMERS
 DEFINE_STATIC_KEY_FALSE(hrtimer_highres_enabled_key);
 
@@ -235,7 +240,7 @@ static bool hrtimer_suitable_target(struct hrtimer *timer, struct hrtimer_clock_
 	if (!hrtimer_base_is_online(this_cpu_base))
 		return true;
 
-	expires = ktime_sub(hrtimer_get_expires(timer), new_base->offset);
+	expires = hrtimer_expires_to_monotonic(new_base, hrtimer_get_expires(timer));
 
 	return expires >= new_base->cpu_base->expires_next;
 }
@@ -552,7 +557,7 @@ static ktime_t hrtimer_bases_next_event_without(struct hrtimer_cpu_base *cpu_bas
 	lockdep_assert_held(&cpu_base->lock);
 
 	for_each_active_base(base, cpu_base, active) {
-		expires = ktime_sub(base->expires_next, base->offset);
+		expires = hrtimer_expires_to_monotonic(base, base->expires_next);
 		if (expires >= expires_next)
 			continue;
 
@@ -566,7 +571,7 @@ static ktime_t hrtimer_bases_next_event_without(struct hrtimer_cpu_base *cpu_bas
 			node = timerqueue_linked_next(node);
 			if (!node)
 				continue;
-			expires = ktime_sub(node->expires, base->offset);
+			expires = hrtimer_expires_to_monotonic(base, node->expires);
 			if (expires >= expires_next)
 				continue;
 		}
@@ -592,7 +597,7 @@ static void hrtimer_bases_first(struct hrtimer_cpu_base *cpu_base,unsigned int a
 	ktime_t expires;
 
 	for_each_active_base(base, cpu_base, active) {
-		expires = ktime_sub(base->expires_next, base->offset);
+		expires = hrtimer_expires_to_monotonic(base, base->expires_next);
 		if (expires < *expires_next) {
 			*expires_next = expires;
 			*next_timer = clock_base_next_timer(base);
@@ -853,7 +858,7 @@ static void hrtimer_reprogram(struct hrtimer *timer, bool reprogram)
 
 	WARN_ON_ONCE(expires < 0);
 
-	expires = ktime_sub(expires, base->offset);
+	expires = hrtimer_expires_to_monotonic(base, expires);
 
 	if (timer->is_soft) {
 		/*
@@ -948,7 +953,7 @@ static bool update_needs_ipi(struct hrtimer_cpu_base *cpu_base, unsigned int act
 		struct timerqueue_linked_node *next;
 
 		next = timerqueue_linked_first(&base->active);
-		expires = ktime_sub(next->expires, base->offset);
+		expires = hrtimer_expires_to_monotonic(base, next->expires);
 		if (expires < cpu_base->expires_next)
 			return true;
 
@@ -1564,7 +1569,7 @@ static inline bool hrtimer_check_user_timer(struct hrtimer *timer)
 	expires = hrtimer_get_softexpires(timer);
 
 	/* Convert to monotonic */
-	expires = ktime_sub(expires, timer->base->offset);
+	expires = hrtimer_expires_to_monotonic(timer->base, expires);
 
 	/*
 	 * Check whether this timer will end up as the first expiring timer in

-- 
2.56.1

