Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564329;
	b=brtbiuC+6HayiBXU2o6wxgGDoNvcGecky5d3a1/ePdRgf2YdN/JNIAY6htL+JoksHPJl
	 CEBTiFf5LoqKq81YiQoHxsBb79MSI4euL9syAa7JnBSUKzIG39RDXfzx2XbwC7mkBsB6e
	 U51QON472jKghJYL7zXLhb9x2Ckqk2yG2DRZrNqvS70UvdNQUE5O7+8Qb1n8bjw1JKUiF
	 e3AqQCwSYbGuTxid97vul0/oVfiiOPoTaOHwzcrvVao5TXrZfdzngcOo4D+cjN0YAHNLD
	 qJqUqW0kA/UOnuj+UL/JcIiyX/5TlLJTCflDgipNhHlp/g9eBt+DSUM1GfJuhezyy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F8A077X7sbErYU4zl1fn2s9sR7Hl8zbvU/soghyvOVU=;
	b=tSWKQ8BQl8Pp1SEEyE0Ax4Wewk/iiEJUDFM2AZeEzjAZ5UAU6ktX25h3g0/oQhcQLtuS
	 AK7M4GR03KCKre6Bu45PHZXz6H1npb8h2tgOhzm6Gi6xgnLG9D41YOTulDPc6HIj8/XTE
	 27Bx41VlrZG3O+1QhNho4EMKL81gWYdS7I+ZXSmcwyZPC/V1f88rUGFow9JYlna59N7rm
	 rdPPqGvC+C+iMzaEznxgbe44Ee1uC0O02N6ZVDj6cBWNis/kw4/uy8BTkOszv7zO1LfTr
	 eW4Cs4ys9+9HAnBBdk3+pFfQEm/dWztTCKztcixmSdwKLB74iIttXlS75jlBrdLySPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkH4RK6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF58606A31F;
	Tue, 29 Dec 2026 17:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkH4RK6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF621F000DA;
	Tue, 29 Dec 2026 17:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564329;
	bh=F8A077X7sbErYU4zl1fn2s9sR7Hl8zbvU/soghyvOVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SkH4RK6IP58dZFXliYBhyEknZU9VCyB+zGzKcU3AZzHu5hxHClasXltjbHTjkhV/m
	 y+w2Y3z71o1kioLR+LEgX2eBsvD9B+cGgF+2iyPCzKsqlkogQyK6eIi5HpaBLWNnOg
	 ljex4YR2FE/6iWPQba6Ye4YsH1ngQh7dPxkJOqyKLQ4iUmy7O7+VhMKLVNm32v2ioN
	 YIz4A0XbLr1/Xc/eKJb2/ln11k1JZt77LqUHdnKfVPmsveLgJcUjrMPVUyZJ1SWUMS
	 7NBY0r5D2fpTae5502OqzTID9cq2VWgB81Ti6Pi8Dh0upGrDRA6Il9gJW2ARGB+/wA
	 mYNESe/qOv+IA==
Message-ID: <sashiko-outbox-291902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/26] fprobe: Use default rhashtable hash and cmp
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-15-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-15-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:12:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fprobe: dropping obj_cmpfn makes rhltable_lookup() call
  out-of-line memcmp()
--

commit 96761bd62aef8e6311de3c238462fbafe745d2ee
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Use default rhashtable hash and cmp functions

This commit removes the custom hash and comparison callbacks from
fprobe_rht_params so rhashtable uses its default seeded hash and key
comparison, and drops the unused FPROBE_IP_HASH_BITS and
FPROBE_IP_TABLE_SIZE macros.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 9ff666255f915..016d3afe3520e 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -52,34 +49,10 @@ DEFINE_LOCK_GUARD_0(rcu_sched_notrace,
>  		    rcu_read_lock_sched_notrace(),
>  		    rcu_read_unlock_sched_notrace())
> =20
> -static u32 fprobe_node_hashfn(const void *data, u32 len, u32 seed)
> -{
> -	return hash_ptr(*(unsigned long **)data, 32);
> -}
> -
> -static int fprobe_node_cmp(struct rhashtable_compare_arg *arg,
> -			   const void *ptr)
> -{
> -	unsigned long key =3D *(unsigned long *)arg->key;
> -	const struct fprobe_hlist_node *n =3D ptr;
> -
> -	return n->addr !=3D key;
> -}
> -
> -static u32 fprobe_node_obj_hashfn(const void *data, u32 len, u32 seed)
> -{
> -	const struct fprobe_hlist_node *n =3D data;
> -
> -	return hash_ptr((void *)n->addr, 32);
> -}
> -
>  static const struct rhashtable_params fprobe_rht_params =3D {
>  	.head_offset		=3D offsetof(struct fprobe_hlist_node, hlist),
>  	.key_offset		=3D offsetof(struct fprobe_hlist_node, addr),
>  	.key_len		=3D sizeof_field(struct fprobe_hlist_node, addr),
> -	.hashfn			=3D fprobe_node_hashfn,
> -	.obj_hashfn		=3D fprobe_node_obj_hashfn,
> -	.obj_cmpfn		=3D fprobe_node_cmp,
>  	.automatic_shrinking	=3D true,
>  };

[Severity: Medium]
Can dropping obj_cmpfn cause rhltable_lookup() in fprobe_ftrace_entry() and
fprobe_fgraph_entry() to call out-of-line memcmp()?

Without obj_cmpfn, rhashtable_compare() falls back to memcmp().  Under
CONFIG_KASAN and CONFIG_FORTIFY_SOURCE, fortify-string.h routes memcmp() to
extern __underlying_memcmp() (__RENAME(memcmp)), forcing an out-of-line call
to lib/string.c:memcmp() in these NOKPROBE_SYMBOL hot-path callbacks.

Because lib/string.c:memcmp() is not marked NOKPROBE_SYMBOL and lib/Makefile
strips CC_FLAGS_FTRACE, a kprobe on memcmp() uses a breakpoint trap.  Hitti=
ng
it from an fprobe while a kprobe is active enters reenter_kprobe(), causing
missed kprobes or a BUG() panic under KPROBE_REENTER, plus lookup overhead.

__rhashtable_init_noprof() allows keeping obj_cmpfn with a non-zero key_len
while leaving hashfn and obj_hashfn NULL to use the default seeded jhash2().
Retaining fprobe_node_cmp() as obj_cmpfn would fix the unseeded hash without
calling memcmp().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D14
