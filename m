Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721627;
	b=usR3ztJH0NIt1Y3YiVCxr41iNw/Se5Li/rX1SIx9fSAIOsM/zi4tjDBE9nUdHLjPcpvd
	 0XIcMymZDkCHutT6msBTvnC/oLBbmTY2PZIcUH4QY/Kg3gTaQRESsqiIMZ6ov/h3bON5J
	 F1WXT4ItMjMrC4N+7igi0J/+bjb/fjCz4GHs/p5/YitNJdzUW9Zls3LgeeQtNb4p9SoH8
	 7UCNHuTqkOuaUOy/4RMbW331B2bkVWDjx3hwZarf/oVGnrBCGUJ78kh2DV2oL7vMkcVxk
	 uTbdlykQYeGeUDEnsncDfATEERL/q2FUN4t5wONMaKm9wgff3XB1JWmw/06F9AbsQZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZRT5UApb66NW81QQrdJUE1Lq5RZNOmQCG8RtDEb15vI=;
	b=V2Hw2OQXPV5t8Jsfd2mEhPch6hJO72pisvzpjyPqhdeBJg/ApV/JCkGavGgKsxhYjKZ8
	 uv6J9ZWm1F/E4+OIzIXUxhvUBGxQ2JzYT4FgVNDXd/+vCNSpNLGEMcCe6cMFed/SoGxxp
	 hThihW3QSsMF7/smCn1ZRcn1cSP1r95nqJqFU3aYxPWlkEVeMxmd+6OioNBJRO/lUSnD+
	 YTSrDBB5FzRymjdh9j9cJq2soIP12yQHbrQxRl2KWMyEDl77hEwCsUFdlNIe0UZBEOJwk
	 zRmJiEvoSCAwYzjCAXcV1TB/IYJ4jGnZd1SDRbtZhI/WUy0SGnaGYANzJL3Zxekt/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbIsGXFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28967606A31F;
	Thu, 31 Dec 2026 12:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbIsGXFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA53E1F000DC;
	Thu, 31 Dec 2026 12:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721626;
	bh=ZRT5UApb66NW81QQrdJUE1Lq5RZNOmQCG8RtDEb15vI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QbIsGXFDZ0pEH1Fs3WeYVoGnUaubU7IpDEIyNUMyjkiInwenlMSZ9n+DoWwbsRPIP
	 CvetkIdHAriw75yU7kYb9aY+NUQsU4aWoRpbbWTX5MRkhk1ixRzpRhIEAXfWzEsVW4
	 TtsbBGwmaFPUEBMVsiskbtAu6JTfJC+tm7IBbELPiz7UeBbm9gKZ960tSscRWPvXXA
	 DSTBFV7hCsxosh3pUWVFGNWsJjZkOL2OKuiXBj25sL+q3yEj6pI+j/yV0QK253r2ry
	 3S1dJVeBtK9lBOFWM5v3b7zVgLHm3FihHd1Sdvqns51RlHQ19rnIYT+DesTJYhT+b9
	 VOVWgkkcYlu/Q==
Message-ID: <sashiko-outbox-293959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/26] fprobe: Pin owning modules in
 register_fprobe_syms()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261231121228.93954-14-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
 <20261231121228.93954-14-mhiramat@kernel.org>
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
Date: Thu, 31 Dec 2026 12:53:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] fprobe: declare __free(kfree) pointers at allocation sites
- [Low] fprobe: redundant full kallsyms scan in register_fprobe_syms()
--

commit 48d5335a40722cad5a57b8c31c2e4b922b09a847
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Pin owning modules in register_fprobe_syms()

This commit updates register_fprobe_syms() to pin owning live core modules
under RCU after resolving symbol addresses, re-verify the addresses when
any module was pinned, and release the module references after
register_fprobe_ips() completes.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index f0db25f705659..4b57fd7f6dbe3 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -1144,19 +1144,68 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
>   */
>  int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
>  {
> -	unsigned long *addrs;
> -	int ret;
> +	struct module **mods __free(kfree) =3D NULL;
> +	unsigned long *addrs __free(kfree) =3D NULL;
> +	unsigned long *verify_addrs __free(kfree) =3D NULL;
> +	bool has_mod =3D false;
> +	int i, ret;
> =20
>  	if (!fp || !syms || num <=3D 0)
>  		return -EINVAL;
> =20
> +	mods =3D kzalloc_objs(*mods, num);
> +	if (!mods)
> +		return -ENOMEM;
> +
>  	addrs =3D get_ftrace_locations(syms, num);
>  	if (IS_ERR(addrs))
>  		return PTR_ERR(addrs);

[Severity: Low]
Can mods, addrs, and verify_addrs be defined and initialized at their
allocation sites instead of being declared as NULL at the top of
register_fprobe_syms()?

Following the cleanup.h convention here also lets verify_addrs live
inside the if (!ret && has_mod) block so it is freed before
register_fprobe_ips() runs.

[ ... ]

> +	/*
> +	 * Re-verify resolved addresses after pinning modules to close any
> +	 * module-unload/reload address-reuse window after lookup.
> +	 */
> +	if (!ret && has_mod) {
> +		verify_addrs =3D kzalloc_objs(*verify_addrs, num);
> +		if (!verify_addrs) {
> +			ret =3D -ENOMEM;
> +		} else if (ftrace_lookup_symbols(syms, num, verify_addrs) ||
> +			   memcmp(addrs, verify_addrs, num * sizeof(*addrs))) {
> +			ret =3D -ENOENT;
> +		}
> +	}

[Severity: Low]
Does calling ftrace_lookup_symbols() a second time here trigger an
unnecessary full vmlinux and module symbol scan whenever any symbol
belongs to a module?

When num > 1 and has_mod is true, at least one symbol is not in vmlinux,
so kallsyms_on_each_symbol() cannot exit early and linearly decompresses
every vmlinux symbol again before module_kallsyms_on_each_symbol()
re-acquires module_mutex and walks all loaded modules.

Pinning live core modules during a single lookup pass under module_mutex
(as register_fprobe() does), or re-verifying only the entries with
mods[i] !=3D NULL against their already-pinned modules, would avoid the
second full scan and the verify_addrs allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231121228.9395=
4-1-mhiramat@kernel.org?part=3D13
