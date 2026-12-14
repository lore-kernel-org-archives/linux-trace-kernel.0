Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222972;
	b=bvweeII34o2WCuklwJhINyj/ls7HmPk5nPkf93tlvUTUfNuk23fNq9AcprrQg186lZf0
	 XJMrFDBMIhvX2nT/TBzYTKJG3AmtM5RDwINEAX+zzC+mU0hjabcM+UyrJRk1z/4nXy+Pl
	 EKg+P8GzX83NzAZTm/FV+B5wXTJDsVf+ZznB0Z2RnWT6L5d6zjDn3Aw55h1VAT4+7qdBC
	 LL+BFI5r7xFJMBcEkfLe0yy2CPzdPGXzg3OdC6AA1fwHU4hVIIG5SFrv9Hz/vZudg3mCg
	 Q1D5drD8OkBhOdWBGnDq7271z3i6EZzHfEg4Ov52fMS0itlPDXgiANfOHYLJh2zzXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ZDFLBicU1XRmvi/u/z1EvbDuQgQaNLLHYL1u4dezHo=;
	b=Wu7sM/4RFTZ8kxQ314xJNW7+EtcuzxwUQqP+xp5g6R8ODMirEopz/seoPDKNhhW380+W
	 A6c0+naeO53bLwdtpo3o9f1TyjxiHXIHLRIpnk3wFey2bMNuul/vlTcL6I8DgE54OmB8j
	 w5I8hlD4YGEEwU6OVmu6VQNtFzJfjE/7PItyFWYKSq9hfXrLt7CCIRYo1pGrMxQjHd1K4
	 edh6bYD+WKcDD3Yuc+8tCusA2vVeCkQq4JmJOqdgbHrVdo/koCGqyAoV48809t8jNNkFz
	 pwQ8K/rmLPrxyFN+h7vALAbohbRoTKskGTm0hNURGIvkZIQcO0anMSUi0RnfgBMW+xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YodZpx3C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607C6606A31D;
	Mon, 14 Dec 2026 04:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YodZpx3C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1811F01563;
	Mon, 14 Dec 2026 04:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222972;
	bh=2ZDFLBicU1XRmvi/u/z1EvbDuQgQaNLLHYL1u4dezHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YodZpx3CReuPQCwOm59VmIsktDR2bXZyu8fvYkaUUObP3kldoaWl4R2yRmZilXnDB
	 7t3Miw8tUP8ILfdJl3xcmy0gAIdTs2lvPrL6tg8lXIzoEFyUc0nBc2lwdjAE4nhz7N
	 IaupfMRJyAUVsqvHwRw+OSDt0FDX12LS6+ejFLJfhqz5zuMeOWTaEc4GlusnGtMkLH
	 tC5FXkXp1miXmMWjguNLwje10gyoNBH+QBTvvaasOqAsY3MoXv9t2EANKtX3uPJYaF
	 Hu6Dmu10U4kGyQimd0/e89/MxIIUxEQ73rN7iCfKXFs4hWGKXG9Id4Sqa20SrqWfyD
	 fLk3FL+8zUing==
Message-ID: <sashiko-outbox-267804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/2] ftrace: Drop weak function entries of modules
 at build time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lawrence Lin" <deduce@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Petr Pavlu" <petr.pavlu@suse.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>
Cc: "Luis Chamberlain" <mcgrof@kernel.org>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Stanislaw
 Gruszka" <stf_xl@wp.pl>, "David Laight" <david.laight.linux@gmail.com>,
 =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Yaxiong
 Tian" <tianyaxiong@kylinos.cn>, "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Mitch
 Hen Chez" <mitch9654@gmail.com>, linux-modules@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
In-Reply-To: <20261212-ftrace-mod-weak-buildtime-v1-1-65531f7459df@gmail.com>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
 <20261212-ftrace-mod-weak-buildtime-v1-1-65531f7459df@gmail.com>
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
Date: Mon, 14 Dec 2026 04:36:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ftrace: mod-weak-mcount breaks x86_64 cross-builds on
  big-endian hosts
- [Low] kbuild: missing mod-weak-mcount prerequisite for %.ko in
  Makefile.modfinal
- [Low] ftrace: unhandled ELF64 extended section numbering in
  mod-weak-mcount
--

commit cbe2f283f7957a896757be69f5e56f3e82ca6f35
Author: Lawrence Lin <deduce@gmail.com>

