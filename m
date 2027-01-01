Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798641;
	b=JynSUwWaV0Kjqz74bssZNO5h4p0qVOegUUUHkMnRyfjog3J1axT5vSFAs8Ce0KkIf9hv
	 wI6HjtJDrEPwxrO8BkLqT1bnzPPVEqeErwIdrFN5wpnN6C2HZ3C8a9vfknVybUU6LWL8i
	 asutIpVrsVCdquhmkqeG/L0g5vEUgT6KNyRCfhoEWxECXao5yYe+b8/OX39BkWUsY0S0U
	 UJvebdVxGpLBJRepgsgpU9BpFPBRa1llJg4+u6LknnOk0NgPTYjDfiLSSPWaA/abs80ga
	 ywmSEAn4sq1CC8S7ESI0gpdb65AIFDV+jrzX6URXrhMVQBKJ0J7MARHGAOrkB7W33Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zlRk4ptwyDWC2Y76UzZly6SxSKw01KhUcg7cPPkKJ/M=;
	b=t8tFS+yivEwVsQnsrsk7tMEvHFfk8O2UJ/pCrUIwQYz6k9AsJPvJB3QYBfHU2QNc7q7O
	 Rs8oOuq5SzsjVPqCKAQmzUFAbGeFR4M7eFMnwEW7YUg185D28a149U8PV2ZuOIv4+irBB
	 sqfb1NUHuu6E0o605CsN1mu3wzwf9LwKkdpHO0uiWbvaVpwLKGja3t4fOgQl/O3FbOnnM
	 KQWe0zcQbXYIwsaS+QAtOi7FzT5VOCN4YqjcwOQ04fun0/KCGIcX8QVQunCXcGSAaDOqB
	 YAnLLD9pccG+a8Dn2+j83cKj8CQAXZKitZjLjOoVNIkq1p0bT4zRbNgMGAoZtNJs0RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgprF67c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9264606A31F
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgprF67c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0AC91F000C4;
	Fri,  1 Jan 2027 10:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798641;
	bh=zlRk4ptwyDWC2Y76UzZly6SxSKw01KhUcg7cPPkKJ/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WgprF67csSgf3SJKbhAWoTraIkiu/InkK4ZuPMfusII7pi3vuO2/XPTf6tbr9VYKT
	 Ucx8bD5JzdfzDHmQMJbUSwZzGLQPqFHWg5xGEK/UPxI0YAZP+l6AleMaUPG+4roNyJ
	 MnmaX2IKbS9qe6Jga7mOJb0ZhiAo80NEZUTYsCjqmjdf1anWc9qAvwFNz2zA4WKMId
	 4fdLo3Mt+LWHXAzUesFNAYNJxUantlG4NAkBM3r8P4ClGQdlQVQdNoh9zhIIWYqFRZ
	 fR597pkPtvnvZU1xYpBKInqkKJZ3jIa5X5DuIYZ1D6fvYJVATgmu64NVtbBlQOdh2f
	 pjq4s9L61U9Dw==
Message-ID: <sashiko-outbox-294655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/5] fprobe: Support comma-separated filters in
 register_fprobe()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20270101093422.1854878-2-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
 <20270101093422.1854878-2-congnt264@gmail.com>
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
Date: Fri, 01 Jan 2027 10:17:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] fprobe: glob_match_comma_list() defeats single-pattern fast
  path per symbol
- [Medium] fprobe: glob_match_comma_list() breaks glob character classes
  and escapes
- [Medium] fprobe: glob_match_comma_list() silently skips patterns >=3D
  KSYM_NAME_LEN
- [Medium] fprobe: per-symbol list re-parsing extends module_mutex and
  event_mutex hold
- [Low] fprobe: 512-byte stack buffer in glob_match_comma_list() risks
  frame overflow
--

commit e5e12d6a178697a288a1daff0f4740579bb25467
Author: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>

fprobe: Support comma-separated filters in register_fprobe()

This commit adds glob_match_comma_list() and calls it from
filter_match_callback() so that register_fprobe() can match
comma-separated filter and notfilter glob lists.

> Add glob_match_comma_list() that splits the filter on commas and
> checks each entry individually with glob_match(). The existing
> single-pattern fast path is preserved (no commas means the loop
> executes exactly once).

