Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831487;
	b=4Wa/dl+7eSEdR++bINZzCzu9R0XB1c5Tckqyz4z5HDLSb+rpI0ebKxKb4kcoBiABPkD2
	 B+vGs9pchFBZZm8KJ+OODOIvty9Mm04GX1B5jJpzFju2Cxfmx7j7mPRKbXIRhMDvoT2m0
	 yfOVZ7VCTl4pOl7hNBKPtqKeEV1hk9wUEU0F/HjRqG4BAVCTem5G275qX5ULQLDdf4qwJ
	 gHamNo+JDgmcGNf8S0bQGgz/7ZfkB9orzQdrlqheaWjETwwhKOSTx8mE4VfnRaQX4oVcf
	 gUZuulAFrR7dH3Tmvs1ZDDqcyhTVQjkctSLB9CCAQ08WO1A6FqkeGcMrhrlNNiI2Oyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=onmPfB4uA8lYfDDH2YfXwWzYywvuXY+DGcGKd1a9nBQ=;
	b=GDvzW4/2kV1EWqxDW04DJYBnfczLeXCUqyU683BG5SxNY9tCHW8SQMbi/ypupxDe/plQ
	 aixU03fzi12A/2tZ52vOoGhbvfHmE8ey/WezkSC1nzfLXhneyU7JNWeqM9YH/KoPpWzFm
	 /w3ymnhkxsGTj8PMUokWPhDPDkSEYT/P1Ho+k/U4Pbzw1ASsUa5D9e0pOVfkkzQ6zkWXN
	 P/apc+IxtK5Pk1+KGtpW74gvhvKHTK/0hTh5C3wafjBD9nUga0YLNdpnl+IMIVWQfGwsM
	 1JaUR+okFuP3vsNpKArAaoPH16un8QYzCh0TcJqhZJ3uxsVa8Y35mtwWOvPXyKSKrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCbCIwgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F41606A31D;
	Wed,  9 Dec 2026 15:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCbCIwgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07B531F00A11;
	Wed,  9 Dec 2026 15:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831487;
	bh=onmPfB4uA8lYfDDH2YfXwWzYywvuXY+DGcGKd1a9nBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bCbCIwgltiwfHCbKGD6n1WGzv5zxpE7wDOCaSIVdO4rzvRqpHWdyfTTsOge1I8dn0
	 fQPCjXXwMKi6WHO0vmZ7MSEKDoK3a2pBHOvgINahllw+Y4SCX7/4JuwqYUr+Acv+mO
	 kgntYnbKdqUo4tiw6X4NXyNGOCzg7+xpSMZ75R/ZTskHcT1NdZiWjo3gI7VMcw+WML
	 /U5geA4IVj0lwsxQVx3YNxBrc1Copa/JlapFaB2zWyo7A3nXf60wWk8YxCqXw2kCN8
	 E51bPGo3xAC8KdSTnsOWLblEqpQxqOGkcmLwZ3f1jj3rtmQYzzqExDtPPdObDkVRQg
	 J0z4JV6OjCw/w==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v2 2/4] kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
Date: Thu, 10 Dec 2026 00:51:24 +0900
Message-ID: <20261209133028.65491-3-mhiramat@kernel.org>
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

When an unused optprobe aggregator is queued on unoptimizing_list
(still having a relative jump in kernel text) and a new kprobe is
registered at the same address, reuse_unused_kprobe() unconditionally
clears KPROBE_FLAG_DISABLED on the aggregator and calls
optimize_kprobe(ap). This causes several corner-case bugs:

1. If kprobes_all_disarmed is true (for example, disarm_all_kprobes()
   skipped the already-disabled unused aggregator and dropped
   kprobe_mutex inside wait_for_kprobe_optimizer_locked()),
   optimize_kprobe(ap) returns early while leaving ap on
   unoptimizing_list with KPROBE_FLAG_DISABLED cleared. When
   do_unoptimize_kprobes() then runs, it replaces the jump with a
   breakpoint (INT3) and checks only kprobe_disabled(&op->kp) without
   checking kprobes_all_disarmed, leaving INT3 armed in kernel text
   while kprobes_all_disarmed is true. Subsequent unregistration skips
   disarm_kprobe() because kprobes_all_disarmed is true and frees ap,
   leaving a dangling INT3 in kernel text with no registered kprobe.

2. If the newly registered probe p has KPROBE_FLAG_DISABLED set,
   reuse_unused_kprobe() still clears KPROBE_FLAG_DISABLED on ap and
   leaves the jump armed.

3. If kprobe_optready(ap) is false, KPROBE_FLAG_DISABLED was already
   cleared before returning -EINVAL.

4. If p has a post_handler, or if optimize_kprobe(ap) returns early
   (e.g. kprobes_allow_optimization is false or
   arch_check_optimized_kprobe() rejects it due to an overlapping
   probe), ap remains on unoptimizing_list (or keeps a live jump
   because add_new_kprobe() skips unoptimize_kprobe() while
   kprobe_unused(ap) is still true).

