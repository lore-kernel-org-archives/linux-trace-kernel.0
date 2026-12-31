Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720709;
	b=3QsKN4ZcP2S6dabOkvacRFJZAZk2piBqR51EOFCO5bdMuVgsUrwktLF1xiWh4wW3wU2e
	 L29pAWHgSlMXvyYMpCEfyOfKjPxiHULzi4fnJAxDCsQwvu7i0AqCIZYVkzccSiD/brdgA
	 DsypCWoYU/540aPQg2+qmV4khfebG0mtqdugAZ4kS4/Of2cdHy4Rta6sfYIKOlv3rzsZ8
	 ysAFlwqcjgjFuNXA0lx3i4WtfkmLYI2ftbLH/sptDu6F0aVyQ5fO7lve5dUaroLph1ltj
	 Z0vLCRthM4PkczJV0JUP9BSPgr9vgAS9fbpNn5Zu6ruPRi5C2BbdPH+O52/7ecO0lqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tRJoViK3crlhx4EiVEmWfvHNf1ee3ecOm8TK5GXqgUs=;
	b=zjLyvATpts7Sgk8MShjf4NXme7U/97XwIXas8kMCGxDot1sQJWOiAlfkv1LXpe+moFM8
	 /m9gd8Hz46mmS+iztj6P6GTN70Y0g5lD+n/3J7JmJXsip6lOz/QxOHOqd/8Ty3sxhkxVl
	 FoXyRYWSOZEdQpT0sK00cwBWvAkypxnb8TUeU1L7JWNOuGu738kjVvFfv1m9t+gxWwtPp
	 n/awzfxdy8yqAd2z6vZ6TwtxmAbPvthUNhcq0GOnraYlVDwsDG8JhK+8ZBFcbab8CPBm+
	 shuP9Y+8Lf2YoKl7YcHufukEWwtBkAaZFSrSgimP5U+bCWE2bfiIKRnr5Lkwn4dCdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRxft2R7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D51F606A31F;
	Thu, 31 Dec 2026 12:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRxft2R7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4201F000DB;
	Thu, 31 Dec 2026 12:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720708;
	bh=tRJoViK3crlhx4EiVEmWfvHNf1ee3ecOm8TK5GXqgUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oRxft2R7B8XhpGCHLs9CGVZaGEdgny+QtZizKg+lI9YnSLuz0XRLJ9mnqZym/PzkT
	 MBFkWtoKPi10+ZCOSZHbszHR9kvkX+A0GjCcc0X8FJsROs+9z/drz050NUe6ufCjZg
	 /UFmHYmZBCoTq6xZTXGA94uzI0L8LJbgdGv7beFI4eMGzNUbJmm63lfSH0gErDKT4y
	 M3kO99WqjArxyjMvdJ7lvUZYGSqt6j+HPEm4PwxlhrIrQVOnRci2ht+BNMu4vRzIft
	 8GVoiPLzNRpIjrwn06iT/vtwUWPMl1nPKiIzrB4CFnTRZaD+Y0mL5LxnMVxSbwss9b
	 XrnaymXx93Y9Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 03/26] fprobe: Separate ftrace and fgraph IP lists on module unload
Date: Thu, 31 Dec 2026 21:38:23 +0900
Message-ID: <20261231121228.93954-4-mhiramat@kernel.org>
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

ftrace_set_filter_ips(..., remove=1, reset=0) aborts the entire filter
hash update with -ENOENT if any single IP in the array is missing from
the target ftrace_ops filter hash. fprobe_module_callback() collected
both entry-only (ftrace) and exit-handler (fgraph) module IPs into one
list and passed it to both ops, so when probes remained active elsewhere,
any IP belonging to only one ops aborted removal on the other ops and
left stale module IPs in the filter hash.

Track ftrace and fgraph IPs in separate lists in fprobe_module_callback()
and call fprobe_graph_remove_ips() and fprobe_ftrace_remove_ips()
separately.

Fixes: 2c67dc457bc6 ("tracing: fprobe: optimization for entry only case")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 64 ++++++++++++++++++++++---------------------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 5d7ca66021fc..3acd33e8f9e8 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -480,14 +480,6 @@ static bool fprobe_exists_on_hash(unsigned long ip, bool ftrace)
 
 	return false;
 }
-
-#ifdef CONFIG_MODULES
-static void fprobe_remove_ips(unsigned long *ips, unsigned int cnt)
-{
-	fprobe_graph_remove_ips(ips, cnt);
-	fprobe_ftrace_remove_ips(ips, cnt);
-}
-#endif
 #else
 static int fprobe_ftrace_add_ips(unsigned long *addrs, int num)
 {
@@ -551,16 +543,6 @@ static bool fprobe_exists_on_hash(unsigned long ip, bool ftrace __maybe_unused)
 
 	return false;
 }
-
-#ifdef CONFIG_MODULES
-static void fprobe_remove_ips(unsigned long *ips, unsigned int cnt)
-{
-	if (!nr_fgraph_fprobes)
-		__fprobe_graph_unregister();
-	else if (cnt)
-		ftrace_set_filter_ips(&fprobe_graph_ops.ops, ips, cnt, 1, 0);
-}
-#endif
 #endif /* !CONFIG_DYNAMIC_FTRACE_WITH_ARGS && !CONFIG_DYNAMIC_FTRACE_WITH_REGS */
 
 /* fgraph_ops callback, this processes fprobes which have exit_handler. */
