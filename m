Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644957;
	b=MqC4jJFAF1PsRkvEcWzTF0LpYU7QgQicIF4DfVAwvE4cp7IXwe8xnUFWM4wh7YZECzCc
	 CXOe6oJ7ttkTaVLiZjZ/KDuzoqlWuV5fJeVQKx3vf7uhZBJKDfMkB2RYdQ9hOpaEHgAcW
	 rjMUIzZXD5fFXKE8fiK6C7MH/H5xOgDJDl2bYoks1NCHQUbXWg94KbXkqMF+/xj1nX40D
	 1QG1jqklrxtRvZ1CijJnMQP0fGYLx4Ctc8iYW0avq5JwGxQrTDCKsLFAqQlvD2bGUQzBn
	 asFEA5bLB92AvLHWVGaOxrprVUhU/+xS9bbk33FNywaf7WqpKC010WREP8/Vo4mQoaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zg2vIBsBHGIlKd6ktXVFkpbNSfryvDJp3Ageetzsyek=;
	b=RtHXUK35EFrQgQ/kNX5FXemo4uDL0KIX7qZcfcXEboQdb2uP7F6MDiq3VqovUlLZdjNE
	 YUjoXxTK6sReWkzU6C6YSau2K5xA1dTuu8Bwc4h1xxXO5dCbPFCUMh9H0RpNZfZiKXPNc
	 +JVg4SlUFKze2+e19pZ14k/mBUpjNhiYS3BOKElGhB8d3LddClkX0FgxBjoDwz2UpeO9w
	 BV8zCPvZYQnSwHpJTwOdG2NNZjBO9hTh+jBmiUSGFZg4GFZ/7RCdMR1us3uH7a+7YRuEK
	 ZA1qRHAQaMnCudOK7YeNjltmeKgUSzVMIZ4281vAZ98FfsTjRTsCpJtvQykIFa/fsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yrb5p/Dv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40F9606A684;
	Wed, 30 Dec 2026 15:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrb5p/Dv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B291F000DA;
	Wed, 30 Dec 2026 15:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644956;
	bh=zg2vIBsBHGIlKd6ktXVFkpbNSfryvDJp3Ageetzsyek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yrb5p/DvX2gymUbzaRDdlV/NxrMKVBQHgKvhx0xdvsBgUDt/0QLKnoJbkeeuoYPuR
	 UqseesqtXQqw+QfFk9/IH3ovY0PX9orTc8WDdpzKR70xJs5JZdudIgJZCdfwxf9k3y
	 SYD6RppaFzPEP+XmD9FUcd+jCJNmifW7rrLKlYGpoi5qy2CUo2xfmOekqZ9A2BOODQ
	 ij/FMdlckwA+orCEhF/nTo95vIXZ4laVN1og+VisFXOQOdX1BvRrcxLZNYUbY5NQOk
	 0JMzRB/fKnVwi4LoGdJkBkmKW5UuTGpUfqVWz8ILGKi7+rZ1vP3Jm4Hm17fO+xjJgL
	 5jCbRCmKvOV4g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 10/26] fprobe: Fix 64-bit entry_data_size truncation in fprobe_init()
Date: Thu, 31 Dec 2026 00:35:52 +0900
Message-ID: <20261230150245.82233-11-mhiramat@kernel.org>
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

fprobe_init() stored ALIGN(fp->entry_data_size, sizeof(long)) in a
signed int before comparing against MAX_FPROBE_DATA_SIZE. A large
64-bit size_t value could truncate to a small or negative int and bypass
the check. fprobe_fgraph_entry() similarly used int for data_size.

Use size_t for size and data_size, and reject
fp->entry_data_size > MAX_FPROBE_DATA_SIZE before calling ALIGN().

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index d6bf0a78f415..c0d94d6efa5f 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -625,7 +625,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 	ret_ip = ftrace_regs_get_return_address(fregs);
 	used = 0;
 	rhl_for_each_entry_rcu(node, pos, head, hlist) {
-		int data_size;
+		size_t data_size;
 		void *data;
 
 		if (node->addr != func)
@@ -946,11 +946,14 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 {
 	struct fprobe_hlist *hlist_array;
 	unsigned long addr;
-	int size, i;
+	size_t size;
+	int i;
 
 	if (!fp || !addrs || num <= 0)
 		return -EINVAL;
 
+	if (fp->entry_data_size > MAX_FPROBE_DATA_SIZE)
+		return -E2BIG;
 	size = ALIGN(fp->entry_data_size, sizeof(long));
 	if (size > MAX_FPROBE_DATA_SIZE)
 		return -E2BIG;
-- 
2.53.0

