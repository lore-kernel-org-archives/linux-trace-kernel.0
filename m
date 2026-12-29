Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564274;
	b=OBzTtZhou1jPXdEIDhZXmm9SjV/UeeuNQtvpXhSMmI7k247pg+MJ3GTsCTipxkafhOjJ
	 DnTfZH6MbqR1kH+y+m5XnFSBWdvtki0L9+BLP1QmQtxT2hBmnrnHVba1ivFJSY1NUSbtD
	 AXGFJTkfUKedmk92HSroBZEH7eu3p+u9p4CfT7oM6fcY5haSuKogTsAT8yd00EY39YM2x
	 9fiJ9h1JtVJ11G71sH10do8PrNRlJ8OpfCk6jX/y/Jp7Nr9B0iZqDMPEgizDqagO7hFFx
	 bRjUH9+TZG0uRjZ29myLIUSccfqyATpFSPHWnI+e6u1lRqYLRaBU767bNijrGxRcqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rP21HVX1IqNVcXLpQTOb1LzjXQdlqrK8u3MU0FZ8t1E=;
	b=t9O/WcxWV7JzLOZ4BfP6HicA/kfZum9kezWuWw5SrzIi9pbA0QHbKWSkPme11cT8h592
	 laXBiztmuWiI55+vQDkhe+Yf8+f0MC8fMPmNY7gSgO+LIajAV/U+oC73tlJ7YkOY1yBuX
	 Sfh710TTDoyofNgo8Yh9tw5mYlIJrHLHJCewRo4u5iQBJJA+CLIv96zm+eeGo1i7EeiMJ
	 9RnJkhy9bNxs/WCAKYYtucrgrbM1BxSCsEUI3XpGmS2zHR47HTadnDtckZTCPJ4aBVEoy
	 lZx/63Cf18bbjImb8GGX3rSL/twloehwtv6kT73zRxobO6nk/8le6wPVSBa+tqohKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHUNuDYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477DC606A31F;
	Tue, 29 Dec 2026 17:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHUNuDYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056A41F000D9;
	Tue, 29 Dec 2026 17:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564274;
	bh=rP21HVX1IqNVcXLpQTOb1LzjXQdlqrK8u3MU0FZ8t1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SHUNuDYepDAw8Ge3l+Yve2pu8pdeednDnd9nmcZmUV2OcpGrxZ0OiVqUlG/1m/DZa
	 lCnFi7QWJqHxaEiSAbqrLo23G70UXmnXeMn1TMiJ8rcnz40EZ9uf6os1OkLlBbA8HV
	 w/MerTxfoeByIrt0ai0B1JoVpkKUYJPjctABvwv7dRK4Ak8iAFioPT4VZfFlcsGv5o
	 J9Y3SsvnhkxSa5wJCUQVNhRwrAN79hygpG5ovGXTAottnNQ0ujf/BMyKCXD0la95tz
	 lu943LF15dpnvfi+ndMY9beALwzo0gmi0UBFHdmVuVODRz2FgzStHiwgls+WXvPggE
	 8tLf5Y4xSPAQg==
Message-ID: <sashiko-outbox-291899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/26] fprobe: Use unaligned accessors for shadow stack
 header
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-21-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-21-mhiramat@kernel.org>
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
Date: Tue, 29 Dec 2026 17:11:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fprobe: unaligned header accessors degrade strict-align
  hot-path codegen
- [Low] fprobe: missing Fixes trailer for unaligned shadow stack header
  fix
--

commit 6abcf45778d2e841ad3422d02e461dfaa27fce6e
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> fprobe: Use unaligned accessors for shadow stack header
>
> Shadow stack slots returned by fgraph_reserve_data() are aligned to
> unsigned long, so 64-bit fprobe headers on 32-bit architectures may sit
> on a 4-byte boundary. While 32-bit targets supporting fprobe split 64-bit
> accesses into two 32-bit operations, direct *(u64 *) casts still trigger
> CONFIG_UBSAN_ALIGNMENT warnings.
>
> Use put_unaligned() and get_unaligned() for reading, writing, and
> zero-terminating the 64-bit fprobe header on the shadow stack.
>
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[Severity: Low]
This fixes a CONFIG_UBSAN_ALIGNMENT issue introduced when the shadow stack
header switched to direct u64 accesses.  Should it include:

  Fixes: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 8dab8843111f8..bfd332bfbefd5 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -160,17 +161,20 @@ static int del_fprobe_hash(struct fprobe *fp)
>  static inline bool write_fprobe_header(unsigned long *stack,
>  					struct fprobe *fp, unsigned int size_words)
>  {
> +	u64 header;
> +
>  	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
>  		return false;
> =20
> -	*(u64 *)stack =3D FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS=
) | size_words;
> +	header =3D FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | siz=
e_words;
> +	put_unaligned(header, (u64 *)stack);
>  	return true;
>  }
> =20
>  static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
>  				      unsigned int *size_words)
>  {
> -	u64 header =3D *(u64 *)stack;
> +	u64 header =3D get_unaligned((u64 *)stack);
> =20
>  	*id =3D (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
>  	*size_words =3D header & MAX_FPROBE_DATA_SIZE_WORD;

[Severity: Medium]
Does using get_unaligned() and put_unaligned() here (and for the terminator
in fprobe_fgraph_entry()) regress hot-path code generation on strict-align
architectures?

On default portable RISC-V and LoongArch builds,
HAVE_EFFICIENT_UNALIGNED_ACCESS is off and -mstrict-align is enabled, so
these accessors expand to 1-byte-aligned __packed struct accesses.

Because fgraph_reserve_data() and fgraph_retrieve_data() return opaque
pointers, each 64-bit header read or write degrades into 8 byte-wise loads
or stores plus shifts and bitwise-or ops on every probed function entry and
exit.

Since shadow stack slots are already aligned to sizeof(unsigned long),
accessing *stack directly on CONFIG_64BIT and splitting across stack[0] and
stack[1] on 32-bit would avoid CONFIG_UBSAN_ALIGNMENT warnings while keeping
word-sized accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D20
