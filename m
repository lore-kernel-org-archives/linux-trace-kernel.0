Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644902;
	b=Nzg5B1wHCseT05qAURDGwkwLk3Dr3Xo/opPXY1Q7JxqkqFRODi0TDFRYJ013uCHlc0fF
	 EAeHzbpb0lb3Fe+IB29Jl8Jui/e9iGD3Q7OoVDGVEg4YOYF9dV2KxjSTunMc4Jn9WzHFB
	 1+zFTwLf25HKdWG4Zv19NXAVc+ixr2+FfyLqLyrPicY78wIh5L224ALxU47S2KbHaYQCg
	 Pl36WI8WQIUFRj3+it6kBuS1TEzCOLPwZfLe+lMNh0IxrgUbFJFjtg2tdSL8ClGhVro2s
	 zmdybQwc5hqYWoad+biDkB0KJciFbF4U0AXBSVa7+gor2LQqn3oaFXWjZ6S+VhlguPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tHZmDwNg40/sq7QW82tMl62RXKZ897dcDPU4xvVZiAg=;
	b=0hZX6yzl1UF2Lq7042qqC3Fxa63QPECN6JwkNNZt/nV7IJL7eHLZ6NL+MjTq8WrqSmeh
	 v+mAFNp0oLBuHK6O7bCH11FuKQ1b+Mijhule0mxL45KIldu9+Y6cfFMt8wWjx76ls/Taw
	 G5mE7xGZRaOuM9N09amu4fjOJ3/YyN1N2Pmrb7VE21HL28RIqw6Wxu08kE18Rco67EuNF
	 65H3Uv7IlgfPw5qTdvQCt4GFF/hXLKtlM7f4DbMsqNzFpZ2XgDlSsu50AQS/gRZ92Yvrv
	 avYloIcDqT+Y1br9P0nq/L0Cob7hwLUP5qKG8+qkbdTfkIEmymlGYk7aJcWXQiatWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0bQBlav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8325606A68E;
	Wed, 30 Dec 2026 15:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0bQBlav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27FD1F000D9;
	Wed, 30 Dec 2026 15:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644901;
	bh=tHZmDwNg40/sq7QW82tMl62RXKZ897dcDPU4xvVZiAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g0bQBlavGK7MpdiUnDqUX8qkmZDaBdAMFCKAgfBBJkrckpnCyewXRfyfruf5KzZDu
	 Eo5BtVXDOYiSanAM+rrHpB1WVu2CWf36/w4JTzjOo3eQJyoSZMaJyfqfNGbEYbliae
	 vHnW1BVrIw6p+s29AtukrR9JLD3ek615Vg8JZ9pgSB1CCvRgTGEegy5OuonaMQ39Pv
	 2G1BwjN36OfArkJ+veAIMpI3QzDJKUbLQJ7SPmGCfxVUWiCFpoycOOOilqQi5kbcUM
	 MuW84UA9ijD5TnS4vqunwUHWOzTk/qe3eVMFtt7jYav/qc4rU/SGthB6wVTLxxoNwD
	 OkHjzwKJyfnyA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 02/26] fprobe: Retry get_ips_from_filter() when symbol count grows
Date: Thu, 31 Dec 2026 00:34:57 +0900
Message-ID: <20261230150245.82233-3-mhiramat@kernel.org>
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

register_fprobe() counts matching symbols with get_ips_from_filter(),
allocates addrs[] and mods[] of that size, and runs get_ips_from_filter()
again to populate them. Because filter_match_callback() previously
returned 1 when match->index == match->size while get_ips_from_filter()
only aborted on ret < 0, a module loaded between the two passes caused
module_kallsyms_on_each_symbol() to enter filter_match_callback() with
index == size. The callback then wrote past both arrays and incremented
index past size, overflowing the heap and leaking module references.

Check match->index >= match->size before calling try_module_get() and
writing to the arrays, returning -EAGAIN so get_ips_from_filter() aborts
immediately, and return -E2BIG if the counting pass exceeds match->size.
Split the body into __register_fprobe() and retry in register_fprobe()
up to FPROBE_FILTER_RETRIES times on -EAGAIN.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Cc: stable@vger.kernel.org
Reported-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Closes: https://lore.kernel.org/all/179362071771.29269.16527354623976202893@stu.pku.edu.cn/
Suggested-by: Kees Cook <kees@kernel.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 47 ++++++++++++++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 1e9827c65287..5d7ca66021fc 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -861,6 +861,10 @@ static int filter_match_callback(void *data, const char *name, unsigned long add
 	if (match->addrs) {
 		struct module *mod;
 
+		/* Retry if new symbols appeared since the count pass. */
+		if (match->index >= match->size)
+			return -EAGAIN;
+
 		guard(rcu)();
 		mod = __module_text_address(addr);
 		if (mod && !try_module_get(mod))
@@ -868,9 +872,11 @@ static int filter_match_callback(void *data, const char *name, unsigned long add
 
 		match->mods[match->index] = mod;
 		match->addrs[match->index] = addr;
+	} else if (match->index >= match->size) {
+		return -E2BIG;
 	}
 	match->index++;
-	return match->index == match->size;
+	return 0;
 }
 
 /*
@@ -946,25 +952,15 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 	return 0;
 }
 
-#define FPROBE_IPS_MAX	INT_MAX
+#define FPROBE_IPS_MAX		INT_MAX
+#define FPROBE_FILTER_RETRIES	5
 
 int fprobe_count_ips_from_filter(const char *filter, const char *notfilter)
 {
 	return get_ips_from_filter(filter, notfilter, NULL, NULL, FPROBE_IPS_MAX);
 }
 
-/**
- * register_fprobe() - Register fprobe to ftrace by pattern.
- * @fp: A fprobe data structure to be registered.
- * @filter: A wildcard pattern of probed symbols.
- * @notfilter: A wildcard pattern of NOT probed symbols.
- *
- * Register @fp to ftrace for enabling the probe on the symbols matched to @filter.
- * If @notfilter is not NULL, the symbols matched the @notfilter are not probed.
- *
- * Return 0 if @fp is registered successfully, -errno if not.
- */
-int register_fprobe(struct fprobe *fp, const char *filter, const char *notfilter)
+static int __register_fprobe(struct fprobe *fp, const char *filter, const char *notfilter)
 {
 	unsigned long *addrs __free(kfree) = NULL;
 	struct module **mods __free(kfree) = NULL;
@@ -995,6 +991,29 @@ int register_fprobe(struct fprobe *fp, const char *filter, const char *notfilter
 	}
 	return ret;
 }
+
+/**
+ * register_fprobe() - Register fprobe to ftrace by pattern.
+ * @fp: A fprobe data structure to be registered.
+ * @filter: A wildcard pattern of probed symbols.
+ * @notfilter: A wildcard pattern of NOT probed symbols.
+ *
+ * Register @fp to ftrace for enabling the probe on the symbols matched to @filter.
+ * If @notfilter is not NULL, the symbols matched the @notfilter are not probed.
+ *
+ * Return 0 if @fp is registered successfully, -errno if not.
+ */
+int register_fprobe(struct fprobe *fp, const char *filter, const char *notfilter)
+{
+	int ret, retries;
+
+	for (retries = 0; retries < FPROBE_FILTER_RETRIES; retries++) {
+		ret = __register_fprobe(fp, filter, notfilter);
+		if (ret != -EAGAIN)
+			break;
+	}
+	return ret;
+}
 EXPORT_SYMBOL_GPL(register_fprobe);
 
 static int unregister_fprobe_nolock(struct fprobe *fp);
-- 
2.53.0

