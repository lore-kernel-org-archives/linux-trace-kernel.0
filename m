Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978058;
	b=fJcKP77PQwrC+y/UIm7AxuwdQqj4GifPoW5KThn4/a7WwpzfBvueSsI1xZHMr2McibXV
	 5DO5CAIeeTEQm9GQShCD4rXV1e8klPkhapfGBpLFl+lzZOMiD40hh2SP6FOk72Q7y2+Ns
	 NCqIrMVUKKTfje2uJuBlC3XcGAbYYLLyfboSVCdpgp/64uvghOiuNOye0s2eIzGihDEpx
	 CvkNgAEWrHEuOitqy9jt6SYuKLRA+gm4+ZrO/BS+8ZtvRDQnd36NnHh/e0XDId8scJHPk
	 qxhmeScowgV+Edf4DE+dgxmh5z7OygNGi9CBnL+emuBlB8/FyPueKnZ3OrJ9Zelmj/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mn7tN/HJ0JV0O+IVMxx4vwoD6MrLquDdCgGqQGVMbrM=;
	b=fzHGD2B2NgdoAffnM/Asxn5/iHBg1LKM+UEixZhkg9MwwwS8BPfPwt7n4nqxf8gvcsbK
	 GF644vfIoitRZlkkfj7o0TNnZQ1NojP3n6+YV4uVeQ6p+bPjWj0uJS7CmmSfMWLFHB/jC
	 ItamrZhgpzxmPm+DFE22+uLotD+BjqaFfebz+y0jUWrl09jP8uEMNpagBh7Fbk4XT8Xs+
	 RwE3NFvTU/Mp0nM9u4trN23XZITvEstsCojNN983E8Shq1TDF0Hgk5ii3VRn5dq0lPraY
	 99KigUp3wGPvCeD3jEIUe3DRuPDp0BxEaeZ4Bm9PMVIU+njKArV+pgxUkwDf50i5GPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVOdVAX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CF6606A68D;
	Fri, 11 Dec 2026 08:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVOdVAX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6600A1F0093B;
	Fri, 11 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978057;
	bh=mn7tN/HJ0JV0O+IVMxx4vwoD6MrLquDdCgGqQGVMbrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XVOdVAX0i3HAKl/RdwSWlekYnBaPCVZlqmyeiMqD5ehpn+ygGakRZHBAj+SD7XumH
	 rFzQo/4e0h7iLIgMTZHQ2ZJyfEOLzDl7tDJXi3mX0MeBWjJdOCUUi2eD23x6qv+3rn
	 g18uvOYg+MvyO5ZujID0xSbiO2vtHIDLdX8vzDWH9DO2bqzrHfAm2K1N8OKrbs7Lnv
	 bgSEUh+GbHFpiYT+Ep+6jIvF6XukyCYqfSQVVjBn365cwIls6ntOeMGjQvR541cLJn
	 Zm89GC9+U0bze6MxbtBs9eCyEOqkJHZm9pXxDkxwxFJCWd8PswCPimAfvVMPoVjhko
	 EpfxTErixSwCg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v4 1/5] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Fri, 11 Dec 2026 17:34:14 +0900
Message-ID: <20261210225710.74479-2-mhiramat@kernel.org>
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
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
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

