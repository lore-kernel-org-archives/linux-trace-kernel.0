Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644930;
	b=s5Ug0QKSX2jNQcwIXWN1q18nLK7m2PQq5YUUmE0fw7kLiAvymCf2a7zp6zm4REXgAzup
	 J9XyMFGD1InfcMieS9aRR6RPydUbZhRpEPYxfG7nR//synWwE6ku//59RH33nyqennsku
	 8QX4I+vHVEq6/EK0EXWkmO+ejaZBaW0A2aor7dTWaY+UblBpDlGryo3kKgt5RvIsfvuw2
	 pt0Co0jkVJgBQyb2KMW+p6i971eOM37NClozhY0N/a1CRpZXrrr9urvpp9JFpwrAekNtO
	 azPT1Svvc5jI8Lspb3mfWYAZyYkieCAsZU+EJNfUtGRO7XgDnt9IWiRihwfB7SRvWHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QY1Mf8bAQ/8Xs9rUdfgrYxUcA6/QJFddN4Gxd+VB94c=;
	b=ljiAMmmXJAVCPrHXyfXfIvuM5icum+PX3GIKqiOqIfdMx5eWllOjmS4hGm2mUMwuVbiM
	 o6Wrz2a1/6yjlVEOz+mFPxYiuyp3lsXS69muhP7Drv6U83wBjthe5B6sJhot6xhgVgPst
	 Mg20Fkr7Ahc1K6hd6BQcgT3zZUKPruA8tB1bhYn/sPuajOurrzxPHzRRhfLVJlxf04Wvs
	 xcuYEFf8VzAvRVH1JgGqX3QoVjqfUCRw84CT7h6CaDgDvhPXIksnfGjwu9cGz0I907ncs
	 aqB5TCyNR1wE4iEp8QZ62drLiFvxM5kQazbDtsCGI6j1zemLdd9F3b9EbvI4pCNV5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFC2PZkW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E436606A68B;
	Wed, 30 Dec 2026 15:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFC2PZkW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD4C1F000D9;
	Wed, 30 Dec 2026 15:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644929;
	bh=QY1Mf8bAQ/8Xs9rUdfgrYxUcA6/QJFddN4Gxd+VB94c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OFC2PZkWY4opsa+JaVTIjyk7WCHqeM/Vcbs0WRS/jVU5sjF+VuW1WFD0/kWyHENRD
	 v7iq4GTxb2ANPJZh9kMPLPle77lHytd7jnPOWu7b6X0CEwW2G7pW6dP/nqhFmGE5Ha
	 zzFGF7FAobw4pUDGvJJjcNvX+pTDw8J3XVGCcQrs2dpDmKoVyCVmfITD5z7NnDIxka
	 VtMUS/oy64ucxsVQ2CEZcaZc/LvGEU2qGOKdCr5RkBz77/s1eLqLumALCCrVzpKwz4
	 Xwhf30/nPpqKCYqIUAPxoM9oiHE8ePZiwGPmu8XBpZHnpPZdOy8l//D1HzG72SIGi0
	 a4iZYe3YF3Ufw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 06/26] fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
Date: Thu, 31 Dec 2026 00:35:24 +0900
Message-ID: <20261230150245.82233-7-mhiramat@kernel.org>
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

FPROBE_FL_KPROBE_SHARED protects callbacks shared with kprobes against
recursive invocation across normal and interrupt contexts using
kprobe_running() and kprobe_busy_begin()/end(). However, fprobe_return()
invoked fp->exit_handler() directly without checking
FPROBE_FL_KPROBE_SHARED, allowing a kprobe and the exit handler to nest
across interrupt context or if another kprobe became active before return.

Introduce __fprobe_kprobe_exit_handler() to check kprobe_running() and
wrap fp->exit_handler() in kprobe_busy_begin()/kprobe_busy_end(), and
call it from fprobe_return() when FPROBE_FL_KPROBE_SHARED is set.

Fixes: ab51e15d535e ("fprobe: Introduce FPROBE_FL_KPROBE_SHARED flag for fprobe")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index e60b8cbb6644..f050dbd60557 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -244,6 +244,24 @@ static inline int __fprobe_kprobe_handler(unsigned long ip, unsigned long parent
 	return ret;
 }
 
+static inline void __fprobe_kprobe_exit_handler(unsigned long ip, unsigned long ret_ip,
+						struct fprobe *fp, struct ftrace_regs *fregs,
+						void *data)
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
@@ -683,10 +701,14 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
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

