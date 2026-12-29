Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563448;
	b=IR6WYq+kaGPS0zIOfagyDtXMW3elyqv1D3QYl9TVcANTg7/1NAd4rfpvOu26t4+E62+F
	 jt6gwdxtWAvq16wtl+/uJVeciWCn+adI34/g0BmgVeHU0zkTFaoh5lSbykSpJ02PpDf+n
	 zsYTQPyfBHSTYH468OfaCS3DCmT/16bxIwIhuWkN0yxD+EQT5dmNHlqjJzXdvfT9pzp42
	 Uz4PrPFX8WQ5Ge+PtjuBNaGRoveoYQeW/jlE+op7Z479FrSp9xHrXzJPTS0/HdnhxQ5cl
	 ITlvbJbARMeMnSGfPnbF3lFT0HQmC9m7traYlTUQpiJLhpXldc9j3Nl02eJvakhZElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7IxloR18KzwDMngp3klPiICL6hvKzwqPOClHEUGyiUI=;
	b=jtuKAfChA8KmlZmsx4BZTJcF6GvJs5fvOo3e9mpK2dByvvKlqPA41S+Xmak8Z0gECnLt
	 hcjGFu+vs+gC084ZvFoOa4mjZqnNvihvBZkj3zeZOic76LSeXVKe2mbXvKGGcf/5myrLp
	 o5obv8Hrg3CEcWde+NnT39Bi/nGWRjezu2oSUbKiH1fMKvdCiEZgZcGXP2FtflndcGgvB
	 kZY3KefY4m4x4JT7fbmFfeAm5voECm8nr/21C6LCsx5JdF0YqmoA/jr+ZsXn2Chj/kO6V
	 Y8J9Ws6ReQe27Ae0DV3XmnQ+A/6bZ3gj8400AncLy1dkzzJOJOu/G2LXPGWa2C/VVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARq2Wv5C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38A1606A683;
	Tue, 29 Dec 2026 16:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARq2Wv5C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1701F000DB;
	Tue, 29 Dec 2026 16:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563448;
	bh=7IxloR18KzwDMngp3klPiICL6hvKzwqPOClHEUGyiUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ARq2Wv5C0ffzyCndTzcZW20akOV7KOdLEgcntrvktH8Wy11fBR4sYeCGe5cqU9juK
	 sUGzIAZt1FdY9F8UpEsMS75SI8RfAigruoCCXsUqhfK2moUoJYGxCeTKqUN9u2AVr+
	 QrqqeeKkVIea1GsJYCI9zi35ZEo82FT0IvvOLerrQ/V+THLy5hJH856vs/Tvk1xRMn
	 Fif5Ri0hSOm2BntkCVlLhaeLfqgN0OIjQyEPNpNL4QAQBzBQdExDtksp29uHEl5COm
	 4WK7TqTI121CrYx6gPB+d/+VkZvJbpbHhEAbxHzVCe+CWYzs0MxStnXSXRXS+pNwoy
	 2CdNmu6PVharQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 20/26] fprobe: Use unaligned accessors for shadow stack header
Date: Wed, 30 Dec 2026 01:57:23 +0900
Message-ID: <20261229155540.78182-21-mhiramat@kernel.org>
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

Shadow stack slots returned by fgraph_reserve_data() are aligned to
unsigned long, so 64-bit fprobe headers on 32-bit architectures may sit
on a 4-byte boundary. While 32-bit targets supporting fprobe split 64-bit
accesses into two 32-bit operations, direct *(u64 *) casts still trigger
CONFIG_UBSAN_ALIGNMENT warnings.

Use put_unaligned() and get_unaligned() for reading, writing, and
zero-terminating the 64-bit fprobe header on the shadow stack.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 8dab8843111f..bfd332bfbefd 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -14,6 +14,7 @@
 #include <linux/rhashtable.h>
 #include <linux/slab.h>
 #include <linux/sort.h>
+#include <linux/unaligned.h>
 #include <linux/workqueue.h>
 
 #include "ftrace_internal.h"
@@ -160,17 +161,20 @@ static int del_fprobe_hash(struct fprobe *fp)
 static inline bool write_fprobe_header(unsigned long *stack,
 					struct fprobe *fp, unsigned int size_words)
 {
+	u64 header;
+
 	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
 		return false;
 
-	*(u64 *)stack = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
+	header = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
+	put_unaligned(header, (u64 *)stack);
 	return true;
 }
 
 static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
 				      unsigned int *size_words)
 {
-	u64 header = *(u64 *)stack;
+	u64 header = get_unaligned((u64 *)stack);
 
 	*id = (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
 	*size_words = header & MAX_FPROBE_DATA_SIZE_WORD;
@@ -645,7 +649,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 
 	/* Terminate the list, fgraph_reserve_data() does not clear it. */
 	if (used && used + FPROBE_HEADER_SIZE_IN_LONG <= reserved_words)
-		*(u64 *)&fgraph_data[used] = 0;
+		put_unaligned(0ULL, (u64 *)&fgraph_data[used]);
 
 	/* If any exit_handler is set, data must be used. */
 	return used != 0;
-- 
2.53.0

