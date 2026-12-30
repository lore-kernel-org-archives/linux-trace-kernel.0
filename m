Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644950;
	b=WtI2WGXi6NIk6GkcRLEEGKow3UISbJzpX6kHOuLa+HStXnDaWK/+43dhIaaD6byYbNRw
	 pKSF1AsTgxfq9vfn4ZidqHjo9jVYmEF1ZvKKIKL2wBPqh6FXLf7xYUWWVMr60AWhHeVMD
	 J6Naa/mJeOuG7dChV4wOXL3M+nn5qnF0zkePOsjHT6Eo0EN61+hsM23+69SdnF3N+pslX
	 H8oSYAaCHr8C1fAG3jCyLKkTHedSX6/XCVKQw1OjwxgyXMQ0ugpOd7d+yl5l1s8uMv+bk
	 RgPOmVeiogBOSas2/bBzFtKSVK52aKgP103zwhfuyq13QiWz1WcQdYa9GpKFg0tdjow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fU3XKZob6vdxMaNxoE7zTUWC20CjlKbJatHqcG/TGkU=;
	b=wbutC/OD4rrDN9DBKF8s0W+97p1XBwBrgd9WhQyMJv2QqRi8TeGUlFmjWQ7HoknhD8ns
	 +eRjGqGgd0EjcfPjqgbpy8LsR9GBeSUb8jAspC2pubd5uLF4yXiY7Mbs7WStoiXPOrOE1
	 2uDuEp4XmQdawCvxgbnU7ufK+Ouj+u6kzPCguIS0UzNwpvKk8L3C6z6GXGpu8BSqqjDoM
	 oGy0C7kSEWTp8RHI3Vb6zIs7cURSLt+liLzL2nZmLLZDLApAmv/gcmQcv5gWvJhj9jqQs
	 OKwc1xhG0VN/XLDzJhemxn6ZQ58A7zE8Ipu47DNAAVy+J/zBP/pJHMKkCl6aIdq2gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+puYlj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D72606A31F;
	Wed, 30 Dec 2026 15:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+puYlj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF621F000DB;
	Wed, 30 Dec 2026 15:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644949;
	bh=fU3XKZob6vdxMaNxoE7zTUWC20CjlKbJatHqcG/TGkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B+puYlj6loBy77ue+YV9JDWfyQLkYBSzv29RDsQjzUs+2ZAkw1ZdeDLLCo6yEsG9z
	 c0lOPQqemilJY9wiNwSAnAvTYoupdHoSsfREMKtYFLXGN0sr5DjH7Mi70MSXVdcuJD
	 6ycPaaykFSD33iXMxCCPT8pZCkjTR00THPS+BgNJPJEvMztoUIJKKbc1ZU55M4jNsK
	 U9zV2kRqrwuU7aVtd4XD/AWupfCKo+Xw4FTrsKDDg7UV50lC8Px4yiFiqrwF3r9trf
	 3C6dCvvUa8yGHHk9rUuN2fpJvpSepIexOQK9T9/ovErWgG3pmncRiZEsgl3eu4nAuu
	 /XSYAAi5VfweA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 09/26] fprobe: Initialize fprobe_ip_table in early_initcall
Date: Thu, 31 Dec 2026 00:35:45 +0900
Message-ID: <20261230150245.82233-10-mhiramat@kernel.org>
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

fprobe_module_nb was registered in early_initcall() while
fprobe_ip_table was initialized later in core_initcall() without
checking the return value of rhltable_init(). Any registration running
earlier in core_initcall (or if rhltable_init() fails) would dereference
an uninitialized rhltable.

Combine table initialization and module notifier registration into a
single early_initcall(), check rhltable_init() errors, and guard
register_fprobe_ips() with an initialized flag.

Fixes: 0de4c70d04a4 ("tracing: fprobe: use rhltable for fprobe_ip_table")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index f050dbd60557..d6bf0a78f415 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -44,6 +44,7 @@
  */
 static struct hlist_head fprobe_table[FPROBE_TABLE_SIZE];
 static struct rhltable fprobe_ip_table;
+static bool fprobe_initialized;
 static DEFINE_MUTEX(fprobe_mutex);
 static struct fgraph_ops fprobe_graph_ops;
 
@@ -831,12 +832,6 @@ static struct notifier_block fprobe_module_nb = {
 	.notifier_call = fprobe_module_callback,
 	.priority = 0,
 };
-
-static int __init init_fprobe_module(void)
-{
-	return register_module_notifier(&fprobe_module_nb);
-}
-early_initcall(init_fprobe_module);
 #endif
 
 static int symbols_cmp(const void *a, const void *b)
@@ -1065,6 +1060,9 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
 	struct fprobe_hlist *hlist_array;
 	int ret, i;
 
+	if (!fprobe_initialized)
+		return -ENODEV;
+
 	guard(mutex)(&fprobe_mutex);
 
 	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
@@ -1223,7 +1221,21 @@ EXPORT_SYMBOL_GPL(unregister_fprobe);
 
 static int __init fprobe_initcall(void)
 {
-	rhltable_init(&fprobe_ip_table, &fprobe_rht_params);
+	int ret;
+
+	ret = rhltable_init(&fprobe_ip_table, &fprobe_rht_params);
+	if (ret)
+		return ret;
+
+#ifdef CONFIG_MODULES
+	ret = register_module_notifier(&fprobe_module_nb);
+	if (ret) {
+		rhltable_destroy(&fprobe_ip_table);
+		return ret;
+	}
+#endif
+
+	fprobe_initialized = true;
 	return 0;
 }
-core_initcall(fprobe_initcall);
+early_initcall(fprobe_initcall);
-- 
2.53.0

