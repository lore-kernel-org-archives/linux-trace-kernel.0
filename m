Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563962;
	b=x9rNEuPD0mvPJGDatpFJYPPqi1pgZOix35dUDQrQYH7Hmr+8CqSGsqMDThI/UqBm9IJ3
	 ke2nJcfpe6OpnqHZab5js4CaB9LWAJqV95SKJM7w5dME7TlO+r3kjz56pHkxVD5qcTowk
	 mKq2o9PICpQlP53CNrdWLh3RuUUgWm0+ISp7XA9AZ/uAuPZAhuOI8nqgMAxmms6fNf9gt
	 jKTcgjpk2gi0EU8xX3MpBZorbM0xxv7gKMz2XCtvUoQZd1yjdgdwVmNEBrFwTp8AIzAbQ
	 qEPk4GM+dPZbt1rDyERj3wZvY4XTjznSUISLQHv+Lc5CIuBr9qOTT25zm7OlfbHGzVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DlVvV4ZUctBZPqHx6sNMiFMHKqooaalo/IfcdXAq5ns=;
	b=k7sxHfD/b3sTw1SXVOXGG5Z0MAayJCzDwkxX9TE4nEITWpyMdRqwQHxyeK9zmzXnaHMG
	 s5hLWHqEKPXyG7I4W4+5fEc/AZvjFKPnbWqbllw1vk5qc2wEi6+8hF5BpuLmVAaAXIbe5
	 IA2a9f2lr69RbrZiGMfuWLUAKNV/PuetX9udSe3rcDBk+45lBadyL/ovH7V9GrrTFoNMU
	 Txi/nLVzH76gDQOg3EYQumvTmHK4yE1ocCyfl/PlXIwrTa/VHFC3X1AGhoJw6I8l59F35
	 MBrRuM48SdiNTW6HMohOBCUIZU9uPPR4GnWkSZrEDDP/vTg8Zzs32tycvKW+iEi9y+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1yGNiLl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F44606A687;
	Tue, 29 Dec 2026 17:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1yGNiLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDD61F000E4;
	Tue, 29 Dec 2026 17:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563961;
	bh=DlVvV4ZUctBZPqHx6sNMiFMHKqooaalo/IfcdXAq5ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m1yGNiLln6AH2XQ0bG45YO54XD9MFnviXec1wTN/8GtGYNGTumVl3bL9LwPZAdUPW
	 xNmyTzDk6PQWM5rKDb8SwgMuH4s/f4ETOdd9LneTNpfkTW9USHnnQ8sRLCi7M30o52
	 BAaizC9dY2qly5G0CzU+hHjdORTLb4OEeDwm8JOEJtuGOLMCK4UcwqeX7zdz7hKSCM
	 V63VYgTSrmL/mLsGcOGjQeDgsslgzGe+4+99dOpaHnFYhMNtSf2VZVGOC42ZpL6aKJ
	 wViwwnohQnOwF7ePSa6yzfbFLcA5iln2lsw+Sw8zYgGpqoaPMNfX/D/0ZJ2wIGwuKc
	 et9j5NvcRkiNg==
Message-ID: <sashiko-outbox-291878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/26] fprobe: Separate ftrace and fgraph IP lists on
 module unload
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-4-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-4-mhiramat@kernel.org>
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
Date: Tue, 29 Dec 2026 17:06:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: split __free(kfree) declaration and init in
  fprobe_module_callback()
--

commit 23579030a3be1b340e55c2276cfbf11f6c839d79
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Separate ftrace and fgraph IP lists on module unload

This commit splits module-unload IP tracking in fprobe_module_callback() in=
to
separate ftrace and fgraph lists and removes each ops's IPs separately so an
IP belonging to only one ops does not abort filter updates on the other.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 5d7ca66021fc2..3acd33e8f9e8b 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -745,7 +739,9 @@ static int fprobe_remove_node_in_module(struct module=
 *mod, struct fprobe_hlist_
>  static int fprobe_module_callback(struct notifier_block *nb,
>  				  unsigned long val, void *data)
>  {
> -	struct fprobe_addr_list alist =3D {.size =3D FPROBE_IPS_BATCH_INIT};
> +	struct fprobe_addr_list ftrace_alist =3D {.size =3D FPROBE_IPS_BATCH_IN=
IT};
> +	struct fprobe_addr_list fgraph_alist =3D {.size =3D FPROBE_IPS_BATCH_IN=
IT};
> +	unsigned long *addrs __free(kfree) =3D NULL;
>  	struct fprobe_hlist_node *node;
>  	struct rhashtable_iter iter;
>  	struct module *mod =3D data;
> @@ -754,26 +750,33 @@ static int fprobe_module_callback(struct notifier_b=
lock *nb,
>  	if (val !=3D MODULE_STATE_GOING)
>  		return NOTIFY_DONE;
> =20
> -	alist.addrs =3D kzalloc_objs(*alist.addrs, alist.size);
> +	addrs =3D kzalloc_objs(*addrs, FPROBE_IPS_BATCH_INIT * 2);

[Severity: Low]
Can addrs be defined and initialized in a single statement right after the
MODULE_STATE_GOING check instead of declaring it as NULL at the top of
fprobe_module_callback()?

This isn't a bug, but the cleanup.h convention is to define and initialize
__free() variables together when doing so gives the right scope.  Moving the
declaration to the kzalloc_objs() call after the early return also avoids
running the __free(kfree) cleanup on non-MODULE_STATE_GOING notifications.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D3
