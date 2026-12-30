Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639105;
	b=uMmn1RSvCDV0UMgttyy3vf8z5TsiCgCaFptReAx+5Wq7IV3XdlklnNyCdFktY0JrEc65
	 UftXIUdMXzjK4CkSgP4JcjDCf1FEnFFWhIygzwHohlivcJH+IZDS+w7KJDSIL+RsGrvIm
	 zZSZAgwT949YEu/Nw9X0um6glL7d05n2FLMud24W8IZU4JunRv4tWhTzwUeGkPnBJauqN
	 bXz5pTBNqvZPsKNfjgHTi3Xfsjfl2/kRmJ0YziLu0q/ygWX7CPK3zZq5Ty2+0cM46uVMY
	 y86JI8JzO7LylPTv9peaVbk08+f31E2DRPoGsEuBbfkvr3Q9CACdnINJRZGoejUPEFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9WhrHcn5OLZngjKaTAm4cuXcQjL8UYbHvyk77zMioys=;
	b=NFzuiIdc8LwJ+mMpMZHy+4+g7dxFGNqxE4QvIoi910dLtFwClqatCaScV/9rYg/VB3pE
	 0WcWahi0KsVaaLj9g21GpKgmVT8FRWJlBF1W6NoOvHJWtpPPutpslRKnwgYoymzF5e8Bp
	 Mc0pyzZlBw8zn9ECezpDb3/dvydlwxogory/HMqgLwuj4rDHoxlaPRrjwBn8LR9E/r1pJ
	 1VCZ2PLPGDxlrjN3aRHeah+35mJmiobWbXX8MU9OOEtS4fxZ4H4WuVwkMdLybJw5Xe9L/
	 wDJrGnTG/jU44W13caUNJ9RHAovbMbMCI7gujebAxN9oYlpzaJMs2ZtYrv9etbtncYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goW0RgLP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F50C606A68E;
	Wed, 30 Dec 2026 13:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goW0RgLP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD8E1F000DA;
	Wed, 30 Dec 2026 13:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639104;
	bh=9WhrHcn5OLZngjKaTAm4cuXcQjL8UYbHvyk77zMioys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=goW0RgLPPaYKEbAPslk9fcu+n+ouKiekHUGfDubvt/MJ+vSp8rXc7V78w2XweJan+
	 XY/cdCvuVNpGnpyNemLL3HEMO2+QU0Auwd5InZoKACoqGzwL7hMdD/3fngrqtc5n0X
	 2iYLQl6OADxOpy1+RJMPIM5ncgAcuT3S5kzKTEYZIKpGLSOXe6I9JvZW57a2rQAzqk
	 amrd2kqoT+aLA8bknas9ouEBM9EDWFEBb/MRZgo9cUdtgm5Fgob97WU+tAG3bGoSap
	 iMrt3m6A62LDj+wq97Ix3LhZzSgKcSst6mvCotjEIcJmivGwjevPAf/nMjrbRxRzFq
	 sfKF2MJIBFQhA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 13/26] fprobe: Pin owning modules in register_fprobe_syms()
Date: Wed, 30 Dec 2026 22:58:22 +0900
Message-ID: <undine-1798639102455694236-6fb851e19f87c9f2@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291893@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-14-mhiramat@kernel.org> <sashiko-outbox-291893@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 17:09:34 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] fprobe: UAF in register_fprobe_syms() pinning
>   MODULE_STATE_UNFORMED module
> - [Low] fprobe: commit message says skipping coming modules instead of
>   -ENOENT
> - [Low] fprobe: __free(kfree) vars initialized to NULL in
>   register_fprobe_syms()
> --
> 
> commit 9dd29b8b2b13d2b5827244926798964af4d9fbb1
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> fprobe: Pin owning modules in register_fprobe_syms()
> 
> This commit updates register_fprobe_syms() to take references on the
> modules owning resolved symbols around register_fprobe_ips() so they
> cannot unload concurrently.
> 
> > Pre-allocate mods[] before lookup, pin owning live modules under RCU
> > (skipping coming modules) around register_fprobe_ips(), and release the
> > references afterward.
> 
> [Severity: Low]
> Is "skipping coming modules" accurate here?  When module_is_coming(mod)
> is true, register_fprobe_syms() sets ret = -ENOENT and breaks out of the
> loop, failing the whole registration rather than skipping the symbol.

