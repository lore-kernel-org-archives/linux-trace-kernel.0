Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563372;
	b=qJrdgLqEH+R9sZKddNWeCkREhoG9l3BD6+Hb09oNwiqIOI13seuPk7XCz5DfRhX7/yJc
	 HuFBIjYtERPBPq4d+lLJy7EdwomF62WXgVmO2IfM9XKhGfQcF0n+JUm5SvvoKVg30EQ9E
	 Kl7m28qTanjYEIUMzH8rcLhPuzfSYCdSv1EHlFwGLJzoWOihIrPWdIc/4bLcr/yr8p0lK
	 wnVSHj7MTyc6HUL2V2J84luMp4eLGlHMLyJIXSZwx01GSE+jAXnEkLDf4bic6al/YIU2C
	 +QEPYXwbVH74AdwQvYnWEtGVB5JS0D26orBFCBxruu/XlGBZsHCxNtcjS2k7qzSMzjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fU3XKZob6vdxMaNxoE7zTUWC20CjlKbJatHqcG/TGkU=;
	b=iaHai1j0QyRBVg5/rhf09f+2/+Wh0hmlpkkuBMNIaLt8MlU4A4BFo3TDcI3cpo2ybBVJ
	 I3ruIzzmtEI4CzcD/UTctocOWpk1E6Q43R4U5aDfLy7nac075q5Ib2tShXE6eOFXrYJCQ
	 6HljCHt/qKwqgKP2E6si0Hki++215nnh9vkfHjiJO3PKfz8SewCFW/8/UzdsSkcYAOvSq
	 eMlpddEJwWWtYxHfk8+RZiJ6CJJkyYthx7B0hg9yLbAnp7vdeXuzYZboGXtTFST+g26jm
	 JRHHSQybTL2ePtqUZNpIpyy/s65+cj7V29qkM3T8tuOPoTxmljSRJ14C/P+EuQv9LzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYrUmL6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2848A606A31F;
	Tue, 29 Dec 2026 16:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYrUmL6a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1411F000E8;
	Tue, 29 Dec 2026 16:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563371;
	bh=fU3XKZob6vdxMaNxoE7zTUWC20CjlKbJatHqcG/TGkU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hYrUmL6aXXl2sgZCAuTv6SKhp7jVHlPg1ANMCvl/O1sumftRmDcT4sGz8dyEYYbdJ
	 kwtSTe7iBTMb9iYA4CATxXcJLQ7gAmVC/MMy5lDDaYLenVBnkWn6x21inL2UvCN8bo
	 4Gwwb+7fqTt+YXFXz/kFYUp1wnYtC17j7Kr+FGaFB+eqHQ4PQh/YW6woIIXw8wp7yC
	 axJHuKWYB3tHSynOe3i92rbfRBx0J/CUdQUBJjQRCIPwJSNKs44xEV64aj1cSCOCuG
	 ucZpxBuCmFDMZ4pd+3HNWtgtcfX+QuPdrhw3HJUi98uV+SzIjvWA9+1X2XwhJC2ldh
	 ZCYqjPeyVqpnQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 09/26] fprobe: Initialize fprobe_ip_table in early_initcall
Date: Wed, 30 Dec 2026 01:56:06 +0900
Message-ID: <20261229155540.78182-10-mhiramat@kernel.org>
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