Fix these issues by:
- Checking (kprobe_disabled(&op->kp) || kprobes_all_disarmed) in both
  do_unoptimize_kprobes() and unoptimize_kprobe() so unoptimized probes
  are always disarmed when kprobes are globally disarmed, and returning
  whether unoptimize_kprobe() already disarmed the breakpoint so
  __disarm_kprobe() does not call arch_disarm_kprobe() a second time.
- Passing the new probe p to reuse_unused_kprobe(ap, p):
  * When kprobes_all_disarmed is true, forcibly unoptimize and disarm
    ap and move it to cooling_list without clearing
    KPROBE_FLAG_DISABLED.
  * When only kprobe_disabled(p) is true, return 0 without clearing
    KPROBE_FLAG_DISABLED so a subsequent enable_kprobe() (such as the
    perf/tracefs attach path) can still reuse the jump without
    synchronous IPIs.
  * Check kprobe_optready(ap) before clearing KPROBE_FLAG_DISABLED.
  * Skip optimize_kprobe(ap) when p->post_handler is set, and if op is
    still on unoptimizing_list afterward, forcibly unoptimize it to a
    normal breakpoint and move it to cooling_list.

Fixes: 6274de4984a6 ("kprobes: Support delayed unoptimizing")
Fixes: 0490cd1f9d99 ("kprobes: Reuse unused kprobe")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Return 0 without forced unoptimization when only kprobe_disabled(p)
   is set (preserving zero-IPI reuse for perf/tracefs).
 - Return bool from unoptimize_kprobe() so __disarm_kprobe() does not
   call arch_disarm_kprobe() a second time.
 - Guard optprobe_queued_unopt() with !list_empty(&op->list).

 kernel/kprobes.c | 100 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 79 insertions(+), 21 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 722ea604165c..e1d5cdee84be 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -633,11 +633,12 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 		/*
-		 * Disarm probes if marked disabled and not gone. Unhashed probes
-		 * were disarmed before they were unhashed.
+		 * Disarm probes if marked disabled (or globally disarmed) and
+		 * not gone. Unhashed probes were disarmed before they were
+		 * unhashed.
 		 */
-		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
-		    !hlist_unhashed(&op->kp.hlist))
+		if ((kprobe_disabled(&op->kp) || kprobes_all_disarmed) &&
+		    !kprobe_gone(&op->kp) && !hlist_unhashed(&op->kp.hlist))
 			arch_disarm_kprobe(&op->kp);
 		if (kprobe_unused(&op->kp)) {
 			/*
@@ -1006,14 +1007,18 @@ static void force_unoptimize_kprobe(struct optimized_kprobe *op)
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
@@ -1027,9 +1032,16 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * for cooling down (or freeing if unused).
 				 */
 				force_unoptimize_kprobe(op);
-				/* Disarm probes if marked disabled and not gone */
-				if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+				/*
+				 * Disarm probes if marked disabled (or globally
+				 * disarmed) and not gone.
+				 */
+				if ((kprobe_disabled(&op->kp) ||
+				     kprobes_all_disarmed) &&
+				    !kprobe_gone(&op->kp)) {
 					arch_disarm_kprobe(&op->kp);
+					disarmed = true;
+				}
 				if (kprobe_unused(&op->kp)) {
 					hlist_del_init_rcu(&op->kp.hlist);
 					list_move(&op->list, &cur->freeing_list);
@@ -1044,8 +1056,10 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1063,11 +1077,11 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1078,16 +1092,17 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1095,13 +1110,51 @@ static int reuse_unused_kprobe(struct kprobe *ap)
 	if (optprobe_queued_cooling(op))
 		return 0;
 
-	/* Enable the probe again */
-	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	/*
+	 * If all kprobes are disarmed, forcibly unoptimize and disarm it now
+	 * so it does not stay on unoptimizing_list with a live jump or leave a
+	 * dangling breakpoint.
+	 */
+	if (kprobes_all_disarmed) {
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
+	 * If only the new probe is disabled, leave ap disabled on
+	 * unoptimizing_list so a subsequent enable_kprobe() can reuse the jump
+	 * without synchronous IPIs, while do_unoptimize_kprobes() will disarm
+	 * it if it remains disabled.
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
 
@@ -1333,7 +1386,8 @@ static void __disarm_kprobe(struct kprobe *p, bool reopt)
 	lockdep_assert_held(&text_mutex);
 
 	/* Try to unoptimize */
-	unoptimize_kprobe(p, kprobes_all_disarmed);
+	if (unoptimize_kprobe(p, kprobes_all_disarmed))
+		return;
 
 	if (!kprobe_queued_unopt(p)) {
 		arch_disarm_kprobe(p);
@@ -1372,7 +1426,6 @@ static void __init init_optprobe(void)
 
 #define init_optprobe()				do {} while (0)
 #define optimize_kprobe(p)			do {} while (0)
-#define unoptimize_kprobe(p, f)			do {} while (0)
 #define kill_optimized_kprobe(p)		do {} while (0)
 #define prepare_optimized_kprobe(p)		do {} while (0)
 #define try_to_optimize_kprobe(p)		do {} while (0)
@@ -1382,7 +1435,12 @@ static void __init init_optprobe(void)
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
@@ -1668,7 +1726,7 @@ static int register_aggr_kprobe(struct kprobe *orig_p, struct kprobe *p)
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

