Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720788;
	b=ghjixJjjkF7ckgKwY722YRuqTtCAcOvp3WgD3wjhwLkOTeRFE147VlQmFgxJ9WRlLscv
	 4zeR6QPm9ngBcHIu27nv/jyj1iaKKKTWHxpzdgF7fNQi12C1QvFsJpaxT1L7JYWbIzMo/
	 /613IuqfFnH8ewurG7pZSI1i3PVVYDabm0cOBbmRdw7QCpmV8YHcHX8T1Je7jqBQ/xuxP
	 qSxJZNPYj6qCym5eDVPVzTgdhXMtx6vl/pT6513irMHiXtEud7t6672IPvAHBS4p7Fz/r
	 r9i2USWfPKxSjJmo1zhB8nSCAJK9nCIyzq0HH4khbp+HxCFNYJFjNvBapIt8Ylv7Ixw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YDnJvsprzhVvOPaPxZ+gYIlBK444B08d/abyJgtz+FY=;
	b=uue2ssM5/zNyV1D/i+zbY3gQO8x3QbRJDRRNSInSPGFjaus2stdNGSYWFr3M0HYhfeJb
	 MP+9KMbcES34CCUNr+8sY8nr6SGrJnEjWlYF8n/bJ2cTb4o95Kj0vuKDplYN4azWM6/0D
	 6Q3XqvDIJMdSZ5W13olk18YoO4WSYSsZY434SgxaXKyhnjf4zs9LirQarbYMZHtija49m
	 wxNvdw+BzH5c2ENb4HJuI+7spX+rbrAGCW7Ac2BJAZHdObT3L9/w+7pVjggdajen/dtaj
	 2f4fCRIC0jLf3O312C+KWeUbs5INTy9evbB9j27dedasyf5CV0T1I7erVN6q2qn1Wlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rd4o6LF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6CD606A31F;
	Thu, 31 Dec 2026 12:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rd4o6LF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29FD21F000DA;
	Thu, 31 Dec 2026 12:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720787;
	bh=YDnJvsprzhVvOPaPxZ+gYIlBK444B08d/abyJgtz+FY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rd4o6LF3EZNUgLRV0mhQ4QJM+iszIbOwjDU9tXI/GgAfpfkyYVTvaAXGYQR4PTprp
	 FHOuHg/iz9cVrWSl/VyUsG7idPvmMRvmWRqKs9Fu8Ohfkxva71c8E8aPZs4Y58G5j4
	 yVQ9DqO6aj2WsASC/BMHOzNEE3WnVWNuLVfMmRabPxK1B5CIDF1Lgn1sa+etkPlIr1
	 qdJcSXiOBWbawFwc/gmCFP96rgT6+HYrSGwJGQ17nRh9g+cTj5vcVYg8kfu7/H8Pz5
	 DuJcKSyD6kDQqEQ2V6ga2sYDaAi6G4fsm4rAff+V+vfe7S7nXm3x7Ig8Y2ffrFTbGG
	 WRpYtzt3JXqAA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 10/26] fprobe: Fix 64-bit entry_data_size truncation in fprobe_init()
Date: Thu, 31 Dec 2026 21:39:26 +0900
Message-ID: <20261231121228.93954-11-mhiramat@kernel.org>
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
index d84bfefff8b3..7e12d25286db 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -626,7 +626,7 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 	ret_ip = ftrace_regs_get_return_address(fregs);
 	used = 0;
 	rhl_for_each_entry_rcu(node, pos, head, hlist) {
-		int data_size;
+		size_t data_size;
 		void *data;
 
 		if (node->addr != func)
@@ -947,11 +947,14 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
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

