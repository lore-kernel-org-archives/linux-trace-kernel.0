Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720701;
	b=fIcOpCiO7FKxPF3DY8R1kbK+0gAoC2d6ajeav05Q6eKSgorPhG21VLGLY+TS5G68Yb8D
	 CU67/C/ezwza1hfBNWnPUA7bx4KMoGOHbo0VV3zYldwbcBZO2y5J0n0BlcjY29Rw+x97n
	 EcGl1X+UxpoDPnJg/Sm51LzQ4O7loheJACuYnu5VXu57gW5HFw4JyGVQFecrlJJMf8R98
	 B5e87VdR6xjqD/f/DTsBadQzK8DyIryRHrK0iZjdcBWAlzwfDt5v/kFXys3Ff75BthG07
	 IBH0/01Vx67DEXGEKF0GQyCxqajrkOXbB41rvxrjoX+RZAbDpH0Crmtnt8hL8LRD5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tHZmDwNg40/sq7QW82tMl62RXKZ897dcDPU4xvVZiAg=;
	b=Q+TXY9HHYHmP+N6vsM2rm7E1GSiRt7M92ilchbwEXgKazP97zxZWpWk96bbaVVr+LiAK
	 F39ct4/DC8BLazujsiIRRCzPFgas7pQuQ1mDx+QMh12dGHqZoaTvTHBt2QgieehVzqizx
	 AKm08h97yXdmWKgMfTP73Ggu3iEtWS0dNIvwhzwujW3sh5tNVWyO/jbHQGYiRSeaaaW1i
	 9YnWMGoRcIKxYcKiBa5lbo0B9BiU2Ag5b9eIqd9BftS03AyeM72WjSFw5hJuoOQsmtoGp
	 7O+oyH2ZU1M/c6C4E8yfzsTuGwmvnVleRm7bIHO8c2roH8UdbQMJwYX5Otl4SMsfaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkbKOP+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71ADD606A31F;
	Thu, 31 Dec 2026 12:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkbKOP+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509361F000DA;
	Thu, 31 Dec 2026 12:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720701;
	bh=tHZmDwNg40/sq7QW82tMl62RXKZ897dcDPU4xvVZiAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lkbKOP+Gm6cNhTn8UJsMKBMXVcLEenOug/N9zg1ZKsRixksUEOAp0Kt70Ms5yTwZE
	 66bauWVX0PH8N2QKjbyqGnrmJCBXHuKgWmR5K9Qy42iVUsR6PPSL8WU/ExsdXjbKJm
	 ayxN98NLpMStyhwO8S2/hXcKx4//4pXR4yzvUC1YLS8WL9SuHpxVpQ0ojJM9kISedc
	 MsQ+RmMk+VftnIHODDcQh9mex0agela2xktowzJO9NncOHDYzAwXKwdfRcag3uJ9/0
	 reLKHtxf4FqFI2OwFa2PwCPo3BhVe1ttptEtZVCFBoaVLv41KHrRkVuUVIeW7Zbs6c
	 MDwSn/qNYP3zw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 02/26] fprobe: Retry get_ips_from_filter() when symbol count grows
Date: Thu, 31 Dec 2026 21:38:15 +0900
Message-ID: <20261231121228.93954-3-mhiramat@kernel.org>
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

