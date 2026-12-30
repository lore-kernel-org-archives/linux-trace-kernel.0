Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645775;
	b=DMVdijE2A6neFr7+tqVq3G6g96jSC2goCLHnhmf+fZ6FlnMdK+77kOgIhxITzmzZhchJ
	 tIjxmOde+w+cmdtfElio4PlOUAc13LkLCHDKNDWoI119fJEFdHf0zqLrNlmAGwL9w0vaC
	 h4KWh8X68wgHC9BVA71irSysMPjDyqST2jLOwry7VtboRyQXAwoqaWrP5nn9DdK5snjO6
	 0ucb9VshS4uhWrkldaWTos0fi+zhQLV5hN2R/UWypzx7Nd3Aw1LhXetBWep8PHANDFzUw
	 LRhTYt6xAGMbgSZqcgvGAiKmHUKKPCyDAJkeD454r0FcY8GmIzbdkhhjLncSRO2c7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645775;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y1/xsPImT9u95MkERIp5nH0+Th2wtpe6c5YUCVdPrQc=;
	b=CQXGWgRlak+e7VdebTDGWfF8fiulCqZ5fWWjKGCvb7PUyeU9uFKaxRWvPTU+JGUfu2v3
	 09gZnWrTuqpAbyWlkbNMw/uf/tdOr9xr1WUjw2vinhyUwTzZimy31HEn+SZPJecCxqJMs
	 NHXuFoedOyXahBDLRsdiLaqLAIFqi6X3Q+BadReQdgZsO2dPUF5DAhhLpZjqY8JkAQ5YB
	 PgsDcHbEqe555bEBkEQntRTfU9kBniGws0/sQXlBJqIDXW0cdF3IOF9HiFxDpP/8kX2dY
	 /39qCpjy8HuvS3gsNUOUKwQRI7qNzKnc/JsmwGEuUser6OBWmde1mK2XkaDscQBjkLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nes986bp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A2C606A31F;
	Wed, 30 Dec 2026 15:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nes986bp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE41F1F000DA;
	Wed, 30 Dec 2026 15:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645774;
	bh=Y1/xsPImT9u95MkERIp5nH0+Th2wtpe6c5YUCVdPrQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nes986bp6fqSi3Qk+FDGwABiyOCAItydUzd0+vs/LyUkKtK56PthgV3eu61Etg2to
	 LGMKdPBaTZPRdPSDRhkFbrqgJfZ8fPq71q+TfC4yXS40uiyfEFIJXsmcaYhx1+ZQhY
	 4FXnX+yH8T0M1BBpLZnRNIVlSJbC6g4eqzEvP5p96LOpaRudxmnZ7EuIJrkBV1H3Hq
	 SuXv9oWzoN9ylxJMJEzYbxp/DafOkv/j1kWFJv1CKKi1jw2QLU0IaWxXOVGZVL71k8
	 P06ggx32EIhi0TIi58uekj70vvVAZG9K0CfnDGIhgwyGbWLASvBW6NtsyvFCbfs4Ud
	 u2KwWA95BHTrQ==
Message-ID: <sashiko-outbox-293021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/26] fprobe: Pin owning modules in
 register_fprobe_syms()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261230150245.82233-14-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
 <20261230150245.82233-14-mhiramat@kernel.org>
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
Date: Wed, 30 Dec 2026 15:49:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fprobe: TOCTOU race in register_fprobe_syms() module pinning
- [Medium] fprobe: register_fprobe_syms() pins MOD_INIT_TEXT freed
  during init
- [Low] fprobe: split __free(kfree) declarations in
  register_fprobe_syms()
--

commit 8135535907de088417f8c22472746fc36fb0580f
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Pin owning modules in register_fprobe_syms()

This commit pins the owning live modules under RCU in
register_fprobe_syms() around register_fprobe_ips() so modules cannot
unload before fprobe registration completes.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 29b1780719ebe..e32410724a99a 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -1143,19 +1143,42 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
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
This isn't a bug, but Cleanup API convention is to define and initialize
__free() variables in a single statement at their allocation point rather
than declaring them as NULL at the top of the function.  Both mods and
addrs are allocated unconditionally at top-level scope after the argument
check, so they can be declared where kzalloc_objs() and
get_ftrace_locations() are called.

> =20
> -	ret =3D register_fprobe_ips(fp, addrs, num);
> +	/* Pin owning modules so they cannot unload before registration complet=
es. */
> +	ret =3D 0;
> +	scoped_guard(rcu) {
> +		for (i =3D 0; i < num; i++) {
> +			struct module *mod =3D __module_text_address(addrs[i]);
> =20
> -	kfree(addrs);
> +			if (mod && (READ_ONCE(mod->state) !=3D MODULE_STATE_LIVE ||
> +				    !try_module_get(mod))) {
> +				ret =3D -ENOENT;
> +				break;
> +			}

[Severity: Medium]
Can this pin a MOD_INIT_TEXT address that do_init_module() is about to
free?

__module_text_address() matches both MOD_TEXT and MOD_INIT_TEXT.  In
do_init_module(), mod->state becomes MODULE_STATE_LIVE before init memory
is freed, and try_module_get() does not stop do_init_module() from
freeing it:

CPU0                              CPU1
                                  do_init_module()
                                    mod->state =3D MODULE_STATE_LIVE
register_fprobe_syms()
  get_ftrace_locations()
  __module_text_address()
  try_module_get(mod)
  register_fprobe_ips()  <-- installs MOD_INIT_TEXT IP
                                    ftrace_free_mem(... MOD_INIT_TEXT)
                                    mod->mem[MOD_INIT_TEXT].base =3D NULL
                                    queue_work(... init_free_wq)

ftrace_free_mem() only clears ftrace_trace_arrays, leaving the stale init
IP in fprobe_ip_table and the fprobe ftrace ops even across module unload.
A later unregister_fprobe() then fails in __ftrace_match_addr() with
-EINVAL and aborts removing the remaining live IPs in the batch.

Rejecting within_module_init(addrs[i], mod) inside the RCU loop avoids
probing ephemeral init text.

> +			mods[i] =3D mod;
> +		}
> +	}
> +
> +	if (!ret)
> +		ret =3D register_fprobe_ips(fp, addrs, num);

[Severity: Medium]
Is there still a TOCTOU window between get_ftrace_locations() and pinning
the owning module here?

get_ftrace_locations() resolves module symbols via ftrace_lookup_symbols(),
which drops RCU or module_mutex before returning raw addresses.  If the
original module unloads before scoped_guard(rcu), __module_text_address()
returns NULL and mods[i] is left NULL without checking core_kernel_text():

CPU0                              CPU1
register_fprobe_syms()
  get_ftrace_locations()
                                  delete_module(M1)
                                    mod_tree_remove(M1)
                                    free_mod_mem(M1)
  scoped_guard(rcu)
    __module_text_address() -> NULL
    mods[i] =3D NULL
                                  load_module(M2)  (reuses address)
                                    ftrace_module_init(M2)
  register_fprobe_ips()  <-- probes unpinned M2 (still unformed)

If M2 already reached MODULE_STATE_LIVE at the recycled address before
scoped_guard(rcu), this instead pins M2 and attaches the fprobe to an
unrelated function because addrs[i] is never re-verified against syms[i].

Pinning modules during symbol lookup under module_mutex (as
register_fprobe() does), or rejecting !mod && !core_kernel_text(addrs[i])
and re-verifying the symbol after pinning, would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150245.8223=
3-1-mhiramat@kernel.org?part=3D13
