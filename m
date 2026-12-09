Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781256;
	b=apJOYXnDE1OpoDPPVp/bIyWfu5i5f0Bzt5yxrM6HEWuQARu79rW+E5B/4riaWHGum8jS
	 IOHMarPmEftrz1J4QXI0hNvYd40qEYY9QnwUv6yt352SX5P6s+i5l11gaqp7xuPFsHlzd
	 S0UaeH+D67nKtVahKKcnYQKS1D+pq8/ocz9h/D3yrm+SzlfasqZptGvWGBBub8ZrS2RCn
	 7fivS9TObiIhWA8rp2l6KMqUK/eiLDnbQt+Ck2+8r76NenApWzUMj/Ubm4mzCDlgJuJTh
	 OO3Ozh7OJCDB4YxgXNCJAarp9WBWxJ1C3A7CuY9SXo0kJ1F33JMkoeny+GadOQ2amRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=30/wXW2dVTsidA6lw1HreP5tBwIXOYRRMmmyKpaWVdU=;
	b=cH1L8lcbr+hUh7wHv3vMXt2eQY5WXguUa3un4eLmMb14k7Gp6yPxwLaShm0lxujG4wNk
	 Veup6jh6Hm1VP1KZGF6QSqZDt3r0pizOQkDr01yIB6dHDB1ykAeZUo/k6X/59DMG2ZdIQ
	 TJMD6fvuYhm1pvgHCd1n5o1vT5WkjyXmcPRFBXgQrId4i1vI4X2egjov8rV+M20sHrw8O
	 enYxyycngmeQu4tQoLXNhcR09JzzbUKye4bQUyqI3+oPGhwPT+3CZ4cJ0vCVz6cxGGQZo
	 2Ok+J/9JgD8salf4XEizragSX4Z/ZYjQHXg6iVzKkfKKNVywI701Ro+Et0AINYDZ7Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JheQbpQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468C5606A31D;
	Wed,  9 Dec 2026 01:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JheQbpQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99471F0092B;
	Wed,  9 Dec 2026 01:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781255;
	bh=30/wXW2dVTsidA6lw1HreP5tBwIXOYRRMmmyKpaWVdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JheQbpQMaiQAGUDszgkWqW8oerVR+meNnBVBW6OItrdRohZ5PHV/WGSYlnzl/otlB
	 rLZhlE4s/Ve5KqgYoM+V6x82sj0KS1qQiIHRuc49DDJqYQrgynvUap7wDfdL9o3fR5
	 TdWOOksi8B6YXR6/YFiYR5TABTbN7wh/N07pCQBivL408np4jqNkdWnM+hn9Tr0zxi
	 wk6q3O8zfRxsQeIap8QKk9Zwbv3zSe3Tid7UUWNReeR5wNRbU2nzoqqQDx8fI2n7Sh
	 X2RwEylR4ziCPCK15XKWYx/ho8EvE/GiuPXABW6h0ofJbDGyYdCGzDtKSs7fHzCT7a
	 m9GsWJNJ5P9Ng==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Masami Hiramatsu" <mhiramat@kernel.org>
Subject: [PATCH 1/3] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Wed, 09 Dec 2026 10:54:13 +0900
Message-ID: <20261209014332.61784-2-mhiramat@kernel.org>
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
tasks still executing in the detour buffer.

Fixes: 6274de4984a6 ("kprobes: Support delayed unoptimizing")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/kprobes.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index f14f7ff45961..9aa0635d0ec5 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1036,10 +1036,18 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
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

