Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440480;
	b=tOixaBi9kK2d0SM42G7WeFD2S7vA1oJoMBS64vIuHNgfKZKiy1+KNxRN4Qpo/KwvDQQC
	 cYf7pzBIpgDHv1d1vgo+0Wg0zMraX2+RvL8Wfl2bmovOx4tJoB21VOIr7mfHa+uwvqJTu
	 5oTnd6bkaND9wfUx8LSBZDknoakxtLxsS24QMFZjQFAHaG+EQFogfPosoKGT+b/xbe8wG
	 DNaEXe4lIUSDzJOHdLKYpuu5+JApBFJYcvipGZAkIPw0wgEnrV8YSJUfCbK4pnmi+AjGJ
	 7uOcgiNaxPg2n4ve2kttVPKGrjuP+oWIdaBNVTtIVWotfK8cXk8oiMdBSdvD+Ix6CWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OskRpkSkdD9iayGvOSLKknbbnqne3YtwrHcJll1uXfs=;
	b=YdDReZ24TdBHly0ajjWDYzMdwQzI/TTW+JyRvDGpsDL9eRJx3brhzUzkRK2AcfvvGENk
	 Crpar52mdOMFBXkCatzJbcEI5oTU0GP++vtEMaQinfgVily941P/O3HS80LJlkcZ3xSqO
	 nN+THPMQ7O+S5iEIACF+XyLt6RbCBtv4eDOyvQqv2WHUAfnotguHSViKzvTjzfy7Fuh1J
	 A/hE5AqEuwSO8i/o5VUbOsxCcyhFm5T0cBFJtDegu/Yl22UoeC3eSkkuh2qJ5l2rlmIvQ
	 Qj9hgn4qoLFZyixjeAHvkHAV2lFQNxIDjcfQCzg4j4fsdQAGVosCfOx2ptHLaLasj7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/vJNopq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF026606A682;
	Mon, 28 Dec 2026 06:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/vJNopq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928C81F000DC;
	Mon, 28 Dec 2026 06:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440480;
	bh=OskRpkSkdD9iayGvOSLKknbbnqne3YtwrHcJll1uXfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/vJNopqUIFArfANRbCvZxyFyr2qoTWDrnHdZ2lifbImop6Wk1NA/35xd4G8Sr2/i
	 Ljb5d0m+9lVtABPdcdzVYAVAdMghQYbjWnKsctjepI6pCrYcuF1QNCU/og3VfHZPk/
	 PHIrfX6F8Wi4yWrTtf7IcOVT01lgfZNpmffP5a9Jy8Rxq9cV0XZGD5WbfdGayc6Hd8
	 56BgU89U7CV48jQgGnlGJFor8VOPmhS5fN3xo8IYl3nmD7tLL3+KZfaeE5dhgjov+h
	 QGN2tWmfUzGU8g5tWsRbfi3j/XSD4pSu3YLmjxxbdr6Rwn6p35fIChZ/SmeOID76k/
	 +8e5d84pw3NHA==
Message-ID: <sashiko-outbox-290072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 1/2] scripts/sorttable: Generate symbol hints for
 module ftrace call sites
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lawrence Lin" <deduce@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
In-Reply-To: <20261227-ftrace-mod-weak-rfc2-v2-1-07fc86074f69@gmail.com>
References: <20261227-ftrace-mod-weak-rfc2-v2-0-07fc86074f69@gmail.com>
 <20261227-ftrace-mod-weak-rfc2-v2-1-07fc86074f69@gmail.com>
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
Date: Mon, 28 Dec 2026 06:47:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts/sorttable: cmp_mod_func() lacks tie-breaker for aliased
  symbols
--

commit 4cabdff766f989d1a36c023d9ae730e493284d70
Author: Lawrence Lin <deduce@gmail.com>

scripts/sorttable: Generate symbol hints for module ftrace call sites

This commit adds an optional x86-64 mode to sorttable that generates
per-call-site STT_FUNC ordinals for module __mcount_loc entries and
embeds them in a .ftrace_sites section after module linking.

Link: https://lore.kernel.org/all/20261215155952.40471032@gandalf.local.hom=
e/

> diff --git a/scripts/sorttable.c b/scripts/sorttable.c
> index 88e49a5c42512..dbb86fdc5b366 100644
> --- a/scripts/sorttable.c
> +++ b/scripts/sorttable.c
> @@ -979,6 +979,128 @@ static int do_file(char const *const fname, void *a=
ddr)
>  	return do_sort(ehdr, fname, custom_sort);
>  }
> =20
> +#ifdef MCOUNT_SORT_ENABLED
> +/*
> + * For ET_REL, addresses are only comparable within one section. Record
> + * the ordinal of a nearby function in the input symbol table for each
> + * call site. Counting just STT_FUNC makes the hints survive strip -g,
> + * which removes file and section symbols. Zero requests a full lookup.
> + */
> +struct mod_func {
> +	uint64_t offset;
> +	uint32_t section;
> +	uint32_t ordinal;
> +};
> +
> +static int cmp_mod_func(const void *a, const void *b)
> +{
> +	const struct mod_func *x =3D a, *y =3D b;
> +
> +	if (x->section !=3D y->section)
> +		return x->section < y->section ? -1 : 1;
> +	return (x->offset > y->offset) - (x->offset < y->offset);
> +}
> +
> +static uint32_t mod_func_hint(struct mod_func *funcs, size_t nr,
> +			      uint32_t section, uint64_t offset)
> +{
> +	struct mod_func key =3D { .section =3D section, .offset =3D offset };
> +	size_t lo =3D 0, hi =3D nr;
> +
> +	while (lo < hi) {
> +		size_t mid =3D lo + (hi - lo) / 2;
> +
> +		if (cmp_mod_func(&funcs[mid], &key) <=3D 0)
> +			lo =3D mid + 1;
> +		else
> +			hi =3D mid;
> +	}
> +
> +	/* x86-64 can put ENDBR64 between the symbol and the call. */
> +	if (!lo || funcs[lo - 1].section !=3D section ||
> +	    offset - funcs[lo - 1].offset > 4)
> +		return 0;
> +	return funcs[lo - 1].ordinal;
> +}

[Severity: Low]
Can cmp_mod_func() produce non-deterministic .ftrace_sites output when two
STT_FUNC symbols share the same section and offset?

Modules routinely define aliased functions at the same address, such as
init_module and cleanup_module via module_init() and module_exit().  Since
cmp_mod_func() returns 0 for equal pairs, qsort() leaves their relative
order implementation-defined.

mod_func_hint() then writes whichever ordinal lands at funcs[lo - 1] into
.ftrace_sites, breaking reproducible builds across host C libraries.
Breaking ties on ordinal in cmp_mod_func() (with key.ordinal set to
UINT32_MAX in mod_func_hint()) would make the output deterministic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-ftrace-mod=
-weak-rfc2-v2-0-07fc86074f69@gmail.com?part=3D1
