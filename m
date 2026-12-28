Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440483;
	b=w4tBFyHVg252kJpPjbk007mXqwrRRp2kR5di/Q6gtXgzISfAeoRuNNwFAbjvfK2OVnIX
	 +oS9ZBsT5cftH1j3EGeCBUgpvLS5UHdTyzZU6Rc0Z9EC1dHGOZRhOB2IWpmgsxHpIhcfD
	 8//bQvQr5DwBe8oRDPpo1s1nFH2oA2rNhyEGudQEDWVDZdLQgJZSiCLA4dyHlx7rYp/1S
	 XoPf06ARguyh59zEIF9wGpPzE/Yj46L44doG8RhNfCDA2LYzWrktJajKHMYPwLfO1IUT1
	 SBNZWlC1FFBtAdU3lBFqMBQ/FXntFhbonXxKLx5AEjVzf1V60sIyGLvCOBKLGSxNp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8F5h9EEuun2raW70nmhj33rMHCAYiE6XKH3jEG2DW/k=;
	b=nZr7Q5aUMnMJcw7I5FjTGDkrPPgXmE+T11LitseFEgm+vPxLpwmogVUnHr799NEZAYOl
	 GYQVjg5XTbaeROFryMnVeiCDUK1UW+OjaDcp/mOmwzIsbaH5JsODm3Phz5FQ/rcwar36V
	 1U5ZOejP3KDh3uWBtFpmB5+02yq7rKUtQab3NhN0XyoGoz/PWd3ln7q/9w+7iZbX6zRyr
	 8nauPqsBsBSVHc4Ie3HX8nARC93cIo7OaMJPZu7Cc7RBocUHDJmazO4fTZ+nS1YRh5tlK
	 rDk+e3AUcOcOt/1dv2ZkPpuYFKh4iIN7QLsfafJeb4L0Uq3PyHdBJiwPItnV2mvsfSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj66MV0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD1D606A31F;
	Mon, 28 Dec 2026 06:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj66MV0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D14E1F000DB;
	Mon, 28 Dec 2026 06:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440482;
	bh=8F5h9EEuun2raW70nmhj33rMHCAYiE6XKH3jEG2DW/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vj66MV0o63uFfnedWsx6XwRNu1wEF/KjV7xwlnMuFvLTgdppS4gPTdIhBPpJlB6iX
	 OVwOB6C4IM65pPsFJJ7SdZYqt5X27dJZrjI7G5aibqT3kQ7+1rNwwxQeAWU6YqXT+t
	 pVsuzrLxNEH9yGM+YWvs0YpscX8BplDu/0rKFtuonPY44cdllceAcDM4EuUA8MWmmY
	 LrYMq3xbuc3b6aHtiyYjFW04BPZgFTZEMs8rKJ213Mc6Ish/JxOVLy+q3iZ6Q3Xggu
	 uUqzeoINB331dSblZEtB59GaQQBKrejQgCD8XPDX7Ul7rRwiHU6ouug6mPqTotZHYy
	 x6O28bxRpH8WA==
Message-ID: <sashiko-outbox-290073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 2/2] ftrace: Validate module records using
 checked build-time symbol hints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lawrence Lin" <deduce@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
In-Reply-To: <20261227-ftrace-mod-weak-rfc2-v2-2-07fc86074f69@gmail.com>
References: <20261227-ftrace-mod-weak-rfc2-v2-0-07fc86074f69@gmail.com>
 <20261227-ftrace-mod-weak-rfc2-v2-2-07fc86074f69@gmail.com>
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
Date: Mon, 28 Dec 2026 06:48:00 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ftrace: linear kallsyms scans under ftrace_lock and
  text_mutex for suspects
- [Low] ftrace: undocumented kfree() ownership for opaque
  ftrace_module_init() return
- [Low] ftrace: __free() mixed with goto and top-of-function NULL init
- [Low] ftrace: redundant allocation and symtab scan on hint fallback
  paths
- [Low] ftrace: high cross-subsystem complexity vs filtering
  ftrace_mod_syms_alloc()
--

commit 73d46036aa73a8514f5258b2476e2906fe719458
Author: Lawrence Lin <deduce@gmail.com>

ftrace: Validate module records using checked build-time symbol hints

This commit validates build-time .ftrace_sites symbol hints during module
init, records up to 32 zero-hint call sites as suspects, and skips building
the sorted module symbol table in ftrace_module_enable() when all hints
verify.

Link: https://lore.kernel.org/all/20261216103549.2be70931@gandalf.local.hom=
e/

> diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
> index 0c3a27cb2b1fb..f3e5759c35055 100644
> --- a/include/linux/ftrace.h
> +++ b/include/linux/ftrace.h

[ ... ]

> @@ -1061,13 +1062,19 @@ static inline int ftrace_modify_call(struct dyn_f=
trace *rec, unsigned long old_a
>  #endif
> =20
>  extern int skip_trace(unsigned long ip);
> -extern void ftrace_module_init(struct module *mod);
> -extern void ftrace_module_enable(struct module *mod);
> +struct ftrace_mod_syms *
> +ftrace_module_init(struct module *mod, const void *hints, size_t size);
> +void ftrace_module_enable(struct module *mod, const struct ftrace_mod_sy=
ms *suspects);

[Severity: Low]
Should ftrace_module_init() have a matching free helper or document the
allocator contract for its opaque return value?

struct ftrace_mod_syms is private to kernel/trace/ftrace.c, where
ftrace_mod_syms_alloc() allocates it with kvmalloc() and frees it with
kvfree(), while load_module() assumes kmalloc() and releases the pointer
directly via __free(kfree).  Providing a dedicated free helper (or freeing
suspects inside ftrace_module_enable()) avoids coupling callers to the
internal allocator choice.

> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 3fda27a55ab3b..ac84f0206a07b 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c

[ ... ]

> @@ -3496,6 +3497,9 @@ static int load_module(struct load_info *info, cons=
t char __user *uargs,
>  		       int flags)
>  {
>  	struct module *mod;
> +	struct ftrace_mod_syms *suspects __free(kfree) =3D NULL;

[Severity: Low]
Should suspects use load_module()'s existing goto unwinding instead of a
top-of-function __free(kfree) =3D NULL declaration?

Mixing __free() with goto cleanup goes against the cleanup API conventions,
and scoping suspects to the entire function keeps it allocated through
parse_args(), mod_sysfs_setup(), and do_init_module() after its last use in
prepare_coming_module().  In ftrace_mod_check_hints(), suspects and funcs
are also declared as __free(...) =3D NULL at the top of the function instead
of being defined and initialized at their allocation sites.

[ ... ]

> @@ -3605,14 +3609,22 @@ static int load_module(struct load_info *info, co=
nst char __user *uargs,
>  	init_build_id(mod, info);
> =20
>  	/* Ftrace init must be called in the MODULE_STATE_UNFORMED state */
> -	ftrace_module_init(mod);
> +	if (IS_ENABLED(CONFIG_FTRACE_MODULE_HINTS)) {
> +		Elf_Shdr *sh =3D &info->sechdrs[find_any_sec(info, ".ftrace_sites")];
> +
> +		if (sh->sh_type =3D=3D SHT_PROGBITS && !(sh->sh_flags & SHF_ALLOC)) {
> +			hints =3D (const void *)sh->sh_addr;
> +			hints_size =3D sh->sh_size;
> +		}
> +	}
> +	suspects =3D ftrace_module_init(mod, hints, hints_size);

[Severity: Low]
Is this new .ftrace_sites section and cross-subsystem state worth the
permanent maintenance cost over filtering ftrace_mod_syms_alloc()?

Commit 976c208caaf2 ("ftrace: Speed up module enable by binary searching
module symbols") already removed the quadratic stall, bringing amdgpu
enable time down to about 11 ms.  Because non-x86_64 architectures,
--strip-unneeded modules, and modules with over 32 suspects still require
the full fallback path, both mechanisms must be maintained permanently.
Meanwhile, ftrace_mod_syms_alloc() currently collects and sorts all
non-ignored symbols (including data, rodata, and bss) even though
ftrace_mod_rec_is_valid() only matches MOD_TEXT and MOD_INIT_TEXT;
filtering ftrace_mod_syms_alloc() to text symbols would speed up all
architectures and stripped modules without new ELF metadata.

> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index f0682d21c81af..1a45bf41eb753 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c

[ ... ]

> +static struct ftrace_mod_syms *
> +ftrace_mod_check_hints(struct module *mod, const void *data, size_t size)
> +{
> +	const struct mod_kallsyms *ks =3D rcu_dereference_raw(mod->kallsyms);
> +	struct ftrace_mod_syms *suspects __free(kfree) =3D NULL;
> +	unsigned int *funcs __free(kvfree) =3D NULL;
> +	unsigned int i, nr =3D 0;
> +
> +	if (!data || !ks || size !=3D mod->num_ftrace_callsites * sizeof(u32))
> +		return NULL;
> +
> +	funcs =3D kvmalloc_array(ks->num_symtab, sizeof(*funcs), GFP_KERNEL);
> +	if (!funcs)
> +		return NULL;
> +
> +	for (i =3D 1; i < ks->num_symtab; i++)
> +		if (ELF_ST_TYPE(ks->symtab[i].st_info) =3D=3D STT_FUNC)
> +			funcs[nr++] =3D i;
> +
> +	suspects =3D kmalloc(struct_size(suspects, addr, FTRACE_MOD_MAX_SUSPECT=
S),
> +			   GFP_KERNEL);
> +	if (!suspects)
> +		return NULL;
> +
> +	suspects->nr =3D 0;
> +	for (i =3D 0; i < mod->num_ftrace_callsites; i++) {
> +		unsigned long ip =3D mod->ftrace_callsites[i];
> +		u32 hint =3D get_unaligned((const u32 *)data + i);
> +		const Elf_Sym *sym;
> +		const char *name;
> +
> +		if (!ip)
> +			continue;
> +		if (!hint) {
> +			if (suspects->nr =3D=3D FTRACE_MOD_MAX_SUSPECTS)
> +				return NULL;
> +			suspects->addr[suspects->nr++] =3D ip;
> +			continue;
> +		}

[Severity: Low]
Does ftrace_mod_check_hints() pay for a redundant kvmalloc_array() and full
symtab scan whenever hint validation falls back?

On modules stripped with --strip-unneeded, local STT_FUNC symbols are
removed while .ftrace_sites remains intact and passes the size check.
ftrace_mod_check_hints() then allocates funcs, walks all of ks->symtab,
and returns NULL on the first mismatch (or on the 33rd zero hint), after
which ftrace_module_enable() runs ftrace_mod_syms_alloc() and repeats both
the kvmalloc() and the full symbol scan.

[ ... ]

> +static bool ftrace_mod_needs_lookup(const struct ftrace_mod_syms *suspec=
ts, unsigned long ip)
> +{
> +	if (!suspects)
> +		return true;
> +
> +	return suspects->nr && bsearch(&ip, suspects->addr, suspects->nr,
> +				       sizeof(ip), ftrace_cmp_ips);
> +}
> +
> +void ftrace_module_enable(struct module *mod, const struct ftrace_mod_sy=
ms *suspects)
>  {
>  	struct ftrace_mod_syms *syms __free(kvfree) =3D
> -		ftrace_disabled ? NULL : ftrace_mod_syms_alloc(mod);
> +		ftrace_disabled || suspects ? NULL : ftrace_mod_syms_alloc(mod);
>  	struct dyn_ftrace *rec;
>  	struct ftrace_page *pg;
> =20
> @@ -8204,7 +8289,8 @@ void ftrace_module_enable(struct module *mod)
>  		cond_resched();
> =20
>  		/* Weak functions should still be ignored */
> -		if (!ftrace_mod_rec_is_valid(mod, syms, rec)) {
> +		if (ftrace_mod_needs_lookup(suspects, rec->ip) &&
> +		    !ftrace_mod_rec_is_valid(mod, syms, rec)) {

[Severity: Medium]
Can setting syms to NULL when suspects is non-NULL regress ftrace_lock and
text_mutex hold times by running linear kallsyms scans under lock?

When a module has 1 to 32 zero-hint entries, ftrace_mod_rec_is_valid() sees
syms =3D=3D NULL and falls back to test_for_valid_rec() -> kallsyms_lookup(=
) ->
find_kallsyms_symbol(), which linearly scans ks->symtab while ftrace_lock
(and text_mutex when ftrace_start_up is non-zero) is held.  On a large
module like amdgpu (55,332 symbols), 32 suspects scan 1.77 million entries
(~17 ms) under those global locks, over 10x longer than the 1.585 ms lock
hold time from commit 976c208caaf2 ("ftrace: Speed up module enable by
binary searching module symbols"), stalling concurrent module loads,
tracing, and text patching.

In addition, ftrace_mod_needs_lookup() invokes out-of-line bsearch() with
an indirect comparator for every module record under lock, even though both
pg->records[] and suspects->addr[] are already sorted and can be merged in
O(1) amortized time.  Pre-validating suspects against mod->kallsyms before
taking ftrace_lock would keep linear symbol scans out of the critical
section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-ftrace-mod=
-weak-rfc2-v2-0-07fc86074f69@gmail.com?part=3D2
