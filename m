Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003993;
	b=QYLpDQ1af0bgEgpamk4nX9ivWVP+EH5znCK652lCp4Fzh17DLNHCnhSsm8j/lY9varZg
	 EWR7u8OQ16wnHRZwL9dSyjZDo+ZAaWouH6CyWQIOHcjCuvt5l24FEYp6mz0cOUKT44yh6
	 hY20tvFDEzdmzS2pldOQzkw+uFZV2VNK0gjX6oVuoed+FXLT8ARpAM5BCVCvBAFI0qznL
	 /SeEQx3g8iY5Cb+oRxK02J9+bqKn5QnE4JwzSn6UANfpWbA6KpuEHfMOOi9Cnv4gsc1bA
	 lieJX7ehiYZH16MksBexXnIrzv9B7UNISqnGnrREt9T0N3XhmARlJCpEkpEMF3Ghoaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Un62WIy1VUQPoXJr9nF27Af5BRKoyr0ELH4ghStfbVo=;
	b=trWTBlH5XZrHk0qTFjel4Z8O/0T79qCfHnC52xYTYzkFSZoCe2v2gRSB60FW9NfhOOS3
	 aoCk2lvIqqMy6rsRq1p4LiLDWpQ015n7nsyZP2UBaUBgEYu+UHn3Da0248Y9P8cOuFzrj
	 EzH4mcDj9bro+wQPtt4cCDKJZF7YuS5AvEZaMP5mgTpvkeNzxdxBSQVPl5qxuutUwFtoE
	 x0Rx1hpVKlrOylg5f0yJkGSmYvP7C7lAX5CrL1BVCTwXwx2OjMvSwxIzxeLuxlo786Rsq
	 BOi48HHIyr02QqfH29Pm0k/qu6HCdcJTjZCI/aj4V+Qnq1uGwQE0dWRKHgg7Md9W6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jj/TpNB4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F66F606A339;
	Fri, 11 Dec 2026 15:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj/TpNB4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882831F01564;
	Fri, 11 Dec 2026 15:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003992;
	bh=Un62WIy1VUQPoXJr9nF27Af5BRKoyr0ELH4ghStfbVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jj/TpNB4JDDPgkft9DzKvmDupC1K7sCCT8IhLZKHAZULJ8Pk7z6llthEJtnTJoMtZ
	 A9pwPjVcc0xsi8d+FMXm6Ulf1TZ5YbGt0R7hZqrToVGEJjXcvoQFsL3ob5CFZA4xqb
	 a6YBjJ3uDK78yw2n5vPjWBpduCZMkZWGNdgD6oGbXUKaR882nVwPlVV3KLImAivnGq
	 03Avkx6fepvyZjazp4QhtBZdHrC7T60Qvn4c4D3ZDb+acGwluSdrM84HiVdzF2ajIA
	 U37urOjPl0URGcDiqS8IW6WFhXAsedePJzrbFIXiyth/etIIw/qAOYNK57PhcyFnIl
	 1R7YhleKWGHhA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v5 1/5] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Sat, 12 Dec 2026 00:46:29 +0900
Message-ID: <20261211154039.55657-2-mhiramat@kernel.org>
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

Fixes: 6274de4984a6 ("kprobes: Support delayed unoptimizing")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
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

