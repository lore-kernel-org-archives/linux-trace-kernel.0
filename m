Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845506;
	b=UeDwFcdTkfZPjJqta8zSrc0ebUaHMhXoDwHCv4Tu5+lPfXHmKXtHnL7sl1T4sFPqgipJ
	 6hqYjYJJcMWg9w9NudyeGynhiBaJjFy+NapmyKEHhxBkePMUEKpzwZWWzIiZQR56Mke0n
	 sqZlPdGSbukYKKJjmlfI7++MWSoU8JiyOhiKWowypz0BuB5FhmM48BUGRZqmHKPIbdP9S
	 wN3nj/bhh8I6G1ox12ZKqZfb+uffe4+H3XFSbnY0TSOfJVqI2tde7bQDkCvU/zQP/2vsw
	 XnWDDwTPwEQ5GGNkYY9rb8pfLae0rEBf/y+of84i85iSjW5Q4g84znNSL8Qw+nrejSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PEk7d3TFbM6oqxYdVV8kpohEEwG6qXZRicPCH3x2b90=;
	b=0KweYgM+UUOrb+WrMzAHf6Xmx4YK6lTIfMXslWJcf1Zkr5HcCEJtTAoZJnntYFDdnU0A
	 05eDntW6o/j6e0dNmp6Xg6h+4sTQZymVeMuKqA2Y+v6WBGZGZfc4VJbULDiW5yZgVPdfz
	 VWzpn2KmBQx6w4bctne4t+myx6d/uoP+fm2wiACIZ/g/ajDtfY5iWDrCRgm6Zqnv7TTfi
	 Iwguya5BBnFZnElN6w5MJ5tL6pH/JggW+pwzEC3y9AN5zXw0cvS3l/kKOcfu888JIQtPe
	 TrfTtYmUeELhJHJd+Bvq4hoIPJgUqdRX/ppT0WwtNThacTpnWQsEPQa/lAJFXG+u9ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWs3nRpe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318BB606A327
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWs3nRpe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90201F00A10;
	Wed,  9 Dec 2026 19:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845505;
	bh=PEk7d3TFbM6oqxYdVV8kpohEEwG6qXZRicPCH3x2b90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kWs3nRpeCbKxH/7Z0DBnP392qnmUtiCU+fOj6++w9pdXTee9rnPrFi2xR2yv7s0Ce
	 HAAHj6PGSJM3KXrKbyNUTyDnkPo6azyI7y427sPnDo9UoqE6gD2rvAqOxHz31J1EDq
	 DqckQot85YMuZNd5EdaHryowGCFKeWr2Nq6z3ikHOIvhAkWgqZ8COjloXsMH9+xlPa
	 1Yz7wp23VqrbzBs1kq9qBzr+vs3Q2qcC45Dj/XwHPcCnEZD7Qr1uA6Gk0kDZtu9b/4
	 mfMPeckWWDRDAdKAMtw8Jd+t7Zc42+4mDbcWvhwssuIdqi4HJXL3z0RypxX/MlsW0h
	 kVHdN4rYKYrZw==
Message-ID: <sashiko-outbox-259538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/5] mm/madvise: skip the folio lock for exclusive
 folios in MADV_FREE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-6-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-6-liam@infradead.org>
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
Date: Wed, 09 Dec 2026 19:45:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: madvise_free_clear_dirty_nolock() sweeps O(nr_pages) tail
  struct pages
--

commit 93d106620db1d9848ae455b0d336eee803950069
Author: Liam R. Howlett (Google) <liam@infradead.org>

mm/madvise: skip the folio lock for exclusive folios in MADV_FREE

This commit adds madvise_free_clear_dirty_nolock() so MADV_FREE can clear
the dirty flag on exclusive anonymous folios outside the swap cache without
taking the folio lock.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 0940f28db71e1..b8b90c97434b9 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -661,12 +661,54 @@ static long madvise_pageout(struct madvise_behavior=
 *madv_behavior)

[ ... ]

> +static bool madvise_free_clear_dirty_nolock(struct folio *folio,
> +		int nr_mappings)
> +{
> +	struct page *page =3D folio_page(folio, 0);
> +	int i;
> +
> +	if (!folio_test_anon(folio) || folio_test_swapcache(folio))
> +		return false;
> +
> +	/* KSM and forked folios are never exclusive */
> +	for (i =3D 0; i < nr_mappings; i++) {
> +		if (!PageAnonExclusive(page + i))
> +			return false;
> +	}

[Severity: Medium]
Can this loop regress PTE-mapped large folios by scanning every tail struct
page?

madvise_free_pte_range() batches fully-mapped large folios and passes
folio_nr_pages(folio) as nr_mappings without touching tail struct pages.
For a dirty 2 MiB PTE-mapped THP, this loop calls PageAnonExclusive() on
all 512 subpages, touching 32 KiB of cold memmap cachelines.

Before this change, madvise_free_try_prepare_folio() ran in O(1) per folio
with one folio_trylock()/folio_unlock() on the already-hot head folio
cacheline.  Restricting the lockless path to nr_mappings =3D=3D 1 would keep
the speedup for 4 KiB pages and PMD-mapped THPs without this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D5
