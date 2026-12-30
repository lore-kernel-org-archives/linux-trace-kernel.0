Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644984;
	b=rsd6T000ymFiN50GRXQrEtcuPGAn4Wq1v0yyOFN1csZrz2zRhJemCs6SAH2kieDDf7sx
	 PUFWd8O2WGckfEqF+eSGpL/NMA1W4EPa2GE/9Mwt5b58kEHxehw2il1i8bihJeOk8gThq
	 5+cn0WxBZ0XI2JQwmSK3p0rnLCPxDDQliHQ4nXh4kp8BBiEcNJj7R/RLm5AiwqqvQs9JB
	 el6r1LYGGOi085kSh2WKrSnwfZV/7C40pG/dK8kmF7cpsMHLBJpxoOtZvT4ytz1NAlI9n
	 msQrz9oGVwsEivMvJD/9H3vml/hJRe7tPcDiFePRIZy+8Z5e9YYvj+UFtSTa/e14msg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QV8gIwUldfO7xo9rgADUAt4zs0hVnnH+Bhi7SGZh+Xw=;
	b=IxAfCEBPXgWS1v5wBTPiAMXVgKZXAlthyVnebJZpNvz6MMf0b3/idEp1fBeAOMXSI3iz
	 +nGf+JGSVlqnb1It3Awa43eIYR17jhCeLfaMSYGRiGeI1cg9vTgtuKiN+PXQ0KrUP7z19
	 pcsMwYUkhQuL/cYmvsWHVCBPyIJSgmVb8tjKuS39012qxQb1rn1y07jzhIGMiixNT567o
	 xsFsWsPDgjR8ciPLDRsQg1p4vcVKkJDrSyOZjUBSHpwhsVS4x0a9aYYGrS3V2w5tya8aH
	 WtNuBFJOW4q9lcb7ujkxg4V+DqJIFIo1YlLB5FiwJAxRHdYA3y51hqezJcyBFbuVhNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="acPdgd/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22672606A31F;
	Wed, 30 Dec 2026 15:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acPdgd/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661531F000DD;
	Wed, 30 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644983;
	bh=QV8gIwUldfO7xo9rgADUAt4zs0hVnnH+Bhi7SGZh+Xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=acPdgd/OhVC6uBbbKdepzsB6+U2pwZ4R6HaGEVnbqpPeQeOdN1uiSs1/ux6ER9OVf
	 ffgGOzKc6f5BGHTcV4AlunEMsRj80Zq6z3F3ccnh0iXksabgZh+qKcAtm0wP6ilKAP
	 fvAy0YrtVKsqjyEAjC988OBExAKVmhdpozRcGf613R/Qg0UVIavlAM4e/9JOj//K8h
	 q/Cdr3lGbuUixC7q2DNpuT40PlkIBBkFOOeQwJiI3ThqZU7HeOTcUufm+VSgSKfOAj
	 i45Xh8tb8f8j06sy0NYGxcCNIgB5/mp6bwLSuwea+H0ZJQUJj9CajZexNhB0QkfP/t
	 NvEQS6etHLVwA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 14/26] fprobe: Use default rhashtable hash function
Date: Thu, 31 Dec 2026 00:36:18 +0900
Message-ID: <20261230150245.82233-15-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261230150245.82233-1-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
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

Drop the custom hash callbacks so rhashtable uses its built-in seeded
jhash2(), while retaining fprobe_node_cmp() (marked NOKPROBE_SYMBOL) as
obj_cmpfn so rhltable_lookup() does not fall back to out-of-line
memcmp() under KASAN/FORTIFY_SOURCE inside NOKPROBE_SYMBOL fprobe
callbacks. Also remove the unused FPROBE_IP_HASH_BITS and
FPROBE_IP_TABLE_SIZE macros.

Fixes: 0de4c70d04a4 ("tracing: fprobe: use rhltable for fprobe_ip_table")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Retain fprobe_node_cmp() (marked NOKPROBE_SYMBOL) as obj_cmpfn so
   rhltable_lookup() does not fall back to out-of-line memcmp() under
   KASAN/FORTIFY_SOURCE, and update the subject and commit description.

 kernel/trace/fprobe.c | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index e32410724a99..93382149fd2f 100644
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
 
@@ -52,11 +49,6 @@ DEFINE_LOCK_GUARD_0(rcu_sched_notrace,
 		    rcu_read_lock_sched_notrace(),
 		    rcu_read_unlock_sched_notrace())
 
-static u32 fprobe_node_hashfn(const void *data, u32 len, u32 seed)
-{
-	return hash_ptr(*(unsigned long **)data, 32);
-}
-
 static int fprobe_node_cmp(struct rhashtable_compare_arg *arg,
 			   const void *ptr)
 {
@@ -65,20 +57,12 @@ static int fprobe_node_cmp(struct rhashtable_compare_arg *arg,
 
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
-	.hashfn			= fprobe_node_hashfn,
-	.obj_hashfn		= fprobe_node_obj_hashfn,
 	.obj_cmpfn		= fprobe_node_cmp,
 	.automatic_shrinking	= true,
 };
-- 
2.53.0

