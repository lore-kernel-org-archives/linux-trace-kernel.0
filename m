Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265879;
	b=MeNAtZuGY2U8quIBFuRR7FoMI7rcxerS8n9vSFl7g1mielbvBqTtKw3wiTv0bfvfKYzx
	 R8JskMrSUgN/nOZZ7bx8LSMdVfAlc0Y/FmXU3L92veQxh6IxCIAxsxJ4gpTXhTYCtm0mK
	 L5TirkZNJG+GqNyd9U3OuWaDY6eDAkBrAFrU4G93x3HPR2druMn3SGn9CbVj83PwvG+PJ
	 j6Xk29fkdOciv5ShtwT4nWW6bvz3otL9W7VzeC5b5dzDLUYj18Et4lwH2LyrdRFQM4X+C
	 XA3m75+F6ehdyKWGjqRxlc2RNFNKh5P201ZTrZedUgUDr+QRRC24/EeZC+GOriyWF2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265879;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xIOYoSH3SwUaVDhDmfRaUFBV05XNDgXWvDXg7i9PQg4=;
	b=Rt9UuCX+RcZN1j5OqFekAIWsG18nQJO8yk+YB+jlXUffdH3Zq6OnMnPcYHvQp+Qs13mp
	 jI70+peK/cg2UXy9h4/BzTgKIRYvfNBl/ZeKmrcIq3jnVUcpfZ98SjuxDa91ddo1EjW5j
	 Vo64VwAWnYgq/Gota6vJNKoyphjZEs+blmOPWOdK82sKl6uVktepwIbei798LblBNomFR
	 dFxvt8/7ev57XJyBggdquQR1Vb3jjh81fQwVKu2gUOt358A6CoYUzTKvJ+DGTVJki9YA4
	 xIv3E3Rnzhb85Pu5tAfwHReFDRZKXj/7cecYBSCBbLKKvMM/8LX49QGp9H4URrPEqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oVL3jw9j;
	arc=none smtp.remote-ip=91.218.175.79
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63A8606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oVL3jw9j
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Qpi2L5J7apQ+ZS0ge33il2jfiBAnDlQ1KZdJE8xQBjE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265876; v=1; x=1797870676;
 b=oVL3jw9joxY9+OYpJkJpH0V7s4woZ9EKhwmdzyHD0JN9nHLltIbNf0+milHluwLfCzTQ96jz
 c1A24HXaCCouAGQI136LhdMutcXT1Zxx4yUG6BQMpM+SQ9zyupXtc8JMnJFlt7/Z0ZWxE2sgkBh
 iuHeo7v4eotUDMDHhIbQo6Ck=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 96133d768ecc6ea8;
	Mon, 14 Dec 2026 16:31:16 +0000
X-Mizu-Trace-ID: 96133d768ecc6ea8
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 05/15] rv: Disarm HA timers on the storage free path
Date: Tue, 15 Dec 2026 00:30:01 +0800
Message-Id: <e55a9daee462611cc1261e067473edd0cfd175d3.1797263673.git.wen.yang@linux.dev>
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

da_destroy_storage() cancels the HA timer before hash_del_rcu(), so a
handler that looked the storage earlier can rearm it afterwards. The
timer then stays queued on a storage frees a grace period later, and
fires on freed memory. A monitor cannot close this from its own
handlers: any cancel it issues precedes the unlink.

Add da_monitor_free_hook(), called right before a storage is freed, from
the RCU callback and from da_monitor_destroy().  HA monitors disarm the
timer there. Replace kfree_rcu() with call_rcu() so there is a callback to
hook.

Use da_monitor_started() rather than da_monitoring(): a reset clears
monitoring while a handler can still rearm the timer, and storages whose
monitor never started have no timer set up.

da_monitor_destroy() now ends with rcu_barrier(). Without the
barrier a timer still armed on one of them can fire after the monitor
is re-enabled and report a violation in the new session.

Fixes: 4a24127bd6cb ("rv: Add support for per-object monitors in DA/HA")
Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
Closes: https://lore.kernel.org/r/20261130044335.31832-1-kmehltretter@gmail.com
Suggested-by: Gabriele Monaco <gmonaco@redhat.com>
Reviewed-by: Gabriele Monaco <gmonaco@redhat.com>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 include/rv/da_monitor.h | 30 +++++++++++++++++++++++++++++-
 include/rv/ha_monitor.h |  8 ++++++++
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
index e905c1c1761e..08a34e71ca83 100644
--- a/include/rv/da_monitor.h
+++ b/include/rv/da_monitor.h
@@ -68,6 +68,23 @@ static struct rv_monitor rv_this;
 #define da_monitor_sync_hook()
 #endif
 
