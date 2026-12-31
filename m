Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720764;
	b=eThf3BUB1zDYed5wKfW7JzMuq6Dg1NVbZlq97nmtajLNTzTX9SRrYUhEBKpeH6hh8PiL
	 DyTcXiu+R0O7HrhAwv7qMKMJidRUKfJ3iRQhwd5vkhlpQmLMUAIBttjUdZNy+5Dg0hWyZ
	 sBorXeJ9PuqeS4mhMVBgRebiB3G9R8O/kUwQTjM8AUEX6FXMGYmEKLoz3Hv04fCyKkQf7
	 2qfJaOz81HOxMaDL56yaB86LlKtoepfl63rezWGVzabPDTPJL4S9SAw7aeUs9kHncd3yn
	 eT7ocJO9AagPhn2h5jEljliC+N4ZPEPUacMxUxsMN/Bw90zQysJOX65rNZdQaz8NdMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6Qip0Fr2kJs/kPb94tI2K9XOecyuCElXqhPgf7TgPDE=;
	b=THwPRau8noF1jytKjmoHRaAaaYuv/jW1Y/uor6X4Lw4dt9X0Tm58xZzk2XEkVLqzybKA
	 NROPfpmJhdrjcRm6lMlr9/1McLs0RRZnjPDRBvaNvmS8WyrpoIspEOKBm89faXOtQNxld
	 7uNy+Qoyxyz/gop6KCEyJEdNEXmhZlUdts3ADYF4rBvffDnaYsUNpMSgAsSz87fTRDmrq
	 2SGfkUtkn4NXDrS3fiQEdzYehnEI9JW0nnD6ApI9DHomR8jcYFqubuHa2Ky8eOfY235kC
	 P9dEcH0nYTaXsXKAzAxHHRq7sWRAahj2dzXNTgyV+Ul7k9DsfM8wCL6hgH9Ggdvo0bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6h3y6Ox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7433606A686;
	Thu, 31 Dec 2026 12:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6h3y6Ox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA881F000DA;
	Thu, 31 Dec 2026 12:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720764;
	bh=6Qip0Fr2kJs/kPb94tI2K9XOecyuCElXqhPgf7TgPDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W6h3y6OxWJ1khgjzaAeSiEmiKqwJL3Yj24Z/5xM5LX+CZf1XxvC+6bTS2WPKSKkw5
	 UIiNn0N0AgWaj9VPs123rq3TmePB29ndwz68WYospUMArgDPDZ/TOmaPfLoZtiFVdy
	 DM1sAmtE81bs3KMohV6k5bOjdt+lx04tSFRYMhhOxVHiUXKEYxmsfh9aK/6sl6SQ0z
	 gajjaGhppklstm6G2BdyPFegaKNWqGIUelDulCyPoc11EyAplHTP5xLKHADOXpMmC/
	 UIUa/+ITWRU1+Mip5F8HIAo3lTCEhOkjVfO9VnHfXTMbWqJUX19ZxF876mfVZ24VWA
	 W+dqFjs/k5ZZQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 09/26] fprobe: Initialize fprobe_ip_table in early_initcall
Date: Thu, 31 Dec 2026 21:39:17 +0900
Message-ID: <20261231121228.93954-10-mhiramat@kernel.org>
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
index ca3235047d4e..d84bfefff8b3 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -44,6 +44,7 @@
  */
 static struct hlist_head fprobe_table[FPROBE_TABLE_SIZE];
 static struct rhltable fprobe_ip_table;
+static bool fprobe_initialized;
 static DEFINE_MUTEX(fprobe_mutex);
 static struct fgraph_ops fprobe_graph_ops;
 
@@ -832,12 +833,6 @@ static struct notifier_block fprobe_module_nb = {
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
@@ -1066,6 +1061,9 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
 	struct fprobe_hlist *hlist_array;
 	int ret, i;
 
+	if (!fprobe_initialized)
+		return -ENODEV;
+
 	guard(mutex)(&fprobe_mutex);
 
 	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
@@ -1224,7 +1222,21 @@ EXPORT_SYMBOL_GPL(unregister_fprobe);
 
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

