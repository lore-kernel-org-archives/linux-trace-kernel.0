Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563351;
	b=sWE+7gGTUW693El6zdw14q7OHGmqW4wswZM+vmrfAoZZ+zJOnkN8jTw0859AQQ5C/MSe
	 UJNkUxwlWG8BlYWFe1rQxwFHNnlNwTmmH4yOCjAMZO6q/GTyyRmoda1e1R8A6CFaENtkB
	 FIVgWV5CMr2MZf2G4yOtOjXYITKKghcfio6bEGn97wuPqn66HPfYW9chQSKiiq7ueVs4E
	 oBSI7UbKtIAyPE4IqH5+weDMJNdiCja34zS78IHtBueLK8ytCyXShvRabiO+rjVURfGel
	 Zyv/3xfFU70D15TdPYZfK0iYgtvEwA6f7u1lbaUbCChpfE2WNO7K6Xjx/yND31BjOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U9OHnVkFmHLXn7f1LRn2Gawp0DkkTAfkprB0M8p4tl4=;
	b=UbOFq6DIB79QFbWHVo1UHQ8YC6mFErYxz3MVub7bro3wQdYWQ8f9v+TAv0pF3RF63p53
	 khLQeKMYVIRqcbZ5ZxhOUJlCoaw3GVMyU98v5/iWK0ajuWZp8krKgJA1ZnxsMmBCxS7ub
	 OVRyCe9bIEHLuRtZb1j1F7EKF420CQlAloFlN2ETZSvdWiYFMSTeSIZ4t6o2oe7T5sDcm
	 6qY1XrpwrL+lZ/TVeyvEZvqmHkFX8YcN40GbSUQGOMTQg/rGRzyS2OorpxM6DoVvzHA9g
	 e3ADjQ3d+dlK9b0vu2LTh0AdDOype9pqp1x1IpQL1uiwyjINsykeW8acNMaWcSJd98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTxPXm2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481A9606A335;
	Tue, 29 Dec 2026 16:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTxPXm2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1200B1F000D9;
	Tue, 29 Dec 2026 16:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563351;
	bh=U9OHnVkFmHLXn7f1LRn2Gawp0DkkTAfkprB0M8p4tl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RTxPXm2zKkQn04QDUrlF7Kntum8+SxVGjtMtv7zZIdsOP7Xg8NKC33wzxT159Tf36
	 SEhVxFtn+K5Sv/cl8rxj8/qxTjcMS0Ovr8OrNIRIVonGQF9JSiK6itq6Ugugtl7BUs
	 ZoewQit2wcMtvMJgjLoOAhBCctnY3CEAozEKhVT6kkAgmGfRa1pVIyP6y90+uOv371
	 X9HAb8vxtYqHAhNSnCuUwumVWmczENHjP/w3aRIq5iEYrhjaAytXMEFbEVrztd4hi/
	 DJC1LYpAp5xJnVSxURZgpRXUJHeXqqGLfcQri4NH+RuAOhJmiM5Ki9OEzD53ssMTiK
	 uqd7Qls1PuXiw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 06/26] fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
Date: Wed, 30 Dec 2026 01:55:46 +0900
Message-ID: <20261229155540.78182-7-mhiramat@kernel.org>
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

FPROBE_FL_KPROBE_SHARED protects callbacks shared with kprobes against
recursive invocation across normal and interrupt contexts using
kprobe_running() and kprobe_busy_begin()/end(). However, fprobe_return()
invoked fp->exit_handler() directly without checking
FPROBE_FL_KPROBE_SHARED, allowing a kprobe and the exit handler to nest
across interrupt context or if another kprobe became active before return.

Introduce __fprobe_kprobe_exit_handler() to check kprobe_running() and
wrap fp->exit_handler() in kprobe_busy_begin()/kprobe_busy_end(), and
call it from fprobe_return() when FPROBE_FL_KPROBE_SHARED is set.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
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

