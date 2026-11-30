Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134357;
	b=RMcCBBZvzdVSU+3Xf35/JUu+hWDumjPaCLWfEf8pSGZkWB09y4dxfc+cIUZetSt1X5z3
	 GBh67m7kZ9I5XFEw4ZLjfi0pQBNpe3TrMtUFFJP1ez5QykkuK0p9YT67orpdu09Oo0x74
	 YzrNLISJFSRx0MzTNUvospaKEx7ZS/5t7TpfY5/lRtJMS1fdHaFs4x3N8CkIlZzR7JQ1k
	 XIFBXTwIr+W+Gjbnl0sCNk3ksjIYwAgvc4D0Yg6uO1wgMAG+zNSXhl5dE8uxdgK2VGKKS
	 2kzcd9E9rrqGxbfKhYh0EKxNoDtIBobE3WGCYpUwWfb1hY55DJ2P+WB70j/5neeblzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CSzE3I6jyBy8pynoveoPisSitch1UxMWT+a14GwedWc=;
	b=m0eQs0VcVm8DUGqY5S1nRmEvToWf3rvvXf0UkncYjMvxGUOsAOV8XqOlgkSwFDcYXCvR
	 MRHW75YQyDMswAowk1hPLZ5nHq4nn0gdceWZ2QSfGi+Sf4TSCAaST0Q1J8ndjN5HPPtGn
	 DMKUxZkfPXM+vYMUkP+BA29wUbPsZjaxy+29AyeH6pQFeMMRkTfq/4fI9iWXHvUlfkMKi
	 cerNsM54Zs7iD5yDCxl+OEL1ChK3MHFV9fNrkErSgsQ0KvAc/ol1mus7T89Vf9UgI2r9d
	 qv6bxVCYhYLpQUFdXGdSuKMajOaKPEj1LlKst4UEGf+Fi5GF40CVtw33vyPTnyhJVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOPjUR83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E62606A31A;
	Tue,  1 Dec 2026 14:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOPjUR83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6B41F00930;
	Tue,  1 Dec 2026 14:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134356;
	bh=CSzE3I6jyBy8pynoveoPisSitch1UxMWT+a14GwedWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AOPjUR83a04Ka5oti2AtXuO/5S4LPM80MiKY4A5FvTP7dVt/pypyEsUvamHOD7JoL
	 fOEsni890+FbKR1/2Oh3n0ZkRZ/el1qX19cixkfBzODolxN4Hajlvlp7AN4GLAh9S5
	 yP7POzsp20YFkVhMm/HTetHFSJT1Tf7+TAnf2wYNN8IAyUXUSTQXCEsVG2tMbhgnUt
	 ec7isNeDse5vgNr1pReHpz4IGD4p0TEIcF4g4YBr8pUlwlh6snGrvTnf3eP6B3SHtD
	 8kcX/SL4h+t42hzHb0/Z/9eYTaReELNp8OPcR34QsXuFsgUFip9vQ1TNm4IX7DiF3u
	 /saXZT0nFiITg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jinchao Wang <wangjinchao600@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Thomas Gleixner <tglx@linutronix.de>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org, x86@kernel.org
Subject: [PATCH v21 07/11] selftests: tracing: Add syntax testcase for wprobe
Date: Mon, 30 Nov 2026 02:02:59 +0000
Message-ID: <20261130020252.32126-8-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261130020252.32126-1-mhiramat@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org>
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

Add "wprobes_syntax_errors.tc" testcase for testing syntax errors
of the watch probe events.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v20:
 - Add error_log to requires line in wprobes_syntax_errors.tc.
 - Add testcases for unaligned address (BAD_ACCESS_ADDR) and sibling
   wprobe rejection (WPROBE_NO_SIBLING).
Changes in v14:
 - Update comment for invalid offset syntax check to BAD_PROBE_ADDR.
 - Add testcase for invalid address 0 error check (BAD_ACCESS_ADDR).
Changes in v12:
 - Add NO_ARG_BODY error case.
Changes in v11:
 - Add WPROBE_NO_MAXACT syntax error case.
---
 .../test.d/dynevent/wprobes_syntax_errors.tc  | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 tools/testing/selftests/ftrace/test.d/dynevent/wprobes_syntax_errors.tc

diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/wprobes_syntax_errors.tc b/tools/testing/selftests/ftrace/test.d/dynevent/wprobes_syntax_errors.tc
new file mode 100644
index 000000000000..1f8ffeb57fd2
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/wprobes_syntax_errors.tc
@@ -0,0 +1,28 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: Watch probe event parser error log check
+# requires: dynamic_events error_log "w[:[<group>/][<event>]] [r|w|rw]@<addr>[:<len>]":README
+
+check_error() { # command-with-error-pos-by-^
+    ftrace_errlog_check 'wprobe' "$1" 'dynamic_events'
+}
+
+check_error '^w'			# NO_ARG_BODY
+check_error 'w^10 w@jiffies'		# WPROBE_NO_MAXACT
+check_error 'w ^symbol'			# BAD_ACCESS_FMT
+check_error 'w ^a@symbol'		# BAD_ACCESS_TYPE
+check_error 'w w@^symbol'		# BAD_ACCESS_ADDR
+check_error 'w w@^0:4'			# BAD_ACCESS_ADDR
+check_error 'w w@^jiffies+1:4'		# BAD_ACCESS_ADDR (unaligned)
+check_error 'w w@jiffies^+offset'	# BAD_PROBE_ADDR
+check_error 'w w@jiffies:^100'		# BAD_ACCESS_LEN
+check_error 'w w@jiffies ^$arg1'	# BAD_VAR
+check_error 'w w@jiffies ^$retval'	# BAD_VAR
+check_error 'w w@jiffies ^$stack'	# BAD_VAR
+check_error 'w w@jiffies ^%ax'		# BAD_VAR
+
+echo 'w:test_wprobe w@jiffies:4' >> dynamic_events
+check_error '^w:test_wprobe r@jiffies:4'	# WPROBE_NO_SIBLING
+echo '-:test_wprobe' >> dynamic_events
+
+exit 0
-- 
2.43.0

