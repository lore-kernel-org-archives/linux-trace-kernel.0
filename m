Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618555;
	b=pS1W5C3jfbC8+SvH5GPgWS5Wg9Pr0UXVW99SuOZV1Bn1Ec8Oq7zjkGfKPZFZrWAD1qgh
	 0GzmmSQQeua8Ip4TQKsJKrcgzrRpivngF+/aKaThldgZfhCz/l3HxyC2IhmRtgW/WwjBT
	 5UckOg35ffelsmjGgKJhKlnI3/mKFCdtrOejAsGKt6a2J0hBZQjEagEr+S2ii3lPNp//M
	 oqqwqYCExMojUz2xA7oVB+IBinslc3DHTsycm6sb3mSOpAAhr0YPN0JzA2xlA0YUolZRG
	 oanlhP9FSDmDFRIaI1UbcI74LuSTwTcFpohTggKssTGh3e91Bg5LX82/EbIca0sHg/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=T0icloj7dAdvKrh76eM+pWrmay+Zok99ZTzF/3H8EOk=;
	b=oszniUbmjldx+rz42FinzRR5lLi0s9eEO3+webskWPccvRWeJQKFcrE09E30O5N8c0XV
	 5sRHp7wGMdbCXXjhGYOS8s3znPIy8+reSvmIxI8l2TMheLrJaPInihVu+JFEPogJTthec
	 yA6iFlhPFlbtsGamtZ6tz6uDAsFBdTs4sZzFip9tJxnrmMMZOMLCyRDtkg0cJvfxez+8Q
	 b+3w4UNPbAPo1vqgo6EQhb1x0mzKMLL8uqyswEZCsXC77SxsOltzR3u0wPptUA1RlqAbI
	 By7fI0knOvMY4idItdSgGPlduPBB0raEJqp72IkiYwFfZ8Gf+S3izB5lDMR2goYR8Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgjXWHYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A1860A262A;
	Mon,  7 Dec 2026 04:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgjXWHYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5381F00936;
	Mon,  7 Dec 2026 04:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618555;
	bh=T0icloj7dAdvKrh76eM+pWrmay+Zok99ZTzF/3H8EOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgjXWHYn9gRN6fGejZtblIGoHtXZw765IsNoFMy6cX9q7HVR+ATHmq7dbvj72qI7A
	 WYh+tZ5pGUs5fbjkP6ijrQYe+7T/TDbHw3o5vMNWJ7AF5hTvOAwDYzrY+/tcyTU2dw
	 743F1gZaOmm82jjTHcXnpeFLsGfsJs+ePeaH9fTp8YkVFmnaNA7c15WYL+LQzR1b/K
	 IOPRMCDHPcckf72tD/Sxriz24ck3+IxoWrlocsXln2JbFjPI/XBRMIpUVsyKFZubM6
	 VcmvwLJ1kB4T58Q1bJKUrVriByFzolTyGEMrGKvlVKBZBgTpeFzaFApdXLeEpwGNtT
	 KANgHnQjy/bcw==
Message-ID: <sashiko-outbox-253277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] module: Add module_kallsyms_on_each_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lawrence Lin" <deduce@gmail.com>
Cc: linux-modules@vger.kernel.org, linux-trace-kernel@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261206-ftrace-mod-bsearch-v3-1-2c94043621d6@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
 <20261206-ftrace-mod-bsearch-v3-1-2c94043621d6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:42:34 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] module: Undocumented RCU callback contract in
  module_kallsyms_on_each_addr()
- [Low] module: module_kallsyms_on_each_addr() emits non-resolvable
  symbol values
--

commit aa8baae6202679ebe6f65110fc14bace62656f52
Author: Lawrence Lin <deduce@gmail.com>

module: Add module_kallsyms_on_each_addr()

This commit factors the symbol filter from find_kallsyms_symbol() into
is_lookup_symbol() and adds module_kallsyms_on_each_addr() to iterate a
module's symbol addresses under RCU, including while the module is still
being loaded.

> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 1ff8ce857d925..e66bf24f0d844 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c

[ ... ]

> @@ -461,6 +465,28 @@ unsigned long find_kallsyms_symbol_value(struct modu=
le *mod, const char *name)
>  	return __find_kallsyms_symbol_value(mod, name);
>  }
> =20
> +/*
> + * Call @fn with the address of each symbol of @mod that find_kallsyms_s=
ymbol()
> + * may resolve an address to. Unlike module_kallsyms_on_each_symbol(), t=
his
> + * also works while @mod is still being loaded.
> + */
> +void module_kallsyms_on_each_addr(struct module *mod,
> +				  void (*fn)(void *, unsigned long),
> +				  void *data)
> +{
> +	struct mod_kallsyms *kallsyms;
> +	unsigned int i;
> +
> +	guard(rcu)();
> +	kallsyms =3D rcu_dereference(mod->kallsyms);

[Severity: Low]
Should the comment document the RCU callback context and lifecycle
preconditions for module_kallsyms_on_each_addr()?

Unlike module_kallsyms_on_each_symbol(), which holds module_mutex and
calls its callback in sleepable context, this helper calls fn() under
guard(rcu)(), so fn() must not sleep.

It also dereferences mod->kallsyms unconditionally, so callers must keep
mod alive across the call and only invoke it after add_kallsyms() has
populated mod->kallsyms.

> +
> +	/* ELF starts real symbols at 1. */
> +	for (i =3D 1; i < kallsyms->num_symtab; i++) {
> +		if (is_lookup_symbol(kallsyms, i))
> +			fn(data, kallsyms_symbol_value(&kallsyms->symtab[i]));
> +	}
> +}

[Severity: Low]
Does module_kallsyms_on_each_addr() actually match what
find_kallsyms_symbol() can resolve?

find_kallsyms_symbol() bounds resolution to the mod->mem[type] region
containing addr (and only text regions when CONFIG_KALLSYMS_ALL is
disabled).

While a module is loading, mod->kallsyms still points to the full init
symtab.  Checking only is_lookup_symbol() therefore also passes
non-resolvable values such as 0 for SHN_ABS STT_FILE entries and
temporary info->hdr addresses for non-SHF_ALLOC sections like .modinfo.

Either filter emitted addresses to the mod->mem[type] regions
find_kallsyms_symbol() considers, or update the comments to reflect that
all named, non-UNDEF, non-ignored init symtab entries are visited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-ftrace-mod=
-bsearch-v3-0-2c94043621d6@gmail.com?part=3D1