+/*
+ * da_monitor_free_hook - called right before a per-object storage is freed
+ * @da_mon: the monitor being freed
+ *
+ * Runs from the RCU callback that frees the storage, or from
+ * da_monitor_destroy() in process context, so it must not sleep:
+ * hrtimer_cancel() is fine there, timer_delete_sync() is not.  A monitor
+ * with a timer disarms it here: the storage is already unlinked, so no
+ * new arming can complete, and this is the first point a reader that
+ * resolved the storage earlier cannot race with.
+ *
+ * Default: no-op.
+ */
+#ifndef da_monitor_free_hook
+#define da_monitor_free_hook(da_mon)
+#endif
+
 /*
  * Type for the target id, default to int but can be overridden.
  * A long type can work as hash table key (PER_OBJ) but will be downgraded to
@@ -599,6 +616,15 @@ static inline monitor_target da_get_target_by_id(da_id_type id)
 	return mon_storage->target;
 }
 
+static void da_kfree_cb(struct rcu_head *head)
+{
+	struct da_monitor_storage *ms =
+		container_of(head, struct da_monitor_storage, rcu);
+
+	da_monitor_free_hook(&ms->rv.da_mon);
+	kfree(ms);
+}
+
 /*
  * da_destroy_storage - destroy the per-object storage
  *
@@ -621,7 +647,7 @@ static inline void da_destroy_storage(da_id_type id)
 	WRITE_ONCE(mon_storage->rv.da_mon.dead, true);
 	da_monitor_reset_hook(&mon_storage->rv.da_mon);
 	hash_del_rcu(&mon_storage->node);
-	kfree_rcu(mon_storage, rcu);
+	call_rcu(&mon_storage->rcu, da_kfree_cb);
 }
 
 static void __da_monitor_reset_all(void (*reset)(struct da_monitor *))
@@ -664,9 +690,11 @@ static inline void da_monitor_destroy(void)
 	 * pending, we can safely assume no concurrent user.
 	 */
 	hash_for_each_safe(da_monitor_ht, bkt, tmp, mon_storage, node) {
+		da_monitor_free_hook(&mon_storage->rv.da_mon);
 		hash_del_rcu(&mon_storage->node);
 		kfree(mon_storage);
 	}
+	rcu_barrier();
 }
 
 /*
diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
index cc5cdec66291..655c5df91350 100644
--- a/include/rv/ha_monitor.h
+++ b/include/rv/ha_monitor.h
@@ -29,6 +29,7 @@ static inline void ha_monitor_reset_env(struct da_monitor *da_mon);
 static inline void ha_setup_timer(struct ha_monitor *ha_mon);
 static inline bool ha_cancel_timer(struct ha_monitor *ha_mon);
 static inline void ha_cancel_timer_sync(struct ha_monitor *ha_mon);
+static inline void ha_monitor_free_env(struct da_monitor *da_mon);
 static bool ha_monitor_handle_constraint(struct da_monitor *da_mon,
 					 enum states curr_state,
 					 enum events event,
@@ -38,6 +39,7 @@ static bool ha_monitor_handle_constraint(struct da_monitor *da_mon,
 #define da_monitor_init_hook ha_monitor_init_env
 #define da_monitor_reset_hook ha_monitor_reset_env
 #define da_monitor_sync_hook() synchronize_rcu()
+#define da_monitor_free_hook ha_monitor_free_env
 
 #if !defined(HA_SKIP_AUTO_CLEANUP) && RV_MON_TYPE == RV_MON_PER_TASK
 /*
@@ -575,6 +577,12 @@ static inline bool ha_cancel_timer(struct ha_monitor *ha_mon)
 static inline void ha_cancel_timer_sync(struct ha_monitor *ha_mon) { }
 #endif
 
+static inline void ha_monitor_free_env(struct da_monitor *da_mon)
+{
+	if (da_monitor_started(da_mon))
+		ha_cancel_timer_sync(to_ha_monitor(da_mon));
+}
+
 #if IS_ENABLED(CONFIG_RV_MONITORS_KUNIT_TEST)
 #ifdef RV_MON_OPS_INIT
 #undef RV_MON_OPS_INIT
-- 
2.25.1

