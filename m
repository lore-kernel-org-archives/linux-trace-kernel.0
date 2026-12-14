Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265839;
	b=FIV3bLqS/IRlP4dhSyk1wR51MalSvI4kBU9dLxNC+U4cUL1YeyChoOHINJZhAobAJmIM
	 VAppxc8/6ZpOqSvb99PKpB/ZM0sdBtVgyvo9qC0wTZuLbq0O0GBRDpm7q1OYyKvhM+XKp
	 RQ/NTwUkZb6DIlRr6n9MmmQYs1MlAPAEAxiyN5c6CY/yDpw1Qb1BJuyj4txqg9FF38UPX
	 AKYcq8eyiuuW1GVz2BVtUcNsKyri+5N19vJZtAg5KAzJ6DlqGuUClHRmTtvAQ1fPnh5dP
	 /tBeQiJZk5KHaNYr8R6x7OBLv1KmV7Wc7KtnFsOW7B1txWGW4shG+u8Ox9Hc4Bl+QhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265839;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gw7oxPNYF/Ho3nUf2vGzOxdYSmHs762MbYE5aKAjR7w=;
	b=O/fxZV+I+coXeuiP9BxC+U7CJv2xDTE0YexiRNpecXQfRtLBuwuNcNEJQxSTEVVv+k/D
	 axZ59mot6Wlr2iIxA4vkkQ8567RNyl2JRF9McAVvIe7+GCO7LLygrzNE2wtbQ3DwyUlDg
	 Q/c9FdMPUcC6H+bCU1lIsze7SabvSuxW+nIiXQ9wRIm8wrvg94BxbRbAc0H2FPyRwvVnq
	 xNKRvJuDlxrWWOwUcdQISGlq+7vWaFalXD0qIxovkia5CZGnMtVVMl1YfPN9J5gpWSbRz
	 ablwhyHp0ZCDiEHSNV89emu2w84CBVufFooaGa4B6S/G6RMhh8YO5dmHgwADBsvau2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wsy2m3vG;
	arc=none smtp.remote-ip=91.218.175.50
Received: from mta0.migadu.com (out-50.mta0.migadu.com [91.218.175.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C74606A32E
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C74606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wsy2m3vG
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DNrtO+oy7wQF4jt52Oqb+4VtKC8JUWvsSypU1D33NZc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265836; v=1; x=1797870636;
 b=Wsy2m3vGVCWfsikY8VwN8OYVIDR68cQG1vp0uQ70YGkfB4CPmhSNJ8oJTlukoo8nq9AB6Fhj
 F5vDaDoOCqIfX36ZliUE/2AJ3kyLpQZtDykkcR2jiAMAvhU4hs15Zb6+6FFbQH76PC3eFXKNMjR
 CJ5xHm8abOOZjxdWLhzy7ER4=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id a971b6bc99661b2f;
	Mon, 14 Dec 2026 16:30:35 +0000
X-Mizu-Trace-ID: a971b6bc99661b2f
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 01/15] rv: Represent uninitialised and dying DA monitors
Date: Tue, 15 Dec 2026 00:29:57 +0800
Message-Id: <c268ae54bfd30593df25d0d4114f79aadd496671.1797263673.git.wen.yang@linux.dev>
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

From: Gabriele Monaco <gmonaco@redhat.com>

DA monitors overload the monitoring field to represent states that don't
belong to it. For example, it is used to understand whether a timer (HA)
was set up and hence needs cancelling.
Racing events may cause a monitor to reset its monitoring flag while
concurrently a timer is started, so the monitoring flag loses meaning.

Add 2 new flags in the struct da_monitor without increasing its size:
* started: the monitor was started at least once
* dead: the destruction of the monitor was started

These flags keep their status on reset and allow to understand when a
monitor needs a timer to be set-up, can cancel an already initialised
timer, or should stop starting/handling events to avoid races.

These flags don't avoid use after free issues by themselves, but coupled
with an RCU grace period before freeing monitors (where applicable), can
guarantee no resources are used after free.

The started flag is published with smp_store_release() and read with
smp_load_acquire(), so the free path on another CPU sees the timer
set up.

The timer callback reports a timeout only if the invariant of the
state it lands in is violated: a timer can outlive the session that
armed it.

Fixes: 700782ec8f65 ("rv: Add automatic cleanup handlers for per-task HA monitors")
Fixes: f5587d1b6ec9 ("rv: Add Hybrid Automata monitor type")
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
Tested-by: Wen Yang <wen.yang@linux.dev>
---
 include/linux/rv.h      |  2 ++
 include/rv/da_monitor.h | 64 ++++++++++++++++++++++++++++++++---------
 include/rv/ha_monitor.h | 32 +++++++++++++++++++--
 3 files changed, 82 insertions(+), 16 deletions(-)

diff --git a/include/linux/rv.h b/include/linux/rv.h
index d83d1a98344e..438a804d3730 100644
--- a/include/linux/rv.h
+++ b/include/linux/rv.h
@@ -33,6 +33,8 @@ typedef unsigned int da_state_t;
  */
 struct da_monitor {
 	bool		monitoring;
+	bool		started;
+	bool		dead;
 	da_state_t	curr_state;
 };
 
diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
index 942b35428ccd..e905c1c1761e 100644
--- a/include/rv/da_monitor.h
+++ b/include/rv/da_monitor.h
@@ -97,6 +97,33 @@ static inline void da_monitor_reset_state(struct da_monitor *da_mon)
 	smp_store_release(&da_mon->curr_state, model_get_initial_state());
 }
 
