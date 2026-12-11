Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978068;
	b=fBeClggjDl8qYN1vfLK/i05lF6J/RbfXfDTredkoyKM1UBynHykduOe8KqgQmNqEugmr
	 HSBSkLZZgXiU22y7qyg+hjLLIwUc9f9KbOjHqnLZ1rpVa23m7IDchsxuYF+IZ+VZO9x55
	 knjM2yYzPDXuyx7/cN/EYgNvzDtr+mwzz230Eqk3K3uGPl3HpfBHxB1pMn8VazHVG8DCa
	 yO6G1UrzegVTXsDdHyudAnCN8PNQ0OokKXqJ+AwsABEezaBbZfclwFyopPAltiZ7LA2af
	 icSbRWlvGlq17Z61EmbORdbP3Oht8OaQQoy4etR9hfwRNVRGJ9ckpNxEhRwFZIzCP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Kn3nK/EmRd+FEzPTBuBIIWdr0IlrAjk3OC2po5pIyw=;
	b=L17y4mmAecAo/Jqfme6nKaT6hnQSvpuO6al9fzD9uCY/oNu3Rb5SfEGrinTPpLKnWZFT
	 sYuurobsT4ElWf/2ZZWX382IuGUOBwTFtROwT9lx8hDG/Ac1Da9TFDXH4m8hKIFy7INL1
	 4XUto+LTe91vVlGm4ghKMgIw5RYX40OVLfFmfYRCOF5oMWvhBZVCAgnabQYluO3ePsPs3
	 1wc3K5frRVyQIk9o//Bhd/G8YHX139kWBe8MCFcSf0+L+bejK3cvl68sjLVWqfxpBM+6A
	 2p5wWXvuBInsL7C32+t23u413WykUnvIiWnuMGEQJXu2pA5HTo6Z5GY4ebRSWWRZqwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9onmZNK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC30606A6B7;
	Fri, 11 Dec 2026 08:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9onmZNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94671F0092B;
	Fri, 11 Dec 2026 08:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978068;
	bh=9Kn3nK/EmRd+FEzPTBuBIIWdr0IlrAjk3OC2po5pIyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A9onmZNKyjNs7AsFwd91rFcGD8mUFdeEVGLNh2DqkJRpU26OdO5R78WIiRQw/gEco
	 9MWJ5AYWWfjHpWR7knqlOs37Qcxc087lakeW3Z3d2rZtHX9DAcrKXHju/qQHpiFUTT
	 3Q8hoBaE1jYi8n1fC4DALzK+Tt4axaVP4VvT1fmL8Wl6PpYTzHhK8d1BN3MAhKyUgu
	 DTNXP/tuZXJpWlQVo6OLhhiJKsm2cwrwfmcfoDyY7pi/GKcjFe7ymaEpww4CzR3OIn
	 Rn2PGRVGZptzpkusn3bxLMQXwP3mjqFe8ehlaq520cpItBx3pqsbD4jno0i45Cgxm5
	 aS9g2axuPGG8Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v4 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 17:34:25 +0900
Message-ID: <20261210225710.74479-4-mhiramat@kernel.org>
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

In enable_kprobe(), clearing KPROBE_FLAG_DISABLED on the target probe
(or its aggregator p) is currently gated on !kprobes_all_disarmed:

    if (p != kp)
        kp->flags &= ~KPROBE_FLAG_DISABLED;

    if (!kprobes_all_disarmed && kprobe_disabled(p)) {
        p->flags &= ~KPROBE_FLAG_DISABLED;
        ret = arm_kprobe(p);
        ...
    }

When kprobes are globally disarmed (kprobes_all_disarmed == true, e.g.
via debugfs kprobes/enabled = 0), calling enable_kprobe() returns 0
without clearing KPROBE_FLAG_DISABLED on p. For an aggregated kprobe,
this leaves the child enabled while the aggregator remains disabled;
for a standalone kprobe, it remains disabled altogether. When
arm_all_kprobes() later re-arms all kprobes, it skips p because
kprobe_disabled(p) is still true, leaving the enabled kprobe permanently
unarmed.

Match the behavior of register_aggr_kprobe() and __disable_kprobe() by
always clearing KPROBE_FLAG_DISABLED on p when kprobe_disabled(p) is
true, and gating only arm_kprobe(p) on !kprobes_all_disarmed.

Also flush cur->unoptimizing_list synchronously in disarm_all_kprobes()
via flush_unoptimizing_kprobes() before releasing kprobe_mutex in
wait_for_kprobe_optimizer_locked(). Previously, disarm_all_kprobes()
skipped disabled or unused optprobes still queued on unoptimizing_list,
leaving their relative jumps live in kernel text while kprobe_mutex was
dropped. Concurrent enable_kprobe() or register_kprobe() could then
clear KPROBE_FLAG_DISABLED or attach an enabled child while the jump (or
the transient breakpoint during do_unoptimize_kprobes()) was still live,
allowing opt_pre_handler() or aggr_pre_handler() to invoke handlers
while kprobes_all_disarmed was true. Flushing unoptimizing_list before
dropping kprobe_mutex closes both paths without adding overhead to
opt_pre_handler().

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Flush cur->unoptimizing_list synchronously in disarm_all_kprobes()
   via flush_unoptimizing_kprobes() before releasing kprobe_mutex in
   wait_for_kprobe_optimizer_locked().
 - Drop the opt_pre_handler() smp_rmb()/kprobes_all_disarmed check,
   WRITE_ONCE() wrappers, and x86 NOKPROBE_SYMBOL(arch_trampoline_kprobe).

 kernel/kprobes.c | 46 ++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 6a413a8a322c..e3a92a87a6fc 100644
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
@@ -3405,6 +3430,15 @@ static int disarm_all_kprobes(void)
 		}
 	}
 
+	/*
+	 * Synchronously unoptimize and disarm any disabled or unused probes
+	 * still queued on unoptimizing_list before releasing kprobe_mutex in
+	 * wait_for_kprobe_optimizer_locked(), so concurrent enable_kprobe()
+	 * or register_kprobe() cannot observe a live jump or transient
+	 * breakpoint while kprobes are globally disarmed.
+	 */
+	flush_unoptimizing_kprobes();
+
 	if (errors)
 		pr_warn("Kprobes globally disabled, but failed to disable %d out of %d probes. Please check which kprobes are kept enabled via debugfs.\n",
 			errors, total);
-- 
2.43.0

