Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632373;
	b=mlN7nghaUS05/Z+VIbgUepox2WzcrmPyJ6bpS+OoJ2EbUIuIMRE6motA0/a9zM8AJtEQ
	 Yzo77S8PKRYCkRRZThyqILKCFwkBujsuaVcsY1pyIaJlCzhZnn4Bx1IQLeNfTJXxs2VyR
	 sZ0xJ0Dwzzx9cXaCZ5+hbwM2UNWA0EwBJ49X5J4v0TiuRfFYhmQqmwjngK4OeVSNhLhL2
	 g6XtMDvJDIOmOTjDN8DTvq0Iua6jl1vwDg3++HzsaK5OlC6HDbyg9S6gomV5paIszUAUd
	 tZ1x3xl1W26DmU4z68FsVX/DHItJmwt2RTusuVpqC/JlM0TRHywSHTHFOofsKpXr7VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TQ6oIJzbxginaJlhY3sFYHNFBn6odwGpbMQUtIIjOTg=;
	b=A7ZmnMJn8CIe9Wo+uUsEQBSdJ6Gb9zFWQpiDwRx+LBZQfyaT0IUhrYIlG6hiyGENqrer
	 TfCjOp+own0YHzOeTezYt9SkOnYGzdE4ytUrZS9UcKuXSb3LKITcpmIY6nlzlxLeZSvq+
	 rTJJ7OKZoqG4T/lv6dCPazHJFr3doD6R3p9TJ6Hi7H1VwWqx5aXLGRv82y/PwMnk79tKj
	 oaWJrxv+jEROmGBebIWFMXKCSEORp77psvgLLMtIhmmv7ZGW30Vx+7f84hRDB7dOi+cR0
	 RBa0AtEQKXQRs1/w2eVrKb9d+RCRvbiIMeiJEanUDYWxwAh8lgRzz32s5cBYoe6/BIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1x3g096;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF73D606A31D;
	Mon,  7 Dec 2026 08:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1x3g096
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432FE1F00936;
	Mon,  7 Dec 2026 08:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632373;
	bh=TQ6oIJzbxginaJlhY3sFYHNFBn6odwGpbMQUtIIjOTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k1x3g096hMj/oxc6qCEC1sSM/Xt+zjxjBlSIE/yRNT1La6bNjblmpCa/i7fcLNydG
	 vZuupNIkocF5NgQy1dX35iNWMMTD2eg1y8pDBcsxKo+JdlUkx9nqM+npygSgvPWl5d
	 FqeVLchNp/0qdNbKqx/yT7zDkbYIdhJxiXCr9iVORwYPai+xdiT/atMeLgKNSSPB4l
	 1xREYb5yu/1V2qq2ffUhCGNRwXO6Du0ZLv39v9Qph16pfhJtU/AAtSgu2LPTLAW6vx
	 48r5VSakzAY1s+e18MelX2LaW0M39PGv+AqWK4iFdvIMFrFdRm9lp+250IvQZWOxd/
	 O+D+7UffoBXWw==
Message-ID: <sashiko-outbox-253577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] module/kallsyms: lazily index core_kallsyms by
 address and name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lawrence Lin" <deduce@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207-kprobes-mod-kallsyms-poc-v1-2-0964708222f3@gmail.com>
References: <20261207-kprobes-mod-kallsyms-poc-v1-0-0964708222f3@gmail.com>
 <20261207-kprobes-mod-kallsyms-poc-v1-2-0964708222f3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:32:52 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] module/kallsyms: livepatch st_value updates corrupt addr_idx
  and sort_r()
- [Medium] module/kallsyms: non-preemptible sort_r() queued on per-CPU
  system_percpu_wq
- [Medium] module/kallsyms: unqualified lookups fan out permanent
  dual-array indexing
--

commit 4f932f99d5d3d0ec16eb5e95c06ae3b3b936eb06
Author: Lawrence Lin <deduce@gmail.com>

module/kallsyms: lazily index core_kallsyms by address and name

This patch adds an RCU-published index of sorted address and name arrays to
struct mod_kallsyms, built lazily by a workqueue item on the first lookup o=
f a
live module with more than 64 symbols, so subsequent kallsyms lookups can
binary search instead of scanning linearly.

> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 1ff8ce857d925..b809b0c736d13 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c

[ ... ]

> @@ -244,11 +266,156 @@ void init_build_id(struct module *mod, const struc=
t load_info *info)

[ ... ]

