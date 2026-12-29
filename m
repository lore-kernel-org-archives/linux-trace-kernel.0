Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563413;
	b=LjcjBjctBqpTqpm/eiQcWR/1MOJmj09LU3Qmo2ozhf1QrJRHw9vOmMgQInhiP6ctTZoE
	 wLYH4ZUhgKw2O5g6++zO9WcJXFIDC70nqj+hSeq5Y+MCVGiFd+v8Qt9SYj1W/JyegdaGZ
	 s3q9/ViLNyudGH8Mk+Ph/hFiFKEgCs1/I2GrvhNmxVuuBVGm16kkXH8Bryd9xaJtGBucD
	 3m8ZCIBzANjpHFtGx+C/V3AZd7uW0nPowzTrKAElcY0fQ+x0OlqRsfrnd5oHOXprFURtR
	 +fTllOaQNeHsXpmrHABdd90LHNDqe+0ptBtV6yJX3pyMStdnQDU6YclpCa9/yQziRmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gAGS5ZiK8mBJcIvKS8ll2G3+yziLwcXBbAPTvJmA1z4=;
	b=nd+/isFDx3NaDWILSCBq9YPm8sCyJu1TPb4D3m7+3UGaCONB+zHbm89FgfW30oxBGq9P
	 zWDBtm2Nm+qkmQA5W7IfthTAvOtkrVWvqpiz1gBmauZn9Mn4ZMED1E8ng19/tbYKm4GCe
	 8kWMdF2d/uhwL9+PyPTiWo2KZDCiM69vXTUZYjLTMwxDV/0WkGMiVr75dxCvOCT9N7uFI
	 X7bs8qknAZQDlvtVtYKC2LO5u/xmYvmRTmj0vUeCW/dFvOQVRz5q3+3/er1Gu5v0+OOlc
	 bZtBy0Z+HY6XZXNZzXMHNLsZChF62Y8fMSshjbE/0dWhckRTiCnf77eYbS2o4toJcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG88qHp2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E62606A682;
	Tue, 29 Dec 2026 16:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG88qHp2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E0F1F000DB;
	Tue, 29 Dec 2026 16:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563413;
	bh=gAGS5ZiK8mBJcIvKS8ll2G3+yziLwcXBbAPTvJmA1z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QG88qHp2wesBvZyA2ptNXDhb36PBisEL2EB8LUHVK76w6LEesQwben7i5pjfJBUfb
	 vDT9qXMAK7CgstK7fzt8cnHAMwoP4D0bpL7aZtpjPtUzGA/pLHIZY96X5P/EL0homr
	 knVodqmROrimGsGVGJ60tX5daiJ0tG8i7A+z//y7Ra8+pX2nK06+7wjm5ohZ2cwFIA
	 0QXJH38lcuJOqR2NOL7Jm+KV4O6pZNGwcini6lK2C4yY95WquK3DxBm2x6YzAOznyV
	 gaIMWiLEfQs4iK5cbe20NxdyOKHW8ii200dUFPKdHBGrtNfStPKfz88mIvm8Ed7lki
	 4CE30xAqnojlA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 15/26] tracing/fprobe: Accept %return suffix in trace_fprobe_match_command_head()
Date: Wed, 30 Dec 2026 01:56:48 +0900
Message-ID: <20261229155540.78182-16-mhiramat@kernel.org>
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
index 51a6748bdb3b..6135228249ac 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -268,10 +268,16 @@ static bool trace_fprobe_is_busy(struct dyn_event *ev)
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

