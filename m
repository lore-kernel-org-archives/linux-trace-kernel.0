Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916836;
	b=xdTomoTn22NvR26G9UB2SMMIrfcFhEhwaTZprgv7W4KUIS2p3cG3nAD/Qx2k3hcDt6uz
	 HwKl+DyoYIrakfo2a0P+blFxD14CV0hjZyEXJXNoZAmDbwc4LlaKd28/LzdYXA49I1LAc
	 XnGDPppUspBds1LO5QAkPaGLTunzWLScP6wkm7NlJ2BZH4o5/EILw2Yojhnr5gzvfir6S
	 aat5CcuN1UcvGkD+drIWsN2maIc3HhKu5AI78OgFvC5GMeoTnYa7M7lFlsUigHY0uazif
	 VT3sQSKfFDsKGr+HOrst/qtz2hhGXpbP2b9R9OnVpe6ygY7AqJSWn4AhQhy5WzgsAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X9Q8nVig42lQxIw/4wjE7VnwpmwGoLO21uAeFTouFTo=;
	b=iErUkEQElVkm1sBoshkP4I0pp2RgcrKeIL676ss3cFqPrQeGeVG8JMiWYB4o3x2xF6X4
	 cM375FQ51ihA+MYrfs4ATZdmc5jD5hWE8VI2K0VSpI7BS5Wttzf3wLMDKbvK1DTX8H7Mp
	 ceqexB9W8j5d5pm8vLXYSjIr5MKNgCFzBMYEGeNTowWTOZvqwStlLgU4yD3Mg4b9pou05
	 weaw0ZYKPKI+hWod+Rs7dLa8rFmVpD+DBpmTPgoquam8xq296uhFtAkr4qbzf67w8r2xh
	 w8WtC7z3QeZ/aBTbGkB4ZC7OzGMpCKQrS4Jbiwzw+gegibDsNVIsknbPdY19XxA8R5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA1jpDzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710CE606A32D;
	Thu, 10 Dec 2026 15:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA1jpDzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95B4E1F00A07;
	Thu, 10 Dec 2026 15:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916836;
	bh=X9Q8nVig42lQxIw/4wjE7VnwpmwGoLO21uAeFTouFTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KA1jpDzVaYtDx4Jut0/oSSKOVlIQsBcrQoC+pTbEVBHfZCpGnpnuqVCQPL+VncakD
	 fqbqw3+hCfmjncsHuTuQSGMsdAabwfEtTo/0o57SfAxpqjwKeFVS+34QbonQ7msIqZ
	 s7R0tI3clpMYk2WZhtrYsxLaI3bYGjYMmuYap6WqqT5pJeTli1LMcnNfHp4RVO73wn
	 5uQKB9GmtoHylzWkLW7TyBSoclblLQnP5ruXPAdvRfVFT+YJsYMmSTs0a8d2MH3DGD
	 PIhpdpgyxG7LHT96Qc+L+8Br7WyIY/xHwLTQk1jXhaxJDfglJancMYxAfHcBui6iS8
	 OOoyQyFRl1kMg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v3 1/5] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Fri, 11 Dec 2026 00:33:53 +0900
Message-ID: <20261210152924.65352-2-mhiramat@kernel.org>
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