> +static void module_kallsyms_idx_workfn(struct work_struct *work)
> +{

[ ... ]

> +	for (i =3D 0; i < ks->num_symtab; i++) {
> +		const Elf_Sym *sym =3D &ks->symtab[i];
> +		const char *name;
> +
> +		if (sym->st_shndx =3D=3D SHN_UNDEF)
> +			continue;
> +
> +		n_name++;
> +		if (i =3D=3D 0)
> +			continue;
> +
> +		name =3D kallsyms_symbol_name(ks, i);
> +		if (*name !=3D '\0' && !is_ignored_kernel_symbol(name))
> +			n_addr++;
> +	}

[Severity: High]
Can livepatch symbol resolution corrupt addr_idx and race with sort_r()?

For livepatch modules, is_core_symbol() keeps SHN_LIVEPATCH symbols in
core_kallsyms.symtab, which copy_module_elf() aliases as klp_info's symtab.
Because module_kallsyms_idx_workfn() only skips SHN_UNDEF, those symbols
enter idx->addr_idx sorted by their live st_value.

When a target module later loads or reloads, klp_module_coming() -> ... ->
klp_resolve_symbols() updates sym->st_value in place without invalidating
core_kallsyms.idx.  That breaks addr_idx ordering, so the immediately
following klp_init_object_loaded() lookup can fail with -ENOENT.

If target module loading runs concurrently with indexing,
klp_resolve_symbols() also writes sym->st_value while sort_r() compares it:

kworker                           CPU1
module_kallsyms_idx_workfn()
  sort_r(idx->addr_idx, ...)
    mod_ksym_addr_cmp()
      read sym->st_value
                                  klp_module_coming()
                                    ...
                                      klp_resolve_symbols()
                                        sym->st_value =3D addr  <-- data ra=
ce

Skipping SHN_LIVEPATCH symbols when building addr_idx, or skipping indexing
for livepatch modules in module_kallsyms_maybe_index(), avoids both issues.

[ ... ]

> +	if (ai > 1)
> +		sort_r(idx->addr_idx, ai, sizeof(*idx->addr_idx),
> +		       mod_ksym_addr_cmp, NULL, ks);
> +	if (ni > 1)
> +		sort_r(idx->name_idx, ni, sizeof(*idx->name_idx),
> +		       mod_ksym_name_cmp, NULL, ks);

[ ... ]

> +static void module_kallsyms_maybe_index(struct module *mod,
> +					struct mod_kallsyms *ks)
> +{

[ ... ]

> +	if (atomic_cmpxchg(&mod->kallsyms_idx_state, 0, 1) =3D=3D 0)
> +		schedule_work(&mod->kallsyms_idx_work);
> +}

[Severity: Medium]
Should this use sort_r_nonatomic() on an unbound workqueue instead of calli=
ng
sort_r() from schedule_work()?

schedule_work() targets system_percpu_wq, which expects short per-CPU work,
and sort_r() never calls cond_resched().  On a ~70k-symbol module like amdg=
pu,
sorting both arrays runs without yielding on PREEMPT_NONE/PREEMPT_VOLUNTARY
kernels, stalling per-CPU work and triggering WQ_CPU_INTENSIVE_REPORT.

Using sort_r_nonatomic() and queuing onto system_dfl_wq or system_dfl_long_=
wq
would avoid pinning and stalling the triggering CPU.

[ ... ]

> @@ -411,6 +632,30 @@ static unsigned long __find_kallsyms_symbol_value(st=
ruct module *mod, const char
>  {
>  	unsigned int i;
>  	struct mod_kallsyms *kallsyms =3D rcu_dereference(mod->kallsyms);
> +	struct mod_kallsyms_idx *idx;

[ ... ]

> +	module_kallsyms_maybe_index(mod, kallsyms);
> =20
>  	for (i =3D 0; i < kallsyms->num_symtab; i++) {

[Severity: Medium]
Won't unqualified symbol lookups trigger permanent dual-array indexing acro=
ss
every traversed module?

Without a module: prefix, __module_kallsyms_lookup_name() walks the modules
list and calls __find_kallsyms_symbol_value() on each module until a match =
or
miss.  Calling module_kallsyms_maybe_index() before matching schedules sort=
ing
on every visited module over 64 symbols, or every loaded module on a miss.

In addition, module_kallsyms_idx_workfn() always allocates and retains both
addr_idx and name_idx (~8 bytes per symbol until module unload), even for
single-direction lookups such as a stack trace.

Also, mod->kallsyms_idx_state sets state 2 on both success and allocation
failure even though no reader distinguishes state 2 from state 1, so a
transient allocation failure permanently disables indexing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-kprobes-mo=
d-kallsyms-poc-v1-0-0964708222f3@gmail.com?part=3D2