+/*
+ * da_monitor_reset_init - reset a monitor and clear the startup flags
+ */
+static inline void da_monitor_reset_init(struct da_monitor *da_mon)
+{
+	WRITE_ONCE(da_mon->started, false);
+	WRITE_ONCE(da_mon->dead, false);
+	da_monitor_reset_state(da_mon);
+}
+
+/*
+ * da_monitor_started - returns true once da_monitor_start() ran
+ */
+static inline bool da_monitor_started(struct da_monitor *da_mon)
+{
+	/* Pairs with smp_store_release in da_monitor_start(). */
+	return smp_load_acquire(&da_mon->started);
+}
+
+/*
+ * da_monitor_dead - returns true once the monitor storage is being destroyed
+ */
+static inline bool da_monitor_dead(struct da_monitor *da_mon)
+{
+	return READ_ONCE(da_mon->dead);
+}
+
 /*
  * da_monitor_reset - reset a monitor and setting it to init state
  */
@@ -110,6 +137,8 @@ static inline void __da_monitor_start(struct da_monitor *da_mon, da_state_t stat
 {
 	da_mon->curr_state = state;
 	da_monitor_init_hook(da_mon);
+	/* Pairs with smp_load_acquire in da_monitor_started(). */
+	smp_store_release(&da_mon->started, true);
 	/* Pairs with smp_load_acquire in da_monitoring(). */
 	smp_store_release(&da_mon->monitoring, 1);
 }
@@ -173,6 +202,10 @@ static inline bool da_monitor_handling_event(struct da_monitor *da_mon)
 	if (unlikely(!da_monitoring(da_mon)))
 		return 0;
 
+	/* storage is going away: a stale reader may still resolve it */
+	if (unlikely(da_monitor_dead(da_mon)))
+		return 0;
+
 	return 1;
 }
 
@@ -211,11 +244,11 @@ static void da_monitor_reset_all(void)
 }
 
 /*
- * da_monitor_reset_state_all - reset the single monitor
+ * da_monitor_reset_init_all - reset the single monitor
  */
-static inline void da_monitor_reset_state_all(void)
+static inline void da_monitor_reset_init_all(void)
 {
-	__da_monitor_reset_all(da_monitor_reset_state);
+	__da_monitor_reset_all(da_monitor_reset_init);
 }
 
 /*
@@ -223,7 +256,7 @@ static inline void da_monitor_reset_state_all(void)
  */
 static inline int da_monitor_init(void)
 {
-	da_monitor_reset_state_all();
+	da_monitor_reset_init_all();
 	return 0;
 }
 
@@ -281,11 +314,11 @@ static void da_monitor_reset_all(void)
 }
 
 /*
- * da_monitor_reset_state_all - reset all CPUs' monitor
+ * da_monitor_reset_init_all - reset all CPUs' monitor
  */
