Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039671;
	b=2/MhVkUKvXa+aJ3027TI7xhdtz1QJG0GJryIQA0NN6KS9A3wU7tHxRHxoTYBDYNcigr2
	 e1v6hIlU91oZZ3lyRgRBhVZ5F3xNPu5CixUgA4NNbR8qZNcDjwXd59av8qzapJXxNAhMM
	 TH72zGawe4pEuo7E7aHjWCjdWesAKQMit45YaBwsf9WLR9TiBKTKzKHqwc7GgcgXpxGN9
	 OEggIlH8umM/cbv9bgLaR0kV0P+u1XEV0jiZp//n+0RljvUBehrgFa7gj7CAfW54KQqlw
	 8G4HZf+VQULO2Z9mrlOy1TIiOdzM0qgfoDVe+gTYZWe0K/cQbKSiI5zvAn24ze7iIwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039671;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+SmNhZoAJQ6XS+IUhzlGQM69OcBf/5LjasoCOXelPD4=;
	b=n1I1UQigzHaMI7AD9mLIGuWOA770GHQmYgYXaey8rQSFB2mG1RBO/0ws0w78eHd27416
	 c2IbdqQTdts5P4ZySaRF00SwGd2/SmX94l1f4vnxbpZcggFH900SAFB/vw8PpJDWDWZgz
	 G5yoLxIeUE3UUfR8LEvMWsw1XWKNFsWnGbeSw/h2CE5EA6VJJjqXm0H057VJxB7axjBHv
	 tkelIIHK58gAMGh5sg6sYGPkiMgNLKstN30k2EBlO3hmH1RqIXoJSDkhkAE9xwnJgO6Hc
	 wUP+wa6iGcdMmdQjXuTDPk43HaKJJlio78/SKGuNErg4AvjJ6TfwY4xoMK1nP5Dapfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fb6C2u/Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A274B606A695;
	Mon, 30 Nov 2026 11:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fb6C2u/Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796039671;
	b=kEwwth7bAAvEZIljKvcB8m2NwOabjDfQl3s4UMvam4+l2zUo73p/ohH6SP2pk/ud7xRv
	 la+dnnm9RqMlFBYP8841FyGT40mfjSlSOH4Ub9X8NAxft1xrbG1a12vRSg0kgpvtlLvLf
	 m0wRaf4qMXkTg7H2pIkxjAQGgBndnWeFYFoyeT8QRPo/zEtB71dieJrPUCEaYyY62Shxu
	 GdMjP4CAhl03AvyguwoN0cZ7ESssDXzlVyCBfMeCmm1PQ6Njfnvk4UkhhBdq3zdRLm0Fk
	 tY+0XY1suFw/dMGa7nLdDaARK3yFF6R78+NNaUFEH9OExLucgw3P+GhN51YgvNBaKXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039671;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+SmNhZoAJQ6XS+IUhzlGQM69OcBf/5LjasoCOXelPD4=;
	b=x9UUNNR7tOirGpfX86Xh96Uev6Aa1U7yGlriXcZZBXSMsde0ofzDMr5QYZ20Cxo2Vc1R
	 LopyeqhUUPZ8fiibW8+MT2Y5eH0CNEpDPkdPVG1nMQ9P8tr7Wt2j6BJnC3MN/ij7UzqEO
	 e7KVVoVoNQ8sLQssbD8+GSngGG/GeUaV5Sbgwu2ElwK1Rf+p95aQXB642XlNl3XGr+1//
	 ImjonfuX+qIfKgXdr7G2LxbDJwpItamuWGEaQzcjJGmjJY6lbBilkuxJbWLoHGyi1EVXb
	 8CUhohG5kJ/c79l+rsYh1Nk1xlIC2Wzd3hzoyabXEogTg8BHA8Dsfz2SJT8okjikNFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B3E251F008A0;
	Mon, 30 Nov 2026 11:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039671;
	bh=+SmNhZoAJQ6XS+IUhzlGQM69OcBf/5LjasoCOXelPD4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fb6C2u/ZNuTcGXXDgFrbhwL0n8XEkW3WSC7pWMgTqRssGXFiBS8SBLhkBh7B9yOA9
	 m3lLYkAXJjfoq7u5RXffl/UTl7dcMvW1EqE4A+4wyebjI4bjJtmZcQHcL0iff9tw98
	 RIQA5ntP0UZh8EwkoZRkcTC4FQvfPKI6t9jQNBG6ov8hXXexGvqvyt5BpbYta+zkX4
	 kP6UMGMi+J0jkhg5Jj5QpEo5E55ZPfFThy+HlIYBCJQGeWXHhB9F8r9/2v0oraeO8k
	 U+hdU1H7a7QLyB0sEHw3lg418Ec+5TokNHqJx18mHfzBF4tSpCqNOqihYbHpmR4VIO
	 iDdVzi5NbtvEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02ABC4E80C;
	Mon, 30 Nov 2026 11:54:06 +0000 (UTC)
From: Mike Bazov via B4 Relay <devnull+mikeba.sentinelone.com@kernel.org>
Date: Mon, 30 Nov 2026 13:54:05 +0200
Subject: [PATCH bpf-next v4 5/6] bpf: Remove the per-CPU recursion counter
 of programs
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
Message-Id: <20261130-bpf-preempt-v2-r2-v4-5-bd28389dfd64@sentinelone.com>
References: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
In-Reply-To: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 JP Kobryn <jp.kobryn@linux.dev>, linux-trace-kernel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mike Bazov <mikeba@sentinelone.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796039644; l=3656;
 i=mikeba@sentinelone.com; s=20261022; h=from:subject:message-id;
 bh=lQYiILeQJOKaBxdohYIhKU4vZgPLx3BlVvzvr6U8tyQ=;
 b=ySw1jNW5Z2vwnovs96hyWrnGbnMB3hQJWms0Wm4hhOHKVFlsErai+WLRxtASsdPpIAEUpUXEQ
 rlOCRxR989UA14GMwSKjzop00Q7/ODhV6o6Jqs1j+sj+R6eguXRLZ/h
