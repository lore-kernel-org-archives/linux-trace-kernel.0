Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114180;
	b=PDJCOP2g0vnVdBi2haKH9C5Ylk5Gn3edIZnY1JaQ3oJaBj5zlO+wvwjKZWsQQ9mGsIcc
	 AI39of720UlOcu5yRg0U3+T5yvcmtaCbBxwLOghyDrLaragcV1Sb5LT7E9Ba4wOzoTtz6
	 m12IpLdlbVfYqr/T2nwJ2byMNuLVEkyH1xXMjsbF4qsSirhG/3uQW8ug26Au5cYHPrvyc
	 qEpte9Y2yDw+JCmeHYEyijsxwcc1qCswow4EI8eavkK1p1Jfv3S/rvNQrFMbOZXs8iPGk
	 75wOYWO+gkyFq1h4meWq1WuhMXVEdaf1zCng5Pr2i+xaG4KhHKvT8eoDuqbTcfmVbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EgRtubuqNXrqEkcBi4ORcWrn69M4dF3P5OoVC/us/+g=;
	b=hFALiDrOOTEUHNfcFSno7p8CgxXvPVgw+DZGsSTgg7JrGGGFJ/5uuFqT/zKYBjILCqiu
	 F7YWTSmYKdNKs468QfdZ+GQ+Fjmm6jikN0VtQ00Ck2ik19UxPKxtMj6kyu54qj+anv5/c
	 D4OtojgkxREQu+p1iuQvaUzBFfv87COOi4Ys9QsYTVxNxJnRgur1Sgp/At+GGB7EgKCwA
	 sT8Ur3YKf8anvf0gf8fFw6XzFI8mLIJtnflTkGdTaNE6Z+UgNSBtHMCYZr+ViQro/fvSj
	 Zao60bfRJb82IPp0JKQC01DmC49HGjyrxZ2j1325AOvvCs2f+03VXv8qOvvSMUNuEpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNTcDiTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE591606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNTcDiTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441221F00923;
	Tue,  1 Dec 2026 08:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114180;
	bh=EgRtubuqNXrqEkcBi4ORcWrn69M4dF3P5OoVC/us/+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QNTcDiTB8AG4DL38nGBVcXSPp/nlBFCmD4DlgM2RdsUDecFnOfj1GZQX3XZJ/cn+4
	 1nttudP5+HceG+owrFmjJV6q/FWpPd2B5cHAXVwiD4J5XGpiZhQd5QZRirSBICo9Uf
	 8kLQe/QbKx+d2AZwFU2iun8UuvkXm3EC/ut5A7QQ36eGbdGNEi7/XfiU6i8Ljz6kb3
	 CdfH2m3eZ3CEPmYPirhU0NyscuwKj/hsaKOQM4iDZNxMxkeOGRHiigZtfPSNehzrBZ
	 lOj++tcwsZnmAHaer6qFZuD8VKDNsD0sOBeG92aAG0Z8HS7GHFvRfvlVJZgVZbkJ/n
	 idy/EgGIDfQpA==
Message-ID: <sashiko-outbox-242856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 4/4] mm/volatile: add PGPURGE vmstat counter and
 purge tracepoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hirotaka Yamagata" <hiro@pisnp.net>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, "John
 Stultz" <jstultz@google.com>, "Minchan Kim" <minchan@kernel.org>, "Alexandre
 Marciano Gimenez" <raging@google.com>, "Tatsuyuki Ishi" <ishitatsuyuki@google.com>, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261130083407.2669584-5-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <20261130083407.2669584-5-hiro@pisnp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:36:16 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/volatile: __purge_volatile_folio() locks anon_vma for
  large folios
--

commit 989662cf3ea960d3c700d99d524e531e7df74975
Author: Hirotaka Yamagata <hiro@pisnp.net>

mm/volatile: add PGPURGE vmstat counter and purge tracepoint

This commit adds the PGPURGE vmstat and memcg event counter and the
mm_purge_volatile_folio tracepoint for volatile folio purging.

> diff --git a/mm/mvolatile.c b/mm/mvolatile.c
> index c111bc4f111d4..aa532d72d81cf 100644
> --- a/mm/mvolatile.c
> +++ b/mm/mvolatile.c
[ ... ]
> @@ -261,9 +264,13 @@ enum purge_result __purge_volatile_folio(struct foli=
o *folio)
>  	if (!mapped)
>  		return PURGE_NONE;
> =20
> -	/* Only order-0 folios are supported for now. */
> +	/*
> +	 * Only order-0 folios are supported for now. Checked after the
> +	 * volatile test so that the tracepoint shows large volatile folios
> +	 * falling back to swap.
> +	 */
>  	if (folio_test_large(folio))
> -		return PURGE_NONE;
> +		goto fail;

[Severity: Medium]
Does checking folio_test_large() after folio_lock_anon_vma_read() and the
anon_rmap_tree_foreach() walk cause unnecessary anon_vma lock contention on
every mapped large anonymous folio during page reclaim when the tracepoint
is disabled?

Once volatile_ranges_key is enabled, shrink_folio_list() calls
__purge_volatile_folio() on every folio it scans.  When
mm_purge_volatile_folio is disabled, the fail label just returns
PURGE_NONE, so checking folio_test_large(folio) &&
!trace_mm_purge_volatile_folio_enabled() before folio_lock_anon_vma_read()
would avoid locking anon_vma and walking the rmap tree for large folios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130083407.2669=
584-1-hiro@pisnp.net?part=3D4
