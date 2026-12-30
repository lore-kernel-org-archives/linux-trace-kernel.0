Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645812;
	b=R/yQBRdNTOZusk3SOiXc0GuwJneiptuwgupcwFclt7f8Dy/ujo456TrcfSQgTM+G9Qpx
	 jn7Zp8BIiMIFgdBlpNCN+ffbpZFJy1gBgEQ63GAIbUqSCowS2paBu4W4VIWpRFlKRZDRF
	 4GUw/FRQfPkqGcGKAE1PX3L2IGjiRBfUYgu0SVI7tplmpl1OgQ/VZstEGp6gK2l/AVmV7
	 rDErqUpmpAthQO1d7w+xnZ7viME9v0sf5TpmP7RCdjBsdO8tX8YGuamiovTklQvh1BYKK
	 XcjBsHheqWcCMZ4awn2IttbQvJndzpA5W1YYPpYmp03E64D9e1I3aNu2C8MrxPVvSMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GK1HGGvULhtJ+OtGZaboXeZlXAZZJ4Q3KQ0mRTwS+cA=;
	b=dgLizdoYA8FVlHsA74VQ4IyfBcy3BnjTfqUrPLo5JMFZQswxn+EaJJsSxFWuMHU36PmX
	 vSJYFiA8P9lJ6ky1apsdHyunSkUyKBvi0Bh1sel2ny2CC5bFxNKnY723KBPQhHuhhHEsT
	 lFWFkh3d497Gaq9JlU4SopKOkfs68st3uxLA/71nFEIosZunI9XMs9yval43ND4sNRp3m
	 cVRw1w8qMwK/il0GSdAaJxfs4PFlTUueQpcVogWIO4SQpxk7jTwmFbSzk4nfsFuTKfFuV
	 6fuDNl4DcItQNY4CmH/xc0YrRZCjRJ3FddtONkT2CFE+IRBfeSdDhbGv8IGymgw6vSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRU7QN0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F7B606A683;
	Wed, 30 Dec 2026 15:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRU7QN0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5BF1F000D9;
	Wed, 30 Dec 2026 15:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645811;
	bh=GK1HGGvULhtJ+OtGZaboXeZlXAZZJ4Q3KQ0mRTwS+cA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mRU7QN0hnWCqPS9YEdefS05zHDzHMZ/PRxyZ8c7CiCMywMaRNBQocv3Xh5ymG+6r1
	 n8FOrDIQyc0YoEMlOVbMt+KC7RRQPpIEVFmWQRfkLfxSXyxKv/Z9ESbzD7zQfl02M2
	 OF0nyB+bG9WB+yAPwb8yDoMo/0AJrX6rVvgXdCF7LEtGOgfppWnykEcEP0g5JQ15Wu
	 gF1v3UuDJnBN94MJxWDNjyD+q7C2fC68ID2glHj616+wT0CkrA2ItNqBzlrWtcoBI5
	 oVW32ozhLGSibRKRdHwRp9PrhWqwLvC0UjoZbzU6/hlOyxFWjgf5Bydx7kM9H0ZMJf
	 ytlDt1ZHcrNlQ==
Message-ID: <sashiko-outbox-293024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/26] fprobe: Use default rhashtable hash function
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261230150245.82233-15-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
 <20261230150245.82233-15-mhiramat@kernel.org>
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
Date: Wed, 30 Dec 2026 15:50:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: rhltable_lookup() can call non-NOKPROBE_SYMBOL jhash2()
--

commit 9a28d7862e9565fc543ce5cc33623aab509dac47
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Use default rhashtable hash function

This commit drops the custom hash callbacks from fprobe_rht_params so
fprobe_ip_table uses rhashtable's default seeded hash function, keeps
fprobe_node_cmp() marked NOKPROBE_SYMBOL, and removes unused table-size
macros.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index e32410724a99a..93382149fd2f0 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -65,20 +57,12 @@ static int fprobe_node_cmp(struct rhashtable_compare_=
arg *arg,
> =20
>  	return n->addr !=3D key;
>  }
> -
> -static u32 fprobe_node_obj_hashfn(const void *data, u32 len, u32 seed)
> -{
> -	const struct fprobe_hlist_node *n =3D data;
> -
> -	return hash_ptr((void *)n->addr, 32);
> -}
> +NOKPROBE_SYMBOL(fprobe_node_cmp);
> =20
>  static const struct rhashtable_params fprobe_rht_params =3D {
>  	.head_offset		=3D offsetof(struct fprobe_hlist_node, hlist),
>  	.key_offset		=3D offsetof(struct fprobe_hlist_node, addr),
>  	.key_len		=3D sizeof_field(struct fprobe_hlist_node, addr),
> -	.hashfn			=3D fprobe_node_hashfn,
> -	.obj_hashfn		=3D fprobe_node_obj_hashfn,
>  	.obj_cmpfn		=3D fprobe_node_cmp,
>  	.automatic_shrinking	=3D true,
>  };

[Severity: Low]
Can rhltable_lookup() now call an un-blacklisted jhash2() or
rhashtable_jhash2() from inside fprobe_ftrace_entry() and
fprobe_fgraph_entry()?

With .hashfn removed, rhltable_lookup() -> rht_key_get_hash() calls jhash2()
(or rhashtable_jhash2() if params.key_len is not constant-propagated).
Because jhash2() is only static inline, builds with -Os or sanitizers can
emit it out-of-line, and neither it nor rhashtable_jhash2() is blacklisted.

Attaching a kprobe to either symbol and hitting it inside an fprobe callback
while another kprobe is already running triggers kprobe reentry, causing
missed probes or a BUG() on nested reentry.

Keeping a small seeded fprobe_node_hashfn() marked NOKPROBE_SYMBOL, or
marking jhash2() nokprobe_inline, would keep the lookup hash path protected
alongside fprobe_node_cmp().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150245.8223=
3-1-mhiramat@kernel.org?part=3D14
