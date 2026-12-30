Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644970;
	b=FEllXkvBsfZkUakmgdpOXXI4sBoeRGfSVsMNCiHZpCnRGZ4DhNURHMvaVJ1ZWt5v43CD
	 +3r14C0w2/LQJUXA9xgmqeUr/3qTYdaeWVzd8ir+xD5wj4SYOszq7zUVRpmOnFqMjg+dm
	 nf73SiobEMnNMe/01znFeKRrxn2EdJQiacm+utC2LxqjhqiLbiprqNBmaXnXBdGY8YwR1
	 GcUZOV3n3bE7/OePivkuRJ3jnAbo9GWXrofRRSmLEgzLJUNaUsPCqWWG4g4PDfjkojIcD
	 q2PKv3Cu57mm4F6KhZjJW3swKY0WwmWBoBs49CMTIYREOBldrzVK2ktR5LUMBpokOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3W+sWLsMG8YitaS2jVqkZo7Ykne1PLbVvIlj+Mo2zUw=;
	b=uQnmU8CRdfiO9cFCqbxHXfY3LgkqZtGYJ6bJRvVU+5v7d9XaPPf9dsOF0bMhjnshq/UZ
	 FgeAtRxhFyXKBay9LQ17y8GgbTWd6+me6NwK2AdvjqmaY5fAEKW5yTq83siattBdRkPOe
	 9ftC8+PHhb5exXzGxjbMZc413SV/ye0Al6mPCQGVPzgw6zaqjDst+/6ih5tq9JBiyKOf4
	 R4Ba47XhyhZxZ6rBacWm5TyyNUroQs8sLqR5l2Ql1ra3mWxe/Je+ICcazJvMM61o31EMt
	 n9qvdeMWsNYeJgDn4KzHb8b7WZPX3VoPk5ScInbItRRuVusELQwd2y+Sgbb9N17eazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw5HTn6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1696F606A68B;
	Wed, 30 Dec 2026 15:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw5HTn6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96C01F000D9;
	Wed, 30 Dec 2026 15:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644969;
	bh=3W+sWLsMG8YitaS2jVqkZo7Ykne1PLbVvIlj+Mo2zUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pw5HTn6d0VH2zrolDmqgeQBNiDyyxc0nGldvuC/gngsKwRRVHsF864Qz5FmHl8Jws
	 R/czXO9lU8sPxcjwZqQiesYoGCYcqhho7Ika5csqFg4oM56niUl6bxkO6h16qFm05R
	 ATEt8XMzmp+8ZG7b3qDUD4UOEuWlxnQb8QRLJfbQlGI+LsKm0sMB0Pbh2B+mbNAatC
	 ipCXiSnfO2EdHOTPxukbjQMIu75/O7WMp33o/KjhHeJ+vqq2lFXCbttEN7vdYoyL/9
	 MLo15c7mblwKxBWKwtkbtHNdm5jC3Ip2/hEp+gCVHSDRGPMFzf2LCeYtLzlAL4F3Ee
	 SiLEMR1q8/bZg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 12/26] fprobe: Deduplicate ftrace location addresses on registration
Date: Thu, 31 Dec 2026 00:36:05 +0900
Message-ID: <20261230150245.82233-13-mhiramat@kernel.org>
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
index 51c92cecb59d..29b1780719eb 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -941,6 +941,18 @@ static void fprobe_fail_cleanup(struct fprobe *fp)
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
@@ -973,6 +985,21 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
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

