Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831497;
	b=urRqiHgMUX6BNa95wS/qaABq+GGPyMYW5Tpn1ZJNKiZ54UcUyNNT97f32mcpFv7Q9pLr
	 F94+9YsEfj9m3O6K43nVMs5mlvS3Ek/ltzkCeDe7yc1AfpfDqW0N+pYohtpy0QpPjxcD9
	 VMVI1pko959CG0OockaZwZmz39taCjDGjNCYnesOqGZ0WFzz+mEJrnAoo21AP0zU7zdIK
	 8ds9t/JoaF6m9Ar8ZMSdjuFrW1xMw6NS4OwoNUtIZAIS5kgExuRjX2OGZ8SY1y3u2MQWI
	 EZPHC8Cw0xqmfZNBOFAf/XEqAGMtjRXUYCDDQrk6cdVw6J/U5y8H/d9pJ3I/fJkpWuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6+mcbXIFGmfVKF5UF6ymzc56KApUWGFsEKdrDHi2v04=;
	b=rb8m68b6ELRdcqjiw8wPzl7lWag1FuU62hJeTPFELHIKgYgW9jVu1QezInzrvmC/oq6o
	 DgWpcWNUMABSo+4O0k9jaDGltBBDQ9GaN8NUIYVSzSgtqH4F/mxJX40NXBwM70idyVW34
	 6BzSQ2J5A4+KD2HMEa7LL42+qbLNWzOZC7lN3JXvcYOKZsJA+WXpeBB3OsWbcYkOkfVVb
	 iLl16NoQUeiuveJ0k+D+NhCQiLTJVNkAaWZpZBKFQ1aL8C9eAufSXc7NDeSMwBuyl2AOu
	 x1KcE/X45fUB9BMNHuCfUZP9VOUmFjF/aqzp/Oes+RVaO6Zb2Aa+bT1FSH2mQ9BdGSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKfwXtpa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F69606A33E;
	Wed,  9 Dec 2026 15:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKfwXtpa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99C91F00A1E;
	Wed,  9 Dec 2026 15:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831497;
	bh=6+mcbXIFGmfVKF5UF6ymzc56KApUWGFsEKdrDHi2v04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CKfwXtpaSu7SYkpBvWyurWXvuvxdebeYPGsGQUdBVhGeNFJbzkwk3KStlejVJW1y8
	 rJqBB3G3XyqvhdeXzyCNA52Q7N4dBWh8i1KpUe+hxS6H7vjgbI7YKbGa8gO2bvq70q
	 +eSAPoH2ni6X1EdkkpTuhfk1ZlRANha1BCcHirsNH6rq2sKLDdECZDRvIXC8vAFCv3
	 suNQaEpKTfsu+DuedrVY9YvGGPMFNbmiHqB/ItC6wV4iHaFdmuZ96xNDPZHp/d36Rp
	 vgorMXGi89569udrMB4ouzWEdV1qOGPNcvkkt/CYw9VhPoQQQaqetC8NKYXZGkm2bl
	 VfGDVvyIvWPGg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v2 4/4] kprobes: Track optprobe queue state in struct optimized_kprobe
Date: Thu, 10 Dec 2026 00:51:34 +0900
Message-ID: <20261209133028.65491-5-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261209133028.65491-1-mhiramat@kernel.org>
References: <20261209133028.65491-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

optprobe_queued_unopt(), optprobe_queued_freeing(), and
optprobe_queued_cooling() currently perform linear walks across all
generations' lists. During batch operations such as
unoptimize_all_kprobes() or batch reuse under kprobe_mutex and
cpus_read_lock(), repeated membership checks degrade from O(N) to
O(N^2) as probes accumulate on cooling_list or unoptimizing_list.

Add an enum optprobe_queue_state field to struct optimized_kprobe and
small queue manipulation helpers (optprobe_queue_add(),
optprobe_queue_move(), optprobe_queue_del()) in kernel/kprobes.c so
optprobe_queued_*() checks run in O(1) via !list_empty(&op->list) and
op->queue_state. Checking !list_empty(&op->list) also keeps the helpers
accurate after arch_optimize_kprobes() dequeues entries via
list_del_init(&op->list) without touching architecture code.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - New patch in v2 to make optprobe_queued_*() O(1) and avoid O(N^2)
   scans in batch unoptimization and reuse paths.

 include/linux/kprobes.h |   9 +++
 kernel/kprobes.c        | 122 +++++++++++++++++++++-------------------
 2 files changed, 74 insertions(+), 57 deletions(-)

diff --git a/include/linux/kprobes.h b/include/linux/kprobes.h
index e6de7ae55bda..dcce04f9e748 100644
--- a/include/linux/kprobes.h
+++ b/include/linux/kprobes.h
@@ -333,12 +333,21 @@ static inline bool is_kprobe_##__name##_slot(unsigned long addr)	\
 DEFINE_INSN_CACHE_OPS(insn);
 
 #ifdef CONFIG_OPTPROBES
