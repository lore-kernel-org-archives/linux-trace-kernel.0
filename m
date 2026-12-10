Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916845;
	b=sdYRdDsINUYjpit0Nzsv0/H77boOfjWby1QzN2NwzxCw9PH6XYHRBUph/GKljtgvswlT
	 NiIGa64y+mxlb8F3jxyDo3GVZnFBu97RX7iYIZcFagzmtjmMfU14i6vxPse8qmE2jbrBg
	 XZ1O0b/1b+SDj6CShsY8ldu7A+5xQ+yOe5g2iN5Dz7EbX1KFvBRZx6TFQrwrgoTqhFf44
	 UtEcY5AlA8CORAzAHIvzyaMrrEQYZSIBdiUeoRWdKTaRu06x/RDERGFnYohuIh/wAKdZE
	 Fv5ZQx8RAJIZonQIDHiHi7IlbNABmAXAM5X9tJCr/eGktcp+uQpuubN2ISnhNI4j5AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qOjkeXiRGAcchCMhae+k7GlsUxTkBstTvQEPwepfjYQ=;
	b=sZrl6k8zLrFmf3yR2AropRxbPE3y1yByhrb3fAj9okywgKICUznY1ap1dGTnNQ0T2tEU
	 gLRR4Xtzya/DKH8m10hzOWcYd9WxwR1f79LZhrTrvJ7ghukbFNR5t0+QJJ6deDl3Rsd0L
	 sX+Meshji9D8GM1/W039f1AgV4EcksUDxgw/jbbMRZ4A8hwmD9GfIctXLNTAHrom6Aky5
	 8/76RUc2+vPcEgSvWCUOJGA493QKIuWGrrbDHbcCCii2bd32FEAkzGFn+62WHcv6VLaV5
	 HtNtJGEKbp+5/PHV47UtbHBPzsYPpq+12UqXVEPdR83koz08ouZE+LmVX5JAarHfjgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAC1cCug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6625606A31D;
	Thu, 10 Dec 2026 15:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAC1cCug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1C61F0092B;
	Thu, 10 Dec 2026 15:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916845;
	bh=qOjkeXiRGAcchCMhae+k7GlsUxTkBstTvQEPwepfjYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gAC1cCugF4N9Fl24Mvx1mxjkFqgyCt03h6/LLkg08loPRPI2SqANh9N9/NnurTY7W
	 xiQtJuobf+twI4V9koEy/D85JRxdeZUVEgcJqDTeXpew+t3fxNKg/6fq5NUWk37sam
	 X+HgvouHJgkeqFc1LsW5vToPjtSyLyGt2E0m8ZnWv8cS4gm9y9KIHJqf7r10S832lr
	 XTKGAGD4j4UkeSAxR4yAcMVxQ0KSe+Ku5I/XLjES9sfRC+oOmACjQGG0aC/TJYQrCC
	 2txWjEK5cvZK+OAnSmHyk+oe6tzaAZWEluxmUKL3McLETd8tNTxQl+LdAROrFRmOOf
	 w4AMDoiDLazsg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v3 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 00:34:03 +0900
Message-ID: <20261210152924.65352-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261210152924.65352-1-mhiramat@kernel.org>
References: <20261210152924.65352-1-mhiramat@kernel.org>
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
true, and gating only arm_kprobe(p) on !kprobes_all_disarmed. Also
guard opt_pre_handler() with smp_rmb() followed by
READ_ONCE(kprobes_all_disarmed) && !arch_trampoline_kprobe(p) (paired
with WRITE_ONCE() updates and kprobe_mutex release/acquire ordering) so
non-trampoline optprobes still on unoptimizing_list cannot invoke
handlers while kprobes are globally disarmed, without skipping PowerPC's
optimized rethook trampoline. Mark arch_trampoline_kprobe() on x86 with
NOKPROBE_SYMBOL() since it is now reachable from opt_pre_handler().

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Test !kprobe_disabled(kp) first, followed by smp_rmb() and
   READ_ONCE(kprobes_all_disarmed) && !arch_trampoline_kprobe(p).
 - Mark kprobes_all_disarmed __read_mostly and add
   NOKPROBE_SYMBOL(arch_trampoline_kprobe) on x86.

 arch/x86/kernel/kprobes/core.c |  1 +
 kernel/kprobes.c               | 31 +++++++++++++++++++++----------
 2 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kernel/kprobes/core.c b/arch/x86/kernel/kprobes/core.c
index 133ff20caccd..8b334b33ecb6 100644
--- a/arch/x86/kernel/kprobes/core.c
+++ b/arch/x86/kernel/kprobes/core.c
@@ -1075,3 +1075,4 @@ int arch_trampoline_kprobe(struct kprobe *p)
 {
 	return 0;
 }
+NOKPROBE_SYMBOL(arch_trampoline_kprobe);
diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 6a413a8a322c..86870abd63f1 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -66,7 +66,7 @@ static int kprobes_initialized;
 static struct hlist_head kprobe_table[KPROBE_TABLE_SIZE];
 
 /* NOTE: change this value only with 'kprobe_mutex' held */
-static bool kprobes_all_disarmed;
+static bool kprobes_all_disarmed __read_mostly;
 
 /* This protects 'kprobe_table' and 'optprobe_gens' */
 static DEFINE_MUTEX(kprobe_mutex);
@@ -431,6 +431,15 @@ void opt_pre_handler(struct kprobe *p, struct pt_regs *regs)
 
 	list_for_each_entry_rcu(kp, &p->list, list) {
 		if (kp->pre_handler && likely(!kprobe_disabled(kp))) {
+			/*
+			 * Pair with disarm_all_kprobes() releasing kprobe_mutex
+			 * after setting kprobes_all_disarmed and enable_kprobe()
+			 * acquiring it before clearing KPROBE_FLAG_DISABLED.
+			 */
+			smp_rmb();
+			if (unlikely(READ_ONCE(kprobes_all_disarmed) &&
+				     !arch_trampoline_kprobe(p)))
+				continue;
 			set_kprobe_instance(kp);
 			kp->pre_handler(kp, regs);
 		}
@@ -2876,13 +2885,15 @@ int enable_kprobe(struct kprobe *kp)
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
@@ -3173,7 +3184,7 @@ static int __init init_kprobes(void)
 	}
 
 	/* By default, kprobes are armed */
-	kprobes_all_disarmed = false;
+	WRITE_ONCE(kprobes_all_disarmed, false);
 
 	/* Initialize the optimization infrastructure */
 	init_optprobe();
@@ -3349,7 +3360,7 @@ static int arm_all_kprobes(void)
 	 * kprobes_all_disarmed, so set kprobes_all_disarmed before
 	 * arm_kprobe.
 	 */
-	kprobes_all_disarmed = false;
+	WRITE_ONCE(kprobes_all_disarmed, false);
 	/* Arming kprobes doesn't optimize kprobe itself */
 	for (i = 0; i < KPROBE_TABLE_SIZE; i++) {
 		head = &kprobe_table[i];
@@ -3388,7 +3399,7 @@ static int disarm_all_kprobes(void)
 	if (kprobes_all_disarmed)
 		return 0;
 
-	kprobes_all_disarmed = true;
+	WRITE_ONCE(kprobes_all_disarmed, true);
 
 	for (i = 0; i < KPROBE_TABLE_SIZE; i++) {
 		head = &kprobe_table[i];
-- 
2.43.0

