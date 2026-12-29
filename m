Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563420;
	b=toKl8+rcBznPO8hvDQ58ypaGrm6qcrUXDO9neZFcpsAioFYwaJNhbjuKJmD3uwn0Si9h
	 v3M1SjJAq8BTcBbSaEwahTPAHBl3XDcHcjskUB1bJ9iSbkUcEiyuGouJWXovFZlMtuRzg
	 7s224z85BCy68fNXU41n8HCWKTL3n6BHe6t5XB4TFf2oaJnfiIQ1EUMpN4kZvZNR8o2TO
	 qdjPN+F+vp4nPcuREVU5olq0GoCrzqMBX8Y+YPdtn1IjO6gFxclXuLciCD/7AnxXe/vbO
	 KkYHk7Rfu102bWoa7mZLolASZQwjI4rfbkZFdCHOofB9XUtpgb+jCPn+Xgt5FwDAbqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iZyB7kPpeX51IgendzzdPvLLFaqfawEQSISpZQUM86I=;
	b=qI/wyA3A0sdsGxCrk5AiF0U0rjtQKcJYwaLrPNVeCkyxEoBf7+qmZPrsf/6/RwwSI1+O
	 nXS37r6UaS1oSeR+sfJkc4/GkOkDnczEW3xEX2LQwFIxuJTsdKZmJMEdvZ++AUI08IET0
	 GOTMVnirda8paAiXzQsIzX2NdzqvihOjh2ghcvkQwKI3+Q2Ew+Zia4NyPD1E6pZsF7TA4
	 pPi+wbDAIdQ4cm1X/vtAi9WZY0+Pky/PN6/LI9lPOeMZE1qg3TW14aXN6j2F3pqdbxbH1
	 on8gEO5yE81BGq1vIEBCtnpZ1+Mob2N0ZC9yVwTlPNrF2ulbVihkhOcyS9y/mm8qU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzX29cdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C3B606A31F;
	Tue, 29 Dec 2026 16:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzX29cdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16FF51F000D9;
	Tue, 29 Dec 2026 16:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563420;
	bh=iZyB7kPpeX51IgendzzdPvLLFaqfawEQSISpZQUM86I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mzX29cddVJ7uZPfei4Hcq2TWDwFO8WNT6tPoKtOf5ZV1RulriThLz1m2umspSHhIi
	 u/uzzs4pY6TndeyKzvSdRSZi2UVnWYzZOwJsb9MpdQVtNqR7yYOlFz6ELdU2VwR/+8
	 O423ccMffXYHUFgFn17TQmss94rTmgj3JaZ15e26fMubvPuDmVkb1X+T0Jhefdtpw5
	 qU+i8xcvfDSh6sx9pcApDm+uUOxreWCW7cQGacPKvt/+0WuhMhTVs3FKpY2KuD7Mrw
	 gfOXMbURnDECVe/XoXFF64K1Z0rsAAiY6szbyIZGpubPBL3yEzV5YLGRrqTMlRNzQT
	 Q+IPjC+IM5KIQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 16/26] tracing/fprobe: Reject bare %return target in parse_symbol_and_return()
Date: Wed, 30 Dec 2026 01:56:55 +0900
Message-ID: <20261229155540.78182-17-mhiramat@kernel.org>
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
index 6135228249ac..cd02862fc7c8 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -1232,6 +1232,10 @@ static int parse_symbol_and_return(int argc, const char *argv[],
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

