Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720796;
	b=NjMfTf/6i3N7xhGhM2zBQP/Z0Z/2IZIb7t1f1izvW9W4kk6tYav+iJsOKx5Wbb+ShW61
	 oafO4+0ifFV8l6WIPqaHqWC7x2EgYpS+zto6lrx0pgYGeHzaaMVt4rPLyWPiW+TFqiLlV
	 y2dE9UzYsiAjNwC9Cia3r9fF+bFLu4sn3fBh9Yig39yS9sBGDDbZ72xWQLHaZENvXQbo6
	 StQim+kAivxFnrYn9DMVFRTM8TP388xhE9XNnLfE3r+69grXRGQSgo8mkwC6qd/9Bc8t9
	 Dc4DWR1JxQEx9/WzP1U5soGn3kHrvq72Ottr+CZjsNiUR6MzodoV2CcSap6TzueguqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YEriKRZbG3+09sw3RqhEDWKKvxCuPZLj9MGtyjM4/OU=;
	b=diNHVQ8ya6f3/5hwAqcNcEz923coYZSVgZxgh0yYx5roMpUjjnG3q5jMQHvk4sSFa281
	 ut3Xh/6Y645zs3wxCqgEXQ6YN6OgTnqQ7n/9LfWns1xGG1ts1Ab2HM19PMZWSwySSpJEF
	 qw9nFGqr714WjPZsoUnQ8cOi1sqPL64W6vj4u7slM/5QowknSyQxVPaI5qdr2IXqcRB43
	 PcPfghanuv3r99WLmzHbDtUp8MTH90rs5uDCUKGNYklGAIaWh4HkLOH0pL6KD5nN8b6M4
	 O9iFrHofCztL9O/3FMZwwgMLIjpMQFYJBxVVeO1ULkZy9+lMLsdrXsZcjGR8vZqRPkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4upwHkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1BD606A686;
	Thu, 31 Dec 2026 12:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4upwHkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3471F000E7;
	Thu, 31 Dec 2026 12:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720795;
	bh=YEriKRZbG3+09sw3RqhEDWKKvxCuPZLj9MGtyjM4/OU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k4upwHkS8m3xu2bm+FJL+ocFhoXX//HB6Zdah2R8ECqIW35sra5hyX27JWfeX2cZx
	 r7HlWIOVGPInnxdN5vSeOhuOU2lH5OBgDEVJy2ix4Ih1wJU+H28PQ5OWAxIFRZEcXV
	 xFR/XNOBvMBK7/loNwccaTf2IvoCrZfj/+U8yXjwKP7sIB89Xba0jSLYtaGyV+P/gd
	 7WzlMp5Kpf9zu8vM8IvL3n9FN3IKSfDaEfDvoNHzntY9/3p5nLnq9a51HtZpNGRB7/
	 6ChmpKttr+hblL0figaIsKrWbeR5sP195iPgLo5v3FSWydGu8bJVM7otfB40nN+aXJ
	 utie1qzW+oCHA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 11/26] fprobe: Avoid modifying fprobe fields on fprobe_init() failure
Date: Thu, 31 Dec 2026 21:39:50 +0900
Message-ID: <20261231121228.93954-12-mhiramat@kernel.org>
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

fprobe_init() mutated fp->entry_data_size, fp->nmissed, and
fp->hlist_array before validating every address with ftrace_location(),
leaving caller-supplied struct fprobe fields modified if initialization
failed with -ENOMEM or -ENOENT.

Free hlist_array directly on -ENOENT and assign fp->entry_data_size,
fp->nmissed, and fp->hlist_array only after all addresses are validated.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 7e12d25286db..d2ced7ad3657 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -958,25 +958,25 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 	size = ALIGN(fp->entry_data_size, sizeof(long));
 	if (size > MAX_FPROBE_DATA_SIZE)
 		return -E2BIG;
-	fp->entry_data_size = size;
 
 	hlist_array = kzalloc_flex(*hlist_array, array, num);
 	if (!hlist_array)
 		return -ENOMEM;
 
-	fp->nmissed = 0;
-
 	hlist_array->size = num;
-	fp->hlist_array = hlist_array;
 	hlist_array->fp = fp;
 	for (i = 0; i < num; i++) {
 		addr = ftrace_location(addrs[i]);
 		if (!addr) {
-			fprobe_fail_cleanup(fp);
+			kfree(hlist_array);
 			return -ENOENT;
 		}
 		hlist_array->array[i].addr = addr;
 	}
+
+	fp->entry_data_size = size;
+	fp->nmissed = 0;
+	fp->hlist_array = hlist_array;
 	return 0;
 }
 
-- 
2.53.0

