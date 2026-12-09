Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845501;
	b=EeoURYCcSGpepe0HA5ZJBEXAEuEmjTpYVtpLO2rt9PYG81Sh06ldTGqn0gGXS85rU5j6
	 CMnjBtN80NKC8LMaQbhntl9fYAuNqXRczijta1Qh27VqHFSQWVKKFL/64WQaJxeI34AmT
	 C9dBsoyaDrLT+gG0INaa+4oSmQyoafkUt7UB0B44eNV1jMXJ6blR2ZLUzaiapGl1WHl1A
	 plyMS/fhwYSFtq3SBjzlyZKo32pvfQGBlJG5VfNR1j1gTn3NLXJiuBsbEzpKBhMUpul93
	 WiiVoEv0CbLusgVuWUHt2IgJWlttUNcQ6r4TDcJV/iJYxjNsq4KseaNYNNmMHkkb+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=po/WqgmNfIKyclqNy753dXZh2XB7JAklgD/gCPgxs90=;
	b=M5xtxIqeM08b9K5wUZZ3x62r+Jo0wV4kxB5BRVgIzVCJzjzWeuLig7Pf2fuMUi4tk7DZ
	 YwIWjn5UKtuMMGmTeNLRObGNNG8Ap2Rw1Ur4/SVk9mcrUektS3kOg0kfFYvUGLg9zFXpF
	 kcGM8Dr0ASbLRZLlaLDCZyWi2i5DbrspF8M++RFm1FCrVOoMEGXbIMfiwTaoJpnuHR3cx
	 jGd8q0VigTmlIeBRF1F4qO0GnyWqkupTibZ3eHM2KuTMu/d69ZRGfEAzmAEOlOTeOQytA
	 k5whAZ/YLg0IwNYl2q3wq9I7KYx0t95wdNP8PRv8r4YDHaH8Lpoijd/iVGMpl43xBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y6/CLgGS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD4D606A325
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6/CLgGS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026A51F0092B;
	Wed,  9 Dec 2026 19:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845501;
	bh=po/WqgmNfIKyclqNy753dXZh2XB7JAklgD/gCPgxs90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6/CLgGScFXPIEcPbiOCxddp66UoBPOcOSKu7QOv3Lo81iRORVOVBlMBa1JE3MGFv
	 lTlqabE7Wf0pjRaCwL7a1THUNmY/0bEwtMsf8iVBzPRsehHZFDc+U/rHanS7ZO+2bG
	 ekU0lygvnFZ6Qrjp2kn1kgkLIOrL7utUSoHZ8YXQc+HgH7hHdQ4/hNXSzy5sZTOOti
	 QH6BOiYmJdLRUodl852hnkDn5/Mh4WrhK9nz/ZRYjJgUA5l1YyRrPMnNVBNMrM/mOj
	 /ncZrBgJXUq4alrAdO1MyBBFguon2m7jSGrSDbBbefiV7BnfP3TQVMoUS5M5iEIOd8
	 2rBE52dfcrQiQ==
Message-ID: <sashiko-outbox-259534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is
 left after MADV_FREE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-2-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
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
Date: Wed, 09 Dec 2026 19:44:59 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mm: madvise_unfree_pmd_entry() skips migration and
  device-private entries
- [High] mm: missing cond_resched() on huge-PMD paths in
  madvise_unfree_pmd_entry()
- [Medium] mm: khugepaged lazyfree checks miss folio_test_dirty() for
  MADV_UNFREE
- [Medium] mm: MADV_UNFREE dirty file-LRU folios skipped by AutoNUMA
  balancing
- [Medium] mm: file reclaim splits PMD THPs and flushes TLBs for
  MADV_UNFREE folios
- [Medium] mm: missing flush_tlb_batched_pending() in
  madvise_unfree_pmd_entry()
- [Medium] mm: madvise_unfree_pmd_entry() omits folio_pte_batch() for
  large folios
--

