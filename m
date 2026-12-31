Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720888;
	b=1A4Qeix1Qxb6hZaPlPLrsZho7S+kruo1EXWuS7JLTdjHsO38oOe15U0F46Aw+ZDbgu9R
	 0xBqbk87wMAur7ReocbXVu/sWD8emVvphi8VfPiU6m2AbnMTlIlKB7eVlevIfWcbogw8t
	 qYnvJ/g23B1kFBBAVY7ZOQ5Fcb3tj2tETEj396yMXVAxkOhuXAWa5XZJa3skV8vSmptAA
	 dne1Xh4iBJVpSxEvOUJw8ZvSCCS9hgUQ0LxHjnL6aH9fKsewDwvsUEGQxQwZRUUS/rw3G
	 4G0A/6ge8LzDkPQpNR+a6tirFRj/0sGq7D/uHlii9zkko/7p4YKyY3B1Y8Lyiy2pG2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MTTIjEovkwceEdxO6r/HCpa/dk4n8yvbXZbjfPir43w=;
	b=FTJGVirRPWg5hZvo/Qmp6UcKw6fdkNys0AiHwx2LCRoTsMDJYkcwfQhpT3dkwr4ereyv
	 IfTO40koJ9G3uRAZqYeQ2s1pX4ew2/IItY4XMUO2LpCcj4z9utPNfkJfRW4fV22bnoTUD
	 CTI/Mqg7GeoKCOiZU4LkkwWR+qo/S4CKh6JM15Q8G/6Wo8kWAC8qSCLAn+FROcDVtPbbH
	 buoZafcoqD2zVeG0NMkeSyvvdLS9rHcFKJ+cg1Kmm2sjcZNaL9r1wEDchk/3DyQ92g90a
	 5Z8dPm50a+waEIGU2sGTJvFqO6FzUaG8vCcAeelRO2zrp/CkhEWlRInMdyPIpw6Jbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhOHQGHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1803606A31F;
	Thu, 31 Dec 2026 12:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhOHQGHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2BC31F000DA;
	Thu, 31 Dec 2026 12:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720887;
	bh=MTTIjEovkwceEdxO6r/HCpa/dk4n8yvbXZbjfPir43w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EhOHQGHlLPQrzn3MKi5V1ZOLl6TBf3XBmCGwKEzF6ASCc35viFksNT69DH0SMpI0e
	 rs+icMbSRchgHG925KTEcWkz0a6L13Zvs6MESMprB6vRMmiQuC4QFat8x66FUdyvTD
	 dn4jhnZxXj8BGXH1nF//WJtqfamuBntaVM60rrnTRHDebVnetyus6bcFTV3SuN1bKU
	 giZsl05Ee57EaR1WlCsZbAut3Z/77r7gou6Hvhq1YUPy+jPhLJbX0+PnWe4omP/4rv
	 ltoXIGtPQ9ZL0oYm24otbzp+hCZdiN7M0AhK8l7wBwk5kQy7D0pwW8cP+4Z382da/c
	 Kx0H22OgrMWfA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 20/26] fprobe: Avoid unaligned 64-bit shadow stack header accesses
Date: Thu, 31 Dec 2026 21:41:10 +0900
Message-ID: <20261231121228.93954-21-mhiramat@kernel.org>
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

Shadow stack slots returned by fgraph_reserve_data() are aligned to
unsigned long, so 64-bit fprobe headers on 32-bit architectures may sit
on a 4-byte boundary. Direct *(u64 *) casts trigger
CONFIG_UBSAN_ALIGNMENT warnings on 32-bit kernels.

Access the header through nokprobe_inline word-aligned unsigned long
helpers: read and write *stack directly on CONFIG_64BIT (preserving
single 64-bit word accesses even on strict-align architectures) and
split across stack[0] and stack[1] in native host endianness on 32-bit
kernels so FPROBE_HEADER_FLAG stays aligned with bit 63 of native
timestamps.

Fixes: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Mark write/read_fprobe_header_raw() nokprobe_inline and preserve
   native word order under CONFIG_CPU_BIG_ENDIAN on 32-bit kernels so
   FPROBE_HEADER_FLAG stays aligned with bit 63 of native timestamps.

Changes in v2:
 - Replace get_unaligned()/put_unaligned() with word-aligned unsigned
   long helpers (*stack on 64-bit, stack[0]/stack[1] on 32-bit) to keep
   word-sized accesses on strict-align architectures.

 kernel/trace/fprobe.c | 39 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 0d5559719cd0..ecc02696a2a6 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -186,20 +186,53 @@ static int del_fprobe_hash(struct fprobe *fp)
 #define FPROBE_HEADER_FLAG		BIT_ULL(63)
 #define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
 
+/*
+ * Shadow stack slots are aligned to unsigned long, so split 64-bit headers
+ * into two words on 32-bit kernels while preserving native u64 word order
+ * so FPROBE_HEADER_FLAG stays aligned with bit 63 of native timestamps.
+ */
+static nokprobe_inline void write_fprobe_header_raw(unsigned long *stack,
+						    u64 header)
+{
+#ifdef CONFIG_64BIT
+	*stack = header;
+#elif defined(CONFIG_CPU_BIG_ENDIAN)
+	stack[0] = (unsigned long)(header >> 32);
+	stack[1] = (unsigned long)header;
+#else
+	stack[0] = (unsigned long)header;
+	stack[1] = (unsigned long)(header >> 32);
+#endif
+}
+
+static nokprobe_inline u64 read_fprobe_header_raw(unsigned long *stack)
+{
+#ifdef CONFIG_64BIT
+	return *stack;
+#elif defined(CONFIG_CPU_BIG_ENDIAN)
+	return ((u64)stack[0] << 32) | stack[1];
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
@@ -675,7 +708,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 
 	/* Terminate the list, fgraph_reserve_data() does not clear it. */
 	if (used && used + FPROBE_HEADER_SIZE_IN_LONG <= reserved_words)
-		*(u64 *)&fgraph_data[used] = 0;
+		write_fprobe_header_raw(&fgraph_data[used], 0);
 
 	/* If any exit_handler is set, data must be used. */
 	return used != 0;
-- 
2.53.0

