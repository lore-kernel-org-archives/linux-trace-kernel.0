Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781261;
	b=YUFvuYnnrGozEF5Hlxgod5diNpxjM5gwF4q0wmvt5EbIOM9cuVZStgTGWYeHEWfMsBdo
	 hjuX3WXjow7Y4BfRUpBFGlcGys+atvJTTgE1cCJs/D/A6AzwcWBdpW/dduW+dCbllTlZ3
	 s7MIAmrDnEauzskdan13/YD9NARtaBoNF/GNc0GuzhjJJlDBeiLxPn2JpqjQDFJXIql5H
	 bBN3yFSKZ8/i9v4VpsGQLo8FdUMIGu6FodjCUfAkS92JJjDMKyEkbEy7o9iEdSvBYuYPS
	 bP7WvisEUDHs/MV1cFaX6hxE65E4Jk0vWUEYNMyeiLkzGQkA+guXv67w2SQhasWJMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6r5GftcV8td6LMZX2YWOf+uPZgbNSUTGZGfvXBcnhL4=;
	b=XQfxX29+C0sFJjAYF9i3e7RlgvBIEvIR/AoZstj0PKSRnNRIGkR/xhJ8vJGijmbUjOO2
	 S4vUT+5O7qB7NOwbc1Tp3IiS1KJhv3rfUlmqC9mrJAOsxFIizBhqXqmpDlwmDQ1MFqgrM
	 XqW3YNepSblkgQMTuITkwqO1ixv0ro8QbzLcOEkWZtoY3vxvv7KSWCi9LYAV+FFoA586+
	 GNA08uUctOrvQ4RFLqFMNn8m9B7/gl+vkGq2xIJClbXIlv6EkzkU1AuX4HiOET/abRkbC
	 0VW9eAtlJNrEXjGPMKYNVjsv/ZWSgnemMz8rW3HRzXR6hQiAnvA69b54KvGSG9SKz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovk0lWM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03733606A31D;
	Wed,  9 Dec 2026 01:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovk0lWM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50F31F00A06;
	Wed,  9 Dec 2026 01:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781260;
	bh=6r5GftcV8td6LMZX2YWOf+uPZgbNSUTGZGfvXBcnhL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ovk0lWM6MgpP/F+RRe6PQH7awoWByevAHhBl/4z4/yLjxQDPXEuvcB+PdT8jGFE8b
	 jL1XTJOeXpuVMZPefaSGopmHu5cjA+QW1+lQxjdhai76siXped9Pi6WsMxNr5STDAT
	 fc6OVV2XqH6s8SgcJeMz072nSSIZkO4b2xhEDNAc7qQFHFS9mcfyk/Q4hyR8/kvky5
	 4XUyhDqtrSwRzN3VbKW1VGylWv/ZUuNavz2XFCXUYvyyk/QTRJynivoMVhraZk9Nzj
	 yfol9bcrMpuRvup0NK/8Ypb2vJIHnaSbGwoatbj9a31ePlxF5JZePwVZ342H+WREn6
	 iu96JB72tqIWQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Masami Hiramatsu" <mhiramat@kernel.org>
Subject: [PATCH 2/3] kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
Date: Wed, 09 Dec 2026 10:54:18 +0900
Message-ID: <20261209014332.61784-3-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261209014332.61784-1-mhiramat@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org>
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
  are always disarmed when kprobes are globally disarmed.
- Passing the new probe p to reuse_unused_kprobe(ap, p):
  * When kprobe_disabled(p) || kprobes_all_disarmed, forcibly
    unoptimize and disarm ap and move it to cooling_list without
    clearing KPROBE_FLAG_DISABLED.
  * Check kprobe_optready(ap) before clearing KPROBE_FLAG_DISABLED.
  * Skip optimize_kprobe(ap) when p->post_handler is set, and if op is
    still on unoptimizing_list afterward, forcibly unoptimize it to a
    normal breakpoint and move it to cooling_list.

Fixes: 6274de4984a6 ("kprobes: Support delayed unoptimizing")
Fixes: 0490cd1f9d99 ("kprobes: Reuse unused kprobe")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/kprobes.c | 61 +++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 13 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 9aa0635d0ec5..53bc009cd00a 100644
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
@@ -1013,8 +1014,13 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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
+				    !kprobe_gone(&op->kp))
 					arch_disarm_kprobe(&op->kp);
 				if (kprobe_unused(&op->kp)) {
 					hlist_del_init_rcu(&op->kp.hlist);
@@ -1067,13 +1073,13 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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
@@ -1081,13 +1087,42 @@ static int reuse_unused_kprobe(struct kprobe *ap)
 	if (optprobe_queued_cooling(op))
 		return 0;
 
-	/* Enable the probe again */
-	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	/*
+	 * If the new probe is disabled or all kprobes are disarmed, forcibly
+	 * unoptimize and disarm it now so it does not stay on unoptimizing_list
+	 * with a live jump or leave a dangling breakpoint.
+	 */
+	if (kprobe_disabled(p) || kprobes_all_disarmed) {
+		force_unoptimize_kprobe(op);
+		if (!kprobe_gone(ap))
+			arch_disarm_kprobe(ap);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+		return 0;
+	}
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
+	if (optprobe_queued_unopt(op)) {
+		force_unoptimize_kprobe(op);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+	}
 	return 0;
 }
 
@@ -1368,7 +1403,7 @@ static void __init init_optprobe(void)
 #define wait_for_kprobe_optimizer_locked()			\
 	lockdep_assert_held(&kprobe_mutex)
 
-static int reuse_unused_kprobe(struct kprobe *ap)
+static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 {
 	/*
 	 * If the optimized kprobe is NOT supported, the aggr kprobe is
@@ -1654,7 +1689,7 @@ static int register_aggr_kprobe(struct kprobe *orig_p, struct kprobe *p)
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

