Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563406;
	b=z8Bs69b5axdenkGEumB7PwoJHkb6wZl9xauyc3cHhOKqGnckwA4n/uZH+16MgpcFzvk0
	 pD8CVss+bUwlc+LQ2x0l/z2p7SwbrW1onolHNEqyRKXz1CExgIRIUogV3VqF8Dpwwf9Go
	 kJFWFtc/H5PQULN7FNrrftDVUO9FpWu7NZkv5cSHoPSZkpf4WmxpUJsU5gzdgJCkdIdCD
	 xJ5hPkB4HOrgL+3giLDAlaMGPvm+vTSJSOp0vCsD+PiY2fOoAZdVGjJT1hI4BG0E7ZwND
	 SVOOBfa1/5Ld5g5FqcxXw7YA9x5vpu1y9tz5uybPTU6OrLILjr5MqKEU+XzZJH6dtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9zHUssakGpKiIlkufXIuh+idGHt9fcWuottZqDg6RqQ=;
	b=Hzba8H61/gaKnekUDdb6rl9iZjvEsW5hR9/95WwJczz0wMk63cwijofWyEsBOzxKkpoa
	 Ms0ceaL1gdqKDRsIRjya6TdZN3sL6bXb1hEqaaqBggCzLlmHaMII91hKZ0xJfBUqOv93e
	 Zu9k8ZESLK+pooPPBZWpJsuZcDxpDeouXIqcEOMLxkFAK1fFD/5a5Jlo4kiioqYpgBn5f
	 i4g5x+ZT96jcJ8LL/iZhIBKB6TBSSlM0TGqpFWmkJuEiEaZozpnh5V2VPdftlaBQh6UuM
	 gwLJqPN6IqVQA8upOAFWii91fHExUsvlwFuqzMQf+j9a2vN/VZup1VOmnIIwfFhzz2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AF/AAin9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B2E606A335;
	Tue, 29 Dec 2026 16:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AF/AAin9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311AE1F000D9;
	Tue, 29 Dec 2026 16:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563406;
	bh=9zHUssakGpKiIlkufXIuh+idGHt9fcWuottZqDg6RqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AF/AAin96KVOI/MufwcaF0cqsCZFMg1jPqtubs04q5411AwiE/MSkLKlSRsJfkl1S
	 DtmzVX258I63Nx8GXa7yCBA74/uYr3inr5qeCWAlPTkV5QsrENe1sFkoTjaGXy/Owb
	 Jia0FKCVTyci9iMkp4GRTSdrYrQXQIF3ht0PgeqDcyaSzmPQoHNMTVVvs2tDRS9GbK
	 +vV0bpvqCtIWN2Akcxw78iLteuzBJkXHrBRW1oTw5LMLgXo/A1nmCgNK6GyyMo+mzy
	 DUvoFc8cl2QcYOehfIjBc4Ny5GxCRJw+Bz94hOLaLC8piN/Fg7Sf+nPj4Owz9Trtbs
	 XCB2fojkXDX/g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 14/26] fprobe: Use default rhashtable hash and cmp functions
Date: Wed, 30 Dec 2026 01:56:41 +0900
Message-ID: <20261229155540.78182-15-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229155540.78182-1-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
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

Drop the custom hash/cmp callbacks and let rhashtable use its built-in
seeded jhash2() and fixed-size key comparison via key_offset/key_len.
Also remove the unused FPROBE_IP_HASH_BITS and FPROBE_IP_TABLE_SIZE
macros.

Fixes: 0de4c70d04a4 ("tracing: fprobe: use rhltable for fprobe_ip_table")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 27 ---------------------------
 1 file changed, 27 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 9ff666255f91..016d3afe3520 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -19,9 +19,6 @@
 #include "ftrace_internal.h"
 #include "trace.h"
 
-#define FPROBE_IP_HASH_BITS 8
-#define FPROBE_IP_TABLE_SIZE (1 << FPROBE_IP_HASH_BITS)
-
 #define FPROBE_HASH_BITS 6
 #define FPROBE_TABLE_SIZE (1 << FPROBE_HASH_BITS)
 
@@ -52,34 +49,10 @@ DEFINE_LOCK_GUARD_0(rcu_sched_notrace,
 		    rcu_read_lock_sched_notrace(),
 		    rcu_read_unlock_sched_notrace())
 
-static u32 fprobe_node_hashfn(const void *data, u32 len, u32 seed)
-{
-	return hash_ptr(*(unsigned long **)data, 32);
-}
-
-static int fprobe_node_cmp(struct rhashtable_compare_arg *arg,
-			   const void *ptr)
-{
-	unsigned long key = *(unsigned long *)arg->key;
-	const struct fprobe_hlist_node *n = ptr;
-
-	return n->addr != key;
-}
-
-static u32 fprobe_node_obj_hashfn(const void *data, u32 len, u32 seed)
-{
-	const struct fprobe_hlist_node *n = data;
-
-	return hash_ptr((void *)n->addr, 32);
-}
-
 static const struct rhashtable_params fprobe_rht_params = {
 	.head_offset		= offsetof(struct fprobe_hlist_node, hlist),
 	.key_offset		= offsetof(struct fprobe_hlist_node, addr),
 	.key_len		= sizeof_field(struct fprobe_hlist_node, addr),
-	.hashfn			= fprobe_node_hashfn,
-	.obj_hashfn		= fprobe_node_obj_hashfn,
-	.obj_cmpfn		= fprobe_node_cmp,
 	.automatic_shrinking	= true,
 };
 
-- 
2.53.0

