Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003998;
	b=rgzPtChLL7GVFtppkTC0OiwvkVZuw0WsJIsS8+sLacF0qTb5SS05GbNxx51xlplR4h2Z
	 yuQHq9ZeRGA86lU5mCCpTIabX3pYQ4h1Kww1x0zhfKHtopptnJ11W8eOyzTcnAWg8TmLI
	 gA88a8Gm0aukPQgSIzui1SzkVU8KYpXB2aWK8r9/zP3S+3YWftELNjTuYrg2uNMlY/MC9
	 blA5ayIBel+dR7JJ9Oy/PHqsrR+IgExnarWJUaJ+xykPQCLbJgN/C2AIved31g2wsVJ9R
	 gt3sZv9jpjcdZB/Yugip0feM5UdiZE7trCjIoqvbdbYDqF8Y+uxfvjrEgN+pIBNubbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2/MZLYL+COqb7S8VQEWnvIfwoTLGzox+gLgo4AV2ZWE=;
	b=rdhDUm2s67o0hShHLt1P7hkMk0JnZao//SAUJWTWFk0NFv9owWQ5gq5Xqvtx9Oqu3lUg
	 zpvfoCr77XNv7iwkLEY/EYi7G08zE8Rr6AF8sjxLK0AwmKoUfMtoHgxtMAr+EjQDh0Jqm
	 SwMTNxzNDAb4UcWwuGDU5cdtMCa0ybwsiaH2iqkpme4+UVIRqMFTMTPLShY0bZkul7HuE
	 nF4zjG3E5Thg6WU9sZEkmvVZCFRUE1ZeAUROMWBNpJQJl69g+Y3aa12HQFK8kON3Hs1+y
	 LcYRxwnTK7sgO04+Xl0HF/eg0kl0qy4zOYSqQtgNJYiSSEqnMBdlnA323O8kSO/UUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzmfPmpD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8246E606A327;
	Fri, 11 Dec 2026 15:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzmfPmpD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6B8D1F01563;
	Fri, 11 Dec 2026 15:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003998;
	bh=2/MZLYL+COqb7S8VQEWnvIfwoTLGzox+gLgo4AV2ZWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UzmfPmpDchRtkW1RXP4ShYjMxZxT057cBaJt7ZcyTH+0xqiT0pFmTxPrz2HQ4QL/J
	 bTQIx5vJ8/+JkKnAWP9wUIHDqu8y0P8TNbbVYC8+GjETldTk6+psjCNzx060uDy08h
	 FlE0xOxEdw96JTYbc8DIqgySftvgEvzT2IVlEiELPSJzUJHNW8TkQY5yP3kSGwJPmP
	 h8xP7SRiUr8rt3BPnrxOSPKy94Mem6SEbEv296tcC5g3n0oOAhIpW3Wf+pZ+qOQpvP
	 QIZKjpBh1GvMu92BT5oTm7hWL+k7NKrDdHcPVGERGULFwhXx8ZvNzNMeDJ9uljM1E6
	 npVcow5E9phTw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v5 2/5] kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
Date: Sat, 12 Dec 2026 00:46:35 +0900
Message-ID: <20261211154039.55657-3-mhiramat@kernel.org>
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

When an unused optprobe aggregator is queued on unoptimizing_list and a
new kprobe is registered at the same address, reuse_unused_kprobe()
unconditionally clears KPROBE_FLAG_DISABLED and calls optimize_kprobe().
This causes several corner-case bugs:

1. If kprobes_all_disarmed is true, optimize_kprobe() returns early while
   leaving the aggregator on unoptimizing_list with KPROBE_FLAG_DISABLED
   cleared. do_unoptimize_kprobes() then checks only kprobe_disabled()
   and leaves an armed breakpoint in kernel text that is never disarmed
   on subsequent unregistration.
2. If the new probe has KPROBE_FLAG_DISABLED set, the aggregator is
   still enabled with a live jump.
3. If kprobe_optready() is false, KPROBE_FLAG_DISABLED is cleared before
   returning -EINVAL.
4. If the new probe has a post_handler or optimize_kprobe() cannot
   resume optimization, the aggregator remains on unoptimizing_list with
   a live jump.

Pass the new probe to reuse_unused_kprobe() so it respects
kprobes_all_disarmed, KPROBE_FLAG_DISABLED, post_handler, and
kprobe_optready(), falling back to a disarmed or normal breakpoint with
cooling when optimization cannot be resumed. Also check
kprobes_all_disarmed (excluding trampoline kprobes) when disarming in
do_unoptimize_kprobes() and unoptimize_kprobe(), and avoid disarming the
breakpoint twice in __disarm_kprobe().

