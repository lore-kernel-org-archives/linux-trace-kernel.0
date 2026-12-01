Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114173;
	b=nHpDCpLtUkGalwTFE/Y+FV2dKFiGRJzwoL+qeQdu896u7Ei4+kF/72n0KHAiCV3uAI0u
	 kikd/KSB9KmgXMS/tOgJkeU7hY26XjVeaFCLdUvINoz9TE/BmR1OY+8hvoGHwWidDPp5m
	 3BrLb9j2k0LXOVUEg53kBrKtgdr2QRJpsSi9td1e/4lNcQa6swwuG/0gbM7z8TMcTC2vj
	 9QYRqLPiYrWgQyHdtqV2+swgCGUjbs1ggVKyayMZLMXNgDVGNY8WrAAYcrt1hU0FMnq6p
	 Y+YIvbt9yl7Fg5q5piO/f39vKl3y7DTm4PEQchbL+KjzmnoVAe8t4HgjSxOVG5An/UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sd049DX0U5efurdNPSlawEL3oFtfIn/xgFPJ99h68K0=;
	b=up5xxflSt/UwXQS72zLe8GQKFLJrAwmuZkx2mVuLxsWZz61UjntYlxFk3kOOuard1M+E
	 tBEb3ulgZWzutSHGGM6otRPcwoeC70WpYcDCIJOUReABRZi6daztX1uJzg6T86V5sNi4/
	 686ItlI9tfvffIvqWBnUTuMCGhfVKUn+uod/O3rfHqW3BvWkw9Nq/ulXlNZZAji9L0PoZ
	 z87GWUvjKUBW3VIk9DrVN3azsnrCpquk5WFoTy22E1ePxh0v430KS7l9GcbSqP2jmKvR+
	 NFC8BSrMsTPgBigCPjdBCUdE66iaT0DES+Um/E3oy0ddTXVQN7Vkb/xOtCdHwPMKihA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJyxv+He;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01D8606A325
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJyxv+He
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BFA1F00898;
	Tue,  1 Dec 2026 08:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114172;
	bh=sd049DX0U5efurdNPSlawEL3oFtfIn/xgFPJ99h68K0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJyxv+HexuxQtoZg1BQodEQmtT619IpCxylrGjDMawYCUnZcRdW4d2ZNo/ey54GHT
	 I/oYx9bM/ElOlpEhDguWZJ6rOC9OyrLcRUBJ/Y5RyrQTZ9MW1JI9RV4ioPxeXAlGWP
	 SpTQrvlTxwIx6egvA8VLwGKOiYlxw0CBsJs5FIOxip0IDzc+vVgSTp1NSpMChvTHxK
	 uotwBZeHJKFfyqi08u0PfpgLG8bXxEgVaCT1uxCF+ZUBxWEdGgVioRQ9xrZ+sem0nr
	 ppXOGBU70TP64+MFaHHAtF8jDbFVd4U8C+Efs7kjw9h2ngDQQtvPRMlth5phDJcfWW
	 HDhxVRftMja9Q==
Message-ID: <sashiko-outbox-242854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 2/4] mm: add PTE_MARKER_PURGED and TTU_PURGE for
 purged volatile pages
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
In-Reply-To: <20261130083407.2669584-3-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <20261130083407.2669584-3-hiro@pisnp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 08:36:11 +0000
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
- [High] mm/rmap: missing vma_is_volatile() check under PTL in
  try_to_unmap_one()
--

commit 72bf3612b141f201ae09c715262c4297b55bbf46
Author: Hirotaka Yamagata <hiro@pisnp.net>

mm: add PTE_MARKER_PURGED and TTU_PURGE for purged volatile pages

This commit introduces the PTE_MARKER_PURGED marker and TTU_PURGE flag to
record when volatile anonymous pages are discarded under memory pressure.

> diff --git a/mm/rmap.c b/mm/rmap.c
> index d1819fd699380..a3273a9a7d22d 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2359,6 +2359,20 @@ static bool try_to_unmap_one(struct folio *folio, =
struct vm_area_struct *vma,
>  			pteval =3D swp_entry_to_pte(make_hwpoison_entry(page));
>  			dec_mm_counter(mm, mm_counter(folio));
>  			set_pte_at(mm, address, pvmw.pte, pteval);
> +		} else if (flags & TTU_PURGE) {
> +			/*
> +			 * Like swap-out, back off if the page may be pinned.
> +			 * See folio_try_share_anon_rmap(): clear PTE first.
> +			 */
> +			if (PageAnonExclusive(page) &&
> +			    folio_try_share_anon_rmap_pte(folio, page)) {
> +				set_ptes(mm, address, pvmw.pte, pteval, nr_pages);
> +				goto walk_abort;
> +			}
> +			pteval =3D make_purged_entry();
> +			dec_mm_counter(mm, mm_counter(folio));
> +			set_pte_at(mm, address, pvmw.pte, pteval);
> +
>  		} else if (likely(pte_present(pteval)) && pte_unused(pteval) &&
>  			   !userfaultfd_armed(vma)) {
>  			/*

[Severity: High]
Can try_to_unmap_one() install a PTE_MARKER_PURGED entry into a VMA after
madvise(MADV_NONVOLATILE) has already cleared VMA_VOLATILE_BIT and scanned
its PTEs?

In the follow-up commit "mm/volatile: purge volatile anonymous folios
during reclaim", __purge_volatile_folio() checks vma_is_volatile(vma)
under the anon_vma read lock, drops that lock, and then calls
try_to_unmap(folio, TTU_PURGE | TTU_SYNC).  Meanwhile, madvise_volatile()
with MADV_NONVOLATILE clears VMA_VOLATILE_BIT without taking folio_lock
(or anon_vma->root->rwsem when no VMA split or merge is needed) and walks
the page tables under PTL:

CPU0 (reclaim)                    CPU1 (MADV_NONVOLATILE)
__purge_volatile_folio()
  folio_lock_anon_vma_read()
  vma_is_volatile(vma) =3D=3D true
  anon_vma_unlock_read()
                                  madvise_volatile()
                                    vma_clear_flags(..., VMA_VOLATILE_BIT)
                                    mvolatile_check_purged()
                                      lock(ptl)
                                      /* sees present PTE, returns 0 */
                                      unlock(ptl)
  try_to_unmap(..., TTU_PURGE)
    try_to_unmap_one()
      lock(pvmw.ptl)
      set_pte_at(..., make_purged_entry())
                                  /* later access to non-volatile VMA */
                                  handle_pte_marker()  <-- unexpected SIGBUS

Because try_to_unmap_one() does not recheck vma_is_volatile(vma) after
acquiring pvmw.ptl, MADV_NONVOLATILE reports that no pages were purged
while the page is discarded right afterward, causing later accesses to the
non-volatile mapping to raise SIGBUS.  Checking !vma_is_volatile(vma) under
pvmw.ptl in the TTU_PURGE branch (restoring the PTE and aborting the walk)
would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130083407.2669=
584-1-hiro@pisnp.net?part=3D2
