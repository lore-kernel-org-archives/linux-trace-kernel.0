Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720738;
	b=RbQ9T/6ZGNF5mxMcxutp3pawEHHY3wkoZnjlaxCuru5tgDWPN81R0cpzv9gLIo38U6Xw
	 gb0ICeaQAJqilCM1SqwqDSBiLiMoYEB/aAtAPEw+BpOAaT7FM0jESisMluTySoLsGe4Tr
	 nwuTAWXvJwRMay45hcQZscQfY0RcqZDgJcQLENZS8V3KDJhVj3vMEAP3eumQExGkANlMJ
	 9pnuzsFkRRbOn6mJpCbcWrHFfH0dlEfJ5vBFxFyRyLnMbWohIdWoCO/zG2tv5ld4kHLZD
	 QKE/DUgcfrgWTIhQn75QJlK5KzUh/yGP6S9rcyKHPYVwgr3REgKBSTOJuTU28ZXdT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vc3AY23GtegU+xThPDClAmYgeHlh1wXrPDQxA/reRi8=;
	b=1zlNVN8C8dZxGtXvEuN0bdB6Xby9y2qNxl1r6OhBL4YwN3N8z0XJttBM8ZlWEZefVcko
	 Rvnra14cN3BLRIfC/LUk/d3DHxR8Lj1/qhwJRZlBjPNnKWuE+yz5tGJuJUL3TBUDXbTyO
	 fv4J1c4VQopXG2tT7EgXX8WuRXjPh9PUBmayPOkD9hOS3b4d0QOt2EsJMKjWh4OVOASEv
	 J9gWfYsi8EaVSuac9tX/0ZNQ18Vqn7b0zF/0EeMFs5HEh/njDewvmvGC4j6p371J6ux/q
	 3fYzbjcZWQf8pGWiaHTqNrj3Mymygs++etyKmcxCLzvllfta562hogqw/oV9NYD1zUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE1OR4aX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D46606A68C;
	Thu, 31 Dec 2026 12:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE1OR4aX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE921F000DB;
	Thu, 31 Dec 2026 12:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720737;
	bh=Vc3AY23GtegU+xThPDClAmYgeHlh1wXrPDQxA/reRi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FE1OR4aXd2YhBSnNshMfJ9b2AKKbDiuyRuy97Zz0jg4/fQAq8/lCVLI9kDeAJJMr1
	 V4NB6psBK1kwaq7FmHitRQUXEJVzzSc/jpCs6Lu/xhku3+IXjcXkqFhvDuJQuwR5To
	 8WA0U++h8AhReYH0RNI0Ejb7mxUa2GUXW4F4kjvCYG7iKqkdTapLRZbZgjfJ0pLm8h
	 x/iMc3zeFDgCqfIyOzIEJDaLWgLzglHL7PdtW8MD5HVbbGHyDVmaCxucVq9h22fEyL
	 cfbsQXa930e6n/g+Q9LHtC16yF03xcD3ZkJFXM4mgqi5jv7NxO03ZTIk9BcMkd/zSh
	 M8bKojui53H1A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 06/26] fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
Date: Thu, 31 Dec 2026 21:38:52 +0900
Message-ID: <20261231121228.93954-7-mhiramat@kernel.org>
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

FPROBE_FL_KPROBE_SHARED protects callbacks shared with kprobes against
recursive invocation across normal and interrupt contexts using
kprobe_running() and kprobe_busy_begin()/end(). However, fprobe_return()
invoked fp->exit_handler() directly without checking
FPROBE_FL_KPROBE_SHARED, allowing a kprobe and the exit handler to nest
across interrupt context or if another kprobe became active before return.

Introduce __fprobe_kprobe_exit_handler() (marked nokprobe_inline) to
check kprobe_running() and wrap fp->exit_handler() in
kprobe_busy_begin()/kprobe_busy_end(), and call it from fprobe_return()
when FPROBE_FL_KPROBE_SHARED is set.

Fixes: ab51e15d535e ("fprobe: Introduce FPROBE_FL_KPROBE_SHARED flag for fprobe")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Mark __fprobe_kprobe_exit_handler() nokprobe_inline to prevent
   emitting a probeable out-of-line copy.

 kernel/trace/fprobe.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index e60b8cbb6644..ca3235047d4e 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -244,6 +244,25 @@ static inline int __fprobe_kprobe_handler(unsigned long ip, unsigned long parent
 	return ret;
 }
 
+static nokprobe_inline void __fprobe_kprobe_exit_handler(unsigned long ip, unsigned long ret_ip,
+							 struct fprobe *fp,
+							 struct ftrace_regs *fregs,
+							 void *data)
+{
+	/*
+	 * Even if the entry handler succeeded, another kprobe may be running
+	 * on return or nest inside this exit handler from interrupt context.
+	 */
+	if (unlikely(kprobe_running())) {
+		fp->nmissed++;
+		return;
+	}
+
+	kprobe_busy_begin();
+	fp->exit_handler(fp, ip, ret_ip, fregs, data);
+	kprobe_busy_end();
+}
+
 static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops *gops,
 			       struct ftrace_regs *fregs);
 static void fprobe_return(struct ftrace_graph_ret *trace,
@@ -683,10 +702,14 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 		curr += FPROBE_HEADER_SIZE_IN_LONG;
 		fp = find_fprobe(id);
 		if (fp && !fprobe_disabled(fp)) {
+			void *data = size ? fgraph_data + curr : NULL;
+
 			if (WARN_ON_ONCE(curr + size > size_words))
 				break;
-			fp->exit_handler(fp, trace->func, ret_ip, fregs,
-					 size ? fgraph_data + curr : NULL);
+			if (fprobe_shared_with_kprobes(fp))
+				__fprobe_kprobe_exit_handler(trace->func, ret_ip, fp, fregs, data);
+			else
+				fp->exit_handler(fp, trace->func, ret_ip, fregs, data);
 		}
 		curr += size;
 	}
-- 
2.53.0

