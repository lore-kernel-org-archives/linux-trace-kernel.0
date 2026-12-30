Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644915;
	b=YoyDtkgvDSKGlMYsY2pFg+/uga7tAtll90S4nOMCzGCCOeTWA/Wc/kjk9ogjMswaLSwh
	 LtyiceXDiwbpTqnPk7IbSsEBdmmZbKrfy+DVFbAg5dDnk3nLvc2siX7YxyeIBaoxWznm2
	 QFhTqlWO1kTps5mWYTBCeA0xXTFNOLcJJo2N+UgqQd8jU1l1h6omhCsRAiJlcNJJDQHkk
	 AThcOJoDVfTsfJGTCqA/jluD0mFVZaarIm1d0kiuH0W2dQbKBf4Byu5s0a2jugyfA8J2m
	 cOO8bI7MQCnGhVbsGrPpNq0InNf8vpjwDEeA/YMVxRIRaWkgco1ROo/jmGrDHvThEGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Eka98At6L16Yry426wnPpB0UgpUfOegs7QI1/Kg2pc8=;
	b=nKx25k+q4EnRdxEgb44Nriy2z5n7ZVGXWLd/7p16/D8pC1NNy8FDJ1tn8vYBLRbJ71J3
	 7wYn3400d6sgj8bQBOCNdPXp63PtCXHVdCzL1Hb53NTwDPgvyGSE+rL4aQ1+d0pX7Wy2O
	 mVB2c4BBvAq+T9MXOGsmWtMxxVLeGF8uUiZHGgTO7rqXd6VBDadKTElJPmN62tGrjshr/
	 TfhLuWhbCf0Ltc4+DqhhUeKU9KcJDrBgsUb7Hqu1Dz5BpoGQRE0AxNVYHoG44uZ3eUlMe
	 MNgXglqzqfhLxTVtU7AQpAnBa5Qi6JrcYb/DRSUSOZqrGPidjxa0u4aQKeOW55uHspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCuNlRjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0EB606A698;
	Wed, 30 Dec 2026 15:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCuNlRjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352A71F000DB;
	Wed, 30 Dec 2026 15:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644915;
	bh=Eka98At6L16Yry426wnPpB0UgpUfOegs7QI1/Kg2pc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DCuNlRjMEBd/RrtOqf9jPDylSK/aaycHA/r4DGSVGAdHJVarz5KCjQU2rGryOrL0h
	 7ubOs1fcFYB1hBrz9b4TheeJQF3m6dxTabeOe08DXQ5qNrzXDmslpumyhA0DPWfgtX
	 y68cHR+ThVCsWuH4Q1cxjWCiCJxz/x47fNgJtInHMkZtJJ8yzVqCoEfg2t4ilczAEk
	 6GDDXu+Lfqyeh6/21KAJZYOiM9XnPanOBRyPNNcg63phzgwNEVuQj91GRMnqRUe/I9
	 nFXZiAIngXQcLbugk8qqZIGD2bHSPLLNFc8dE6lmLP/9maLGv1vI3dH9C7paMt4XzL
	 8H5v/M4SbZ3Xw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 04/26] fprobe: Skip already-removed nodes in unregister_fprobe_nolock()
Date: Thu, 31 Dec 2026 00:35:10 +0900
Message-ID: <20261230150245.82233-5-mhiramat@kernel.org>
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

ftrace_set_filter_ips(..., remove=1, reset=0) aborts the entire filter
hash update with -EINVAL if any IP in the array no longer resolves via
ftrace_location(). Previously, unregister_fprobe_nolock() added every IP
in hlist_array to the removal array even if its node had already been
removed during an earlier module unload, causing the stale module IP to
abort filter removal for all remaining core-kernel IPs of that fprobe.

Have delete_fprobe_node() return whether the node was actually removed
and skip already-removed nodes in unregister_fprobe_nolock() on normal
unregistration, while still removing all IPs on partial registration
error rollback.

Fixes: a3dc2983ca7b ("tracing: fprobe: Cleanup fprobe hash when module unloading")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 47 ++++++++++++++++++++++++++-----------------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 3acd33e8f9e8..a499577e8a05 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -439,20 +439,22 @@ static int insert_fprobe_node(struct fprobe_hlist_node *node, struct fprobe *fp)
 	return ret;
 }
 