Fixes: 6274de4984a6 ("kprobes: Support delayed unoptimizing")
Fixes: 0490cd1f9d99 ("kprobes: Reuse unused kprobe")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v5:
 - Tighten the commit description.

Changes in v3:
 - Guard kprobes_all_disarmed with !arch_trampoline_kprobe(&op->kp) in
   do_unoptimize_kprobes() and unoptimize_kprobe() for PowerPC.
 - Force unoptimize/disarm in reuse_unused_kprobe() when
   kprobe_disabled(p) && p->post_handler is set.

Changes in v2:
 - Return 0 without forced unoptimization when only kprobe_disabled(p)
   is set (preserving zero-IPI reuse for perf/tracefs).
 - Return bool from unoptimize_kprobe() so __disarm_kprobe() does not
   call arch_disarm_kprobe() a second time.
 - Guard optprobe_queued_unopt() with !list_empty(&op->list).

 kernel/kprobes.c | 102 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 82 insertions(+), 20 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 722ea604165c..6a413a8a322c 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -633,11 +633,13 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 		/*
-		 * Disarm probes if marked disabled and not gone. Unhashed probes
+		 * Disarm probes if marked disabled (or globally disarmed,
+		 * excluding trampoline kprobes) and not gone. Unhashed probes
 		 * were disarmed before they were unhashed.
 		 */
-		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
-		    !hlist_unhashed(&op->kp.hlist))
+		if ((kprobe_disabled(&op->kp) ||
+		     (kprobes_all_disarmed && !arch_trampoline_kprobe(&op->kp))) &&
+		    !kprobe_gone(&op->kp) && !hlist_unhashed(&op->kp.hlist))
 			arch_disarm_kprobe(&op->kp);
 		if (kprobe_unused(&op->kp)) {
 			/*
@@ -1006,14 +1008,18 @@ static void force_unoptimize_kprobe(struct optimized_kprobe *op)
 	op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 }
 
-/* Unoptimize a kprobe if p is optimized */
-static void unoptimize_kprobe(struct kprobe *p, bool force)
+/*
+ * Unoptimize a kprobe if p is optimized.
+ * Returns true if this function already disarmed the breakpoint.
+ */
+static bool unoptimize_kprobe(struct kprobe *p, bool force)
 {
 	struct optprobe_generation *cur;
 	struct optimized_kprobe *op;
+	bool disarmed = false;
 
 	if (!kprobe_aggrprobe(p) || kprobe_disarmed(p))
-		return; /* This is not an optprobe nor optimized */
+		return false; /* This is not an optprobe nor optimized */
 
 	op = container_of(p, struct optimized_kprobe, kp);
 	cur = &optprobe_gens[optprobe_cur_gen];
@@ -1027,9 +1033,18 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * for cooling down (or freeing if unused).
 				 */
 				force_unoptimize_kprobe(op);
-				/* Disarm probes if marked disabled and not gone */
-				if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+				/*
+				 * Disarm probes if marked disabled (or globally
+				 * disarmed, excluding trampoline kprobes) and
+				 * not gone.
+				 */
+				if ((kprobe_disabled(&op->kp) ||
+				     (kprobes_all_disarmed &&
+				      !arch_trampoline_kprobe(&op->kp))) &&
+				    !kprobe_gone(&op->kp)) {
 					arch_disarm_kprobe(&op->kp);
+					disarmed = true;
+				}
 				if (kprobe_unused(&op->kp)) {
 					hlist_del_init_rcu(&op->kp.hlist);
 					list_move(&op->list, &cur->freeing_list);
@@ -1044,8 +1059,10 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * Already unoptimized, move to freeing list for
 				 * release afterwards.
 				 */
-				if (!kprobe_gone(&op->kp))
+				if (!kprobe_gone(&op->kp)) {
 					arch_disarm_kprobe(&op->kp);
+					disarmed = true;
+				}
 				hlist_del_init_rcu(&op->kp.hlist);
 				list_move(&op->list, &cur->freeing_list);
 				kick_kprobe_optimizer();
@@ -1063,11 +1080,11 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 			list_move(&op->list, &cur->cooling_list);
 			kick_kprobe_optimizer();
 		}
-		return;
+		return disarmed;
 	}
 
 	if (!kprobe_optimized(p))
-		return;
+		return false;
 
 	/* Optimized kprobe case */
 	if (force) {
@@ -1078,16 +1095,17 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 		list_add(&op->list, &cur->unoptimizing_list);
 	}
 	kick_kprobe_optimizer();
+	return false;
 }
 
 /* Cancel unoptimizing for reusing */
