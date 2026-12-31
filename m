Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720831;
	b=y6p6W7sbkvn8gaKFhx5/dOD2oHLKYnMcwrXX4A53CB2hm4xjHUbB+tVSAzUx+K2Dog9R
	 A9CPO+pf8cUrtjY4xi4JGOSpY7Zene6eqqOA4nW/SqdtmXEznzWK0u0f/eEljTQrtI3NF
	 LyUya2xUNGw++MUeefOwWwsvUu0CCGsWzHGB7vJ1v4nVrVHm0niZlD8F2PUTEdZPjad1b
	 N1KL0xK6N+xCK9ItFmg5byAKBgaBsmYrPXr9ET1KKogp042O9VN7ojrdhSEgKXPnurYQ7
	 lUs4MTU7heSz9hmEzrUE1Z3aHn+B6XOtoQPgcTC9jHYIriI8W9O7SHLYk/Q80epETPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bqNfJKi1rQetTBUqX3YqUzte3+9+DvUG8uPBCbuNZj0=;
	b=HdxVHkHUWO14YmlKq00BlE5YDmD0VOkSvJWdadYFoN5NvBozweADyC59oIPHqmfiHbpS
	 d7NOMSrXkLhankma/w99ZlWt1wcvlCfa46D9A8mupXxjknsjKXotC4pUz4KfbkJ8UXNJw
	 6XdFz4yOEjTJwZ7+t9j1KJFnBSD+2t1DPlmyxlbNR34QtKapRX5KIOcbn7KiGmqRUOuiU
	 AEATQLe2VBocOrcqpbk9N7EwpC9VMhoyXBztUC7NAuHYM1uOXO0SDSaSwmXNFbPUDP5NX
	 js6YCuKhvb5jYK2+mhJ+SP/SSIWlh/6RHGaksLdqa5cah7KUayoAXZ5vg+/ctsEE4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZLTFJcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7BE606A31F;
	Thu, 31 Dec 2026 12:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZLTFJcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4522E1F000DA;
	Thu, 31 Dec 2026 12:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720831;
	bh=bqNfJKi1rQetTBUqX3YqUzte3+9+DvUG8uPBCbuNZj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JZLTFJcZspX/mdieCyLLnVOnAgNwLzDMbMf7d/JdggaDudJCpeTCA/EoBTbctCRSF
	 paB54hbj1B94HhUNm1V1Ncvs+M0uCHbYJxxnYijHPIJUUw0ghpiHshD9LTgj/JK71w
	 2CnacbumopExfJptJ4LIMACVqVWm4QRI23ddgOV+6c7Fd9KjNcTM71Q+AkBmaG5iyv
	 OZ+oIRJhtqb+EMh3evGlaMlDWtb4jg2yk5ZpfAV2tkol3PNeHWvCsIb37tSrBs6DEL
	 lA+Ax02ax0Srat7NvEXO+YDWnDZwNFNAA36vm1W4edHCq/V2V0wVFJ43Prs7WDdUqV
	 /P9xqCbDWMo7w==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 15/26] tracing/fprobe: Accept %return suffix in trace_fprobe_match_command_head()
Date: Thu, 31 Dec 2026 21:40:25 +0900
Message-ID: <20261231121228.93954-16-mhiramat@kernel.org>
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

trace_fprobe_show() prints return probes as SYM%return, but
trace_fprobe_match_command_head() only compared argv[0] against SYM,
causing deletion commands such as '-:GRP/EVT SYM%return' to fail with
-ENOENT.

Allow an optional "%return" suffix when matching return fprobes in
trace_fprobe_match_command_head().

Fixes: 334e5519c375 ("tracing/probes: Add fprobe events for tracing function entry and exit.")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_fprobe.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 5191072eaf59..31f6fa972eda 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -282,10 +282,16 @@ static bool trace_fprobe_is_busy(struct dyn_event *ev)
 static bool trace_fprobe_match_command_head(struct trace_fprobe *tf,
 					    int argc, const char **argv)
 {
+	const char *sym = trace_fprobe_symbol(tf);
+	size_t len = strlen(sym);
+
 	if (!argc)
 		return true;
 
-	if (strcmp(trace_fprobe_symbol(tf), argv[0]))
+	if (strncmp(sym, argv[0], len))
+		return false;
+	if (argv[0][len] != '\0' &&
+	    (!trace_fprobe_is_return(tf) || strcmp(argv[0] + len, "%return")))
 		return false;
 	argc--; argv++;
 
-- 
2.53.0

