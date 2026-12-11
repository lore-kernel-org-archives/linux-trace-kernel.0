Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004003;
	b=famHRR1Tl4DsOjSfBEj9K15ZkZzZ2txqoI4NBcOJyo874mADN8DeGE46SWnTm/TUMC4E
	 02JGdNHzeZjI4meG2aNSZgHMrm0VBtzSzh1khxMb4bkRWb883i4ET/UF+QpO2FkmBAxPQ
	 AvPHZCjksqbYFTCiDjR6LQUygyXADoHZcL+LtV6yjJt+EuZauud60Oji2N7KZfg2IAx8v
	 HTZaCDR8zr0ABRstj48y8Qon978yNKKErixHRPVitRYOruYJgYeVop7tmcE0Auucg+OYw
	 VUMcZ2a1M9DcJ4XjKG3XLWhjQmiHWWih9n0SLilY5Z2QIjH+4gzumFSISJ4bmiHbHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wPOTnPM01oY7Bh8tnBNQVfzgP3T8Jtmn0eRcyFWlrJ8=;
	b=g7ywJscnOJrFMzZEg6w28CW2fpQf6qLbwg0DCa6OagcGSuwYy6q668hmh0UCTSrMeToy
	 9tJ9TjFkTN0VNUXlGun7m3rbbKO8Bw0K8lIpIAnS+aHTNEpRFB/enzcJTIQxobejVnr4e
	 hHrYj+Hv9t2s+KB2ijJoxdq7IbKY6nmTmnGs4QnF/r0x/lO+u2LqQDzjkUYd6mSfk+AbL
	 xvLZazhygP86ujVnMojZaLb62XzZl+tc0VMTgpxklwoBE6M07foS2QnCQ+vVXT/bkGYI1
	 VFE2kCOAOARPRbEfC1EIiRtFNu6rrXl4tlYTKWG68dINDQwwb2HKUrEDG0ENcNneTOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMFBkLrD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A40606A327;
	Fri, 11 Dec 2026 15:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMFBkLrD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009D11F01562;
	Fri, 11 Dec 2026 15:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004003;
	bh=wPOTnPM01oY7Bh8tnBNQVfzgP3T8Jtmn0eRcyFWlrJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TMFBkLrD2+eCyTQ1u3mownLdwsF3IPG0HWPbzyhXTGd0DmF2mOo2tlBXPxIKIghrw
	 oeTopYYiYTKjbbqYeEm1SblI3BbpfJeiCIyFlMaaDX8hodmnvuox33dIaXl71RGX51
	 1N19Gspj5PINzON5UCejNa3TFkmptwLQ+1XqMexPaxk/Exm5pJMUsQwwf8WSro6NXr
	 /KnuTcTdHXvc23cMnb9EDGXrvZ/NRrMLCMeaRSGfhJvBlZ/UmnnsaGTMHZPL3wMRvF
	 ez3AKWWhB8VEVJwgHA7DYYA26OqOZ22svgWB/U6qzMygMFsk9wsoqpAddVf2sbODtb
	 ENVK0/iAvqLgQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v5 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Sat, 12 Dec 2026 00:46:40 +0900
Message-ID: <20261211154039.55657-4-mhiramat@kernel.org>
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

When kprobes_all_disarmed is true, enable_kprobe() skips clearing
KPROBE_FLAG_DISABLED on the target probe (or its aggregator) while
returning 0. As a result, arm_all_kprobes() later skips it and leaves
the enabled kprobe permanently unarmed.

Always clear KPROBE_FLAG_DISABLED on the target probe in enable_kprobe()
and gate only arm_kprobe() on !kprobes_all_disarmed, matching
register_aggr_kprobe() and __disable_kprobe().

To ensure no callback can fire after KPROBE_FLAG_DISABLED is cleared
while kprobes_all_disarmed is true, synchronously flush
cur->unoptimizing_list and call synchronize_rcu_tasks() in
disarm_all_kprobes() before wait_for_kprobe_optimizer_locked() releases
kprobe_mutex. This disarms any pending unoptimizing optprobes and drains
in-flight handlers and tasks preempted in optprobe detour buffers or
optimized_callback().

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v5:
 - Call synchronize_rcu_tasks() in disarm_all_kprobes() right after
   flush_unoptimizing_kprobes() while kprobe_mutex is held.
 - Tighten the commit description.