commit cf602c168aed5c186cba29223526cf5b502036a0
Author: Liam R. Howlett (Google) <liam@infradead.org>

mm/madvise: add MADV_UNFREE to keep what is left after MADV_FREE

This commit adds the MADV_UNFREE madvise() behavior, which marks mapped
anonymous folios in the given range dirty so that reclaim keeps them
instead of discarding them as lazyfree.

Link: https://lore.kernel.org/linux-mm/20261130083407.2669584-1-hiro@pisnp.=
net/

> diff --git a/mm/madvise.c b/mm/madvise.c
> index 66600e82605c2..35f2c7f2693c6 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_be=
havior *madv_behavior)

[ ... ]

> +static void madvise_unfree_folio(struct folio *folio)
> +{
> +	if (!folio_test_anon(folio))
> +		return;
> +
> +	if (!folio_test_dirty(folio))
> +		folio_mark_dirty(folio);
> +}

[Severity: Medium]
Will khugepaged still skip these ranges as lazyfree?

Marking only the folio dirty leaves PG_swapbacked and pte_dirty clear, so
folio_test_lazyfree(folio) remains true.  Both __collapse_huge_page_isolate=
()
and collapse_scan_anon() in mm/khugepaged.c check
folio_test_lazyfree(folio) && !pte_dirty(pteval) without testing
!folio_test_dirty(folio), so khugepaged will abort with SCAN_PAGE_LAZYFREE
and fail to collapse read-mostly MADV_UNFREE ranges into THPs or mTHPs.

[Severity: Medium]
Can setting PG_dirty without restoring PG_swapbacked disable AutoNUMA
balancing and trap MADV_UNFREE folios on slow memory tiers?

Because folio_is_file_lru() tests !folio_test_swapbacked(), MADV_UNFREE
leaves anonymous folios with both folio_is_file_lru() and folio_test_dirty()
set; lru_lazyfree() in mm/folio.c also does not check folio_test_dirty(), so
an undrained MADV_FREE batch still clears PG_swapbacked on them.

Both folio_can_map_prot_numa() in mm/mempolicy.c and
migrate_misplaced_folio_prepare() in mm/migrate.c reject folios with
folio_is_file_lru() && folio_test_dirty().  On tiered-memory systems,
shrink_folio_list() demotes these folios in do_demote_pass before
try_to_unmap() can restore PG_swapbacked, leaving them trapped on slow memo=
ry
unable to be promoted.

[Severity: Medium]
Does leaving MADV_UNFREE folios on LRU_INACTIVE_FILE cause file reclaim to
split PMD THPs and trigger TLB shootdowns before rescuing them?

When shrink_folio_list() scans an unaccessed MADV_UNFREE folio, it enters
try_to_unmap() with TTU_SPLIT_HUGE_PMD.  In try_to_unmap_one(),
split_huge_pmd_locked() splits the PMD into 512 4KB PTEs, clears the PTEs,
and queues or issues TLB flushes before ttu_anon_lazyfree_folio() checks
folio_test_dirty(), restores PG_swapbacked, and reinstalls the 512 PTEs.

[ ... ]