-static void delete_fprobe_node(struct fprobe_hlist_node *node)
+static bool delete_fprobe_node(struct fprobe_hlist_node *node)
 {
 	struct fprobe *fp;
 
 	lockdep_assert_held(&fprobe_mutex);
 
 	fp = READ_ONCE(node->fp);
-	if (fp) {
-		if (fprobe_is_ftrace(fp))
-			nr_ftrace_fprobes--;
-		else
-			nr_fgraph_fprobes--;
-	}
+	if (!fp)
+		return false;
+
+	if (fprobe_is_ftrace(fp))
+		nr_ftrace_fprobes--;
+	else
+		nr_fgraph_fprobes--;
 	__delete_fprobe_node(node);
+	return true;
 }
 
 static bool fprobe_exists_on_hash(unsigned long ip, bool ftrace)
@@ -509,16 +511,19 @@ static int insert_fprobe_node(struct fprobe_hlist_node *node, struct fprobe *fp)
 	return ret;
 }
 
-static void delete_fprobe_node(struct fprobe_hlist_node *node)
+static bool delete_fprobe_node(struct fprobe_hlist_node *node)
 {
 	struct fprobe *fp;
 
 	lockdep_assert_held(&fprobe_mutex);
 
 	fp = READ_ONCE(node->fp);
-	if (fp)
-		nr_fgraph_fprobes--;
+	if (!fp)
+		return false;
+
+	nr_fgraph_fprobes--;
 	__delete_fprobe_node(node);
+	return true;
 }
 
 static bool fprobe_exists_on_hash(unsigned long ip, bool ftrace __maybe_unused)
@@ -1018,7 +1023,7 @@ int register_fprobe(struct fprobe *fp, const char *filter, const char *notfilter
 }
 EXPORT_SYMBOL_GPL(register_fprobe);
 
-static int unregister_fprobe_nolock(struct fprobe *fp);
+static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all);
 
 /**
  * register_fprobe_ips() - Register fprobe to ftrace by address.
@@ -1066,7 +1071,7 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
 		ret = insert_fprobe_node(&hlist_array->array[i], fp);
 
 	if (ret) {
-		unregister_fprobe_nolock(fp);
+		unregister_fprobe_nolock(fp, true);
 		/* In error case, wait for clean up safely. */
 		synchronize_rcu();
 	}
@@ -1113,7 +1118,7 @@ bool fprobe_is_registered(struct fprobe *fp)
 	return true;
 }
 
-static int unregister_fprobe_nolock(struct fprobe *fp)
+static int unregister_fprobe_nolock(struct fprobe *fp, bool remove_all)
 {
 	struct fprobe_hlist *hlist_array = fp->hlist_array;
 	unsigned long *addrs = NULL;
@@ -1129,12 +1134,18 @@ static int unregister_fprobe_nolock(struct fprobe *fp)
 	if (!addrs)
 		pr_warn("Failed to allocate working array. ftrace_ops may not sync.\n");
 
-	/* Remove non-synonim ips from table and hash */
+	/* Remove non-synonym ips from table and hash */
 	count = 0;
 	for (i = 0; i < hlist_array->size; i++) {
-		delete_fprobe_node(&hlist_array->array[i]);
-		if (addrs && !fprobe_exists_on_hash(hlist_array->array[i].addr,
-						    fprobe_is_ftrace(fp)))
+		bool deleted = delete_fprobe_node(&hlist_array->array[i]);
+
+		/*
+		 * Skip nodes already removed on module unload so stale IPs do
+		 * not abort ftrace_set_filter_ips() for live kernel IPs.
+		 */
+		if ((deleted || remove_all) && addrs &&
+		    !fprobe_exists_on_hash(hlist_array->array[i].addr,
+					   fprobe_is_ftrace(fp)))
 			addrs[count++] = hlist_array->array[i].addr;
 	}
 	del_fprobe_hash(fp);
@@ -1166,7 +1177,7 @@ int unregister_fprobe_async(struct fprobe *fp)
 	if (!fp || !fprobe_registered(fp))
 		return -EINVAL;
 
-	return unregister_fprobe_nolock(fp);
+	return unregister_fprobe_nolock(fp, false);
 }
 
 /**
-- 
2.53.0