Changes in v4:
 - Flush cur->unoptimizing_list synchronously in disarm_all_kprobes()
   via flush_unoptimizing_kprobes() before releasing kprobe_mutex in
   wait_for_kprobe_optimizer_locked().
 - Drop the opt_pre_handler() smp_rmb()/kprobes_all_disarmed check,
   WRITE_ONCE() wrappers, and x86 NOKPROBE_SYMBOL(arch_trampoline_kprobe).

Changes in v3:
 - Test !kprobe_disabled(kp) first, followed by smp_rmb() and
   READ_ONCE(kprobes_all_disarmed) && !arch_trampoline_kprobe(p).
 - Mark kprobes_all_disarmed __read_mostly and add
   NOKPROBE_SYMBOL(arch_trampoline_kprobe) on x86.

Changes in v2:
 - Check unlikely(READ_ONCE(kprobes_all_disarmed)) in opt_pre_handler()
   and pair with WRITE_ONCE() updates.

 kernel/kprobes.c | 49 ++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 6 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 6a413a8a322c..ec975cdfc2f4 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -873,6 +873,24 @@ static void kick_kprobe_optimizer(void)
 		wake_up(&kprobe_optimizer_wait);
 }
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	struct optprobe_generation *cur = &optprobe_gens[optprobe_cur_gen];
+
+	lockdep_assert_held(&kprobe_mutex);
+
+	if (list_empty(&cur->unoptimizing_list))
+		return;
+
+	scoped_guard(cpus_read_lock) {
+		guard(mutex)(&text_mutex);
+		do_unoptimize_kprobes(&cur->unoptimizing_list,
+				      &cur->freeing_list,
+				      &cur->cooling_list);
+	}
+	kick_kprobe_optimizer();
+}
+
 static void wait_for_kprobe_optimizer_locked(void)
 {
 	lockdep_assert_held(&kprobe_mutex);
@@ -1439,6 +1457,11 @@ static void __init init_optprobe(void)
 #define wait_for_kprobe_optimizer_locked()			\
 	lockdep_assert_held(&kprobe_mutex)
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	lockdep_assert_held(&kprobe_mutex);
+}
+
 static inline bool unoptimize_kprobe(struct kprobe *p, bool force)
 {
 	return false;
@@ -2876,13 +2899,15 @@ int enable_kprobe(struct kprobe *kp)
 	if (p != kp)
 		kp->flags &= ~KPROBE_FLAG_DISABLED;
 
-	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
+	if (kprobe_disabled(p)) {
 		p->flags &= ~KPROBE_FLAG_DISABLED;
-		ret = arm_kprobe(p);
-		if (ret) {
-			p->flags |= KPROBE_FLAG_DISABLED;
-			if (p != kp)
-				kp->flags |= KPROBE_FLAG_DISABLED;
+		if (!kprobes_all_disarmed) {
+			ret = arm_kprobe(p);
+			if (ret) {
+				p->flags |= KPROBE_FLAG_DISABLED;
+				if (p != kp)
+					kp->flags |= KPROBE_FLAG_DISABLED;
+			}
 		}
 	}
 	return ret;
@@ -3405,6 +3430,18 @@ static int disarm_all_kprobes(void)
 		}
 	}
 
+	/*
+	 * Synchronously unoptimize and disarm any disabled or unused probes
+	 * still queued on unoptimizing_list, then wait for a Tasks RCU grace
+	 * period before releasing kprobe_mutex in
+	 * wait_for_kprobe_optimizer_locked(). This drains all in-flight
+	 * handlers and tasks preempted inside optprobe detour buffers or
+	 * optimized_callback() before concurrent enable_kprobe() or
+	 * register_kprobe() can clear KPROBE_FLAG_DISABLED.
+	 */
+	flush_unoptimizing_kprobes();
+	synchronize_rcu_tasks();
+
 	if (errors)
 		pr_warn("Kprobes globally disabled, but failed to disable %d out of %d probes. Please check which kprobes are kept enabled via debugfs.\n",
 			errors, total);
-- 
2.43.0

