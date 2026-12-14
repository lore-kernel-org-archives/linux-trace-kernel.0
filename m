Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265848;
	b=LE7tx17suH/lVrnzwlq19vkAcXKHwCU0DaYFsyKWio43wf/cU80GR5goxAdDLr/g9X4n
	 t2BjQlwxGK3EbA9C3cCYvIxkoQaveSt6j1hDVACx1ERvub6/0XLyUtT4F/9a0PtcZ/XTQ
	 zbO1YVClfXxU0v3+/RJJnU3PLViWGEOab0D5P1uQY0jihBllCL5KYvpQRTqioBIuL99dE
	 hbsSy9GxCGEy1swDL5klmprcfOTqGkoO1/Rjqmb0MBtQKo/WS3a3w+hLzMtoTjX9w5vWs
	 fLTHL/Hf67JH0qhQg5j0RSlBT2OyYB1yWFP3Gz14X33hegho+CZM18v8OvQDDgCAmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265848;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Drfha/niHifWh15oxSqIbK8Y//zLlR7WRPgUvKhXkIA=;
	b=ePaXbPC2P2hNmibeY42pd0o2O1vBD7N2fDI+mFKd0fd8k/N/hUgohmwFlDgBSxXFt2Qs
	 TaKSx/K+vImMsBYoYUfBL7KfRJVftDHGdN2seR9qFjq/faJqzx2spgA17bDIEemuVNWLl
	 oIc7pTBnuXhJehfYabwD3bL7/R31GhQQ21PGepSfxKTBtkHWKMY00EPClsRYXI1vK/Rih
	 GNO4vsLUle7WtsS7Z58EA/NBcd/4dbdurdrwKx5bmSKV9mzicKLbyu9UGaLQV2bcMV5/G
	 2n+60zlpk6s+B0hve1CeIKZWGJsfvADOjbYurkLKxFfRp99/BMNZ64kLUJPbXfKivxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r9ybr0Rb;
	arc=none smtp.remote-ip=91.218.175.54
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A8A606A32C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A8A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r9ybr0Rb
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x5BU8kTvydMUn75zN/7KabzhbITi6vvYFY6IRFP/wh4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265845; v=1; x=1797870645;
 b=r9ybr0RbmDNEjICVjk1dQo6vTUVjIVodsZ330CKEPLrA0qnZrkEhb3d9+OS4vcyCLPzs5Ims
 3BMeU8Rbf2Zx1cGnqptu6ai5zEoRG1VAIHBljd9iPC0avi30ZZwQS27QRFw05uEHgaeR3Xta1cO
 6w2zNf7r5BPgd5Y/nuGSx90g=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 02930d574fec07e8;
	Mon, 14 Dec 2026 16:30:43 +0000
X-Mizu-Trace-ID: 02930d574fec07e8
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v9 02/15] rv: Fix ha_monitor timer and invariant underflow
Date: Tue, 15 Dec 2026 00:29:58 +0800
Message-Id: <fa2743507eea91d939ef2d82065bbeb0b4e80f3c.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Wen Yang <wen.yang@linux.dev>

ha_start_timer_ns() and ha_start_timer_jiffy() compute the remaining
budget as expire - passed.  Once the elapsed time exceeds the budget (a
transition after the invariant should have fired, before the timer
callback ran), the unsigned subtraction
underflows to a huge value and the timer is scheduled far into the
future instead of expiring immediately, so the monitor stops enforcing
the budget.

ha_check_invariant_ns() and ha_check_invariant_jiffy() subtract expire
from the current time, which underflows when the system uptime is still
below expire (a monitor armed early in boot with a large budget),
reporting a false violation.

Clamp the timer remainder to 0 (fire immediately) when passed >= expire.
In the invariant checks read the stored timestamp once, accept it when
it is not before the current time and compare the elapsed time against
expire otherwise.  Neither expression can wrap, including for a clock
still holding ENV_INVALID_VALUE.

