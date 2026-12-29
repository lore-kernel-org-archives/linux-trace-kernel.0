Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515451;
	b=HFIozBq655r2Kfpn6b8/VxT0vqCHOJ3PLsoiUc72P/nTAWOsDzJniQTzQNUqbEftzmje
	 sDBXXU4273U80FzME+o1rSXXE1gukVSXhWR7LdndjT2UEnMP77CzUD9izXVJX6U/FQOHS
	 m383mHfx+7YlHDCpZznPtI/yFF/pgPGWVJmKawvmH2ac6Iba+uaVJxLPrLyGvxYfGSJJR
	 n3vmIRmDAtCwJTKl2CEHkl+XBhP0x/MrPS3w9t7KAlt4nadDMcEGsVpLinr/QZfhoaHEZ
	 8ulquJjnU7irwJlijNIoIZ8djypjXijmi9aUzIPe1O4Jqp4ULn4gwpYZ3sM7yCsoBng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515451;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YptU5Er60q/D0UmOiknK/uDTY7MRj11Mkkhi4WgkDxM=;
	b=bJMBruKJwBIKLKLzgB4zGWUJ90co6aYkoXmBsY1UNXdRt2EaQ7vPGW8a1geXZYikELOg
	 u6eDATwun/G1z4wRVsx2daK3lVGjrT6QEq0m3yHU72J1iOxcNWx0UfTebOhSWcuZ1zt/k
	 hgYGzUc9URIQ1w06xpcGsPLJykdhT7PSzmZR5MaGbdaJ3GxfWqB1WxCtNIVsL2QHZ74NB
	 BJywCjP8QO2vUBFEWYL30Z76QtlNhEZfZV8Seogs3YZ9zSKjV0JNorHDo9zBdQtSJswNk
	 dCxpNni/utYIl51BleWQNaokZzrXRkLxL1zpAZSWojZMTu4I7oTOMCZ6U7MkWcXGKoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6pEdl+T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEF4606A689;
	Tue, 29 Dec 2026 03:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6pEdl+T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798515450;
	b=W+2rLl8J3Apq6F+FsJ3HLhd93NZCrY0g+wx+q5ODPEOzWFLQQLPtnO9T9mTkt0PB9QIg
	 CTwWynSPHAQuuA/6bhheq9Mv2HnsrkE71QkmanI/oWI3ONrY3JUzVutvRDGG6fdsc4Cdn
	 KLzVvyf4I3pa9qAGiyba+9xF/MPhcgpDDVjvQUDC7KcM6VUIOgVjKzuUXVqPWnYAl12Eh
	 TLDQoRndXT7qcNoLrlwYhB9CCB1G6djeVZ5Wbvxlh8RTKcPRVEa5UOBFKfkJtYD42l0rF
	 G7/Ovltt+ppQ7teYZYzlgOhVPL7crguHqbp23ajGs4uyQsc3XHd3fmxugFPbfLO3e9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798515450;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YptU5Er60q/D0UmOiknK/uDTY7MRj11Mkkhi4WgkDxM=;
	b=Y5oSUxatpfDuOZtRG/ItuWEbi8wN17Oi+Z032CUu3nY0VP8GprENHHiZ14KSHEmzDuHc
	 5GvN6991OEUFO9KaDOJUd0FMLLJMd0DaR9W0/qYUFThvl6YURFWKzQ2kRivYt1CO1hvlR
	 krDIrVBe2TnnHk9IVCWiZhS2WdRRCGWuQOzeg9TJ/dvFeABDNy8gMtCAkmXBjMahIDxCn
	 7zNjfqYJDBv8GWLOmI5y4Vesq2kCiyreziT5ZdAUq4ZK85OSxlseYNqsQBG+7LWn5dlj+
	 KOLLG2rQLDSp6t5gBZM1XOB/qpdJn3jVktge38ed1CHQqM5Sij+yiPRp0Pq2qTbL2zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC1A11F000DB;
	Tue, 29 Dec 2026 03:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515450;
	bh=YptU5Er60q/D0UmOiknK/uDTY7MRj11Mkkhi4WgkDxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b6pEdl+TME3FqXlinzsHo2fImg1VP0lGDQI1j7z2FC54014TqWkcY1pFOjLrpnpKs
	 6V5N57UhIT5glgd2ew9ueSDXexTWok94z1zH6hJumgPBwqMQuwg7RzthFRTq4wnzI5
	 TH55Zh+nDMX5r78AhIxPh8pTXGnMZTyYi+tAn7nf88h7kIxXCS1cfKwE9kBIocEMiP
	 JLNx0a9EmRIxlYYNI4cl1s4iMelkHf/N3wPHbyYARgz9047uf88RZdp/dfKizmBUvt
	 vwn5qdgsjJC2svXdX9ffy40x6Oxlun95Si/osf2188K4SZR6MJgy9JqTXJehj49F0U
	 Zec9n+vTJWFXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 580E45852A;
	Tue, 29 Dec 2026 03:37:29 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 11:37:27 +0800
Subject: [PATCH bpf 1/2] bpf: Include tracing helper permissions in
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
Message-Id: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-1-c4e6a5139a95@gmail.com>
References: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-0-c4e6a5139a95@gmail.com>
In-Reply-To: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-0-c4e6a5139a95@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798515447; l=5593;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=ZqoU2y0mridtXPmiqUYflSweH8xvY99DAOPD3m1IEBg=;
 b=FRr1uRoAxDPYPRTQ7sypBInBc7bYSIs6E6hnZ2WsZXWms0MPKJEd9cx/XPp0BP+F0mBERsU5+
 NdNWnoKbGK+AB1WZUqv2nIjp6IujFA/rkL6vCk6ynM8acxIFLFIvqIa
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
disabled), guard both on saved_dst_ctx_type in addition to dst_prog so
post-attach callers stay safe after bpf_tracing_prog_attach() clears
dst_prog, and encode both permissions into the upper 32 bits of
bpf_prog_hook_key() for kernel-targeted non-iterator tracing programs.
Return saved_dst_ctx_type first when non-zero so tracers attached to BPF
programs keep a disjoint, attachment-invariant hook key.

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
index f2273a2120c6..babd713ce134 100644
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
+	if (prog->aux->dst_prog || prog->aux->saved_dst_ctx_type)
 		return false;
 
 	if (prog->type == BPF_PROG_TYPE_TRACING &&
diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index 67288177492a..fee0e0c0f8ae 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -361,9 +361,9 @@ const struct bpf_func_proto bpf_sk_storage_delete_proto = {
 	.arg2_type	= ARG_PTR_TO_BTF_ID_SOCK_COMMON,
 };
 
-static bool bpf_sk_storage_tracing_allowed(const struct bpf_prog *prog)
+bool bpf_sk_storage_tracing_allowed(const struct bpf_prog *prog)
 {
-	if (prog->aux->dst_prog)
+	if (prog->aux->dst_prog || prog->aux->saved_dst_ctx_type)
 		return false;
 
 	/* Ensure the tracing program is not tracing

-- 
Git-157)


