Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720823;
	b=jInWnYFV4/LUYZKaKHw8gpYx+WsqGFRmWU7W0fOAvlmJ87fJB4D0D3DnM7dVd2GfFAwh
	 Gb4rAuVbuhmYVP/eLzm0QnPszXil3ZIKRWt1QplwuRoqbc8GJPvweeu9FVmnt2etUQeu0
	 L2O2wJhWBbPKtrx/W3J5MQRMlBQ+4wt8SvENabGR8Irv70zCIg8ASJFfX4UMRz2JPcQYh
	 MpnJGerbMKhjrPsWTVXHCk91I/3HMVtRLJVkXLGuEgX6YDJv0cNpuyZVSfd5tg6B5KBwC
	 cTg8wF2uo39Zi1iKcHfgKVb1mq+WZQ0WfapQjjfYWRLXp01HSjWSwxhxxKMTmNW62oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oTUf41jDHlafB3+hGoabfVmsHa+R9OnROyOtuOV7I8k=;
	b=o1zHx2ys+NQ/5Oi1g3dwiv0KdYMBTPE5XoN6PV92itQKK3grjCHK/DfgW/WdzoHr6b3O
	 mFpD0RWq5SirvpeO2/EdzRCXa9T5+hM7sCaCRfDA+k8U3R/tAQAs40+Zlh44+r2Ut7hD3
	 RouChQVvz7b76ujYoqWN4APsrfC0pFFPe9ocB2TZi9L1h1Vht+34S9Vs+qG+uNv7552ZZ
	 CR+34/ja4Q9q7touWXBbhgOtNr/vuS5NFDRnN3GQuajpfnxfcg4AI3lq5Se+OUgCwkQim
	 iFI3JMBNQcV7KOGt4cMzULQlqAGGTiyp1MXIhphw5et2C2vCQO3fs4iVfs9FnCp7giQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltsgnL4o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1925C606A68A;
	Thu, 31 Dec 2026 12:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltsgnL4o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7593F1F000DA;
	Thu, 31 Dec 2026 12:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720823;
	bh=oTUf41jDHlafB3+hGoabfVmsHa+R9OnROyOtuOV7I8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ltsgnL4oSt0PBmo++715sz5+C2sHR6zrnTA5cdixDzSZKLROsxzfOgZOVAXzKPBHr
	 UOl6Dg3BmopI6HdMQC4gQ8D+G1k4dltWVsA1L2pYP6YHttcLgoq4M7aqJ+JPJ8st6u
	 gPxCFKxiS1bE6jhyhPmgeCPOoepUJ76lLtB/3NYcRUu9i8tO+hgGNt/frp/v/2EgXs
	 oqjbhXWcMWPDJbQeJ0jAp+Ly194M36fAGk46yqnnGoNQ0tAg0M00IY9Kx+slPQu6fx
	 Oyfvtj7OHR4n004aUhbNMWAEO4rP+vAsIfYHIusTBoc/rkS/7RuQ/FZI+q10WeFV2r
	 buPURpu7i/XRQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 14/26] fprobe: Use seeded hash function for fprobe_ip_table
Date: Thu, 31 Dec 2026 21:40:16 +0900
Message-ID: <20261231121228.93954-15-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261231121228.93954-1-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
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

fprobe_node_hashfn() and fprobe_node_obj_hashfn() ignored the seed
argument passed by rhashtable and always returned hash_ptr(..., 32).
Because rhashtable resolves bucket chain overflow (RHT_ELASTICITY) by
rehashing with a fresh random seed, ignoring seed prevents rehash from
breaking collisions and can lead to -EBUSY insertion failures.

Update fprobe_node_hashfn() to mix the rhashtable seed via
__jhash_final() and mark both fprobe_node_hashfn() and fprobe_node_cmp()
with NOKPROBE_SYMBOL() so rhltable_lookup() inside fprobe callbacks does
not call un-blacklisted jhash2(), rhashtable_jhash2(), or memcmp().
Drop the redundant fprobe_node_obj_hashfn() callback (rhashtable reuses
hashfn via key_offset/key_len) and the unused FPROBE_IP_HASH_BITS and
FPROBE_IP_TABLE_SIZE macros.

Fixes: 0de4c70d04a4 ("tracing: fprobe: use rhltable for fprobe_ip_table")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Use a seeded NOKPROBE_SYMBOL fprobe_node_hashfn() via __jhash_final()
   (dropping only fprobe_node_obj_hashfn()) so rhltable_lookup() never
   calls un-blacklisted jhash2() or rhashtable_jhash2().

Changes in v2:
 - Retain fprobe_node_cmp() (marked NOKPROBE_SYMBOL) as obj_cmpfn so
   rhltable_lookup() does not fall back to out-of-line memcmp() under
   KASAN/FORTIFY_SOURCE, and update the subject and commit description.

 kernel/trace/fprobe.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 4b57fd7f6dbe..9cd89fe8a97c 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -7,6 +7,7 @@
 #include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/fprobe.h>
+#include <linux/jhash.h>
 #include <linux/kallsyms.h>
 #include <linux/kprobes.h>
 #include <linux/list.h>
@@ -19,9 +20,6 @@
 #include "ftrace_internal.h"
 #include "trace.h"
 
-#define FPROBE_IP_HASH_BITS 8
-#define FPROBE_IP_TABLE_SIZE (1 << FPROBE_IP_HASH_BITS)
-
 #define FPROBE_HASH_BITS 6
 #define FPROBE_TABLE_SIZE (1 << FPROBE_HASH_BITS)
 
@@ -54,8 +52,19 @@ DEFINE_LOCK_GUARD_0(rcu_sched_notrace,
 
 static u32 fprobe_node_hashfn(const void *data, u32 len, u32 seed)
 {
-	return hash_ptr(*(unsigned long **)data, 32);
+	unsigned long addr = *(const unsigned long *)data;
+	u32 a = JHASH_INITVAL + len + seed;
+	u32 b = a;
+	u32 c = a;
+
+	a += (u32)addr;
+#ifdef CONFIG_64BIT
+	b += (u32)(addr >> 32);
+#endif
+	__jhash_final(a, b, c);
+	return c;
 }
+NOKPROBE_SYMBOL(fprobe_node_hashfn);
 
 static int fprobe_node_cmp(struct rhashtable_compare_arg *arg,
 			   const void *ptr)
@@ -65,20 +74,13 @@ static int fprobe_node_cmp(struct rhashtable_compare_arg *arg,
 
 	return n->addr != key;
 }
-
-static u32 fprobe_node_obj_hashfn(const void *data, u32 len, u32 seed)
-{
-	const struct fprobe_hlist_node *n = data;
-
-	return hash_ptr((void *)n->addr, 32);
-}
+NOKPROBE_SYMBOL(fprobe_node_cmp);
 
 static const struct rhashtable_params fprobe_rht_params = {
 	.head_offset		= offsetof(struct fprobe_hlist_node, hlist),
 	.key_offset		= offsetof(struct fprobe_hlist_node, addr),
 	.key_len		= sizeof_field(struct fprobe_hlist_node, addr),
 	.hashfn			= fprobe_node_hashfn,
-	.obj_hashfn		= fprobe_node_obj_hashfn,
 	.obj_cmpfn		= fprobe_node_cmp,
 	.automatic_shrinking	= true,
 };
-- 
2.53.0