+enum optprobe_queue_state {
+	OPTPROBE_QUEUE_NONE = 0,
+	OPTPROBE_QUEUE_OPT,
+	OPTPROBE_QUEUE_UNOPT,
+	OPTPROBE_QUEUE_COOLING,
+	OPTPROBE_QUEUE_FREEING,
+};
+
 /*
  * Internal structure for direct jump optimized probe
  */
 struct optimized_kprobe {
 	struct kprobe kp;
 	struct list_head list;	/* list for optimizing queue */
+	enum optprobe_queue_state queue_state;
 	struct arch_optimized_insn optinsn;
 };
 
diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 231ac792264e..650a4908c6c0 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -602,6 +602,28 @@ static bool optprobe_optimizer_busy(void)
 	return optprobe_has_queued_probes() || (optprobe_active_gens_count() > 0);
 }
 
+static inline void optprobe_queue_add(struct optimized_kprobe *op,
+				      struct list_head *head,
+				      enum optprobe_queue_state state)
+{
+	op->queue_state = state;
+	list_add(&op->list, head);
+}
+
+static inline void optprobe_queue_move(struct optimized_kprobe *op,
+				       struct list_head *head,
+				       enum optprobe_queue_state state)
+{
+	op->queue_state = state;
+	list_move(&op->list, head);
+}
+
+static inline void optprobe_queue_del(struct optimized_kprobe *op)
+{
+	op->queue_state = OPTPROBE_QUEUE_NONE;
+	list_del_init(&op->list);
+}
+
 /*
  * Unoptimize (replace a jump with a breakpoint and remove the breakpoint
  * if need) kprobes listed on 'unopt_list'.
@@ -650,14 +672,14 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 			 * (reclaiming is done by do_free_cleaned_kprobes().)
 			 */
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, free_list);
+			optprobe_queue_move(op, free_list, OPTPROBE_QUEUE_FREEING);
 		} else {
 			/*
 			 * Keep on cooling_list until the quiescence period
 			 * completes so that kprobe_disarmed() remains false and
 			 * unregister_kprobes() does not prematurely free it.
 			 */
-			list_move(&op->list, cooling_list);
+			optprobe_queue_move(op, cooling_list, OPTPROBE_QUEUE_COOLING);
 		}
 	}
 }
@@ -670,7 +692,7 @@ static void do_free_cleaned_kprobes(struct list_head *free_list)
 	list_for_each_entry_safe(op, tmp, free_list, list) {
 		struct kprobe *_p;
 
-		list_del_init(&op->list);
+		optprobe_queue_del(op);
 		if (WARN_ON_ONCE(!kprobe_unused(&op->kp))) {
 			/*
 			 * This must not happen, but if there is a kprobe
@@ -730,13 +752,15 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 			 * it will be reclaimed after the next quiescence period.
 			 */
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, &optprobe_gens[optprobe_cur_gen].freeing_list);
+			optprobe_queue_move(op,
+					    &optprobe_gens[optprobe_cur_gen].freeing_list,
+					    OPTPROBE_QUEUE_FREEING);
 			kick_kprobe_optimizer();
 		} else {
 			struct kprobe *_p;
 
 			/* Still in use; now safely disarmed */
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 			if (!kprobe_disabled(&op->kp)) {
 				optimize_kprobe(&op->kp);
 			} else {
@@ -783,7 +807,8 @@ static bool optprobe_dispatch_generation(void)
 	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
 		if (kprobe_unused(&op->kp)) {
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, &gen->freeing_list);
+			optprobe_queue_move(op, &gen->freeing_list,
+					    OPTPROBE_QUEUE_FREEING);
 		}
 	}
 
@@ -909,47 +934,20 @@ void wait_for_kprobe_optimizer(void)
 
 bool optprobe_queued_unopt(struct optimized_kprobe *op)
 {
-	struct optimized_kprobe *_op;
-	int i;
-
-	for (i = 0; i < OPTPROBE_GEN_MAX; i++) {
-		list_for_each_entry(_op, &optprobe_gens[i].unoptimizing_list, list) {
-			if (op == _op)
-				return true;
-		}
-	}
-
-	return false;
+	return !list_empty(&op->list) &&
+	       op->queue_state == OPTPROBE_QUEUE_UNOPT;
 }
 
 static bool optprobe_queued_freeing(struct optimized_kprobe *op)
 {
-	struct optimized_kprobe *_op;
-	int i;
-
-	for (i = 0; i < OPTPROBE_GEN_MAX; i++) {
-		list_for_each_entry(_op, &optprobe_gens[i].freeing_list, list) {
-			if (op == _op)
-				return true;
-		}
-	}
-
-	return false;
+	return !list_empty(&op->list) &&
+	       op->queue_state == OPTPROBE_QUEUE_FREEING;
 }
 
 static bool optprobe_queued_cooling(struct optimized_kprobe *op)
 {
-	struct optimized_kprobe *_op;
-	int i;
-
-	for (i = 0; i < OPTPROBE_GEN_MAX; i++) {
-		list_for_each_entry(_op, &optprobe_gens[i].cooling_list, list) {
-			if (op == _op)
-				return true;
-		}
-	}
-
-	return false;
+	return !list_empty(&op->list) &&
+	       op->queue_state == OPTPROBE_QUEUE_COOLING;
 }
 
 /* Optimize kprobe if p is ready to be optimized */