Oops, thanks.

> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 29b1780719ebe..9ff666255f915 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> > @@ -1143,19 +1143,41 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
> >   */
> >  int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
> >  {
> > -	unsigned long *addrs;
> > -	int ret;
> > +	struct module **mods __free(kfree) = NULL;
> > +	unsigned long *addrs __free(kfree) = NULL;
> > +	int i, ret;
> >  
> >  	if (!fp || !syms || num <= 0)
> >  		return -EINVAL;
> >  
> > +	mods = kzalloc_objs(*mods, num);
> > +	if (!mods)
> > +		return -ENOMEM;
> > +
> >  	addrs = get_ftrace_locations(syms, num);
> >  	if (IS_ERR(addrs))
> >  		return PTR_ERR(addrs);
> 
> [Severity: Low]
> Per the cleanup.h conventions, mods and addrs can be defined and
> initialized with __free(kfree) at their allocation sites instead of
> being declared = NULL at the top of the function.

No, I would like to keep it defined at the entry.

> 
> > -	ret = register_fprobe_ips(fp, addrs, num);
> > +	/* Pin owning modules so they cannot unload before registration completes. */
> > +	ret = 0;
> > +	scoped_guard(rcu) {
> > +		for (i = 0; i < num; i++) {
> > +			struct module *mod = __module_text_address(addrs[i]);
> >  
> > -	kfree(addrs);
> > +			if (mod && (module_is_coming(mod) || !try_module_get(mod))) {
> > +				ret = -ENOENT;
> > +				break;
> > +			}
> > +			mods[i] = mod;
> > +		}
> > +	}
> > +
> > +	if (!ret)
> > +		ret = register_fprobe_ips(fp, addrs, num);
> > +	for (i = 0; i < num; i++) {
> > +		if (mods[i])
> > +			module_put(mods[i]);
> > +	}
> 
> [Severity: Medium]
> Can this pin a module in MODULE_STATE_UNFORMED and trigger a
> use-after-free in module_put()?
> 
> When a module's init fails in do_init_module(), mod->state is set to
> MODULE_STATE_GOING, module_put() drops mod->refcnt from 2 to 1 (not 0),
> and free_module() runs unconditionally.  free_module() sets mod->state
> to MODULE_STATE_UNFORMED before mod_tree_remove() and free_mod_mem().
> 
> Because module_is_live() only checks mod->state != MODULE_STATE_GOING,
> try_module_get() succeeds once mod->state becomes MODULE_STATE_UNFORMED:
> 
> CPU0                              CPU1
> register_fprobe_syms()            do_init_module() -> free_module()
>   rcu_read_lock()
>   __module_text_address()
>     (sees MODULE_STATE_GOING)
>                                     mod->state = MODULE_STATE_UNFORMED
>   module_is_coming(mod) -> false
>   try_module_get(mod) -> true
>   mods[i] = mod
>   rcu_read_unlock()
>                                     mod_tree_remove(mod)
>                                     synchronize_rcu()
>                                     free_mod_mem(mod)
>   register_fprobe_ips()
>   module_put(mods[i])  <-- use-after-free
> 
> Checking READ_ONCE(mod->state) != MODULE_STATE_LIVE ||
> !try_module_get(mod), as get_modules_for_addrs() does in
> kernel/trace/bpf_trace.c, would reject coming, going, and unformed
> modules alike.

Good catch! OK, let me fix it.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
