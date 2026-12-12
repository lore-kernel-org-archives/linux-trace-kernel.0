Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082466;
	b=X6s9dlcPa5SrVKJOGMFYQ4o8PUN+AJuLNgXc56NN5Wp3jqEN9VlGUPFnhx1bSSN5UlVA
	 lWLt0A+uhwoVsPhZbdoAcMntGBrG2rhntxi0sWTg+g3n7q6gdC2As7cupzMd64gMpadIg
	 UUJa+3XhoWjq6v5irhQsl7iCxt6r5nifqUQwc8g4bCB5s2lZR9AnFRDN78LsG/+eHZ3HI
	 SQWsDGMYUsSslMr+TLmvB3139LdOQSio+lywR1tOrA7d02kiBRIi8fFZ1HdM1SaviA+AT
	 mrngHm7ru9zi2lpKdoyZi4M3aZa4lIu7veTMbCy8wipCxAfnBBoxXCOIf8rYT71nmoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yqj9lv+lf0OMRF2VSbggwi+L5Z7aW0S+vhrNHz7yE8w=;
	b=1fs4UbtEhUdGr08BPGWKewOrWufmY9FmiyILeTbCQQMrmqktwG5nNIzuW8OiORlPPM4z
	 poK5ideCoIDsicz2K1/+bgRnnoc/1wbdBwWn2G2L+rLfoHYcK/yUq0si//kLPge+CkBi1
	 g6Rrqm/aL/x0ij78PUL1gVWW4NQe7k8gFsAgscaMRp/+1vbSFNgx/dDK0BtiQkIlSAczJ
	 SdjQJh7eG6sAAC4Xut92C/2TXK908eLWdP/G/rLLaNyIYVnQU78v2LKgwPkXvfvVAQCPC
	 lctxIziu24sKB6urZ5ecSyzmh0ZuEKAgjZQI+IkVfxR6OW1vG3s2yp6Qx336freVJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMWvoFCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E39606A32D;
	Sat, 12 Dec 2026 13:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMWvoFCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59201F01569;
	Sat, 12 Dec 2026 13:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082465;
	bh=Yqj9lv+lf0OMRF2VSbggwi+L5Z7aW0S+vhrNHz7yE8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IMWvoFCy2t7yscjufDp+uhseDW2Wjb7+WCd1PZ5hVoq7cd1DO25AwB/ksFXp2V7bz
	 fFbsup6htX/IEPBWs5r2boH5ZuENT9sJ+uu3iGlmrgexZ8hoMmEKsil0MA/Qylz14K
	 0VuYOBuXaXuMSAFbBkAtAMICVa292c09K160no4Knqgoo0WarmOOtiITLQ/fG9dL6K
	 SGmq5i6wodAPKGSkybMIl8OWwP3Ec7+cbpUg/UcsqwW8Bg9A/GJ7ntOqLv278OlETU
	 aMUZf5ETLBbc/hfRP76OLtcCNDcnMIgLlevokPhoHIGAVraiylxUwIuC7gBCGTA43Y
	 iXTn0crkgE3kQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v6 1/5] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Sat, 12 Dec 2026 22:34:23 +0900
Message-ID: <20261212110432.59937-2-mhiramat@kernel.org>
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

On x86, setup_detour_execution() redirects INT3 hits to op->optinsn.insn
as soon as KPROBE_FLAG_OPTIMIZED is set in optimize_kprobe(), before
arch_optimize_kprobes() patches the jump. A task can therefore be
preempted inside op->optinsn.insn while the probe is still on
optimizing_list.

However, unoptimize_kprobe() dequeues an optprobe from optimizing_list
directly with list_del_init(&op->list). If the last child kprobe is then
unregistered, kprobe_disarmed() becomes true and
__unregister_kprobe_bottom() can free op->optinsn.insn after only
synchronize_rcu(), causing a use-after-free when the preempted task
resumes.

Move the probe to cur->cooling_list instead so it waits for a Tasks RCU
grace period, and promote already-unused cooling_list entries to
freeing_list in optprobe_dispatch_generation() to reclaim them in a
single grace period.

Fixes: a30b85df7d59 ("kprobes: Use synchronize_rcu_tasks() for optprobe with CONFIG_PREEMPT=y")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v6:
 - Update Fixes tag to a30b85df7d59.
Changes in v5:
 - Tighten the commit description.
Changes in v2:
 - Promote already-unused gen->cooling_list entries to gen->freeing_list
   in optprobe_dispatch_generation() for single-GP reclamation.

 kernel/kprobes.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index f14f7ff45961..722ea604165c 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -750,6 +750,7 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 static bool optprobe_dispatch_generation(void)
 {
 	struct optprobe_generation *gen;
+	struct optimized_kprobe *op, *tmp;
 
 	lockdep_assert_held(&kprobe_mutex);
 
@@ -769,6 +770,19 @@ static bool optprobe_dispatch_generation(void)
 				      &gen->cooling_list);
 	}
 
+	/*
+	 * Any probe on cooling_list that is already unused (e.g. unregistered
+	 * right after moving off optimizing_list) is already disarmed. Unhash
+	 * and move it to freeing_list now so it is reclaimed in one Tasks RCU
+	 * grace period instead of two.
+	 */
+	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
+		if (kprobe_unused(&op->kp)) {
+			hlist_del_init_rcu(&op->kp.hlist);
+			list_move(&op->list, &gen->freeing_list);
+		}
+	}
+
 	/* Advance cur_gen to the next generation slot */
 	optprobe_cur_gen = (optprobe_cur_gen + 1) % OPTPROBE_GEN_MAX;
 
@@ -1036,10 +1050,18 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				list_move(&op->list, &cur->freeing_list);
 				kick_kprobe_optimizer();
 			}
-		} else {
-			/* Dequeue from the optimizing queue */
-			list_del_init(&op->list);
+		} else if (!optprobe_queued_freeing(op)) {
+			/*
+			 * Dequeue from the optimizing queue. Because
+			 * KPROBE_FLAG_OPTIMIZED was already set, tasks may
+			 * have been redirected to the detour buffer via
+			 * setup_detour_execution(). Move to cooling_list so
+			 * the detour buffer is not freed before a Tasks RCU
+			 * grace period completes.
+			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
+			list_move(&op->list, &cur->cooling_list);
+			kick_kprobe_optimizer();
 		}
 		return;
 	}
-- 
2.43.0