@@ -976,7 +974,7 @@ static void optimize_kprobe(struct kprobe *p)
 	if (op->kp.flags & KPROBE_FLAG_OPTIMIZED) {
 		if (optprobe_queued_unopt(op)) {
 			/* This is under unoptimizing. Just dequeue the probe */
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 		}
 		return;
 	}
@@ -987,7 +985,7 @@ static void optimize_kprobe(struct kprobe *p)
 	}
 
 	if (optprobe_queued_freeing(op))
-		list_del_init(&op->list);
+		optprobe_queue_del(op);
 
 	op->kp.flags |= KPROBE_FLAG_OPTIMIZED;
 
@@ -998,7 +996,8 @@ static void optimize_kprobe(struct kprobe *p)
 	if (WARN_ON_ONCE(!list_empty(&op->list)))
 		return;
 
-	list_add(&op->list, &optprobe_gens[optprobe_cur_gen].optimizing_list);
+	optprobe_queue_add(op, &optprobe_gens[optprobe_cur_gen].optimizing_list,
+			   OPTPROBE_QUEUE_OPT);
 	kick_kprobe_optimizer();
 }
 
@@ -1047,9 +1046,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 				}
 				if (kprobe_unused(&op->kp)) {
 					hlist_del_init_rcu(&op->kp.hlist);
-					list_move(&op->list, &cur->freeing_list);
+					optprobe_queue_move(op, &cur->freeing_list,
+							    OPTPROBE_QUEUE_FREEING);
 				} else {
-					list_move(&op->list, &cur->cooling_list);
+					optprobe_queue_move(op, &cur->cooling_list,
+							    OPTPROBE_QUEUE_COOLING);
 				}
 				kick_kprobe_optimizer();
 			}
@@ -1064,7 +1065,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 					disarmed = true;
 				}
 				hlist_del_init_rcu(&op->kp.hlist);
-				list_move(&op->list, &cur->freeing_list);
+				optprobe_queue_move(op, &cur->freeing_list,
+						    OPTPROBE_QUEUE_FREEING);
 				kick_kprobe_optimizer();
 			}
 		} else if (!optprobe_queued_freeing(op)) {
@@ -1077,7 +1079,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 			 * grace period completes.
 			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-			list_move(&op->list, &cur->cooling_list);
+			optprobe_queue_move(op, &cur->cooling_list,
+					    OPTPROBE_QUEUE_COOLING);
 			kick_kprobe_optimizer();
 		}
 		return disarmed;
@@ -1090,9 +1093,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 	if (force) {
 		/* Forcibly update the code: this is a special case */
 		force_unoptimize_kprobe(op);
-		list_add(&op->list, &cur->cooling_list);
+		optprobe_queue_add(op, &cur->cooling_list,
+				   OPTPROBE_QUEUE_COOLING);
 	} else {
-		list_add(&op->list, &cur->unoptimizing_list);
+		optprobe_queue_add(op, &cur->unoptimizing_list,
+				   OPTPROBE_QUEUE_UNOPT);
 	}
 	kick_kprobe_optimizer();
 	return false;
@@ -1122,8 +1127,9 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 		force_unoptimize_kprobe(op);
 		if (!kprobe_gone(ap))
 			arch_disarm_kprobe(ap);
-		list_move(&op->list,
-			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		optprobe_queue_move(op,
+				    &optprobe_gens[optprobe_cur_gen].cooling_list,
+				    OPTPROBE_QUEUE_COOLING);
 		kick_kprobe_optimizer();
 		return 0;
 	}
@@ -1152,10 +1158,11 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 	 * rejected it), forcibly fall back to an armed normal breakpoint and
 	 * cool down the detour buffer.
 	 */
-	if (!list_empty(&op->list) && optprobe_queued_unopt(op)) {
+	if (optprobe_queued_unopt(op)) {
 		force_unoptimize_kprobe(op);
-		list_move(&op->list,
-			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		optprobe_queue_move(op,
+				    &optprobe_gens[optprobe_cur_gen].cooling_list,
+				    OPTPROBE_QUEUE_COOLING);
 		kick_kprobe_optimizer();
 	}
 	return 0;
@@ -1171,14 +1178,15 @@ static void kill_optimized_kprobe(struct kprobe *p)
 		if (kprobe_unused(p)) {
 			if (optprobe_queued_unopt(op) || optprobe_queued_cooling(op)) {
 				hlist_del_init_rcu(&op->kp.hlist);
-				list_move(&op->list,
-					  &optprobe_gens[optprobe_cur_gen].freeing_list);
+				optprobe_queue_move(op,
+						    &optprobe_gens[optprobe_cur_gen].freeing_list,
+						    OPTPROBE_QUEUE_FREEING);
 				kick_kprobe_optimizer();
 			} else if (!optprobe_queued_freeing(op)) {
-				list_del_init(&op->list);
+				optprobe_queue_del(op);
 			}
 		} else {
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 		}
 	}
 	op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-- 
2.43.0

