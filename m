Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645944;
	b=vRLbEckQYKsyf4A0tAbwCy7BkRYvrHAyLSjW2T3b0VXZ7RhxhN7A1X5DBwe6KogSsjvT
	 MFJeBlRLOpxUHNjivZ0pCFDqSPfU7wbFjMOFAAF0zkTPVOujM3aRRtbiCz7BF7t2opfLs
	 4owds7KA6oh22YsuFcnU7k6pcXZTnuAgUGaPhCkaxT2Hw1OF0IF0y+vZwRsXcfshG6Hu2
	 hHwB1VyzvJU9mGg2nxWW76NZ0ZCRfDq0Gn51WgHj/MFyyrt7Ody+f5SRmiZ8Hxo2U/Wgh
	 MdPmO4O3+hZJjIySHVE0deDM3IvaLr5eakH5m+6+hCsnLHe5cQpYxR70prgfHTIx4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3U0zwzhDlWtJM6hoEmIkmnUzyE3CfVqoF/bbi5uIJ9E=;
	b=LM3L2zQvcRc+iyJdXaN4oXcBntmUDdBVqbS79Nx7g6nkjkicaB2vAVqi2mvvatQgoAOh
	 MZANyg/XGmzo7faqYzm/1Ggvohl0HoTztQJq3Sk4huGmvokzqo1q/PxxPumnk80k5uTqs
	 OqoLsbG6JDY7/EwPVvUNcwfmk6BwwkaYb4A8ZGmIt9uInIeR8Ub6PkmJzlQi7CXr/e8Hw
	 C3hoHD7JUGY/w1ma35vLx1pAFRBrqWjjp3aqT9T0Vh2LtuQOqwF3KhWR5olog08hPMxyW
	 tsPOeLlD98BHW+I/ZkV1s/HOqGPbJaDh8r49KT1DKeoTZEBQ+U2TTsDU0QAcK//Vsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov6ZED+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F00606A683;
	Wed, 30 Dec 2026 15:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov6ZED+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20001F000DA;
	Wed, 30 Dec 2026 15:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645944;
	bh=3U0zwzhDlWtJM6hoEmIkmnUzyE3CfVqoF/bbi5uIJ9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ov6ZED+p9DSkNS8RJJZ+uaAChujHVKwF01d8+5VQ4UmKA1Ifs0Lzn2UklwxxajreQ
	 Ifd5r7NL0Zj/U1uc2aKMcsH9HSf7yRDFDb2z5c+veHJu8yUr66po39ULyWmdr6OZyQ
	 D90htx5rteUFboZ7qCiaS5wWiQCgUhFgcpJK7HFGQieBgkUkeM2ossTbZ2gRCWSBV5
	 hJ0Q62MyZU97PwsF8z0PmDBnHMeOvkm0aaDEnAemQHAkq/hm6RbzwtwX7rga+2ueoF
	 9nVTooW7du0rVP2RlySPh8PNsy2SeYcJp85WlY0yEXID09fVRQx7hxRhNK7POAEOoV
	 KKbrhER+EsOBg==
Message-ID: <sashiko-outbox-293031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/26] fprobe: Avoid unaligned 64-bit shadow stack
 header accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261230150245.82233-21-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
 <20261230150245.82233-21-mhiramat@kernel.org>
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
Date: Wed, 30 Dec 2026 15:52:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fprobe: 32-bit header helpers break FPROBE_HEADER_FLAG on
  big-endian
--

commit 396227698689372b945988df7d3a5e7b7653d845
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Avoid unaligned 64-bit shadow stack header accesses

This commit replaces direct *(u64 *) accesses to fprobe's shadow stack
header with unsigned long helpers to avoid unaligned 64-bit accesses on
32-bit kernels.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 0ae19b0100b4f..a9b0431269336 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -168,20 +168,47 @@ static int del_fprobe_hash(struct fprobe *fp)
>  #define FPROBE_HEADER_FLAG		BIT_ULL(63)
>  #define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
> =20
> +/*
> + * Shadow stack slots are aligned to unsigned long, so split 64-bit head=
ers
> + * into two words on 32-bit kernels. The header is private to fprobe, so=
 word
> + * order does not depend on host endianness as long as write and read ma=
tch.
> + */
> +static inline void write_fprobe_header_raw(unsigned long *stack, u64 hea=
der)
> +{
> +#ifdef CONFIG_64BIT
> +	*stack =3D header;
> +#else
> +	stack[0] =3D (unsigned long)header;
> +	stack[1] =3D (unsigned long)(header >> 32);
> +#endif
> +}
> +
> +static inline u64 read_fprobe_header_raw(unsigned long *stack)
> +{
> +#ifdef CONFIG_64BIT
> +	return *stack;
> +#else
> +	return ((u64)stack[1] << 32) | stack[0];
> +#endif
> +}

[Severity: Medium]
Does hardcoding little-endian word order here break FPROBE_HEADER_FLAG on
32-bit big-endian kernels?

The shadow stack slot is not private to fprobe: if another function-graph
tracer unregisters while a traced function sleeps and fprobe reuses its
fgraph_array index, fprobe_return() can read a native 64-bit timestamp
written by graph_entry(), relying on FPROBE_HEADER_FLAG to stop.

On 32-bit big-endian kernels (such as 32-bit PowerPC), a native u64
timestamp puts bits 63..32 in stack[0] and bits 31..0 in stack[1].
Shifting stack[1] into the upper 32 bits checks bit 31 of that timestamp
as FPROBE_HEADER_FLAG, accepting roughly half of leftover timestamps.

fprobe_return() then keeps scanning foreign data with bogus IDs and sizes,
and if a decoded ID collides with a registered fprobe it can call a NULL
exit_handler or pass corrupt data.

Storing the upper 32 bits in stack[0] and lower 32 bits in stack[1] under
CONFIG_CPU_BIG_ENDIAN would keep FPROBE_HEADER_FLAG aligned with bit 63 of
native timestamps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150245.8223=
3-1-mhiramat@kernel.org?part=3D20
