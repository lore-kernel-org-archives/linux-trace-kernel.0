Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563428;
	b=myBDLONR2uj1bRiJuJaxDsYEdWfkpNQ98OUSFG03ye+/o7nGaMuBINofvcLnWSglWDHF
	 gezkf7Xr4rPb4el8uZSTOV9XbXZ2VGHKtkD2Qpww77Xi+sC96i59MTWfuDoUJ7RHLcO3Y
	 m9eavATyg/zgD8pBUKYeuBwTaLWc4vN66ABSqPbWZWbxaM6jHL+k0RWULVzMFHig+c0Qj
	 h6xOMfncsZU1MyQgriEP/DlX2/5eJUgbkWhSQZEw6UWUKT5G1TTo3HdLmVfCDqvRtRtuQ
	 qcEmI2S2MB4PBWg9Viux70bX7FTAOB4lqgaatlg/JrTUwgZP/0xy40rqf4gPGqwjLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hkgMnDLg0PJHIDDEldiqql70pV8wbO6KFxObn0K9CM8=;
	b=Qbus1QUnrcQ9CAEp6o1p5vMd5ii979VlE8rTJXjvtJIV4g+TVCirG/RdNHxIqVqG2pYW
	 I8u8MCmtEQIe0owHnV6MrOyNAfuk8cn6u43OlIMuQ2O+AbymgCPpX0/rEqL1Ja5+Kjy82
	 Ox4+ChEqhAZeW8GWegcgZT50KmalXF/8mCYGKkKc7CZ/lxzWjxCCcCEXzLPiZzGlinrKm
	 Ls+L98T3xEtPPGdQriaBlzF66f1TouXqEDrqKyin7dkfBxKPB//Js0uzDR2cFXh9mO1ir
	 tG4McjzRYgKyCUyo4hsmZ9LbNATpi7TJlloXP0WYE+GSufcJSiUSFj5th9tw4bEYuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mP3EWuNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13634606A695;
	Tue, 29 Dec 2026 16:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mP3EWuNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC6E1F000DC;
	Tue, 29 Dec 2026 16:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563427;
	bh=hkgMnDLg0PJHIDDEldiqql70pV8wbO6KFxObn0K9CM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mP3EWuNjvrBDm7MCasiYnlyhL+9mVUgTQJzidNPXF10RLajX4AZ2BD+GrmXirFcgG
	 eIcWM0AgZchjYebxWYVfbALAKkXKxV+pR5ttPqnnJ4kU8UQUWFSm4OLJo7op0SLOle
	 1LAs1MwEFy6HjhZEeWv/CwYvhNagWFIN4fS+KRYQSR1BD4RarKcGSlp6QDhtLiOop6
	 L+LEAVYv6m1bg4A6vweHmUWQ8GtsoLmanYkLXyP5Z/St2t2AZLpRNkaJoD/oVjuJUW
	 fm7EcXQLy1e0AL9gASwMyodeUEpCAllP9U0puv4dLmo3S/38uiI/w3WIo3Js2oByXM
	 OkDp658nEsjVA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 17/26] tracing/fprobe: Fix $retval detection in parse_symbol_and_return()
Date: Wed, 30 Dec 2026 01:57:02 +0900
Message-ID: <20261229155540.78182-18-mhiramat@kernel.org>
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
index cd02862fc7c8..45d576fb0859 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -1265,17 +1265,36 @@ static int parse_symbol_and_return(int argc, const char *argv[],
 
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

