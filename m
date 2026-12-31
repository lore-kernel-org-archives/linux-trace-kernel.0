Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720842;
	b=0PPSgWRRJFfB6kfNW92CcZsaxIcJQIihqoJuBZ2n2QZ2lsg8ueyq2dEncKgqj1rAMSY9
	 7YCqpJctbghK4kXNCgP+/jxY3ehx8BHK5mnUwPDOL46VUyD1vLWLz/659aGprUWqH2V4d
	 /5JdvmR1uQmB3BapQRG7m3yymfJ8whjk3InGoIMDcgVl61M7JGDMrQxNb2RhmG+5EMjUM
	 3q5DcvGlynQuSeD/rPTxLHzBK8RpTDgUWPJP/KNbW9ZI5zF2N/WR0jNqtou6tBF3emktn
	 XCvfi7wVg/7eY8N+Zh+sx/zTDZ4D1DCKJrTyCbLP/bIUdAHXoRxVslYNhePRKjgCfkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=evbBjREryLqbn+e+fExi+I8eB5l9z5tH/ukkt4uLqmw=;
	b=Xhtxm2e0fDjckPeIMOxb8lnOhSrPfS+b4fTevugLd7q3p5QCPJm+0m9Zd7qSI72TQlMO
	 plLYVPK+9PYClsUxAd+JMlm2YtL3H8fEvEVCH51B8Mbxl+S2yvWINrxc9cgAW/W/k4zr9
	 aMEkIawFEf07j8ck1Y8RuVwsfEd7firxcP7LYZsW/n75U9/l5nqK6Y0l/eYjV3lcip7AW
	 I6qRANN15gH0RUArCIelekdyG4fAQcW5lNPCxeZEOkkE1XBjARzWvzn1D14bQfGmvFdzU
	 UEEjPEtBzQmFgMW1nCn9GHH3V49MQrW+kJKICfIDPerSdtEBaJJUFVJacpmprEPcF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MO7bOKU8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F40606A68A;
	Thu, 31 Dec 2026 12:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MO7bOKU8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C5D1F000DE;
	Thu, 31 Dec 2026 12:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720841;
	bh=evbBjREryLqbn+e+fExi+I8eB5l9z5tH/ukkt4uLqmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MO7bOKU8V6MGz4B9tACL8cThzieNdP2/O7Gz9/lnhfWdar/XcwcybfHmyX8vrTNrw
	 fqgespXR96w03hsKhSXKXEVJiX+ZZhZ7dm5GDMgboWN9gaUodNZ+fCEqjGzHfVazkd
	 dLoxWe9niEOFdNk9J68sLl1wPdHvNQ78cJbmLV03LN+DJ1/aK58ohuB6zu/WcBuK1K
	 xd+rm8n6TAPGzLQvWbLy8NKE/xF7ZEw2nfVevN+O0YzB43+7Aav+iv4MsfXip4v0bo
	 bwP7ti/VcqoQKXf/YNGXNzkc1xWUMPjduPJnYCXcdDpf2Ml6z5d1Z/g0Y2g+k6jXJu
	 1IntOica0EkxA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 16/26] tracing/fprobe: Reject bare %return target in parse_symbol_and_return()
Date: Thu, 31 Dec 2026 21:40:34 +0900
Message-ID: <20261231121228.93954-17-mhiramat@kernel.org>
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

parse_symbol_and_return() accepted a bare "%return" target without a
preceding symbol name, allocating an empty symbol string instead of
rejecting it at parse time.

Return -EINVAL with BAD_PROBE_ADDR when the symbol length before
"%return" is zero.

Fixes: 334e5519c375 ("tracing/probes: Add fprobe events for tracing function entry and exit.")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_fprobe.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 31f6fa972eda..e33f6caedd84 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -1271,6 +1271,10 @@ static int parse_symbol_and_return(int argc, const char *argv[],
 		int len = tmp - argv[1];
 
 		if (!is_tracepoint && !strcmp(tmp, "%return")) {
+			if (!len) {
+				trace_probe_log_err(0, BAD_PROBE_ADDR);
+				return -EINVAL;
+			}
 			*is_return = true;
 		} else {
 			trace_probe_log_err(len, BAD_ADDR_SUFFIX);
-- 
2.53.0