Fixes: f5587d1b6ec9 ("rv: Add Hybrid Automata monitor type")
Fixes: ab2900ae252b ("rv: Simplify hybrid automata monitors's clock variables")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Suggested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 include/rv/ha_monitor.h | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
index ae739c8d82e6..58a2e6f8dbad 100644
--- a/include/rv/ha_monitor.h
+++ b/include/rv/ha_monitor.h
@@ -371,7 +371,9 @@ static inline void ha_reset_clk_ns(struct ha_monitor *ha_mon, enum envs env, u64
 static inline bool ha_check_invariant_ns(struct ha_monitor *ha_mon, enum envs env,
 					 u64 time_ns, u64 expire_ns)
 {
-	return READ_ONCE(ha_mon->env_store[env]) >= time_ns - expire_ns;
+	u64 store = READ_ONCE(ha_mon->env_store[env]);
+
+	return store >= time_ns || time_ns - store <= expire_ns;
 }
 /*
  * ha_invariant_passed_ns - prepare the invariant and return the time since reset
@@ -399,7 +401,10 @@ static inline void ha_reset_clk_jiffy(struct ha_monitor *ha_mon, enum envs env)
 static inline bool ha_check_invariant_jiffy(struct ha_monitor *ha_mon, enum envs env,
 					    u64 time_ns, u64 expire_jiffy)
 {
-	return time_after64(READ_ONCE(ha_mon->env_store[env]), get_jiffies_64() - expire_jiffy);
+	u64 store = READ_ONCE(ha_mon->env_store[env]);
+	u64 now = get_jiffies_64();
+
+	return store >= now || now - store < expire_jiffy;
 }
 /*
  * ha_invariant_passed_jiffy - prepare the invariant and return the time since reset
@@ -430,6 +435,14 @@ static inline void ha_inv_to_guard(struct ha_monitor *ha_mon, enum envs env,
 	WRITE_ONCE(ha_mon->env_store[env], READ_ONCE(ha_mon->env_store[env]) - value);
 }
 
+/*
+ * ha_time_left - time left before expire, 0 once it already passed
+ */
+static inline u64 ha_time_left(u64 passed, u64 expire)
+{
+	return passed < expire ? expire - passed : 0;
+}
+
 #if HA_TIMER_TYPE == HA_TIMER_WHEEL
 /*
  * Helper functions to handle the monitor timer.
@@ -459,15 +472,17 @@ static inline void ha_start_timer_jiffy(struct ha_monitor *ha_mon, enum envs env
 {
 	u64 passed = ha_invariant_passed_jiffy(ha_mon, env, time_ns);
 
-	mod_timer(&ha_mon->timer, get_jiffies_64() + expire - passed);
+	mod_timer(&ha_mon->timer,
+		  get_jiffies_64() + ha_time_left(passed, expire));
 }
 static inline void ha_start_timer_ns(struct ha_monitor *ha_mon, enum envs env,
 				     u64 expire, u64 time_ns)
 {
 	u64 passed = ha_invariant_passed_ns(ha_mon, env, time_ns);
+	u64 delay = ha_time_left(passed, expire);
 
 	ha_start_timer_jiffy(ha_mon, ENV_MAX_STORED,
-			     nsecs_to_jiffies(expire - passed + TICK_NSEC - 1), time_ns);
+			     nsecs_to_jiffies(delay + TICK_NSEC - 1), time_ns);
 }
 /*
  * ha_cancel_timer - Cancel the timer
@@ -514,7 +529,8 @@ static inline void ha_start_timer_ns(struct ha_monitor *ha_mon, enum envs env,
 
 	if (RV_MON_TYPE == RV_MON_PER_CPU)
 		mode |= HRTIMER_MODE_PINNED;
-	hrtimer_start(&ha_mon->hrtimer, ns_to_ktime(expire - passed), mode);
+	hrtimer_start(&ha_mon->hrtimer,
+		      ns_to_ktime(ha_time_left(passed, expire)), mode);
 }
 static inline void ha_start_timer_jiffy(struct ha_monitor *ha_mon, enum envs env,
 					u64 expire, u64 time_ns)
@@ -522,7 +538,8 @@ static inline void ha_start_timer_jiffy(struct ha_monitor *ha_mon, enum envs env
 	u64 passed = ha_invariant_passed_jiffy(ha_mon, env, time_ns);
 
 	ha_start_timer_ns(ha_mon, ENV_MAX_STORED,
-			  jiffies_to_nsecs(expire - passed), time_ns);
+			  jiffies_to_nsecs(ha_time_left(passed, expire)),
+			  time_ns);
 }
 /*
  * ha_cancel_timer - Cancel the timer
-- 
2.25.1