-static inline void da_monitor_reset_state_all(void)
+static inline void da_monitor_reset_init_all(void)
 {
-	__da_monitor_reset_all(da_monitor_reset_state);
+	__da_monitor_reset_all(da_monitor_reset_init);
 }
 
 /*
@@ -298,7 +331,7 @@ static inline int da_monitor_init(void)
 	if (retval)
 		return retval;
 
-	da_monitor_reset_state_all();
+	da_monitor_reset_init_all();
 	return 0;
 }
 
@@ -376,9 +409,9 @@ static void da_monitor_reset_all(void)
 	__da_monitor_reset_all(da_monitor_reset);
 }
 
-static inline void da_monitor_reset_state_all(void)
+static inline void da_monitor_reset_init_all(void)
 {
-	__da_monitor_reset_all(da_monitor_reset_state);
+	__da_monitor_reset_all(da_monitor_reset_init);
 }
 
 /*
@@ -397,7 +430,7 @@ static int da_monitor_init(void)
 
 	task_mon_slot = slot;
 
-	da_monitor_reset_state_all();
+	da_monitor_reset_init_all();
 	return 0;
 }
 
@@ -585,6 +618,7 @@ static inline void da_destroy_storage(da_id_type id)
 
 	if (!mon_storage)
 		return;
+	WRITE_ONCE(mon_storage->rv.da_mon.dead, true);
 	da_monitor_reset_hook(&mon_storage->rv.da_mon);
 	hash_del_rcu(&mon_storage->node);
 	kfree_rcu(mon_storage, rcu);
@@ -605,9 +639,9 @@ static void da_monitor_reset_all(void)
 	__da_monitor_reset_all(da_monitor_reset);
 }
 
-static inline void da_monitor_reset_state_all(void)
+static inline void da_monitor_reset_init_all(void)
 {
-	__da_monitor_reset_all(da_monitor_reset_state);
+	__da_monitor_reset_all(da_monitor_reset_init);
 }
 
 static inline int da_monitor_init(void)
@@ -762,6 +796,8 @@ static inline bool __da_handle_start_event(struct da_monitor *da_mon,
 {
 	if (!da_monitor_enabled())
 		return 0;
+	if (unlikely(da_monitor_dead(da_mon)))
+		return 0;
 	if (unlikely(!da_monitoring(da_mon))) {
 		da_monitor_start(da_mon);
 		return 0;
@@ -777,6 +813,8 @@ static inline bool __da_handle_start_run_event(struct da_monitor *da_mon,
 {
 	if (!da_monitor_enabled())
 		return 0;
+	if (unlikely(da_monitor_dead(da_mon)))
+		return 0;
 	if (unlikely(!da_monitoring(da_mon)))
 		da_monitor_start_unaccounted(da_mon);
 
diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
index 78d1bb80aefd..ae739c8d82e6 100644
--- a/include/rv/ha_monitor.h
+++ b/include/rv/ha_monitor.h
@@ -164,6 +164,13 @@ static bool ha_verify_constraint(struct ha_monitor *ha_mon,
 				 enum events event,
 				 enum states next_state,
 				 u64 time_ns);
+#if HA_TIMER_TYPE != HA_TIMER_NONE
+static inline bool ha_verify_invariants(struct ha_monitor *ha_mon,
+					enum states curr_state,
+					enum events event,
+					enum states next_state,
+					u64 time_ns);
+#endif
 
 /*
  * ha_monitor_reset_all_stored - reset all environment variables in the monitor
@@ -186,7 +193,8 @@ static inline void ha_monitor_init_env(struct da_monitor *da_mon)
 	struct ha_monitor *ha_mon = to_ha_monitor(da_mon);
 
 	ha_monitor_reset_all_stored(ha_mon);
-	ha_setup_timer(ha_mon);
+	if (!da_monitor_started(da_mon))
+		ha_setup_timer(ha_mon);
 }
 
 /*
@@ -201,7 +209,7 @@ static inline void ha_monitor_reset_env(struct da_monitor *da_mon)
 {
 	struct ha_monitor *ha_mon = to_ha_monitor(da_mon);
 
-	if (likely(da_monitoring(da_mon)))
+	if (likely(da_monitor_started(da_mon)))
 		ha_cancel_timer(ha_mon);
 }
 
@@ -249,7 +257,8 @@ static void ha_handle_sched_process_exit(void *data, struct task_struct *p,
 {
 	struct da_monitor *da_mon = da_get_monitor(p);
 
-	if (likely(da_monitoring(da_mon))) {
+	WRITE_ONCE(da_mon->dead, true);
+	if (likely(da_monitor_started(da_mon))) {
 		da_monitor_reset(da_mon);
 		ha_cancel_timer_sync(to_ha_monitor(da_mon));
 	}
@@ -293,6 +302,21 @@ static bool ha_monitor_handle_constraint(struct da_monitor *da_mon,
 	return false;
 }
 
+/* A timer can outlive the session that armed it. */
+#if HA_TIMER_TYPE != HA_TIMER_NONE
+static inline bool ha_timer_stale(struct ha_monitor *ha_mon,
+				  enum states state, u64 time_ns)
+{
+	return ha_verify_invariants(ha_mon, state, EVENT_NONE, state, time_ns);
+}
+#else
+static inline bool ha_timer_stale(struct ha_monitor *ha_mon,
+				  enum states state, u64 time_ns)
+{
+	return false;
+}
+#endif
+
 /*
  * __ha_monitor_timer_callback - generic callback representation
  *
@@ -317,6 +341,8 @@ static inline void __ha_monitor_timer_callback(struct ha_monitor *ha_mon)
 		return;
 
 	time_ns = ha_get_ns();
+	if (ha_timer_stale(ha_mon, curr_state, time_ns))
+		return;
 	ha_get_env_string(&env_string, ha_mon, time_ns);
 	ha_react(curr_state, EVENT_NONE, env_string.buffer);
 	ha_trace_error_env(ha_mon, model_get_state_name(curr_state),
-- 
2.25.1

