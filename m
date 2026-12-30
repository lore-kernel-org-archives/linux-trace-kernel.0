Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645047;
	b=viBMNuFvWt8aksC/V8aNAxUNOTurtf7dM5MyM0mcV+6qzpfUP9fZWt9arAdpw76Y5VzT
	 B8NN0SUDkV4hETTKfftZxUyAE1az8BsDBOc3Lq3YpG/5yHwseQtXljB/aRyVn+INS6nff
	 9j81Z5uqRzAnctRmOOJJG7FlqwJG7UT+e+uJ3FDjwJRvqsN0kAOKgAcOjQMRvbxLgm5Lq
	 85MQQpdg90Ua8ORUzRhGeDnxvhrbfEoLWl7ERIPL+GsJSEv6xYyxPJjP53BdNnPgpRQq+
	 pIRe6+GhvtJeVcmcrY0P52ps8ZDtZ2X6yxtCPYmeszCk5vJ8Gs+OCFw6TOLRAZUNd0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DdfTeM06K5vLIUDQ77jBLW/RnzxMKvw8GEqTAHeDA1Y=;
	b=to+82//vzKjAm9eSjUlpDynU0pe0J4LajZg/RbapPLzKgufz6N3l+sIkgSdxnG7TeIun
	 EFxsXmFOvctHREob2tTJVhRvsley3nocgMfjN0VbcyspQTUIM5cgY0ZoG0KIJmJUJZRNm
	 AHt7lKQdbNAVY/uiOWxbAw3fy/15B9oMwxXVP8/V62eXcw0M/ZZQg4uu8DlTwihN+InPQ
	 EcGE42kIZTeOxQ+EJ3isUMBiGD/xiDORcMFWV/jb660Env2PsnVFR5R7ckZpDlZfslStC
	 jTq95tJ4+nfjGUmBpTdTRfcfT1TFoXAbBvoZ+JWd5Bec5H7XnrkZ9lm4uK0zMbsG5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kThOBPdO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DCD606A685;
	Wed, 30 Dec 2026 15:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kThOBPdO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B261F1F000DA;
	Wed, 30 Dec 2026 15:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645046;
	bh=DdfTeM06K5vLIUDQ77jBLW/RnzxMKvw8GEqTAHeDA1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kThOBPdOifLFno+zNiCGxfKIyaPkUzNg3+vC75gtst99BGIG1Uoy1GlteNZ74wtjy
	 XXOLJHNC6liZvtBSxle/cp66TK/NLcMww2fqwnrb9QMhFgh66B/StRdRDacjZlzIfi
	 XcrkYWvEsW75yVywbyVHc5ziGOtU+QY9rPgMUyXJNvAdKLVvn79/xAGBZLzMTCbMgR
	 0X8RBv8sqUNinyeFqMuZV0kSk5a4C5G3mhKjvkrXuJofbJ+Yc2n1S5uAJa6JfRUK6v
	 hoh9fjPp87RZlN/QALq+L+1kEPvsYxbeeLqwgn8tvnDsh5q7H77aXtHCSZ4wmY3jDE
	 GAPzoboFgjExg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 23/26] fprobe: Document in-place sorting of @syms in register_fprobe_syms()
Date: Thu, 31 Dec 2026 00:37:22 +0900
Message-ID: <20261230150245.82233-24-mhiramat@kernel.org>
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

get_ftrace_locations() sorts @syms in place because
ftrace_lookup_symbols() expects a sorted symbol array, but the
register_fprobe_syms() kerneldoc did not mention this behavior.

Document in the register_fprobe_syms() kerneldoc that @syms is sorted in
place and callers must pass a writable array without relying on its
original element order.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Replace "Note:" with "Note that" and use "Return:" so kernel-doc
   does not pull the return description into a Note section.

 kernel/trace/fprobe.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 51a3e8dc5a42..df1084e40048 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -1151,13 +1151,17 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
 /**
  * register_fprobe_syms() - Register fprobe to ftrace by symbols.
  * @fp: A fprobe data structure to be registered.
- * @syms: An array of target symbols.
+ * @syms: An array of target symbols. Note that this array is sorted in place.
  * @num: The number of entries of @syms.
  *
  * Register @fp to the symbols given by @syms array. This will be useful if
  * you are sure the symbols exist in the kernel.
  *
- * Return 0 if @fp is registered successfully, -errno if not.
+ * Note that @syms is sorted in place before symbol lookup, so callers must
+ * pass a writable array and must not rely on its element order being
+ * preserved.
+ *
+ * Return: 0 if @fp is registered successfully, -errno if not.
  */
 int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
 {
-- 
2.53.0

