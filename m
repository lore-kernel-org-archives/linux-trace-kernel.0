Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831482;
	b=BBsk2TwtHK0K8vz0tyMzt80WN3FLbzg0j62t0xge3OBqqjZTVTQ+ig4kINuO3gf3/e9j
	 y749qzXm/kIyVHI9hVeJ/9ee1ClaTHFEtTMa24Xanc/lvgDyyJ6pj0Fl9vJQNH+3fG3Iz
	 RJ5ashbx+/kmstqJ3WhS07tsjY0rWRZEdNX5vzVTUdFBL8fbRkKWJ3fNOnQCDOthogSnY
	 9qN90W8WtCm+qU0FnT4Zn9IV7XkM/Sy2SsuEMQJHCP2xEfk8w7uztbrAugYUlKSrFOl48
	 PFs+GH1W62ymZM4dXNsMeoZ6XO/6my1vjTKzUSAXQDPeT1YUDIm2gKKy3FnE0eH2lFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JaQld+QiBNPhigTxoar1glj/wUfu6QWM0laUW1rfdfw=;
	b=vy0qwlEVCbsqd4OWZY2Y587y+wUfDHeSovLVTvcwebwfNx9QWpqkCG0eWp2mFO/h9W7n
	 mCPRGvKIlfVhw+vyCxBjjuvbX97tw64qYvzfN2/8bYlafzPOxRHu6s2xEGS98w0ZPuYTk
	 bCgm4/cS6lyoulfbiXsR/LltrT+GkpECqmnHDCEX5xwqrCXFiEl+2ygINIVSnIDk63/NY
	 Q1UqJcOO69GYymBfEqsmc38n1FZzWuQp1IM+GvB53DxIWn3ARPfI49cXEvJkhFHq5zpNA
	 SEdHH3k29EyjvEXeZRhUhG3W9+cGx9iTqJaEORxhB+jXNmCnpX90TdNR6PKRQ4cMHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoXGCoWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA31606A330;
	Wed,  9 Dec 2026 15:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoXGCoWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 504CB1F0092B;
	Wed,  9 Dec 2026 15:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831482;
	bh=JaQld+QiBNPhigTxoar1glj/wUfu6QWM0laUW1rfdfw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MoXGCoWWqPo8NIDXulQfw66AoFOSj9q3STfgVgAmKEc17OUBYxGCrDW5tEuT+IiVJ
	 W3HqZEtO2HiJ+kvWuBqx1rsruVqH8/h9FVElaDQxZrXMAkkf/3w6whEoCdM8rxRsdk
	 D7mwwSjAKVKfWlwquA/tzAA+smEExyC43NNsJks8SrfQYlCtNcCqc60MN4kZjvhxYD
	 x2nNCCm02HMr51Xfhp04eVk+psIYmQ2NKfx+7L/7oJqIPpGJStZOM9TOtFz1wKmN6T
	 EWd1WvF9uwRAbeMqYdD4Qs2DO7QJsDFKHUf19uh+aupqjujFslkC2szBan6LzwEMZm
	 /XxzMgtTkjnlA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v2 1/4] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Thu, 10 Dec 2026 00:51:20 +0900
Message-ID: <20261209133028.65491-2-mhiramat@kernel.org>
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

optimize_kprobe() sets KPROBE_FLAG_OPTIMIZED before queuing the optprobe
on optimizing_list and waiting for a Tasks RCU grace period. On x86,
setup_detour_execution() checks KPROBE_FLAG_OPTIMIZED on INT3 hits and
immediately redirects execution to the detour buffer
(op->optinsn.insn + TMPL_END_IDX) after calling reset_current_kprobe(),
so a task can be preempted inside op->optinsn.insn even before
arch_optimize_kprobes() patches the relative jump.

However, unoptimize_kprobe() currently dequeues an optprobe from
optimizing_list with list_del_init(&op->list) and clears
KPROBE_FLAG_OPTIMIZED without moving it to cooling_list. If the last
child kprobe is then unregistered, kprobe_disarmed(ap) evaluates to true
(because KPROBE_FLAG_DISABLED is set and list_empty(&op->list) is true),
allowing __unregister_kprobe_bottom() to free op and its optinsn slot
after only synchronize_rcu() rather than a Tasks RCU grace period. A
task preempted inside op->optinsn.insn can then suffer a use-after-free
when resumed.

Fix this by moving the optprobe from optimizing_list to cur->cooling_list
and kicking the optimizer in unoptimize_kprobe(), so kprobe_disarmed()
remains false until a Tasks RCU grace period completes and drains any
tasks still executing in the detour buffer. Also promote already-unused
cooling_list entries to freeing_list in optprobe_dispatch_generation()
before call_rcu_tasks() so unregistered optprobes are reclaimed in a
single Tasks RCU grace period rather than two.

Fixes: 6274de4984a6 ("kprobes: Support delayed unoptimizing")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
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

