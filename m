Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720914;
	b=rsxYdigeTf+2r5fqWVOBEa3/c2UUNxCpkbZMqTJqb+nkhT2tAcwA42x11Cncm0O1qzNl
	 irTJdPKL+YJlU5WaBLQAlduOGu+z4ZjvfcYoz3GpmHmpuhunL+uPttdOlRjliRFWVUzEi
	 SgSKh0y5ND56/1idErLa3cmOplg7kLmV0C/DsKA3oKabPeQHlBLroAG6a0VeJiJ/cDsHn
	 Ja4jYWxfZwyOTDtx3r2SRtFycG3L6NjAf2Rk76SQOPqD/OSA56hP/JgBbtqZjwj7c89hJ
	 hd7PtxhDwB2OG1/f2WhiYUmGXNPnDoA5HFyPHB+y75TGO3D5cXcHKbmKrsEIle79pAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QYVhmGL7OIitIQcgSp6EAaMZ5kNZ8ZeH8WzdcetyBgg=;
	b=370qfdrpiIX8UZ7e12BC/mteoCuW0QVxG7MFpT3iNZ+V28KXobg2gVnb6q9mFLp9oZXZ
	 fw9v+7J2kVZT2hYaXeFPJwjvz/zAregGTHzeTrZROQzBQChhlEQNoBheInUryaeca0dLX
	 +DYxfLuXTxuJTlJwB456fPmcvuyr+hp80Tg8/AGBlw57iNlxH1NFOGuX8feakAJ8PzOQn
	 GmkcN6IjhSNyzhC1ENrRViB2lcGmem/OJPB6I7aWv7jisObRzgyh6wQarc1S15fP6zg8s
	 YAQ2sX3+pAPkghuc7fA/qujMR/yAIzjYzmmzhACrk05TUXYIoFWXIKXwxdh/x5k/keQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k78hqH66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4F7606A31F;
	Thu, 31 Dec 2026 12:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k78hqH66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926241F000DB;
	Thu, 31 Dec 2026 12:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720913;
	bh=QYVhmGL7OIitIQcgSp6EAaMZ5kNZ8ZeH8WzdcetyBgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k78hqH66WwWpkKgqz0VWMShePTsIO6TvMkM4/H2jOJKFuAq73SJkJdiqaxtRqKPOh
	 NahSeLIz9o1GQHXaWwLC4HHFkol5E3HI+QWz619bkXnkX1TrfgVNRTpHIvx/uVMVvB
	 5xj2llgpf5QkMDnRI49m0lAeVdVFLUlBL4SjzIJWxkfDG/yugNPiBE8PZHqiX7ljmA
	 +T997F97A8gPkfO3bciPSZF/h8d7y/qey2ZO4ogsLCSu8Yw0fdS/CMm/OCGkW/F0uZ
	 xQAm3iLME5GaKIryf/5iaObtleG146FFGihkhiG6xgvLvKqnvaB4iK77SHOHUfEkk0
	 YGT0TKiNes6pg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 22/26] tracing/fprobe: Clean up unused macro, stale comment, and arg access ifdef
Date: Thu, 31 Dec 2026 21:41:46 +0900
Message-ID: <20261231121228.93954-23-mhiramat@kernel.org>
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

Clean up three minor inconsistencies in trace_fprobe.c: remove the
unused RETHOOK_MAXACTIVE_MAX macro, drop the stale f[N] syntax from the
trace_fprobe_create_internal() comment, and guard FETCH_OP_ARG in
store_fprobe_entry_data() with CONFIG_HAVE_FUNCTION_ARG_ACCESS_API to
match process_fetch_insn().

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_fprobe.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index c91096edccf0..4048ef6af1a9 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -23,7 +23,6 @@
 
 #define FPROBE_EVENT_SYSTEM "fprobes"
 #define TRACEPOINT_EVENT_SYSTEM "tracepoints"
-#define RETHOOK_MAXACTIVE_MAX 4096
 
 static int trace_fprobe_create(const char *raw_command);
 static int trace_fprobe_show(struct seq_file *m, struct dyn_event *ev);
@@ -420,9 +419,11 @@ void store_fprobe_entry_data(void *edata, struct trace_probe *tp, struct ftrace_
 		struct fetch_insn *code = &earg->code[i];
 
 		switch (code->op) {
+#ifdef CONFIG_HAVE_FUNCTION_ARG_ACCESS_API
 		case FETCH_OP_ARG:
 			val = ftrace_regs_get_argument(fregs, code->param);
 			break;
+#endif
 		case FETCH_OP_ST_EDATA:
 			*(unsigned long *)((unsigned long)edata + code->offset) = val;
 			break;
@@ -1347,7 +1348,7 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	 *  - Add fentry probe:
 	 *      f[:[GRP/][EVENT]] [MOD:]KSYM [FETCHARGS]
 	 *  - Add fexit probe:
-	 *      f[N][:[GRP/][EVENT]] [MOD:]KSYM%return [FETCHARGS]
+	 *      f[:[GRP/][EVENT]] [MOD:]KSYM%return [FETCHARGS]
 	 *  - Add tracepoint probe:
 	 *      t[:[GRP/][EVENT]] TRACEPOINT [FETCHARGS]
 	 *
-- 
2.53.0