> +static int madvise_unfree_pmd_entry(pmd_t *pmd, unsigned long addr,
> +		unsigned long end, struct mm_walk *walk)
> +{
> +	struct vm_area_struct *vma =3D walk->vma;
> +	pte_t *start_pte, *pte;
> +	struct folio *folio;
> +	spinlock_t *ptl;
> +
> +	ptl =3D pmd_trans_huge_lock(pmd, vma);
> +	if (ptl) {
> +		pmd_t pmdval =3D pmdp_get(pmd);
> +
> +		/* A huge page is kept or freed as a whole */
> +		if (pmd_present(pmdval)) {
> +			folio =3D vm_normal_folio_pmd(vma, addr, pmdval);
> +			if (folio)
> +				madvise_unfree_folio(folio);
> +		}
> +		spin_unlock(ptl);
> +		return 0;
> +	}
> +
> +	start_pte =3D pte =3D pte_offset_map_lock(walk->mm, pmd, addr, &ptl);
> +	if (!start_pte) {
> +		/* Raced with a collapse or zap, retry */
> +		walk->action =3D ACTION_AGAIN;
> +		return 0;
> +	}

[Severity: High]
Should the huge-PMD return path and the ACTION_AGAIN retry path also call
cond_resched()?

walk_pmd_range() does not reschedule between PMDs or retries, and
cond_resched() is currently only reached at the end of the regular PTE loop.
On non-preemptible kernels, walking a large VMA populated with huge zero PM=
Ds
(or repeatedly retrying ACTION_AGAIN) can cause soft lockups or RCU stalls.

[Severity: Medium]
Is a flush_tlb_batched_pending(walk->mm) call needed after acquiring ptl?

When reclaim unmaps a clean lazyfree folio with TTU_BATCH_FLUSH, it clears
the PTE and defers the TLB flush:

CPU0 (reclaim)                    CPU1
shrink_folio_list()
  try_to_unmap_one()
    lock(ptl)
    get_and_clear_ptes()
    set_tlb_ubc_flush_pending()
    unlock(ptl)
                                  madvise(MADV_UNFREE)
                                    madvise_unfree_pmd_entry()
                                      lock(ptl)
                                      !pte_present(ptent) -> skip
                                      unlock(ptl)
                                    returns 0  <-- stale TLB still live
  try_to_unmap_flush()

Without flush_tlb_batched_pending(walk->mm) under ptl (as in
madvise_free_pte_range()), CPU1 can read the unmapped page through the stale
TLB entry without faulting after MADV_UNFREE returns, and then suddenly
observe zeros or a userfaultfd missing fault once CPU0 flushes the TLB.

> +
> +	for (; addr !=3D end; pte++, addr +=3D PAGE_SIZE) {
> +		pte_t ptent =3D ptep_get(pte);
> +
> +		/* Nothing to keep */
> +		if (!pte_present(ptent))
> +			continue;
> +
> +		folio =3D vm_normal_folio(vma, addr, ptent);
> +		if (folio)
> +			madvise_unfree_folio(folio);
> +	}

[Severity: High]
Can skipping non-present PMD and PTE entries silently lose live data when a
clean lazyfree folio is undergoing migration or is device-private?

Compaction, NUMA balancing, or demotion replaces a clean lazyfree PTE or PMD
with a non-present migration entry while keeping PG_dirty and PG_swapbacked
clear:

CPU0 (migration)                  CPU1
try_to_migrate_one()
  installs migration entry
                                  madvise(MADV_UNFREE)
                                    madvise_unfree_pmd_entry()
                                      !pte_present(ptent) -> skip
                                    returns 0
__folio_migrate_mapping()
folio_migrate_flags()             <-- copies clean, !swapbacked to newfolio
remove_migration_pte()            <-- restores clean present PTE

Because MADV_UNFREE returns 0 without waiting via migration_entry_wait() /
pmd_migration_entry_wait() and retrying, the page stays mapped and produces
no userfaultfd missing fault, yet later reclaim sees !PG_swapbacked and
!PG_dirty and silently zeroes it.  Non-present device-private and
device-exclusive entries have the same problem because their backing folios
also stay clean and lazyfree unless explicitly marked dirty.

[Severity: Medium]
Could this loop use folio_pte_batch() for PTE-mapped large folios, as
madvise_free_pte_range() does?

On arm64 with CONFIG_ARM64_CONTPTE, MADV_FREE leaves PTE_CONT folded with
young and dirty cleared, so each per-PTE ptep_get() calls contpte_ptep_get()
and scans all CONT_PTES entries, causing O(CONT_PTES^2) PTE reads under ptl.
On all architectures, stepping one PTE at a time also repeats
vm_normal_folio() and tail-page lookups for every subpage of a large folio
while holding ptl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D1
