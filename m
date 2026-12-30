Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798606070;
	b=MJ9gZvwuGb8LlxDZLbM0bwlQgNfypIRu3mg68+Kn+wnwPSrSQ1ji3Pxc+f804JWE0oE6
	 yn6o1JIo6adhKzFU4fmkC5I7oJyAD9jK50HBagjJi39RC4uUOTiZo0VnWAn/0Bf9/vU8Q
	 HOcoL3u+r8rJkeQnuIcYxv5nUcLvRRZ2GRY2WAyH6rQYnZUKT1H1O+H1UvojesnBcEU1n
	 x8tZH3WAGrTR+A1whniX0jkY8RvXT71RcSiLB4J4Pda3As5l/OOl/qBTF/dfso+dgHAyO
	 o1mV7KgMfQBp+ygiINQ+HqZ25I0O5WSj8Ov+CMfFmH4pSUSVoDUbTB985UIyZPz9NBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0/Gbyn13II8VQD8xVvAjUO9bk17N1b69xi2VVlZ6XJA=;
	b=uYjX5tExZY+6bk7YyLFvkX5ODlUJcJrPfcUpQpDHCEI2mDJLtC+o28EiyQ/eh0KjC9Rq
	 NJ7wA21hn6yuOdQ9nMeumNhdXvcZyWKpwVTvp0+MTUovsA5FjTsBBJGnTCZjqhZ1OHmKw
	 qEEXEKCuBmizXd4o85mrfRk9FFK7mieIKvzUpwMvRxn/fllaoh+TIjpIr6BRDQD8LHbsA
	 GyMiMBsCgtJuRzV9eBoigF5YKk3u03l8rwGgn2wV0l2n7kT2M55Kv12o9dNGiwTi3BeeT
	 W4e+U23BBHMGcO6ULAw67/Svq1kktuwx2L0g2Nod9JZessh51gn7llk0g5xwHvE4H2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8nVitQl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AEC606A686;
	Wed, 30 Dec 2026 04:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8nVitQl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798606070;
	b=RKschHrrAKKWzqgNP/3l/PcHgfX/gGS/wmIvoqYN44sqz7DNfndPdNqIFS5BvJvN1ak9
	 Mcm83M2dq+vw9bevospSJTqTQP6LSB+veqiv16VB2BSxH/ctCcJgecI/7C5fp1vs6VoAt
	 ElU73OoK8EcGuirkN3HfZi/ptLizccnlPUbdk8Ncf4TRxWvYigCn+TYqvnDywd9+135Gw
	 dOywSZ5KUtgryzBvmmUlyHucAlzehUXV4JO4wqz5BmFin8ELCJUGYqP7UYJa1NtGqVC/a
	 XrU1X+Qd9+dRTqVVkNcFUi3h4je/XT44A1Jk++lOE3773ZX0Lp1LC1t/9hqUYgSs9sQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798606070;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0/Gbyn13II8VQD8xVvAjUO9bk17N1b69xi2VVlZ6XJA=;
	b=Yhp/hqVuaaLM3l4V7o/rjJS2b5HB+F44TMt9zK64fhmrdck9SjCkxj4aaCktU59QdXkD
	 yNpBHtXiNI3oWuxLODJ82jJZ860+Bs0ufPjh86667OQ2+z5B0T9kEM5W0Lmo4pkESov9U
	 B93sKRs6E+cSrPozDLNuBoSIwRmIILgalBPpcf5PmjF8Ph8Ocm3+oIPQATt+UxZD8YZmr
	 DsiBA/If1+GpOmd453QzHugX2J6DLYMHT2cZBLfL61euHyXvuHoQ1Htb2KTODY/mp4zba
	 UpxstDAXMsyp3+ZnPgm6zUBbisVTjV2rNPS00CsCtjTREM6EQvow45su/yF14QvsTLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C9A41F000DA;
	Wed, 30 Dec 2026 04:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798606070;
	bh=0/Gbyn13II8VQD8xVvAjUO9bk17N1b69xi2VVlZ6XJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W8nVitQleZe0oG79iJqkxQYRMGEzx7/k75cq+NCX9Z3fZTF78k1PUbANevg33Itj4
	 XpYl962EI6uCfqBqy6IHI5FEUrxQsDA/z3i/37nyIwkEag6CkGl9BDenoICDdMAOkl
	 f2AGw493Khwys2xRHLLJ2/oU2dKzdPw+aY8Yncu+rcOm8AtGmqg/bSODOvCV1SO0Ls
	 rJ32lfg+/lFGQ+134kwM7SJZAn+iXSxTt40svCgUK+PM3DJ+qOnwA/W3ICK0muAtwK
	 w+FTaUYA78jWDYpSwrCvZqIuZUP/yyY7te9Ls43GRFUM/c801vRK0hzLapgB+MANg2
	 oE5ThikEXu4Zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14F71589B8;
	Wed, 30 Dec 2026 04:47:49 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 12:46:33 +0800