ftrace: Drop weak function entries of modules at build time

This commit adds the scripts/mod-weak-mcount host tool and runs it during
module linking on x86_64 to zero out __mcount_loc entries and their
relocations for overridden weak functions.

> diff --git a/scripts/Makefile.modfinal b/scripts/Makefile.modfinal
> index 01a37ec872b90..732b63a8b4dc8 100644
> --- a/scripts/Makefile.modfinal
> +++ b/scripts/Makefile.modfinal
> @@ -32,11 +32,16 @@ ifneq ($(WARN_ON_UNUSED_TRACEPOINTS),)
>  cmd_check_tracepoint =3D $(objtree)/scripts/tracepoint-update --module $=
<;
>  endif
> =20
> +ifdef CONFIG_BUILDTIME_MCOUNT_MODULE_WEAK
> +cmd_weak_mcount =3D ; $(objtree)/scripts/mod-weak-mcount $@
> +endif
> +
>  quiet_cmd_ld_ko_o =3D LD [M]  $@
>        cmd_ld_ko_o =3D							\
>  	$(LD) -r $(KBUILD_LDFLAGS)					\
>  		$(KBUILD_LDFLAGS_MODULE) $(LDFLAGS_MODULE)		\
> -		-T $(objtree)/scripts/module.lds -o $@ $(filter %.o, $^)
> +		-T $(objtree)/scripts/module.lds -o $@ $(filter %.o, $^)	\
> +	$(cmd_weak_mcount)

[Severity: Low]
Does the %.ko rule in scripts/Makefile.modfinal also need
$(objtree)/scripts/mod-weak-mcount as a prerequisite when
CONFIG_BUILDTIME_MCOUNT_MODULE_WEAK is enabled?

Without it, rebuilding scripts/mod-weak-mcount after modifying
scripts/mod-weak-mcount.c leaves newer-prereqs empty for existing .ko
targets, so if_changed skips re-running cmd_ld_ko_o on incremental builds.

> diff --git a/scripts/mod-weak-mcount.c b/scripts/mod-weak-mcount.c
> new file mode 100644
> index 0000000000000..196eb799184c8
> --- /dev/null
> +++ b/scripts/mod-weak-mcount.c

[ ... ]

> +	eh =3D map;
> +	if ((size_t)st.st_size < sizeof(*eh) ||
> +	    memcmp(eh->e_ident, ELFMAG, SELFMAG) ||
> +	    eh->e_ident[EI_CLASS] !=3D ELFCLASS64 ||
> +	    eh->e_ident[EI_DATA] !=3D host_data() || eh->e_type !=3D ET_REL) {
> +		fprintf(stderr, "%s: not an ELF64 relocatable file in host byte order\=
n",
> +			path);
> +		return 1;
> +	}

[Severity: Medium]
Does rejecting non-host byte order break x86_64 cross-builds on big-endian
hosts?

BUILDTIME_MCOUNT_MODULE_WEAK is a promptless default-y option enabled for a=
ll
x86_64 builds with DYNAMIC_FTRACE and MODULES, so cross-compiling on a
big-endian host such as s390x will fail linking the first module with no way
to disable it.  Linking with scripts/elf-parse.o, like kallsyms, sorttable,
and tracepoint-update do, would handle target endianness cleanly.

> +	sh =3D map + eh->e_shoff;
> +	shstr =3D map + sh[eh->e_shstrndx].sh_offset;
> +
> +	for (i =3D 1; i < eh->e_shnum; i++) {

[Severity: Low]
Can sh[eh->e_shstrndx] read out of bounds on ELF64 objects with 65280 or mo=
re
sections?

When an ELF64 object uses extended section numbering, eh->e_shstrndx is
SHN_XINDEX (65535) with the real index in sh[0].sh_link, and eh->e_shnum is=
 0
with the real section count in sh[0].sh_size.  Indexing sh[65535] directly
reads past the section header table when there are 65280..65535 sections, a=
nd
looping up to eh->e_shnum silently skips __mcount_loc processing.

The symbol and relocation loops below also skip st_shndx >=3D SHN_LORESERVE
instead of resolving SHN_XINDEX entries through SHT_SYMTAB_SHNDX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-ftrace-mod=
-weak-buildtime-v1-0-65531f7459df@gmail.com?part=3D1