[Severity: Medium]
Is the existing single-pattern fast path actually preserved here?

Previously, filter_match_callback() called glob_match() directly and
rejected non-matching symbols on the first differing byte.  Now, even
when a filter has no commas, glob_match_comma_list() runs strchr(),
strlen(), and memcpy() into a 512-byte stack buffer for every vmlinux
and module symbol, across two full symbol walks in register_fprobe().

Checking for commas once in get_ips_from_filter() and calling
glob_match() directly when none are present would keep the fast path.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 7b34a0fc8e6c1..b2c039ef8b7e6 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -816,12 +816,38 @@ struct filter_match_data {
>  	struct module **mods;
>  };
> =20
> +/*
> + * Check if @name matches any comma-separated glob pattern in @list.
> + * If @list contains no commas, this is equivalent to glob_match().
> + */
> +static bool glob_match_comma_list(const char *list, const char *name)
> +{
> +	const char *cur =3D list;
> +
> +	while (*cur) {
> +		const char *sep =3D strchr(cur, ',');
> +		size_t len =3D sep ? (size_t)(sep - cur) : strlen(cur);

[Severity: Medium]
Can splitting unconditionally on ',' break valid glob_match() patterns
that use commas inside character classes or backslash escapes?

A pattern such as "foo*[,-.]*" or "vfs_[r,w]*" splits into fragments
with an unclosed '[', which glob_match() falls back to matching
literally.  On filter this causes a regression returning -ENOENT, and
on notfilter it fails open and probes symbols the caller excluded.

Also, register_fprobe() kernel-doc and Documentation/trace/fprobe.rst
still describe filter and notfilter as single wildcard patterns rather
than comma-separated lists.

> +		char pat[KSYM_NAME_LEN];

[Severity: Low]
Does allocating char pat[KSYM_NAME_LEN] (512 bytes) on the stack here
risk exceeding the frame size warning limit?

kallsyms_on_each_symbol() already holds a 512-byte namebuf[KSYM_NAME_LEN]
on the stack when it calls filter_match_callback().  Because
glob_match_comma_list() is static and called twice in
filter_match_callback(), inlining both calls under CONFIG_KASAN_STACK
can exceed CONFIG_FRAME_WARN (1280 bytes on 32-bit architectures).

Splitting the filter lists once on the heap in get_ips_from_filter(),
which already runs in sleepable context, would avoid the stack buffer.

> +
> +		if (len > 0 && len < KSYM_NAME_LEN) {
> +			memcpy(pat, cur, len);
> +			pat[len] =3D '\0';
> +			if (glob_match(pat, name))
> +				return true;
> +		}

[Severity: Medium]
What happens if a caller passes a single glob pattern of length
KSYM_NAME_LEN (512 bytes) or longer?

The length check silently skips the entry and returns false with no
error, even when the list contains no commas.  In-tree callers such as
samples/fprobe/fprobe_example.c pass module parameters up to 4096 bytes
directly to register_fprobe(), so an oversized notfilter pattern fails
open and probes symbols the caller explicitly excluded.

[ ... ]

>  static int filter_match_callback(void *data, const char *name, unsigned =
long addr)
>  {
>  	struct filter_match_data *match =3D data;
> =20
> -	if (!glob_match(match->filter, name) ||
> -	    (match->notfilter && glob_match(match->notfilter, name)))
> +	if (!glob_match_comma_list(match->filter, name) ||
> +	    (match->notfilter && glob_match_comma_list(match->notfilter, name)))
>  		return 0;

[Severity: Medium]
Will re-parsing comma-separated filter and notfilter lists on every
symbol extend global module_mutex and event_mutex hold times?

module_kallsyms_on_each_symbol() holds module_mutex across every symbol
of every loaded module without calling cond_resched(), and
register_fprobe() walks all symbols twice while trace_fprobe callers
also hold event_mutex.  With a long comma-separated list, re-scanning
and copying the list on each symbol can cause prolonged lock contention
and softlockup warnings on non-preemptible kernels.

Pre-splitting the filter lists once in get_ips_from_filter() before
starting the symbol walks would avoid per-symbol re-parsing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101093422.1854=
878-1-congnt264@gmail.com?part=3D1
