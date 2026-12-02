Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216160;
	b=ABPZtrv0UWCTZF6oraRDtigkdX8Lp+Scr5ajuccCBkE94JdBSSXExkRCb9z/iNCewr9a
	 4tnJfXgfY5hHqwgHkWJkzwBvxdh4U/xsoCTGJekDuJd3SNLCehp64K8FL0HkPtGaKstC6
	 6RsRaA0onb0RaWBGYC6H3d7sUa51mJEbkI5Y1/76eS0J8qYFt3uDaD37w3kCaC+EKkbJb
	 Ag293F5Acap41bwLBLxtBpMpiufW+HgoMw4klVhh2tdfcaO7QEIMnzMEOzStnGpA8VqLF
	 SYFEutIbaWtedsW/+7kBvWxKfbtQBofXOoY6H+JbL4N6OeKK2VwnTJC79v9uYBu7S5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MOu9gbcnjCVYHaeEu+VbFr3LNutML5pjW8ppjRlMoEU=;
	b=RbBsu74sRITOXdO+Hd3cupulNY/bySoDpw8/OzazI48oTiKoagbypGgVea8t+lvdC38q
	 TCOo2+uPu8DqjWBC0UB6G1BuA2ddc2hDKN5GkbcqLdyWqNnOcwX/ZJxroGKEmKFUNwlh3
	 3l8cIZo1GAuGtCh7BuOhHyqFKeWoV9eCUNcdmElQjmWL3cMLdUYRdhEJd60RhcJcBo9ob
	 WQ1KGnlQbyhRz3RQ2CCX/HqSiPnm8kAuU/gEkvWRYD/gmnNik7cAUvytfw3vTZEvtB4RA
	 Tzt+bJwF/LX5X5PvxhknxcZdaBpC1KWDUzvfqopLijSwl5lS4u8bq+FwzXdD8XKtppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZT/raTOb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D780606A31A;
	Wed,  2 Dec 2026 12:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZT/raTOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BA301F0089A;
	Wed,  2 Dec 2026 12:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216160;
	bh=MOu9gbcnjCVYHaeEu+VbFr3LNutML5pjW8ppjRlMoEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZT/raTObdW3WTjXedVjao+rYBz7iLhoFqJjgo+Z1y18Aun3xwCz7tz0DA8aH4Xoxo
	 NKhHZrDpPn6c1X57eFRZgvx0gfsMZViqhIx+CuI7G16jSnradERcGjHXnTb5Vf5B8w
	 aF4UeSO2Rzun59h4qc5YvDbm/zHVz/q+GH/1I8EaNt01z0mOUGQchNpoRZnj8sNuzh
	 PjGcXaigYu1sRKhEl9HmaMFlK/w2XpOHOL0GlhQagg2vEKl1pk/TcXvvmSpb6NkpV9
	 mE8WRpz5dunjjxzjV6exrKcQSahojnmIbXMdJIlDvLYBgQ2/B/23uvO/UP1k7yrUVi
	 pW7QMJiQqmfzA==
Message-ID: <sashiko-outbox-245815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC bpf-next 16/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi inlined functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Olsa" <jolsa@kernel.org>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261202123035.10335-17-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-17-jolsa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:55:55 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: incorrect BTF_LOC_PARAM_SIGNED handling in
  inline_site_arg()
--

commit 0b0ce9f66acdc81e725db0ce2dff47e37a273076
Author: Jiri Olsa <jolsa@kernel.org>

bpf: Add get_func_arg[_cnt] support for kprobe multi inlined functions

This commit adds bpf_get_func_arg() and bpf_get_func_arg_cnt() support for
inlined function instances attached with BPF_F_KPROBE_MULTI_INLINE by
storing each instance's inline BTF location prototype and reading
argument values according to BTF_KIND_LOC_PARAM.

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 3531d35d0ad72..74ed8c62bb2fb 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
[ ... ]
> @@ -2733,6 +2736,109 @@ static u64 bpf_kprobe_multi_entry_ip(struct bpf_r=
un_ctx *ctx)
>  	return run_ctx->entry_ip;
>  }
> =20
> +/*
> + * Get @n-th argument of the inlined instance @site from its location
> + * described in inline BTF, @regs are registers of the probed instructio=
n.
> + */
> +static int inline_site_arg(const struct inline_site *site, struct pt_reg=
s *regs,
> +			   u32 n, u64 *value)
> +{
[ ... ]
> +	if (flags & BTF_LOC_PARAM_CONST) {
> +		val =3D p->values[0];
> +		if (vlen > 1)
> +			val |=3D (u64)p->values[1] << 32;
> +		if (flags & BTF_LOC_PARAM_ADDR) {
> +			/* The address is relative to the kernel image start. */
> +			if (!site->is_vmlinux)
> +				return -EOPNOTSUPP;
> +			val +=3D (unsigned long)_text;
> +		} else if (flags & BTF_LOC_PARAM_SIGNED) {
> +			/* Sign extend the constant from the argument size. */
> +			val =3D sign_extend64(val, t->size * 8 - 1);
> +		}
> +		*value =3D val;
> +		return 0;
> +	}
[ ... ]
> +	/*
> +	 * The offset follows the register number, it's either signed
> +	 * 32-bit value or 64-bit value in {lo, hi} order.
> +	 */
> +	if (flags & BTF_LOC_PARAM_OFFSET) {
> +		if (vlen > 2)
> +			val +=3D (u64)p->values[2] << 32 | p->values[1];
> +		else
> +			val +=3D (s32)p->values[1];
> +	}

[Severity: Medium]
Does inline_site_arg() mishandle BTF_LOC_PARAM_SIGNED for 32-bit register
offsets and signed address constants?

For BTF_LOC_PARAM_OFFSET with vlen =3D=3D 2, btf_loc_param_check_meta() all=
ows
both signed and unsigned 1-word offsets, but p->values[1] is
unconditionally cast to s32 without checking BTF_LOC_PARAM_SIGNED.  An
unsigned 32-bit offset in 0x80000000..0xffffffff will be sign-extended into
a negative 64-bit offset, returning a corrupted argument value or
dereferencing the wrong address when BTF_LOC_PARAM_DEREF is set.

Also, in the BTF_LOC_PARAM_CONST block above, btf_loc_param_check_meta()
permits BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_SIGNED,
but the else-if branch skips sign extension before adding _text when
BTF_LOC_PARAM_ADDR is set on a 32-bit value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202123035.1033=
5-1-jolsa@kernel.org?part=3D16
