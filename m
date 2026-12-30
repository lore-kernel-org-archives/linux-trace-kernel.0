Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645025;
	b=J3lUV/4u90x8Q3aJAi89SqzA0io+mec+JC69f/VvJdo2qlwfK9fuHtxfSxC6DZZMKmmp
	 flqLjETlRvjaDtgej4tzU9y+Zy2anP6AyKveypnLHhycwNZgN3z9JScrc1OEtc19DRxI6
	 2Rh6F91aoDTHZUVp//s0U0YWr+n2/y/8fIpgxXFuGV7d5zY7t4ZYrJ1cLnNlUjB++daHn
	 FLqh+KlF4TekVZncG0VwPD/4Bac9VPGvpof1pns/7pFrQIpyMMFu28FKryEd9+zD6bC8k
	 mdclmVBsMfSLR7NMRlpQYDTM1XB5Vqz9CAckk8yhIUZOerNVKdNkGx/pcQszD5EbpSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qhFOUwz8DlzRlA39BPvn3bPj2OYP642UcClaVRAQHek=;
	b=D8kTRnBC8KbGYuok3hW2nE7xLP4aybjI94DaOX9sVvCKdOiL78/D9nB8yZHOQ5DWRAqv
	 83sWIWggfK2gCXK2AgOuTIHw6i3b+muOqRCApOVwP3LScBXrvWYyIaAURNC97p7DfWZRV
	 sEfraPiI38GDOy6Xv2DV7+gpFVUBOk6d0dEi3vI2asB7kyIW+yTo3QXHjBqp+Uh+FuSRr
	 SqVhXDQs62VF7lahiSriC5cYVmSZJBMR7q5ZNBuheFDAH+S0GmwIQzT+m73+pQA9HAQvV
	 QM1A2kXSuunip6M9dV7WibwJuCcKolG3wRBtV4RGtzgRSREDbhSApW0G/wmw3ArKDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQ5H4FC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740E4606A31F;
	Wed, 30 Dec 2026 15:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQ5H4FC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 171881F000D9;
	Wed, 30 Dec 2026 15:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645025;
	bh=qhFOUwz8DlzRlA39BPvn3bPj2OYP642UcClaVRAQHek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BQ5H4FC0SvUcw2dDbH6dI+tDU3a//OriUh3szHyQyguSUm5NWaJMgc5Wnt66sZ9FH
	 edtvVzZjASrgr9wW3dbnzk7/Gcxje6qe2PODTByKdV/LoowP9zXRmWrnBCn9ebj9JX
	 z3OfKjLSBclsviH5gyYK9QRSvQir48jsMr8q7toq1KSpecSTO1KCmkTGZRWRy7G+lb
	 A7iIKdXiUsUYrersIfiIn1xRl8r6dk/Etp+iO4pIQUFzHLKqKoKiYh6iO60tuk6PXx
	 yNeGqR17cWQTMHi8lMjPHXxN04bLVe05c4/3ItDh8U0JjAC/RhIVhAoH76zmVFZ0wn
	 BBfcag3lzrIUg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 20/26] fprobe: Avoid unaligned 64-bit shadow stack header accesses
Date: Thu, 31 Dec 2026 00:37:00 +0900
Message-ID: <20261230150245.82233-21-mhiramat@kernel.org>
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

Shadow stack slots returned by fgraph_reserve_data() are aligned to
unsigned long, so 64-bit fprobe headers on 32-bit architectures may sit
on a 4-byte boundary. Direct *(u64 *) casts trigger
CONFIG_UBSAN_ALIGNMENT warnings on 32-bit kernels.

Access the header through word-aligned unsigned long helpers: read and
write *stack directly on CONFIG_64BIT (preserving single 64-bit word
accesses even on strict-align architectures) and split across stack[0]
and stack[1] on 32-bit kernels.

Fixes: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Replace get_unaligned()/put_unaligned() with word-aligned unsigned
   long helpers (*stack on 64-bit, stack[0]/stack[1] on 32-bit) to keep
   word-sized accesses on strict-align architectures.

 kernel/trace/fprobe.c | 33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 0ae19b0100b4..a9b043126933 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -168,20 +168,47 @@ static int del_fprobe_hash(struct fprobe *fp)
 #define FPROBE_HEADER_FLAG		BIT_ULL(63)
 #define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
 
+/*
+ * Shadow stack slots are aligned to unsigned long, so split 64-bit headers
+ * into two words on 32-bit kernels. The header is private to fprobe, so word
+ * order does not depend on host endianness as long as write and read match.
+ */
+static inline void write_fprobe_header_raw(unsigned long *stack, u64 header)
+{
+#ifdef CONFIG_64BIT
+	*stack = header;
+#else
+	stack[0] = (unsigned long)header;
+	stack[1] = (unsigned long)(header >> 32);
+#endif
+}
+
+static inline u64 read_fprobe_header_raw(unsigned long *stack)
+{
+#ifdef CONFIG_64BIT
+	return *stack;
+#else
+	return ((u64)stack[1] << 32) | stack[0];
+#endif
+}
+
 static inline bool write_fprobe_header(unsigned long *stack,
 					struct fprobe *fp, unsigned int size_words)
 {
+	u64 header;
+
 	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
 		return false;
 
-	*(u64 *)stack = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
+	header = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
+	write_fprobe_header_raw(stack, header);
 	return true;
 }
 
 static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
 				      unsigned int *size_words)
 {
-	u64 header = *(u64 *)stack;
+	u64 header = read_fprobe_header_raw(stack);
 
 	*id = (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
 	*size_words = header & MAX_FPROBE_DATA_SIZE_WORD;
@@ -656,7 +683,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 
 	/* Terminate the list, fgraph_reserve_data() does not clear it. */
 	if (used && used + FPROBE_HEADER_SIZE_IN_LONG <= reserved_words)
-		*(u64 *)&fgraph_data[used] = 0;
+		write_fprobe_header_raw(&fgraph_data[used], 0);
 
 	/* If any exit_handler is set, data must be used. */
 	return used != 0;
-- 
2.53.0

