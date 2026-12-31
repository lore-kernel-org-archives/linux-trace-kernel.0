Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720852;
	b=S2BQvr8T5u1wWn4TQbyuPwvQhfmWa5eKCM4nUA/74pNT8Tl+iyc1Ts3rP55kCsL12I9b
	 9aFcDtafQyRKPrFcew36ox6ZGYPJREAJBuVdFOveeGJmayUJPT8HXnNyDTjZklCIpCM65
	 1/JMmTIGWTpV4gLz86xGeLIoH0BuieNxOQ0GSAGIqIsUzTaJsMZo4IEghlrufw2ESGnOS
	 vumkNkdLCHkD5ZYMR8i2ecBIuBQ1HNr5nJVsUYkzJryAPdCtVjXzbiKURziUi9Lf+d9+0
	 cH/d+lebEPpXejLznRsAs11wXAhMXjtaUcgicG3sN8se/YM48bsFdP2mXRFpsJG1PXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sWOfoXLUeYaZjhvWU422ZhsGkXbHVD1ZZcavKawcauk=;
	b=EgB6pprXwvu7OlYyw6DUbiVc1fgnbYUdFtH2dbMV98arUa/VPS5FvNc/vF+qJyw64Ogz
	 VwVaS0qWG9G2s8I6yRI1ucOwnQkP8Bm6N5XC6uiR7zl9VgrrFFlOJzw2cNYwn6dIAXXb8
	 Lx8LIcClJc46YwBO1y3WezNIcLC91bwQ/UclVCXDVm3P8DYDHH5IjFiqyprX8pTyuryqP
	 ZxKrPvxwKaxPgifm6b4vtQ20jLP8hmMmmVeONZ4cfx9nOrvLPRqSHsRpyEiQUGT7ehVK1
	 00rpyJVE9z7Fh3O/GXzgX2AbqCelHv2O0tPdyUOTVgnN6W/KnEDxdvABpUdpPbv4qsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3mlWpc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCA6606A68D;
	Thu, 31 Dec 2026 12:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3mlWpc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A2F1F000DA;
	Thu, 31 Dec 2026 12:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720852;
	bh=sWOfoXLUeYaZjhvWU422ZhsGkXbHVD1ZZcavKawcauk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B3mlWpc8fxt+XfBi8UnBUks6epEnSHdJgd9Yf3zMwZ3xELGQcHGv0KaQ1FBZpeB+O
	 FozevY0vy7+1685K1R+K8IVbuRdHjJJmBYReTvFFBJ0zgM4QDw6lBjDVzeWQFjhE4Q
	 LNtqEKgUt9ElM1HwmkGysaCcoEZCBGnuNC5pPsHH0/JYvMnMx3CrAkl8a9/yWKUwYT
	 6mwkj2DbP875UNvN6oYDyIsTNDzi/vF9099Tu2evsECZs4p9jUOR2q/Db3hXAJW6Es
	 IrLrSipeVFpQwfuAWuubPqxkUqMXmP1jklHuS4/8UuwGoxZyfgJoad8TP0FhCTyXhE
	 ExDZHVAqyb+kw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 17/26] tracing/fprobe: Fix $retval detection in parse_symbol_and_return()
Date: Thu, 31 Dec 2026 21:40:43 +0900
Message-ID: <20261231121228.93954-18-mhiramat@kernel.org>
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

parse_symbol_and_return() only inspected the first strstr() match for
"$retval" in each argument, did not verify the preceding identifier
boundary, and also matched "$retval" inside immediate string literals
(\"..." or NAME=\"...").

Skip immediate string arguments and scan all "$retval" occurrences
checking both leading and trailing identifier boundaries.

Fixes: 08c9306fc2e3 ("tracing/fprobe-event: Assume fprobe is a return event by $retval")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_fprobe.c | 39 +++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index e33f6caedd84..b83d15fa14f1 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -1304,17 +1304,36 @@ static int parse_symbol_and_return(int argc, const char *argv[],
 
 	/* If there is $retval, this should be a return fprobe. */
 	for (i = 2; i < argc; i++) {
-		tmp = strstr(argv[i], "$retval");
-		if (tmp && !isalnum(tmp[7]) && tmp[7] != '_') {
-			if (is_tracepoint) {
-				trace_probe_log_set_index(i);
-				trace_probe_log_err(tmp - argv[i], RETVAL_ON_PROBE);
-				kfree(*symbol);
-				*symbol = NULL;
-				return -EINVAL;
+		const char *p = argv[i];
+
+		/* Skip immediate string arguments (\"..." or NAME=\"..."). */
+		if (!strncmp(p, "\\\"", 2))
+			continue;
+		tmp = strchr(p, '=');
+		if (tmp) {
+			p = tmp + 1;
+			if (!strncmp(p, "\\\"", 2))
+				continue;
+		}
+
+		while ((tmp = strstr(p, "$retval")) != NULL) {
+			bool prev_ok = (tmp == argv[i]) ||
+				       (!isalnum(tmp[-1]) && tmp[-1] != '_');
+			bool next_ok = !isalnum(tmp[7]) && tmp[7] != '_';
+
+			if (prev_ok && next_ok) {
+				if (is_tracepoint) {
+					trace_probe_log_set_index(i);
+					trace_probe_log_err(tmp - argv[i],
+							    RETVAL_ON_PROBE);
+					kfree(*symbol);
+					*symbol = NULL;
+					return -EINVAL;
+				}
+				*is_return = true;
+				return 0;
 			}
-			*is_return = true;
-			break;
+			p = tmp + 7;
 		}
 	}
 	return 0;
-- 
2.53.0

