Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720804;
	b=yP0uqxqvzVS9e5svW2JqhgC2wXPglC3JHSV9niNyLS/pI7S75tMyyX21kszkVJMJjnuX
	 WMfspV0cnJNx23sgV5U+2bjM9ikfwFg5BoQsMBxly4DImj+x6uINAQ/hMQzHMlL5qxwb0
	 wpCde8YT8c4lMEUY49Y5EOYVHKsgW498enuqhoIcHOrxKUwAJlzZ/Tz1N4Bj6VYaCVAhc
	 qD6MWi24pG9cjz00njRTt6q2e/b3Eki5oTmMn/4GwJ2bcEQ0igJDxLGOgTIs838bjJ/OH
	 1fDSp52kp0bJofDp3heiNd/FW62MXjuBY4X6d4JvnFVd4rV3VeoZcv8J++HB9So/Ipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3aRIq9/erw5X16M4QnaHySf4YDyfQQSGIsp/QYyUuw8=;
	b=Qv/Ar1YPxPjwDYSYYa51lK9/1dMCAGO/YH6ZCm8wSK8pK9fXTKjBWaoyNpikzV7Ym7W8
	 u4F2s4HwAiisrOGoAZS+sx76tEdASfe9EisegZuxV+P/pEYifjTri64NPXYg5WMTSRM3O
	 fLyiMeGtCxf4y89UQivxC2pSsFyyI9W1ijmPCKAcvIpIVcmmU2JnW+Ylq2wcyooMnQeUH
	 h9wKfakwkabETGzUzFFaA0fRtSZxm0HKLvNo3CuQbUMaCvsiz3vIVCniiVEz7oiB5QDmk
	 XaXm2hvXPb68jmXBaFo6AGwVMepFiMaXea9TA/gzLoLhhNat4QvUjB9xurIqlzeFejQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMzGvnbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25EF606A31F;
	Thu, 31 Dec 2026 12:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMzGvnbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880F41F000DA;
	Thu, 31 Dec 2026 12:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720804;
	bh=3aRIq9/erw5X16M4QnaHySf4YDyfQQSGIsp/QYyUuw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GMzGvnbPC9OA/d1HASeqDGg1vGX2wKbL89IAoJGH9Wo5tZVnS+E9uxap6QtONe0pc
	 KwY8nxBk69ZHLrIZiVFWPyDXBtlHxYhb8tvRDOhowT8ZxfQ0kBuQeydsNu7Beiqt4S
	 GQ5s7X0zl2AOUr9PQ52LdJm7PGTduPS5/fUpiMwlshrAK4Oqt4ss4hJR7the5UdJQ0
	 CPrwmgBQXMRyCrSLDcYXw1kYqxmSDYPYSQIhjUMcAWdISkM/m5AnjeO+VxqNRNqVaF
	 AxfMdKUnexrE87qx2CGA0JmqiKcMhOsezJykk1GBfdwNTMd8q2GkEHy/ouBTIlx2HM
	 WViLG0YkjpZxg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 12/26] fprobe: Deduplicate ftrace location addresses on registration
Date: Thu, 31 Dec 2026 21:39:58 +0900
Message-ID: <20261231121228.93954-13-mhiramat@kernel.org>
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

Neither register_fprobe() (when alias symbols resolve to the same
function) nor register_fprobe_ips()/register_fprobe_syms() deduplicated
normalized ftrace_location() addresses. Inserting duplicate nodes into
fprobe_ip_table caused the same fprobe's entry and exit handlers to fire
multiple times per function call, and could abort filter removal on the
registration error rollback path with -ENOENT.

Sort and deduplicate the normalized ftrace_location() addresses in
fprobe_init() before storing hlist_array->size.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index d2ced7ad3657..f0db25f70565 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -942,6 +942,18 @@ static void fprobe_fail_cleanup(struct fprobe *fp)
 	fp->hlist_array = NULL;
 }
 
+static int fprobe_node_addr_cmp(const void *a, const void *b)
+{
+	const struct fprobe_hlist_node *na = a;
+	const struct fprobe_hlist_node *nb = b;
+
+	if (na->addr < nb->addr)
+		return -1;
+	if (na->addr > nb->addr)
+		return 1;
+	return 0;
+}
+
 /* Initialize the fprobe data structure. */
 static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 {
@@ -974,6 +986,21 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 		hlist_array->array[i].addr = addr;
 	}
 
+	/* Deduplicate normalized ftrace locations to avoid duplicate callbacks. */
+	if (num > 1) {
+		int unique = 1;
+
+		sort(hlist_array->array, num, sizeof(hlist_array->array[0]),
+		     fprobe_node_addr_cmp, NULL);
+		for (i = 1; i < num; i++) {
+			if (hlist_array->array[i].addr !=
+			    hlist_array->array[unique - 1].addr)
+				hlist_array->array[unique++].addr =
+					hlist_array->array[i].addr;
+		}
+		hlist_array->size = unique;
+	}
+
 	fp->entry_data_size = size;
 	fp->nmissed = 0;
 	fp->hlist_array = hlist_array;
-- 
2.53.0

