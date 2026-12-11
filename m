Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004008;
	b=wJYPEHgBUU3ez2fNc8KYNgzxm92k8yY+5IdQO7IMZHieoMS7TaicyP3Hsd3lZGdP1/NA
	 wLcQeSom24oKF/A2GxgX0Tg4NtEuchcNlO7EOPRJSSQtB4zGmlM+c47XhGNGW0HKNtZJy
	 kLMHTAp/GPzOA1L7JdZhZNG8zMryNpAKAdkbi7uRxZiUvKnUpAQZSFEMM+0PYlMk/eWLq
	 k8VL5C/LqndDKF68yiHIENeeQp4Y8Z/z31vObDFO+aLgtfbZFOBaDCd9NZ2f5pqGwiWB1
	 CHoEo5iOfXMpmP2pc+iCvuYLG5w8Iq/CAufKtpaoVPulKf9p9rOSxn7i1Mi7plupdUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OYmDtxt1Ddk5xeAD6jBGM0tStiy8n611n87P6m/PF9s=;
	b=v8/nTJvlXHYGJB+QhQrF/lzailx6kYzKOjFwC/fyuRHAHQnOTevSWPnbtJbr/OC58QEB
	 0x02h4hHa4m4tTtwfNrSqE2Bar4ynGuaJNBWLBTTZ500HG/EVZDRWBg/xFMXscRh6o+9O
	 y8MzpgHxyWEc04SnUKKAqZOOMmlv/4cbRwqgKM9L9uOA+lQwcOTiDFdi+53HQ8xm6uJXR
	 wORE9si0adVbjYn+8KbP/cFhPssgYaLjRORTWHsbetkKlT4lef+PxpuwwPX8wWhlk0zeh
	 9fxdSGsPj0x6NcMzO/vhUsMPISkAJxUqcIE65pFfbFWRMAU8tdONffIePdKAZdD/pww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FimRYvo6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B0A606A31A;
	Fri, 11 Dec 2026 15:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FimRYvo6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502E61F01573;
	Fri, 11 Dec 2026 15:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004008;
	bh=OYmDtxt1Ddk5xeAD6jBGM0tStiy8n611n87P6m/PF9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FimRYvo6Udoui+1XMItGCwCrDf3vRCTox95b7REol7mFGWSv2K14WVHANLMf5uapj
	 fMS1o3tYMXlIQo7oGPLsMDsx5AtavRyRWca58S7C5p9qtF9DKZYQsolqI11Ze3ulQ0
	 HNgVfgcAAc1OWlEJrH/lMQojcslhqCAhzTvLp0plFMtID89dKfN6e24ePOPddsPnHn
	 MxBWrjkqDj0Jgo2FSgzR2hXKylir+aByJWkUEkhX78pHcUXdY3rGD4H+gePi9VsiLH
	 vnI4hk883Wu7991R92xlLsQCzVLs6LB68NQfskV35grDwmbFLi2ICdQR1cJ7uh3gVE
	 YufvVscU5aqPw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v5 4/5] kprobes: Track optprobe queue state in struct optimized_kprobe
Date: Sat, 12 Dec 2026 00:46:45 +0900
Message-ID: <20261211154039.55657-5-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261211154039.55657-1-mhiramat@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org>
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
via small queue helpers so optprobe_queued_*() checks run in O(1) using
!list_empty(&op->list) and op->queue_state.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v5:
 - Tighten the commit description.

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
index ec975cdfc2f4..1da68784f99a 100644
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

