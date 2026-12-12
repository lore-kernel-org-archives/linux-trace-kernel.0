Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082480;
	b=y0bhpTFkfgq9z0YEGWHnMzbrJWb39216/B/vnjZHw1RrMexF/bWgTDWuJMIs7SEiO8jQ
	 wLFwWv+6fXoztfKCN884C10HO4BHFGddPRN6bHhzIiXKwTn1Qxxlju1Oum4M6a0FF9V9M
	 oY7F1Z2E1ijp27ujYulKe0GD1SkywjUG6PiNO4Bw1dv9C+MW+yFb2NnActLcJHOHNqoz/
	 y4I2bAWF3CTVl7O+Xu4mBLKytVcTILN7DqV4BeRExqGXvsLbMZ1rrQwJQsZl41rhR8tBB
	 KTbS7rnuoPOQBStaowjix5klAmdSJYdHPr6C6qfGjtQe3XxuZe/uq062gewjqhG8E2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JWjpJkP81X7IpmqlCEj/ZTuszHwgN8AvUlvaDYSzxyI=;
	b=ZLlv+BH9k5lprMjCZac/cjCelUGx0dlX07wunI2g3NNkUojd9Gzocnf7xpea0PLIweKk
	 LFss7j8lT+lKTJo27sib1ck2UX6wjU+ARxoOuRYwRqfcDFq27Aj1TELV+wnOSwmO7Ihmv
	 Oh41pjGo2feotGju0bm2JlAzmv091FOl0FSa7ZIC87PMYxKUQH+ECwLDL41/5CLBUQRf2
	 LAkSyGPTxSwf2mSeRgPqvfFCjl6b7UnGLtOeukip2N4BR1EAT29tFlxxJVQTbkHC1rTc5
	 90KHjIHPFt+Lgj43akCZS1KMky241Ri+eWpXECXMdTzrUu8NHfZNwqhGMJqXDE19/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnNP3YJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74945606A31A;
	Sat, 12 Dec 2026 13:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnNP3YJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17E11F01562;
	Sat, 12 Dec 2026 13:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082480;
	bh=JWjpJkP81X7IpmqlCEj/ZTuszHwgN8AvUlvaDYSzxyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZnNP3YJTm2iwRoND31r3qAy/v43Q5ah/VKqfKqPjnMCC8K73WbAylLw/3MfJnZGA7
	 p1UejbslOtHg6wL9EoED11ukfT2g8+xT0lfwEZq2HS6YsJRwHgqZ6FqdUaEmV0SKnP
	 3pwFAODvO0jfqy6/cQBQYXVL5orBXrjy2t3VIT2woDESGYjNMg7mofC7k0swAPisDA
	 XBQjR3z6dBRTsNrbml0YIw+ckWI/vsjF+EdVSDq0Z9X3eB1v6PF0oGPfLq5mCX7DPJ
	 hBQJwCs5YtCBIo0f86Pm84ODJ6I3BY7QrhzlZa4woMmyIv37fWiHVQmvI44MlytsUJ
	 Cveh0fjmMN4Ig==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v6 4/5] kprobes: Track optprobe queue state in struct optimized_kprobe
Date: Sat, 12 Dec 2026 22:34:37 +0900
Message-ID: <20261212110432.59937-5-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261212110432.59937-1-mhiramat@kernel.org>
References: <20261212110432.59937-1-mhiramat@kernel.org>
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
optprobe_queued_cooling() linearly scan all generations' lists, causing
batch operations under kprobe_mutex to degrade to O(N^2).

Track the current queue state in struct optimized_kprobe and update it
via small queue helpers (including resetting queue_state before
arch_optimize_kprobes() dequeues optimizing_list) so optprobe_queued_*()
checks run in O(1) while keeping op->queue_state strictly in sync with
list membership.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v6:
 - Reset op->queue_state to OPTPROBE_QUEUE_NONE before calling
   arch_optimize_kprobes() in optprobe_finalize_generation().
Changes in v5:
 - Tighten the commit description.
Changes in v2:
 - New patch in v2 to make optprobe_queued_*() O(1) and avoid O(N^2)
   scans in batch unoptimization and reuse paths.

 include/linux/kprobes.h |   9 +++
 kernel/kprobes.c        | 127 ++++++++++++++++++++++------------------
 2 files changed, 78 insertions(+), 58 deletions(-)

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
index e5867faeac6f..0b59334ec908 100644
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
@@ -712,8 +734,11 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 
 		/* Optimization never be done when disarmed */
 		if (!kprobes_all_disarmed && kprobes_allow_optimization &&
-		    !list_empty(&gen->optimizing_list))
+		    !list_empty(&gen->optimizing_list)) {
+			list_for_each_entry(op, &gen->optimizing_list, list)
+				op->queue_state = OPTPROBE_QUEUE_NONE;
 			arch_optimize_kprobes(&gen->optimizing_list);
+		}
 	}
 
 	/* Free cleaned kprobes after quiescence period */
@@ -728,13 +753,15 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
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
@@ -781,7 +808,8 @@ static bool optprobe_dispatch_generation(void)
 	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
 		if (kprobe_unused(&op->kp)) {
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, &gen->freeing_list);
+			optprobe_queue_move(op, &gen->freeing_list,
+					    OPTPROBE_QUEUE_FREEING);
 		}
 	}
 
@@ -925,47 +953,20 @@ void wait_for_kprobe_optimizer(void)
 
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
@@ -992,7 +993,7 @@ static void optimize_kprobe(struct kprobe *p)
 	if (op->kp.flags & KPROBE_FLAG_OPTIMIZED) {
 		if (optprobe_queued_unopt(op)) {
 			/* This is under unoptimizing. Just dequeue the probe */
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 		}
 		return;
 	}
@@ -1003,7 +1004,7 @@ static void optimize_kprobe(struct kprobe *p)
 	}
 
 	if (optprobe_queued_freeing(op))
-		list_del_init(&op->list);
+		optprobe_queue_del(op);
 
 	op->kp.flags |= KPROBE_FLAG_OPTIMIZED;
 
@@ -1014,7 +1015,8 @@ static void optimize_kprobe(struct kprobe *p)
 	if (WARN_ON_ONCE(!list_empty(&op->list)))
 		return;
 
-	list_add(&op->list, &optprobe_gens[optprobe_cur_gen].optimizing_list);
+	optprobe_queue_add(op, &optprobe_gens[optprobe_cur_gen].optimizing_list,
+			   OPTPROBE_QUEUE_OPT);
 	kick_kprobe_optimizer();
 }
 
@@ -1065,9 +1067,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1082,7 +1086,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 					disarmed = true;
 				}
 				hlist_del_init_rcu(&op->kp.hlist);
-				list_move(&op->list, &cur->freeing_list);
+				optprobe_queue_move(op, &cur->freeing_list,
+						    OPTPROBE_QUEUE_FREEING);
 				kick_kprobe_optimizer();
 			}
 		} else if (!optprobe_queued_freeing(op)) {
@@ -1095,7 +1100,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 			 * grace period completes.
 			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-			list_move(&op->list, &cur->cooling_list);
+			optprobe_queue_move(op, &cur->cooling_list,
+					    OPTPROBE_QUEUE_COOLING);
 			kick_kprobe_optimizer();
 		}
 		return disarmed;
@@ -1108,9 +1114,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1141,8 +1149,9 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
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
@@ -1171,10 +1180,11 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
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
@@ -1190,14 +1200,15 @@ static void kill_optimized_kprobe(struct kprobe *p)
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

