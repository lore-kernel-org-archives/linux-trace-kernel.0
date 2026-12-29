Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564175;
	b=uGTFHZ6lup81HMnb7Gvhhz9QmvWky2j0N4fpQLKLKFRWxsodkVIePMLoZcwbJpJCSCmz
	 NBm8kr49/vHNkTktcBAOwZhKk09+t+IVdulE+KBp7aw2x7DKQdSdNkD1ufA9q8VvRCWdw
	 I7pOPpDaqPOLttnhDPWjwxkc8sOpE3s/mLM9l2+azH7TgtUFKiq14qL15LZTMLsyAuc/D
	 VbYZKgypDd0l5NEH/RqB9mkokiWuyKq/jdNGlxGMgYNvZ1130OKjQ3i1cAD8JEM1ouX1o
	 bEkrwyiZ3l2vY2C2L5Ml0k+Rh/hIl2ngYQIQcRJl11l7l2ThSlE1ts6zxT/pPtaj0wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o0IpnGI5k6scxm9nLn/VC6usX+hEKdvCZqvoCvgBGOw=;
	b=i91+g6YfrOuA5OK5OIWHtGZUuyvgI8alFcvLsbwgJDykEGBGpa/rcB9QBUcgHBQjRR2N
	 K9bA1HAbkLRQh73+/+MtG9W31HjBFleQI1KVkNO/1UvDMIyWdc8hreuTCHfhpCvE7RRS0
	 DGkvHjzZMK8O6eAYcW5RoYA4qcjSvWnvjLdP5RnJ1KF/lO9JBq7gMdl/ZR2rqWv4lZ/Hh
	 4Mu4teQBSMFFQvLTjpLMtZjAdskB+YtCwP2HWFEYJzB890/WAP33B8YhQPWl5NnDXxKFU
	 TBcih+wGQLjMSRaqBYqz8/UNpXiYla5PEFJnfhmsAXAfKm49wnhEdqFNtvkJH2ufEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTVIbhAS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449A4606A31F;
	Tue, 29 Dec 2026 17:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTVIbhAS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96EF61F000DD;
	Tue, 29 Dec 2026 17:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564175;
	bh=o0IpnGI5k6scxm9nLn/VC6usX+hEKdvCZqvoCvgBGOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cTVIbhASuC1czGAuW13oVxYalHqhI1xtTimCoUkORZzFg8/tySUO1jvmx2UlN+VMO
	 J9yQNmpjUokVr05+FMvtIm6mCNQeiJIkq6lXwqs+uKOLFH0/D4H1kuH49N9eBh35g5
	 s5pdp/g0Szd8l1F6KcwjFIK3ednG1niQfDlFuIpfuHVHn2Mhy8bi6kVTNpWrRxShKE
	 Rg+spHO/Epe62OmLUAXd6wuZFaUTi1uf3ScXRSvSso5ElnjEORTzSEX8v4DXMTPqz3
	 h0F33UUZmHQ6/WQURKyCNGI+Gu0x4ZbPL8yXQMWIWKBkhP+4sHtRjuGoG1awAns8Un
	 Vx/6G/jZqn/4g==
Message-ID: <sashiko-outbox-291893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/26] fprobe: Pin owning modules in
 register_fprobe_syms()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-14-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-14-mhiramat@kernel.org>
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
Date: Tue, 29 Dec 2026 17:09:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fprobe: UAF in register_fprobe_syms() pinning
  MODULE_STATE_UNFORMED module
- [Low] fprobe: commit message says skipping coming modules instead of
  -ENOENT
- [Low] fprobe: __free(kfree) vars initialized to NULL in
  register_fprobe_syms()
--

commit 9dd29b8b2b13d2b5827244926798964af4d9fbb1
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Pin owning modules in register_fprobe_syms()

This commit updates register_fprobe_syms() to take references on the
modules owning resolved symbols around register_fprobe_ips() so they
cannot unload concurrently.

> Pre-allocate mods[] before lookup, pin owning live modules under RCU
> (skipping coming modules) around register_fprobe_ips(), and release the
> references afterward.

[Severity: Low]
Is "skipping coming modules" accurate here?  When module_is_coming(mod)
is true, register_fprobe_syms() sets ret =3D -ENOENT and breaks out of the
loop, failing the whole registration rather than skipping the symbol.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 29b1780719ebe..9ff666255f915 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -1143,19 +1143,41 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
>   */
>  int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
>  {
> -	unsigned long *addrs;
> -	int ret;
> +	struct module **mods __free(kfree) =3D NULL;
> +	unsigned long *addrs __free(kfree) =3D NULL;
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
Per the cleanup.h conventions, mods and addrs can be defined and
initialized with __free(kfree) at their allocation sites instead of
being declared =3D NULL at the top of the function.

> -	ret =3D register_fprobe_ips(fp, addrs, num);
> +	/* Pin owning modules so they cannot unload before registration complet=
es. */
> +	ret =3D 0;
> +	scoped_guard(rcu) {
> +		for (i =3D 0; i < num; i++) {
> +			struct module *mod =3D __module_text_address(addrs[i]);
> =20
> -	kfree(addrs);
> +			if (mod && (module_is_coming(mod) || !try_module_get(mod))) {
> +				ret =3D -ENOENT;
> +				break;
> +			}
> +			mods[i] =3D mod;
> +		}
> +	}
> +
> +	if (!ret)
> +		ret =3D register_fprobe_ips(fp, addrs, num);
> +	for (i =3D 0; i < num; i++) {
> +		if (mods[i])
> +			module_put(mods[i]);
> +	}

[Severity: Medium]
Can this pin a module in MODULE_STATE_UNFORMED and trigger a
use-after-free in module_put()?

When a module's init fails in do_init_module(), mod->state is set to
MODULE_STATE_GOING, module_put() drops mod->refcnt from 2 to 1 (not 0),
and free_module() runs unconditionally.  free_module() sets mod->state
to MODULE_STATE_UNFORMED before mod_tree_remove() and free_mod_mem().

Because module_is_live() only checks mod->state !=3D MODULE_STATE_GOING,
try_module_get() succeeds once mod->state becomes MODULE_STATE_UNFORMED:

CPU0                              CPU1
register_fprobe_syms()            do_init_module() -> free_module()
  rcu_read_lock()
  __module_text_address()
    (sees MODULE_STATE_GOING)
                                    mod->state =3D MODULE_STATE_UNFORMED
  module_is_coming(mod) -> false
  try_module_get(mod) -> true
  mods[i] =3D mod
  rcu_read_unlock()
                                    mod_tree_remove(mod)
                                    synchronize_rcu()
                                    free_mod_mem(mod)
  register_fprobe_ips()
  module_put(mods[i])  <-- use-after-free

Checking READ_ONCE(mod->state) !=3D MODULE_STATE_LIVE ||
!try_module_get(mod), as get_modules_for_addrs() does in
kernel/trace/bpf_trace.c, would reject coming, going, and unformed
modules alike.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D13
