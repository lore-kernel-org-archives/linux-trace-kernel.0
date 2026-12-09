Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846523;
	b=H7LBG5CbAZJoaQYFu6cWrgD7CPv3COPAtR69DHQPBpY3YgqQLBpRl7CFOB8I9lqc3ZnO
	 oa77D2zLEKatjQVmleSKb5xYsE3a3TANk9YIr5OQkf+tw1EJmPT+30bb8CWrwD2j2gVyO
	 ZxirZotlWiax/LCDMDSvGwlAQUoolI0/BbED04jXJhiQ1NUdE75tiBWsle9BOOFfuSkR/
	 f/SzjtbUvt8g773T/7H5ZujvmFnyr8G162sjkWOn4Xhz0wZwddeA/FmT/VKzFL4iFvN4Q
	 rEF6Oov/8wQ8uQ8qVl+MjveCr3XM66NUU6xlXJfc582UzshlrSrwdXRIF/VjIwlticA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hY9TZWLbZfjuM96MzKz1saRE3tWR/5UCSaW4jIK9DEY=;
	b=fxagCvwMKvYbCUp7lIahkmatxSu5Akt9AxeyDsBb95NTUQY91/X+s32D7X3pIKIoTSuy
	 mr8Gm1MJNDrnicbPSTr9aw+TiST/uOMCDJ2S9cl0Xf5u9mrTKgrv9ig+cIr38/vX/OTZ4
	 SfkLFEaHo1YX0t1JYoIxDNBTMVGy/K9PTP4yFDd3r7wN/9U13sMvh2mEmEs+OG1NS7IMY
	 8hlwHhxvnA3Bwdyx0R5UmBmsgO2LZM/vNV8fDtT+y3R7YGAhVnNBOT2epDoFySWKZyIXQ
	 EZtBnDrHF1dOQVgEnQbUgqtfJ+UFlJ7Ao4T3T7UYyTHjSJc5IYPleMvAFD86qLxK1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDH2xnGt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AC6606A31A;
	Wed,  9 Dec 2026 20:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDH2xnGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1421F0092B;
	Wed,  9 Dec 2026 20:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846523;
	bh=hY9TZWLbZfjuM96MzKz1saRE3tWR/5UCSaW4jIK9DEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDH2xnGtpSmh1W3wcc+nzxOyt5HN3FCKPRTDmT27IxiH+3NRoEV5oDt7tvV9ompYJ
	 E/7dM4N31hFAd7aPU3v93t0TEcyQ6FlT5vkUDFRyaWlPGXhY+O5mawFm9dr4gCitWm
	 86xCi3+yYBmPHdAq/g7SSZaWq4NabFkyTiS9xWTWkXuiymMnobcfvgJApQPa8Dh837
	 Lwb4/P0a09p7P3EdLl458rYgGiOVtfSzd2tpHvMtvgDBcFAvtCYw/hA1wKdWK2u+mB
	 V7vhK47rHOFwr5cGUEs1/ijtAlEKXjusT7vZwmDYxYgTolhr6rtDYeAWIt3NAe/nL8
	 rdj0JgqmmKscg==
Message-ID: <sashiko-outbox-259578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] fprobe: Use unique IDs to tell fprobes apart
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261208213303.15984-2-mason@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org>
 <20261208213303.15984-2-mason@kernel.org>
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
Date: Wed, 09 Dec 2026 20:02:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fprobe: unaligned u64 header accesses on 32-bit shadow stack
  slots
--

commit f43854dea72edfb51b24267d71292c19b8913c0d
Author: Chris Mason <mason@kernel.org>

fprobe: Use unique IDs to tell fprobes apart

This commit stores a 64-bit ID with the top bit set instead of the fprobe
pointer in the shadow stack header, and looks up fprobes by ID on return.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 47d565a1e2c56..7b34a0fc8e6c1 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> +/*
> + * An fprobe's header on the shadow stack has its ID and the size of its=
 data.
> + * The top bit tells it from the times that other tracers leave there.
> + */
> +#define FPROBE_HEADER_FLAG		BIT_ULL(63)
> +#define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
> =20
>  static inline bool write_fprobe_header(unsigned long *stack,
>  					struct fprobe *fp, unsigned int size_words)
>  {
> -	struct __fprobe_header *fph =3D (struct __fprobe_header *)stack;
> -
>  	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
>  		return false;
> =20
> -	fph->fp =3D fp;
> -	fph->size_words =3D size_words;
> +	*(u64 *)stack =3D FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS=
) | size_words;
>  	return true;
>  }
> =20
> -static inline void read_fprobe_header(unsigned long *stack,
> -					struct fprobe **fp, unsigned int *size_words)
> +static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
> +				      unsigned int *size_words)
>  {
> -	struct __fprobe_header *fph =3D (struct __fprobe_header *)stack;
> +	u64 header =3D *(u64 *)stack;
> =20
> -	if (!*stack) {
> -		*fp =3D NULL;
> -		*size_words =3D 0;
> -		return;
> -	}
> -
> -	*fp =3D fph->fp;
> -	*size_words =3D fph->size_words;
> +	*id =3D (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
> +	*size_words =3D header & MAX_FPROBE_DATA_SIZE_WORD;
> +	return header & FPROBE_HEADER_FLAG;
>  }

[Severity: Medium]
Can these u64 pointer casts perform unaligned 8-byte accesses on 32-bit
architectures?

fgraph_reserve_data() allocates from current->ret_stack (unsigned long)
and advances by data_size + 1.  On 32-bit targets with CONFIG_FPROBE
(RV32, LoongArch32, PPC32), a nested traced call leaves these headers and
*(u64 *)&fgraph_data[used] =3D 0 in fprobe_fgraph_entry() 4-byte aligned.

On strict-alignment 32-bit builds, this triggers CONFIG_UBSAN_ALIGNMENT
warnings on fprobe entry and return and risks alignment faults.  Using
put_unaligned() and get_unaligned() from linux/unaligned.h would avoid
the misaligned accesses with no overhead on 64-bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213303.1598=
4-1-mason@kernel.org?part=3D1