Subject: [PATCH bpf v2 1/2] bpf: Include tracing helper permissions in
 bpf_prog_hook_key()
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-patch-fix-kern2-bpf-dpath-tailcall-v2-1-d8c26c947e6b@gmail.com>
References: <20261230-patch-fix-kern2-bpf-dpath-tailcall-v2-0-d8c26c947e6b@gmail.com>
In-Reply-To: <20261230-patch-fix-kern2-bpf-dpath-tailcall-v2-0-d8c26c947e6b@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>, KP Singh <kpsingh@kernel.org>, 
 Matt Bobrowski <matt@bobrowski.net>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798606066; l=5576;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=ijP2loanDbZwAPVNBUF+HM4sLKhAsPCzZNvMiWiRPag=;
 b=16ZFojLOBEnZyx1bAllvYF3nq8wVAxAsaoT721r9+JLu8zmLuskkP5ZRVsg4qns36ZcU86LfG
 hNHAJ/GCZ3rC5t3lihqu22VdsCxTX+5nZGreefpj5am+2pXIvnjWWDx
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

For non-iterator, non-tp_btf BPF_PROG_TYPE_TRACING programs attached to
kernel functions, bpf_prog_hook_key() currently returns 0 (the zeroed
saved_dst_ctx_type). As a result, two tracing programs attached to
different kernel functions with the same expected_attach_type and
attach_func_proto can share a BPF_MAP_TYPE_PROG_ARRAY and tail-call each
other even when the verifier granted attach-target-specific helpers to
only one of them.

Two .allowed() callbacks enforce per-hook restrictions on tracing
helpers:

- bpf_d_path() via bpf_d_path_allowed(): e.g., filp_close_sync() and
  filp_close() share the same prototype, but filp_close_sync() only
  allows bpf_d_path() in fentry, whereas filp_close() also allows it in
  fexit. An fexit/filp_close_sync program can tail-call into
  fexit/filp_close and invoke bpf_d_path() after fput_close_sync() may
  have freed file->f_path.
- bpf_sk_storage_get()/bpf_sk_storage_delete() via
  bpf_sk_storage_tracing_allowed(): bpf_sk_storage_free() and sk_free()
  share the same prototype, but bpf_sk_storage_free() forbids
  bpf_sk_storage_* helpers to prevent recursion during storage teardown
  (fentry) and post-free allocation/leaks on a dying struct sock in
  __sk_destruct() (fexit). An fentry/fexit program on
  bpf_sk_storage_free() can tail-call into sk_free() and bypass this
  restriction.

Export bpf_d_path_allowed() and bpf_sk_storage_tracing_allowed() (with
inline stubs when CONFIG_BPF_EVENTS or CONFIG_NET/CONFIG_BPF_SYSCALL are
disabled), check the immutable saved_dst_ctx_type instead of dst_prog so
post-attach callers stay safe after bpf_tracing_prog_attach() clears
dst_prog without needing dst_mutex, and encode both permissions into the
upper 32 bits of bpf_prog_hook_key() for kernel-targeted non-iterator
tracing programs. Return saved_dst_ctx_type first when non-zero so
tracers attached to BPF programs keep a disjoint, attachment-invariant
hook key.

