Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563462;
	b=wKXRD75nqZpgqwGI6HISsjzA9sCDoRCqAVkN/iB3ujSr4uYzYAkoLVYedbSyG9HwbV8n
	 uFScOC0bfQXKPJ+8LAKa5LNdUnnFIRaXk5W7bvyt904pO7O8KFpLtRs7R701hA/UVv/S3
	 E9ELGAIqM6pydoSPFPqalHHXSt0x5Y3oODzUIARq/u97gZz+7uY2dg7WJRS9Ph/I2SAoQ
	 zTnaVOjfZAuZZ8u/uHukPe24CaF/wyvYyVsWc2ifvlNcnjnxTViMnQ4cQEud9oT63xioM
	 5SKo19p5MryyUKBxX2fWAJHvYVFkG6MtLHaKIT17hKrnfHixIUbH8DuXegTsnd3YZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eturLnqQv9FlBUEcQ1WZeSlUKpViFDwuz2QW7U/A/U8=;
	b=JQucQxbfGNOhmTt6cc8ggCHUAl1Eht/oWDJbAqiKi+Ej5zIuyYhXBZrGR7Q9asl+Kva9
	 VjMkCcdfY2sckynPbU5jUYNLhBgdo7kk5EGrl/aKADwAPVnNGCypGMLk4IMB5VTZ8m0IY
	 OJhtRpPRN7RQIJAcOd3FLQOEyZQJFIgToiPGO5970ew799bHVRaVmzSUoGVP3rZANZS49
	 bxm42emUR8bdDImdeKUpuP+Ub20w/n4sfCoE/hyYL0vGItpgRyEYx96XlwGQbVZYK6kxq
	 OWb3yjIyetI8bSTeFJsbgEG55Aq0rlp4gNa+XqqYu8bw/LlMav2c+TiVKcUDcpoZgFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEc6yp+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7856A606A689;
	Tue, 29 Dec 2026 16:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEc6yp+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E991F000E7;
	Tue, 29 Dec 2026 16:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563462;
	bh=eturLnqQv9FlBUEcQ1WZeSlUKpViFDwuz2QW7U/A/U8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dEc6yp+c8uLvVEdzuuTyhYRpEOtVUwG+GE4VpvZCtuNCqSo4sqmJseQu/iF2rTHgQ
	 w1E4g47HkoLSfPDm6N1PbVjHbkvsgN9t0ViPLmTZnU6j4FcWYaVub70DlaqW9LVdII
	 JVa5quEb2yQrwdeTNMzjQsGNy+xAEJPelOiCQEIIAyKcnGYRjZwb2xj62wIrkZOMll
	 NgMFri2erpMh1WUDPKaKpRIp1Nt8ZvvTdmR/mF3kZ2qq6Twf+OfmsHTc/4WzOOmlD2
	 rLQPgx9tgaVAyNCR09VFrSVWOoDPZb3JKi3sTeTISySzEfAKIUiHOtMIl+/vT1ec0w
	 Xm41g7Rq1KkXQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 22/26] tracing/fprobe: Clean up unused macro, stale comment, and arg access ifdef
Date: Wed, 30 Dec 2026 01:57:37 +0900
Message-ID: <20261229155540.78182-23-mhiramat@kernel.org>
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
index 4ba72704c452..490e1c386f73 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -23,7 +23,6 @@
 
 #define FPROBE_EVENT_SYSTEM "fprobes"
 #define TRACEPOINT_EVENT_SYSTEM "tracepoints"
-#define RETHOOK_MAXACTIVE_MAX 4096
 
 static int trace_fprobe_create(const char *raw_command);
 static int trace_fprobe_show(struct seq_file *m, struct dyn_event *ev);
@@ -406,9 +405,11 @@ void store_fprobe_entry_data(void *edata, struct trace_probe *tp, struct ftrace_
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
@@ -1308,7 +1309,7 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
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

