Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720868;
	b=hBePwY28VbVBbLazgHNoSLVbtulmjwX/68JWxcDTD2dm5x0O7MPet0R4l43x7YrrRSj9
	 QFnFO/FfGm/EhRipjPrdAafYQWB3WLfwSoNUYvhqh/zdPzKEQhoYC879pZ2yMJ+mZtAoO
	 aKCDzRDAZQbUcPiK1ampkGu9dLcDQk2HU2dBbG/6z+a3f9PXKEdSog0lYTGnQ7VuEWDxY
	 tPubnDXX3DmD2Ll4hoPWmlcTy2RXQoV5drOPdNV8dDe8gi8wtOY4iD4qVxfUjz3BJkm+T
	 QFDeysOJWz7k13a1ASsXHg262aIQ/Qg3b1fnkfx2wccEdYCdiQB6dF1i2wqKX5Y6B1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EPdI/zA6jIMPdJnPCsRKFL2tHtJRY4pRoLD7n4T2isg=;
	b=v2AcX3xFP4N94jTWWjLKKN/nZee0RXXP6zRr1cJRHl2Nwg363WEKMmk9PRbSgmLz0XtO
	 eOn0UrZO6DNmkSzGAC7CCVVWoIml5/8L3WKEF1zY5Pr+EcAXOSQlBRg3KX4Pd/2PECP36
	 SGD9fS/s+Okb0DSOywc84N4mN60VUqOlmuokLkB1zXE1gHMvAuUqpz4/gYZShe3bpDu6B
	 KDVCUOmsfdlYyf7T9pcAG30MQDHKgRAYMuZw7pKbzISQ9oRkV1WV3ZzwrSfPSNAUWhk9U
	 4JkRM6vGsWslcGHIk5YyuMashsNIF6nCwHSFSMw91CGvc7U/mAnU/2+b61fhb5wdHXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUMuwLT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC63606A31F;
	Thu, 31 Dec 2026 12:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUMuwLT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA611F000DE;
	Thu, 31 Dec 2026 12:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720868;
	bh=EPdI/zA6jIMPdJnPCsRKFL2tHtJRY4pRoLD7n4T2isg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZUMuwLT6+sAwF6EyF2hBm4f5+waAbTl+6XUmy48wHiwsvhz2Z4r+7kDZgt1GP9UWq
	 UCsm9doVanar3H4QMP6xepP6UDZcoociaht2XOGJzcmWoqshMhS/9EpcDvSWzOsa2W
	 0FpyMc8yo7JaD2Qlta9jm6wtSuppVoxIAQkFGoEisbp2gh69oH7Ba1MOHFdBa8mWXa
	 c91YvpPywHoCBTOm0TSrOAF+zITQLR/ItwEnbXxaM0T02irUfW6WdZQAoQMP27dzu1
	 t26Cp81cKwpjD3CuxsqiHq4/1j1Ac/YvTFKBk2iST5qWEITCgIgHunzHSNESPi70/+
	 sOKc0T5oHCrRg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 19/26] fprobe: Annotate concurrent accesses to fp->hlist_array
Date: Thu, 31 Dec 2026 21:41:02 +0900
Message-ID: <20261231121228.93954-20-mhiramat@kernel.org>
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
index 4f39a14f19f3..0d5559719cd0 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -947,7 +947,7 @@ static int get_ips_from_filter(const char *filter, const char *notfilter,
 static void fprobe_fail_cleanup(struct fprobe *fp)
 {
 	kfree(fp->hlist_array);
-	fp->hlist_array = NULL;
+	WRITE_ONCE(fp->hlist_array, NULL);
 }
 
 static int fprobe_node_addr_cmp(const void *a, const void *b)
@@ -1011,7 +1011,7 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 
 	fp->entry_data_size = size;
 	WRITE_ONCE(fp->nmissed, 0);
-	fp->hlist_array = hlist_array;
+	WRITE_ONCE(fp->hlist_array, hlist_array);
 	return 0;
 }
 
@@ -1221,9 +1221,7 @@ EXPORT_SYMBOL_GPL(register_fprobe_syms);
 
 bool fprobe_is_registered(struct fprobe *fp)
 {
-	if (!fp || !fp->hlist_array)
-		return false;
-	return true;
+	return fp && READ_ONCE(fp->hlist_array);
 }
 
 static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all)
@@ -1264,7 +1262,7 @@ static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all)
 		fprobe_graph_remove_ips(addrs, count);
 
 	kfree_rcu(hlist_array, rcu);
-	fp->hlist_array = NULL;
+	WRITE_ONCE(fp->hlist_array, NULL);
 	kfree(addrs);
 
 	return 0;
-- 
2.53.0

