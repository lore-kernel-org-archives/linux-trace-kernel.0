Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645004;
	b=aIui+kS2StDGpt8H8H9aixaRqpG23gUOXgP2EYIJF3Y5MGUskZIeJYh9YDU41LleyQTO
	 DQq26be1535UuQn8g7bBINzeb/4dhcvq05+JszuFURAkPTMEmCewLNJO4v5xOmV2CkPTo
	 j83Iwqmmmx+ZDxKEtrXSAyFCXyjdbTEUNLdGrGFTvGC0P1hst2QueQz8hlXn7AW1EBCPU
	 kLCG1zk7Z+KD8ViNdNg7z8jh0wZh6DH3bfg3ZmXFUFDaoigb3aFc0O1vXqRByJvVy81Y2
	 z1rZZ6Lu+wdKQ6J86asDIVk3jZn+sUVBa1dU7t5pBP6GjAKrvfsg2Hn6Bm6UofxzLIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OXAvBECtKN6pVM6R5fiK+dAMwxnuVsdArbUqFelOq4k=;
	b=OSveQBKwwWh7ezDz9Gn3rs/NQmKdd21lJVlMHLGUigEtAv5Pqk5EYKO2gPe/5TWWNy7k
	 I0EOzVW/2Pw/FKrXlKI4xj9IOVX9LubEtovfQKGjFWT9upF2rljuGRhoZPoaXx11s7F0B
	 3SJU45ZiqyqpZRdBlRJTCWCular9m6CPpei6cV/etjc0jMI9sX2KxU0YzyjFzHzQxGGfD
	 8mtYeOgJqHv3Iwej+FvVBRxmyJaCMpS8zvQY7+oP+B6i+vxwqhnGSvQuUE/53j4bjjfea
	 XxibG63XDz/lBerEY1xXBgCEbLp684x+u4Y0dXx3+BjlpfXQV2sSyTaDB/wvySec8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiE9RuqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C374D606A687;
	Wed, 30 Dec 2026 15:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiE9RuqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C331F000D9;
	Wed, 30 Dec 2026 15:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645004;
	bh=OXAvBECtKN6pVM6R5fiK+dAMwxnuVsdArbUqFelOq4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FiE9RuqXDPq+XxNP5TSkYCS8loTA2lFCHdoeZyKNZTN50tQQqouRpXLlEAhvxjbNk
	 iewIc8ucTJ7kksj5rFueciChuwwjZWA7uqxelMeA1xAEs9t1m+o4Fl0TLH1HJQ2Qeb
	 7/nlvZrGUzT9yXXgaL0t4l5892tSWSbFXNAM4WtLwN1HKpYb0qQ+kRrZfu2805HGDP
	 OIZbVge/SO57v++renGzcHYW6NJllSvBTda3yPIqkqgQm7W+v842oAjdlCNx3lFFjl
	 M1CX6o5RZBI/sMUyjfv/mVjKgs0mXykx7ehagCnj6ablRPvKmtCAq+g2L0GZ8SoAd8
	 kmSMQ6EE0qMNQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 17/26] tracing/fprobe: Fix $retval detection in parse_symbol_and_return()
Date: Thu, 31 Dec 2026 00:36:39 +0900
Message-ID: <20261230150245.82233-18-mhiramat@kernel.org>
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
index 10865f705c19..143ae85ce00e 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -1280,17 +1280,36 @@ static int parse_symbol_and_return(int argc, const char *argv[],
 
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

