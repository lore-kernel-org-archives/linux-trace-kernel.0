Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978073;
	b=LHeSiixPLmn6Z0ahXZzcmyeFI3p5AvsGi1xxzoL6qH0gjP4hHGDG/cly63kK/F0+agdh
	 SpLweCRVz58qYoFkpaurXaGvFm76SVhePEuaFH6Fe5/easQ21UqEPffdhxTr7X6KK4635
	 Y9tVUxsWlwGty0YCkvhWkTjlnbf/OAshcLrIkvow4ibIlYo7uHWFxleVcE0+tozq03ED6
	 oHpfeG5iUIBpW9IPNMHIWtqbz6EPuIyHCI+mI4egN7zp549naYWr/iVLh/dfoVKuYEaPs
	 YJB8tdM7+qnYvC0lDdQSqdcc9CvxMzocwllOPHpz4kD5z2L6kEgadhYwZumtwaPLtlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lFUdg7g1i6cioKdpRl8rOqNreamKpJtVsrBeFsKoFJ8=;
	b=HFpQA5a1E2E682He6q9kHijqg1oMPrMQYWugPX4vX6J02URwVJ5fyR04a4fUErU1fcrh
	 O1cVSrxq8GN+SkT8HKS4xB1+HobUdzk/vojV1TBFMykKM5YlpU1iWIGEweinRYdruErEh
	 uJAUKY+6MlYYdEWhMk9kKntiGX3mF8kcK7wHyg7LFa0/ectvBpQVyVblqEBLuc6lqSoar
	 OPXh8fgD7zs1ND+A7mlrrcbWGMASmpmfJeojP2hUNgMTTPmL/+XcpguyFL/izkSWUcJxC
	 MkwMt1FaFhLUK+AC6ysQB0UQvF70qpygFufvwiq7Yh8gHnn8asWnH4n/PIEFOs6JMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GahEGAyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B978460A3807;
	Fri, 11 Dec 2026 08:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GahEGAyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D031F00A04;
	Fri, 11 Dec 2026 08:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978073;
	bh=lFUdg7g1i6cioKdpRl8rOqNreamKpJtVsrBeFsKoFJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GahEGAyOepvZ2WngpT0NIIWpizJXKa0kMKpTX01HTtbjf8WwGOjpHc1ckOBUDp72r
	 rOQMCkd5LjqIctWHc/JJCGQQ5OqAYX5PzAA+TCgExKlGwfKljuzxGjWJuCXT6EZZ4I
	 hJSOaWGjw7St4+m6ZZPFJkYLyZl4g01niNBNOqbABlo7K0NwUaE/mgJyVMa4FyfjCk
	 wyODdZz7eW2T69Uwt3le8DoplforNfcPhjImKho2FcFOwV6QWzlips64DlNgN8o3dl
	 NwYlFTgaXpg0g9xz1egyufMeFj7XQnWK6szIs9G6J+hFHVOjIO/RctYrpGs31K438q
	 hNF1sfl5mod+Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v4 4/5] kprobes: Track optprobe queue state in struct optimized_kprobe
Date: Fri, 11 Dec 2026 17:34:30 +0900
Message-ID: <20261210225710.74479-5-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261210225710.74479-1-mhiramat@kernel.org>
References: <20261210225710.74479-1-mhiramat@kernel.org>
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
index e3a92a87a6fc..c836c51ace7d 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -599,6 +599,28 @@ static bool optprobe_optimizer_busy(void)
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
@@ -648,14 +670,14 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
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
@@ -668,7 +690,7 @@ static void do_free_cleaned_kprobes(struct list_head *free_list)
 	list_for_each_entry_safe(op, tmp, free_list, list) {
 		struct kprobe *_p;
 
-		list_del_init(&op->list);
+		optprobe_queue_del(op);
 		if (WARN_ON_ONCE(!kprobe_unused(&op->kp))) {
 			/*
 			 * This must not happen, but if there is a kprobe
@@ -728,13 +750,15 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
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
@@ -781,7 +805,8 @@ static bool optprobe_dispatch_generation(void)
 	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
 		if (kprobe_unused(&op->kp)) {
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, &gen->freeing_list);
+			optprobe_queue_move(op, &gen->freeing_list,
+					    OPTPROBE_QUEUE_FREEING);
 		}
 	}
 
@@ -925,47 +950,20 @@ void wait_for_kprobe_optimizer(void)
 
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
@@ -992,7 +990,7 @@ static void optimize_kprobe(struct kprobe *p)
 	if (op->kp.flags & KPROBE_FLAG_OPTIMIZED) {
 		if (optprobe_queued_unopt(op)) {
 			/* This is under unoptimizing. Just dequeue the probe */
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 		}
 		return;
 	}
@@ -1003,7 +1001,7 @@ static void optimize_kprobe(struct kprobe *p)
 	}
 
 	if (optprobe_queued_freeing(op))
-		list_del_init(&op->list);
+		optprobe_queue_del(op);
 
 	op->kp.flags |= KPROBE_FLAG_OPTIMIZED;
 
@@ -1014,7 +1012,8 @@ static void optimize_kprobe(struct kprobe *p)
 	if (WARN_ON_ONCE(!list_empty(&op->list)))
 		return;
 
-	list_add(&op->list, &optprobe_gens[optprobe_cur_gen].optimizing_list);
+	optprobe_queue_add(op, &optprobe_gens[optprobe_cur_gen].optimizing_list,
+			   OPTPROBE_QUEUE_OPT);
 	kick_kprobe_optimizer();
 }
 
@@ -1065,9 +1064,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1082,7 +1083,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 					disarmed = true;
 				}
 				hlist_del_init_rcu(&op->kp.hlist);
-				list_move(&op->list, &cur->freeing_list);
+				optprobe_queue_move(op, &cur->freeing_list,
+						    OPTPROBE_QUEUE_FREEING);
 				kick_kprobe_optimizer();
 			}
 		} else if (!optprobe_queued_freeing(op)) {
@@ -1095,7 +1097,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 			 * grace period completes.
 			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-			list_move(&op->list, &cur->cooling_list);
+			optprobe_queue_move(op, &cur->cooling_list,
+					    OPTPROBE_QUEUE_COOLING);
 			kick_kprobe_optimizer();
 		}
 		return disarmed;
@@ -1108,9 +1111,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1141,8 +1146,9 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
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
@@ -1171,10 +1177,11 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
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
@@ -1190,14 +1197,15 @@ static void kill_optimized_kprobe(struct kprobe *p)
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

