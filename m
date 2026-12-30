Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644991;
	b=o797c7EvY5X9P3UzhyHKn5JQ7oBTPCio0rnCwGVgV9+WvZBtZ5B+SQABt40bUJSr1UWs
	 yaDsLumofAm7b432UwOnbpV101VxN8sWKeofhyYYjPKCJY5h/WflnEmxsoDmCqrWFVnGs
	 txLGBlAkQg5FItubBGYBcd4KPtYQiCTN7l/QdHUVjQHRhhO2owH6tZtpBc5vLiDjRyS1n
	 y7Hio/wEtkEWynCJDLFLvyBUur72EGIZk2bbze2TMIU4gr/fbP5ddvEE6IU4PFEUFur+c
	 TAc5QcYb6rymrFqLx6XSRxc9Bv7/zIhz+CKDv/UZyJISalj0+2xcwv0ug99XnzyOgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9H/HWmJsCpFYNZdq0fL2LdrG6JVS5Akd8QVfqudNA5A=;
	b=Cia7mvB588Qb+zlvQCA4Bx0hdaYPTqdgMlNk/wD7omoQHNSxLcE/AA6JrtjZCLKRaf9p
	 HAx93RcvwBZogbxrVglpJBnptNvD/9P7iGOB+OGUNDwAQgjIn6z1KTa3VE4m76U6BA7RL
	 3iONJkYdVLY75l4m9kvHwu+PC6qZEKcrpOvEsvaptfCrXxH775LEec3cJQmx/WkTZJP65
	 0GDwQm2t9XxqJTKOS37M7SpT29kBjfuvRserVkdRACDhSQHzlct7gauWWXIuuXXJZ+miI
	 SFhG92IrWhClTCJsRPfdvejmFx6dKBxidCEGwijD8+XE2WJ46a1qbWdAJ1rvzudrmPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGWgqBY7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C13606A31F;
	Wed, 30 Dec 2026 15:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGWgqBY7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544051F000D9;
	Wed, 30 Dec 2026 15:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644990;
	bh=9H/HWmJsCpFYNZdq0fL2LdrG6JVS5Akd8QVfqudNA5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lGWgqBY7E7k4SwijP+bJAlGKa48M2hRUxkvlWfTFHb3R0tyw2pxrVOqxMPgeDREqN
	 vr+AGxjHct27AlIskZYmD4BiXiZlWNGKN2HA8xfb2kGXmEajZwfTZsHOlIKmjMWxdJ
	 GWjLo44Uw+CJDUIlNZLYMJu8ERCe7YCN5xxoFRpyJptEBCx6OKKNKf8FbGT58wfMf1
	 9Yq3uBpC94qluIjHAjkBnJC/vhsocf6338qxbGIv0R7+pABtvwpuVZ9e8f/iJNQoXV
	 PEQ9HyKzPHzHZB3kXkNFmTnu3ON13m6Np9Ltczn3GEtQ70nv70rpywhkRIZKBTlGap
	 byJqcfPU8Qeig==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 15/26] tracing/fprobe: Accept %return suffix in trace_fprobe_match_command_head()
Date: Thu, 31 Dec 2026 00:36:26 +0900
Message-ID: <20261230150245.82233-16-mhiramat@kernel.org>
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
index 61c1d568539e..7faeaeecac43 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -270,10 +270,16 @@ static bool trace_fprobe_is_busy(struct dyn_event *ev)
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