X-Developer-Key: i=mikeba@sentinelone.com; a=ed25519;
 pk=DBXcQ0qoCkgacRsRwT1JU7oOWpWSYuTyLiXMfNLcP+A=
X-Endpoint-Received: by B4 Relay for mikeba@sentinelone.com/20261022 with
 auth_id=1284
X-Original-From: Mike Bazov <mikeba@sentinelone.com>
Reply-To: mikeba@sentinelone.com
Content-Transfer-Encoding: 7bit

From: Mike Bazov <mikeba@sentinelone.com>

The previous patch was the last user of prog->active: the recursion of
every program is checked per task now. Remove the counter, its
bpf_prog_get_recursion_context() and bpf_prog_put_recursion_context()
helpers, and the per-CPU memory that each program allocated for it.

Signed-off-by: Mike Bazov <mikeba@sentinelone.com>
---
 include/linux/bpf.h | 36 ------------------------------------
 kernel/bpf/core.c   | 12 ------------
 2 files changed, 48 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index b24f26a48b77..7acb8b0ec576 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2055,7 +2055,6 @@ struct bpf_prog_aux {
 	struct bpf_map __rcu *st_ops_assoc;
 };
 
-#define BPF_NR_CONTEXTS        4       /* normal, softirq, hardirq, NMI */
 
 struct bpf_prog {
 	u16			pages;		/* Number of allocated pages */
@@ -2086,7 +2085,6 @@ struct bpf_prog {
 		u8 tag[BPF_TAG_SIZE];
 	};
 	struct bpf_prog_stats __percpu *stats;
-	u8 __percpu		*active;	/* u8[BPF_NR_CONTEXTS] for recursion protection */
 	unsigned int		(*bpf_func)(const void *ctx,
 					    const struct bpf_insn *insn);
 	struct bpf_prog_aux	*aux;		/* Auxiliary fields */
@@ -2378,40 +2376,6 @@ struct bpf_struct_ops_common_value {
 	enum bpf_struct_ops_state state;
 };
 
-static inline bool bpf_prog_get_recursion_context(struct bpf_prog *prog)
-{
-#ifdef CONFIG_ARM64
-	u8 rctx = interrupt_context_level();
-	u8 *active = this_cpu_ptr(prog->active);
-	u32 val;
-
-	preempt_disable();
-	active[rctx]++;
-	val = le32_to_cpu(*(__le32 *)active);
-	preempt_enable();
-	if (val != BIT(rctx * 8))
-		return false;
-
-	return true;
-#else
-	return this_cpu_inc_return(*(int __percpu *)(prog->active)) == 1;
-#endif
-}
-
-static inline void bpf_prog_put_recursion_context(struct bpf_prog *prog)
-{
-#ifdef CONFIG_ARM64
-	u8 rctx = interrupt_context_level();
-	u8 *active = this_cpu_ptr(prog->active);
-
-	preempt_disable();
-	active[rctx]--;
-	preempt_enable();
-#else
-	this_cpu_dec(*(int __percpu *)(prog->active));
-#endif
-}
-
 static inline bool is_tracing_multi(enum bpf_attach_type type)
 {
 	return type == BPF_TRACE_FENTRY_MULTI || type == BPF_TRACE_FEXIT_MULTI ||
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index facb0d6d2e8d..32a267656c0e 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -118,14 +118,6 @@ struct bpf_prog *bpf_prog_alloc_no_stats(unsigned int size, gfp_t gfp_extra_flag
 		vfree(fp);
 		return NULL;
 	}
-	fp->active = __alloc_percpu_gfp(sizeof(u8[BPF_NR_CONTEXTS]), 4,
-					bpf_memcg_flags(GFP_KERNEL | gfp_extra_flags));
-	if (!fp->active) {
-		vfree(fp);
-		kfree(aux);
-		return NULL;
-	}
-
 	fp->pages = size / PAGE_SIZE;
 	fp->aux = aux;
 	fp->aux->main_prog_aux = aux;
@@ -161,7 +153,6 @@ struct bpf_prog *bpf_prog_alloc(unsigned int size, gfp_t gfp_extra_flags)
 
 	prog->stats = alloc_percpu_gfp(struct bpf_prog_stats, gfp_flags);
 	if (!prog->stats) {
-		free_percpu(prog->active);
 		kfree(prog->aux);
 		vfree(prog);
 		return NULL;
@@ -282,7 +273,6 @@ struct bpf_prog *bpf_prog_realloc(struct bpf_prog *fp_old, unsigned int size,
 		 */
 		fp_old->aux = NULL;
 		fp_old->stats = NULL;
-		fp_old->active = NULL;
 		__bpf_prog_free(fp_old);
 	}
 
@@ -302,7 +292,6 @@ void __bpf_prog_free(struct bpf_prog *fp)
 		kfree(fp->aux);
 	}
 	free_percpu(fp->stats);
-	free_percpu(fp->active);
 	vfree(fp);
 }
 
@@ -1816,7 +1805,6 @@ static void bpf_prog_clone_free(struct bpf_prog *fp)
 	 */
 	fp->aux = NULL;
 	fp->stats = NULL;
-	fp->active = NULL;
 	__bpf_prog_free(fp);
 }
 

-- 
2.43.0


