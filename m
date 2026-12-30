Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645018;
	b=Fudwcr2o799hCNa2n4LYSRaOwfc7i4PQ+k6ExcW91Ts9DXdwkeMoRyJ5LDIRr5CPMRdC
	 sGX5bEst/wzNJFurYJ8fgigedlyQe4EGM5znnbzXT+g+lSkiL+umqee3BxVcHaAeS7t+x
	 cLuqlselggNBdIUUm4bocmOpd5KZJyf0Vn3x2+T0rTUCBuF4LAnYf2f3gSzKJ05vvgWzz
	 V6i+Jue69ICazSYT6GnQ/57PKcBNX+Op5DURy4K2J2PB5pDlSrh98Ftx3YjkKjCifwJ/g
	 pzoEgur/cK2/dZ65x1DePtgLyb0aARy72RJsnAPBfxLVdr1OZBYMOFs8l7mBGClZFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r+ppV3wGXZeHUHw6ANATGpdewpdnqfgcfN1QAYanyvw=;
	b=4hZKuhW9OWVw7/BdurjN/w3x4xo9bPUg1mco7KB/4m7jFlBn55jH9HI4X1gYMurypDSe
	 2+zom9Hs7/VaWxS3lUFvzx1/+BqAOAAqngRLvqKtrAcd1yTgFuGox+J/aw9fqZNmjqjO5
	 d0KhcPOzB09JIfh+OASJD4kIOdBpf39rB4Iu8N6DTZgi0fVA0SvWXrNlr5LpYC4b/SKXb
	 i/HDm/i9JI+jntm1SUdq/d7PuS4wpQWXfufXzqmCdKd27JkzUTXLliayoKvf6EGM084/t
	 5VHNSQ6ZiIWIaSAYCdNZc3xM8NsK1WV7v0fIej2UYupU/Hgy+ESPOG7+xEyidZogiaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CI7gT3yN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2A9606A688;
	Wed, 30 Dec 2026 15:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CI7gT3yN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20281F000DA;
	Wed, 30 Dec 2026 15:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645018;
	bh=r+ppV3wGXZeHUHw6ANATGpdewpdnqfgcfN1QAYanyvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CI7gT3yNcE9lvZ5TGbHgJnJE1+xhgReNyzGKTxWf1F1Crx9duf1TDa52zSL9BVv5b
	 sv4dIj42qPCgxopFMJdeml2vERqSo0Qg8Ti6cmtWcV6Ss2zi/5Kwdn610MunAvIuwR
	 nX6vGXOt1E6AGWRWAhTDRzFdgRcWM8MysWqi3oR1EuheL/QiJoosi2A5rmY3gSE51W
	 VDBPsVQF8HHs8xujWBt0tHl2g3nJ4haNB/J3oQ/1oTSpuc71LMOvpO9XPxbsRsXbS+
	 zBXr+c54f2+bx5h6MrPBZgx3DwAciBLDs2uOh8CKIxELaNbVfUNdseL//qFm/XzR7L
	 oiU7Kph6q/MEw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 19/26] fprobe: Annotate concurrent accesses to fp->hlist_array
Date: Thu, 31 Dec 2026 00:36:53 +0900
Message-ID: <20261230150245.82233-20-mhiramat@kernel.org>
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

fprobe_is_registered() reads fp->hlist_array concurrently while
fprobe_init(), fprobe_fail_cleanup(), and unregister_fprobe_nolock()
update it without READ_ONCE()/WRITE_ONCE() annotations, causing KCSAN
data races.

Use READ_ONCE()/WRITE_ONCE() for fp->hlist_array accesses.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 1d533aa6d8de..0ae19b0100b4 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -928,7 +928,7 @@ static int get_ips_from_filter(const char *filter, const char *notfilter,
 static void fprobe_fail_cleanup(struct fprobe *fp)
 {
 	kfree(fp->hlist_array);
-	fp->hlist_array = NULL;
+	WRITE_ONCE(fp->hlist_array, NULL);
 }
 
 static int fprobe_node_addr_cmp(const void *a, const void *b)
@@ -992,7 +992,7 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 
 	fp->entry_data_size = size;
 	WRITE_ONCE(fp->nmissed, 0);
-	fp->hlist_array = hlist_array;
+	WRITE_ONCE(fp->hlist_array, hlist_array);
 	return 0;
 }
 
@@ -1176,9 +1176,7 @@ EXPORT_SYMBOL_GPL(register_fprobe_syms);
 
 bool fprobe_is_registered(struct fprobe *fp)
 {
-	if (!fp || !fp->hlist_array)
-		return false;
-	return true;
+	return fp && READ_ONCE(fp->hlist_array);
 }
 
 static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all)
@@ -1219,7 +1217,7 @@ static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all)
 		fprobe_graph_remove_ips(addrs, count);
 
 	kfree_rcu(hlist_array, rcu);
-	fp->hlist_array = NULL;
+	WRITE_ONCE(fp->hlist_array, NULL);
 	kfree(addrs);
 
 	return 0;
-- 
2.53.0

