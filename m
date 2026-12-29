Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563392;
	b=0qntzmbxEb93wRFGmzm4Ovy5hQOU4gC0xpusA3jiSjU2y5W8ks+TSwVuRdzhpgkQRFU7
	 aXK904sVAcZzZuxTgDYETAhjuiqi25Y3md3j+1My6wdtk/Tjtl38jlLBex6Ekcfd/ychz
	 1ETE5y9KzEMsxJTPLOPgrUUSdj0dd1zPzB7r3TwdITjRCBDsfRDTomskyzgdh0X2U/TYU
	 pAF5tbabQ6X+yZ0ZjiRcDBZyYSnYErlKAZBQpNcRqzijfKtbpT9A1nhtkmFZc/SaE4Afo
	 iRwBBAGOC3Aykf9IafAq4CyOd7TrhJy/1zVoae4xLkR+ckyNTCMF6DZm5iZ8M7sWTiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3W+sWLsMG8YitaS2jVqkZo7Ykne1PLbVvIlj+Mo2zUw=;
	b=pdPgjYiRybuRgv/0ShpzAjMwHTXHO1ZSiz4Ap6TaOjhW6I8GWJnP24yttqUwnFnf6FKK
	 ukLQ8kjuwi57OqFv55uNL+hwHm5aWosds5n6kHr9+0RUqG5QDj0m2kjXhgrlAgJmTe8CP
	 n0HWns7UgA9HoUdoiA0u8qolIorIleZX8MlMwM1O2nkmhwWwajlOBeMjz2ZbczmyCeaHG
	 7YkOI5xoTOAVJtvXv36hjL7kzzHJqHnfA1GaCBM/zCBoVnogoHL37zE0aRVYxH5mGsiE9
	 YxU51acuM9GKB0uqM2jeLf2CpofwBU7ahUhf12TBNuqJ5k6u9Y7MEjw9TbqFJkytSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9kvFgQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B970B606A335;
	Tue, 29 Dec 2026 16:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9kvFgQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8561E1F000DA;
	Tue, 29 Dec 2026 16:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563392;
	bh=3W+sWLsMG8YitaS2jVqkZo7Ykne1PLbVvIlj+Mo2zUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9kvFgQwrI1pTQ5/bx4QjihoqwcFdekfS962AiFUb3qtQbb+pMijZII5+skDox2VX
	 bu9uDPQ4OlxVp5qxf/oMkt8w+7cK7lOuhb4Be+7ZjzK+lVkx0+LC/mUNuoJmi1bf/N
	 +5IASwENE99fvFin2yZiz17N/fvWt7Ou31TxGq01VZKlCbod6Paka/nSHUidi543kp
	 9LU3SRjc+NIM1sWTfB1n+vtKaOfjwgWNdEaRbRW5xIgMyaSpzdHU+QcQgDducVnK8U
	 ZYlwDbiQYMuGD+bWRpzUydLaAW6TT5uLSQ7tPwARmNNpgcBQMyBBZjQ3qUdV0+TCKN
	 xg0dAm/mZjFIA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 12/26] fprobe: Deduplicate ftrace location addresses on registration
Date: Wed, 30 Dec 2026 01:56:28 +0900
Message-ID: <20261229155540.78182-13-mhiramat@kernel.org>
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