Tracing programs targeting different kernel functions with matching
prototype and helper permissions continue to share a PROG_ARRAY as
before.

Fixes: 6e22ab9da793 ("bpf: Add d_path helper")
Fixes: 8e4597c627fb ("bpf: Allow using bpf_sk_storage in FENTRY/FEXIT/RAW_TP")
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 include/linux/bpf.h       | 18 ++++++++++++++++++
 kernel/bpf/core.c         |  9 +++++++--
 kernel/trace/bpf_trace.c  |  4 ++--
 net/core/bpf_sk_storage.c |  4 ++--
 4 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 9530379258f1..f897830272a7 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2776,6 +2776,24 @@ static inline bool map_type_contains_progs(struct bpf_map *map)
 bool bpf_prog_map_compatible(struct bpf_map *map, const struct bpf_prog *fp);
 int bpf_prog_calc_tag(struct bpf_prog *fp);
 
+#ifdef CONFIG_BPF_EVENTS
+bool bpf_d_path_allowed(const struct bpf_prog *prog);
+#else
+static inline bool bpf_d_path_allowed(const struct bpf_prog *prog)
+{
+	return false;
+}
+#endif
+
+#if defined(CONFIG_NET) && defined(CONFIG_BPF_SYSCALL)
+bool bpf_sk_storage_tracing_allowed(const struct bpf_prog *prog);
+#else
+static inline bool bpf_sk_storage_tracing_allowed(const struct bpf_prog *prog)
+{
+	return false;
+}
+#endif
+
 const struct bpf_func_proto *bpf_get_trace_printk_proto(void);
 const struct bpf_func_proto *bpf_get_trace_vprintk_proto(void);
 
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 67397b3a3aec..d8435e537022 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3032,8 +3032,13 @@ static u64 bpf_prog_hook_key(const struct bpf_prog *fp)
 {
 	if (IS_ENABLED(CONFIG_BPF_SYSCALL) && fp->aux->attach_btf_trace)
 		return btf_raw_tp_null_mask(fp);
-	if (fp->type == BPF_PROG_TYPE_TRACING && fp->expected_attach_type != BPF_TRACE_ITER)
-		return fp->aux->saved_dst_ctx_type;
+	if (fp->type == BPF_PROG_TYPE_TRACING &&
+	    fp->expected_attach_type != BPF_TRACE_ITER) {
+		if (fp->aux->saved_dst_ctx_type)
+			return fp->aux->saved_dst_ctx_type;
+		return ((u64)bpf_d_path_allowed(fp) << 32) |
+		       ((u64)bpf_sk_storage_tracing_allowed(fp) << 33);
+	}
 	if (fp->type == BPF_PROG_TYPE_TRACING || fp->type == BPF_PROG_TYPE_LSM)
 		return fp->aux->attach_btf_id;
 	return 0;
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index f2273a2120c6..e11bf2872e7a 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -983,10 +983,10 @@ BTF_SET_START(btf_allowlist_d_path_fentry)
 BTF_ID(func, filp_close_sync)
 BTF_SET_END(btf_allowlist_d_path_fentry)
 
-static bool bpf_d_path_allowed(const struct bpf_prog *prog)
+bool bpf_d_path_allowed(const struct bpf_prog *prog)
 {
 	/* attach_btf_id is a function of the target program */
-	if (prog->aux->dst_prog)
+	if (prog->aux->saved_dst_ctx_type)
 		return false;
 
 	if (prog->type == BPF_PROG_TYPE_TRACING &&
diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index 67288177492a..44a0266041f6 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -361,9 +361,9 @@ const struct bpf_func_proto bpf_sk_storage_delete_proto = {
 	.arg2_type	= ARG_PTR_TO_BTF_ID_SOCK_COMMON,
 };
 
-static bool bpf_sk_storage_tracing_allowed(const struct bpf_prog *prog)
+bool bpf_sk_storage_tracing_allowed(const struct bpf_prog *prog)
 {
-	if (prog->aux->dst_prog)
+	if (prog->aux->saved_dst_ctx_type)
 		return false;
 
 	/* Ensure the tracing program is not tracing

-- 
Git-157)