-static int reuse_unused_kprobe(struct kprobe *ap)
+static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 {
 	struct optimized_kprobe *op;
 
 	/*
 	 * Unused kprobe MUST be on the way of delayed unoptimizing (means
-	 * there is still a relative jump) and disabled.
+	 * there is still a relative jump) or cooling down, and disabled.
 	 */
 	op = container_of(ap, struct optimized_kprobe, kp);
 	WARN_ON_ONCE(list_empty(&op->list));
@@ -1095,13 +1113,52 @@ static int reuse_unused_kprobe(struct kprobe *ap)
 	if (optprobe_queued_cooling(op))
 		return 0;
 
-	/* Enable the probe again */
-	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	/*
+	 * If all kprobes are disarmed, or the new disabled probe has a
+	 * post_handler (which cannot reuse the jump on enable_kprobe()),
+	 * forcibly unoptimize and disarm it now so it does not stay on
+	 * unoptimizing_list with a live jump or leave a dangling breakpoint.
+	 */
+	if (kprobes_all_disarmed || (kprobe_disabled(p) && p->post_handler)) {
+		force_unoptimize_kprobe(op);
+		if (!kprobe_gone(ap))
+			arch_disarm_kprobe(ap);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+		return 0;
+	}
+
+	/*
+	 * If only the new probe is disabled (and has no post_handler), leave
+	 * ap disabled on unoptimizing_list so a subsequent enable_kprobe() can
+	 * reuse the jump without synchronous IPIs, while
+	 * do_unoptimize_kprobes() will disarm it if it remains disabled.
+	 */
+	if (kprobe_disabled(p))
+		return 0;
+
 	/* Optimize it again. (remove from 'op->list') */
 	if (!kprobe_optready(ap))
 		return -EINVAL;
 
-	optimize_kprobe(ap);
+	/* Enable the probe again */
+	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	if (!p->post_handler)
+		optimize_kprobe(ap);
+
+	/*
+	 * If optimization could not be resumed (e.g. post_handler is set,
+	 * kprobes_allow_optimization is false, or arch_check_optimized_kprobe()
+	 * rejected it), forcibly fall back to an armed normal breakpoint and
+	 * cool down the detour buffer.
+	 */
+	if (!list_empty(&op->list) && optprobe_queued_unopt(op)) {
+		force_unoptimize_kprobe(op);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+	}
 	return 0;
 }
 
@@ -1333,7 +1390,8 @@ static void __disarm_kprobe(struct kprobe *p, bool reopt)
 	lockdep_assert_held(&text_mutex);
 
 	/* Try to unoptimize */
-	unoptimize_kprobe(p, kprobes_all_disarmed);
+	if (unoptimize_kprobe(p, kprobes_all_disarmed))
+		return;
 
 	if (!kprobe_queued_unopt(p)) {
 		arch_disarm_kprobe(p);
@@ -1372,7 +1430,6 @@ static void __init init_optprobe(void)
 
 #define init_optprobe()				do {} while (0)
 #define optimize_kprobe(p)			do {} while (0)
-#define unoptimize_kprobe(p, f)			do {} while (0)
 #define kill_optimized_kprobe(p)		do {} while (0)
 #define prepare_optimized_kprobe(p)		do {} while (0)
 #define try_to_optimize_kprobe(p)		do {} while (0)
@@ -1382,7 +1439,12 @@ static void __init init_optprobe(void)
 #define wait_for_kprobe_optimizer_locked()			\
 	lockdep_assert_held(&kprobe_mutex)
 
-static int reuse_unused_kprobe(struct kprobe *ap)
+static inline bool unoptimize_kprobe(struct kprobe *p, bool force)
+{
+	return false;
+}
+
+static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 {
 	/*
 	 * If the optimized kprobe is NOT supported, the aggr kprobe is
@@ -1668,7 +1730,7 @@ static int register_aggr_kprobe(struct kprobe *orig_p, struct kprobe *p)
 			init_aggr_kprobe(ap, orig_p);
 		} else if (kprobe_unused(ap)) {
 			/* This probe is going to die. Rescue it */
-			ret = reuse_unused_kprobe(ap);
+			ret = reuse_unused_kprobe(ap, p);
 			if (ret)
 				return ret;
 		}
-- 
2.43.0