@@ -717,22 +699,34 @@ struct fprobe_addr_list {
 };
 
 static int fprobe_remove_node_in_module(struct module *mod, struct fprobe_hlist_node *node,
-					 struct fprobe_addr_list *alist)
+					struct fprobe_addr_list *ftrace_alist,
+					struct fprobe_addr_list *fgraph_alist)
 {
+	struct fprobe_addr_list *alist;
+	struct fprobe *fp;
+	bool is_ftrace;
+
 	lockdep_assert_in_rcu_read_lock();
 
 	if (!within_module(node->addr, mod))
 		return 0;
 
+	fp = READ_ONCE(node->fp);
+	if (!fp)
+		return 0;
+
+	is_ftrace = fprobe_is_ftrace(fp);
 	delete_fprobe_node(node);
+
+	alist = is_ftrace ? ftrace_alist : fgraph_alist;
 	/* If no address list is available, we can't track this address. */
 	if (!alist->addrs)
 		return 0;
 	/*
-	 * Don't care the type here, because all fprobes on the same
-	 * address must be removed eventually.
+	 * Track ftrace and fgraph IPs separately because ftrace_set_filter_ips()
+	 * aborts the entire update if any IP is missing from the target hash.
 	 */
-	if (!rhltable_lookup(&fprobe_ip_table, &node->addr, fprobe_rht_params)) {
+	if (!fprobe_exists_on_hash(node->addr, is_ftrace)) {
 		alist->addrs[alist->index++] = node->addr;
 		if (alist->index == alist->size)
 			return -ENOSPC;
@@ -745,7 +739,9 @@ static int fprobe_remove_node_in_module(struct module *mod, struct fprobe_hlist_
 static int fprobe_module_callback(struct notifier_block *nb,
 				  unsigned long val, void *data)
 {
-	struct fprobe_addr_list alist = {.size = FPROBE_IPS_BATCH_INIT};
+	struct fprobe_addr_list ftrace_alist = {.size = FPROBE_IPS_BATCH_INIT};
+	struct fprobe_addr_list fgraph_alist = {.size = FPROBE_IPS_BATCH_INIT};
+	unsigned long *addrs __free(kfree) = NULL;
 	struct fprobe_hlist_node *node;
 	struct rhashtable_iter iter;
 	struct module *mod = data;
@@ -754,26 +750,33 @@ static int fprobe_module_callback(struct notifier_block *nb,
 	if (val != MODULE_STATE_GOING)
 		return NOTIFY_DONE;
 
-	alist.addrs = kzalloc_objs(*alist.addrs, alist.size);
+	addrs = kzalloc_objs(*addrs, FPROBE_IPS_BATCH_INIT * 2);
+	if (addrs) {
+		fgraph_alist.addrs = addrs;
+		ftrace_alist.addrs = addrs + FPROBE_IPS_BATCH_INIT;
+	}
 	/*
 	 * If failed to alloc memory, ftrace_ops will not be able to remove ips from
 	 * hash, but we can still remove nodes from fprobe_ip_table, so we can avoid
 	 * the potential wrong callback. So just print a warning here and try to
 	 * continue without address list.
 	 */
-	WARN_ONCE(!alist.addrs,
+	WARN_ONCE(!addrs,
 		"Failed to allocate memory for fprobe_addr_list, ftrace_ops will not be updated");
 
 	mutex_lock(&fprobe_mutex);
 again:
 	retry = false;
-	alist.index = 0;
+	fgraph_alist.index = 0;
+	ftrace_alist.index = 0;
 	rhltable_walk_enter(&fprobe_ip_table, &iter);
 	do {
 		rhashtable_walk_start(&iter);
 
 		while ((node = rhashtable_walk_next(&iter)) && !IS_ERR(node))
-			if (fprobe_remove_node_in_module(mod, node, &alist) < 0) {
+			if (fprobe_remove_node_in_module(mod, node,
+							 &ftrace_alist,
+							 &fgraph_alist) < 0) {
 				retry = true;
 				break;
 			}
@@ -781,8 +784,9 @@ static int fprobe_module_callback(struct notifier_block *nb,
 		rhashtable_walk_stop(&iter);
 	} while (node == ERR_PTR(-EAGAIN) && !retry);
 	rhashtable_walk_exit(&iter);
-	/* Remove any ips from hash table(s) */
-	fprobe_remove_ips(alist.addrs, alist.index);
+	/* Remove each ops's ips separately from its ftrace filter hash. */
+	fprobe_graph_remove_ips(fgraph_alist.addrs, fgraph_alist.index);
+	fprobe_ftrace_remove_ips(ftrace_alist.addrs, ftrace_alist.index);
 	/*
 	 * If we break rhashtable walk loop except for -EAGAIN, we need
 	 * to restart looping from start for safety. Anyway, this is
@@ -793,8 +797,6 @@ static int fprobe_module_callback(struct notifier_block *nb,
 
 	mutex_unlock(&fprobe_mutex);
 
-	kfree(alist.addrs);
-
 	return NOTIFY_DONE;
 }
 
-- 
2.53.0

