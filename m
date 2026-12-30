Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645040;
	b=X7qAuDCcVtUPOBr0XWN9iGb4uJMC8Y+g5mNcD9oV2fd/mRipp/5cQhs+tLUqKdsSG3re
	 BHtkOBgzcxu4KoOOQIpaGZ5BEbQSM7HQIvcjGyGhVC2XDoOigzHK4vxOMVAL3yRxdHs2B
	 jUFCdOs8G1f8bbU4+6hdbjLs/J5B9Jrdh76ud8h2Ciz8HeoNMHHzbv1XdYcUDsQ32dkTG
	 W/O24sZFJ5SkIqWO9ZAVYx8lk8G1VYcrr8/Y93wuW/D+93VwyFsXICxr8NNyGpD8Y4pqH
	 S/qVZ9x46RIvn7ixwed+9oX3vQ9mODy74rl4lZA4Ty8ND5gPqbDaPaMZUqd/W9anujw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sjgMu7IoEN6oYxOkF1/nTkXlWfwucxEXIiDzDAII4Ew=;
	b=MH5sO1pGnqmIFAcONg/ZRBWEsiS53fy5yM2zjJ28c7TvdCMj+ecdMeUImb59i6p1qDhq
	 Pv/lGAG0OjnPpdz44pLiFDim/6+qx4eAYHl8nmx210MfWyhlac5+MGky1YYP/8+5P5g8A
	 Wv2iS3NieQRFD5QtXgPAyM5GdIRT7YQqykexq7pHo8WMkzxfahsE84DikNBVjmgDRIhlZ
	 HmjZ2v8eJKjUIg+4/BM+aAhXvGgNTC7TXKhjv9qK8F+dPFTZBj0vNZlAJo9yiKJFL+GNG
	 GFraMEYNkxcGWz5emYCOHxjROmhdfvqXgf2iTKVOsQ90/gzCYyloze3d4FKodTsJndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsY+HZAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036DF606A689;
	Wed, 30 Dec 2026 15:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsY+HZAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87511F000D9;
	Wed, 30 Dec 2026 15:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645039;
	bh=sjgMu7IoEN6oYxOkF1/nTkXlWfwucxEXIiDzDAII4Ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CsY+HZAWmLZG1of0HbtCfDeg3yCj5z8ThDqCJHQRcz7A1es0QjWe3hKCxUklmz+aN
	 jEGcaruSmsJ2FxJ+CQJv/TraeYTjejJBug8YvCqmYtDAEX/LwVpihpXF4P+SNPomZ1
	 mO6lSdv9muXkMgwdO5kHF5zpNAQgJiSo8uBzrI6RM3et2nTSVLyYEQhGgnmGg4wqPx
	 6QO2pTqkG9I8xfZjDJ4q9rkVVMejnw+0dLXp8oTsTaizFysLv0llg4Njzmv+Bl5Kzp
	 4iib1VlqtMP0mijAWh8uSOAQZSfiZiKQ5O/QcsLPV8PhjhMf9kMS6dm+JGeeCUfr33
	 fv+ykrsIoqbJQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 22/26] tracing/fprobe: Clean up unused macro, stale comment, and arg access ifdef
Date: Thu, 31 Dec 2026 00:37:15 +0900
Message-ID: <20261230150245.82233-23-mhiramat@kernel.org>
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
index 872492682f42..af804593d655 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -23,7 +23,6 @@
 
 #define FPROBE_EVENT_SYSTEM "fprobes"
 #define TRACEPOINT_EVENT_SYSTEM "tracepoints"
-#define RETHOOK_MAXACTIVE_MAX 4096
 
 static int trace_fprobe_create(const char *raw_command);
 static int trace_fprobe_show(struct seq_file *m, struct dyn_event *ev);
@@ -408,9 +407,11 @@ void store_fprobe_entry_data(void *edata, struct trace_probe *tp, struct ftrace_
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
@@ -1323,7 +1324,7 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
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

