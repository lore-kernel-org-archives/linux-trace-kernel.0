Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082475;
	b=IQDE2m8q+607Gvn7VkbFMlL4vv+RBF+SAC4wA+E/GHFq3x+lqaiUGMWgskriB+JlQPbe
	 eIyThyGuV9q0wH9s5ApthaIwSkGhadZuu2sNFNDTJj/jiTpimexnJAe9NEbz+mhUUWo0d
	 xF0DTUg4gogizo8ixIupVPvbeDPeA/6fQ7fUPEacgcavdk+myHfB99/xHEgBxol2lb3xD
	 tyQZcbaEK+/X2Im/2o2H1Ed0+dQdopJWfFEo//E59j+Ua1vsVuOyhv0xdUmT7SrRXeWHq
	 q1H5/9I9l6czUvhNTlpneVkIETf9tuGt8T+8uN4WoaoU8+kh6vg7uEW5apsDJkipJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WUJJnOANFXv3+YvNGnExYL+aUJSJIFYYN4L/UBa9XAo=;
	b=VIDzxkYfV4+9xSS8VqtQbDnreIqkAKcraUC8ahrVw3Z0HqzR/mnEChAP8zCo+8K6vFk0
	 QzxLhEsagNvk88531LZ5SgHm3+Lk68YEDi+Ety/av/KcPI6VTXhZXOPMos7JlHZa7EMVD
	 xSZlzz1idyu3hA0ciuTIUa2ai9h1ksv2+OYRWPSG7uvG3yO0wQDbRgMUZc+K1X+wY1s8k
	 69vzCma4Tv1Io7H6C8LjQT85sv1s7hwDldJDSxXzMwaOmCxki1F5rUJ7Yo9z+eLZtBAsx
	 MCbruDRBTKPfqC9gLeIbJhDKdautkh9/PVjlA8pHAL1gTYtogGv7uzqn7lSmhrehIYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFUsxXTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13C1606A31A;
	Sat, 12 Dec 2026 13:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFUsxXTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D1E1F01566;
	Sat, 12 Dec 2026 13:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082475;
	bh=WUJJnOANFXv3+YvNGnExYL+aUJSJIFYYN4L/UBa9XAo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NFUsxXTB8xER+nYk6D15JEqfeiQQNe8QgXdLCH4z1Zoa9mnURdqRxSvsfL2gC250p
	 4W1/2Px4eeK34X3XOBF/fUQCLLCOhkiciCXkv3P33yqxFay2JIJYqI1a7ut+WwtUOR
	 hPNTIB0cvmbJDCXQeO30f+xncpbUGa1rZTDVVcEfXslF4TbvGudSOD7TwqXSt3nMH8
	 CSo2hH9mBXl8rFnW+DseZf9JLnBx3QvLS9JzHBM5ImRGCviE9jSQ0P8jo0lVngfMPL
	 Bstr6JGOwkY+QMepp5brWOi4avfP1Q4Z0/WXXDxGsRQsjr1s5ZaKvUHZUB/h7+CTwa
	 QnDVEotlVWPWA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v6 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Sat, 12 Dec 2026 22:34:32 +0900
Message-ID: <20261212110432.59937-4-mhiramat@kernel.org>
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

When kprobes_all_disarmed is true, enable_kprobe() skips clearing
KPROBE_FLAG_DISABLED on the target probe (or its aggregator) while
returning 0. As a result, arm_all_kprobes() later skips it and leaves
the enabled kprobe permanently unarmed.

Always clear KPROBE_FLAG_DISABLED on the target probe in enable_kprobe()
and gate only arm_kprobe() on !kprobes_all_disarmed, matching
register_aggr_kprobe() and __disable_kprobe().

To ensure no callback can fire after KPROBE_FLAG_DISABLED is cleared
while kprobes_all_disarmed is true without holding kprobe_mutex across a
Tasks RCU grace period:
- Synchronously flush cur->unoptimizing_list and call synchronize_rcu()
  in disarm_all_kprobes() before wait_for_kprobe_optimizer_locked()
  asynchronously drains pending optprobe Tasks RCU grace periods.
- Wait for pending optimizer work in enable_kprobe() and
  __register_kprobe() when kprobes_all_disarmed is set, before looking
  up probes or clearing KPROBE_FLAG_DISABLED.
- Serialize arm_all_kprobes() and disarm_all_kprobes() via
  kprobes_enabled_mutex so concurrent debugfs writes cannot interleave
  while wait_for_kprobe_optimizer_locked() drops kprobe_mutex.

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v6:
 - Use synchronize_rcu() instead of synchronize_rcu_tasks() in
   disarm_all_kprobes() so kprobe_mutex is not held across Tasks RCU.
 - Wait in wait_for_kprobe_optimizer_locked() at the start of
   enable_kprobe() and __register_kprobe() when kprobes_all_disarmed.
 - Serialize arm_all_kprobes() and disarm_all_kprobes() with
   kprobes_enabled_mutex.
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

 kernel/kprobes.c | 66 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 60 insertions(+), 6 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 6a413a8a322c..e5867faeac6f 100644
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
@@ -2073,6 +2096,13 @@ static int __register_kprobe(struct kprobe *p)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before looking up or enabling any probe.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	old_p = get_kprobe(p->addr);
 	if (old_p)
 		/* Since this may unoptimize 'old_p', locking 'text_mutex'. */
@@ -2864,6 +2894,13 @@ int enable_kprobe(struct kprobe *kp)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before clearing KPROBE_FLAG_DISABLED.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	/* Check whether specified probe is valid. */
 	p = __get_valid_kprobe(kp);
 	if (unlikely(p == NULL))
@@ -2876,13 +2913,15 @@ int enable_kprobe(struct kprobe *kp)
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
@@ -3405,6 +3444,17 @@ static int disarm_all_kprobes(void)
 		}
 	}
 
+	/*
+	 * Synchronously unoptimize and disarm any disabled or unused probes
+	 * still queued on unoptimizing_list, then drain in-flight non-optprobe
+	 * handlers with synchronize_rcu(). Optprobe Tasks RCU grace periods
+	 * are drained asynchronously via wait_for_kprobe_optimizer_locked()
+	 * without holding kprobe_mutex, while enable_kprobe() and
+	 * __register_kprobe() wait for it before clearing KPROBE_FLAG_DISABLED.
+	 */
+	flush_unoptimizing_kprobes();
+	synchronize_rcu();
+
 	if (errors)
 		pr_warn("Kprobes globally disabled, but failed to disable %d out of %d probes. Please check which kprobes are kept enabled via debugfs.\n",
 			errors, total);
@@ -3416,8 +3466,12 @@ static int disarm_all_kprobes(void)
 	return ret;
 }
 
+static DEFINE_MUTEX(kprobes_enabled_mutex);
+
 static int kprobes_enabled_set(void *data, u64 val)
 {
+	guard(mutex)(&kprobes_enabled_mutex);
+
 	if (val)
 		return arm_all_kprobes();
 
-- 
2.43.0

