Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509885;
	b=lcYPjdVoH0DXOOwz4y7n6XDDL5iWHnKd5HCCGlCB25Yq83ME6kVpbwRugXZx6zLrtkc/
	 3owZQsXCUaA0xdaDY6JfRJeGKZg1EOIslDOyZX40fzGxQNR5HM//SGdxrDOLXpkkg1tVN
	 ey8Hp8O6MuvKf1Tl0PkHWldxwG+iLPRSuy+//Ph7q7jZHEWIj+J1mgccmOp4b75o/GLeF
	 EGCmQM4W7SIQimuhSagXuXrDvub9v2lS5apvPvUYlZywVFXBF0JgJLvg93Lf2UyI2sYeF
	 Dm7nDaX6RJd7CjKgjAsIK6tdRernPVEjUovMKhDTorUYugtPGUG016CD9NC5nsmiqOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=j71YPCG0gFuk+kPurTfnUKer/f5wlo2O0KPp+xovltg=;
	b=11CDQafIb836FCom9NGQrW4tJYoWipqK/lM+wh5kFf/qM3+ZAhbPPcr87cGxhfXFOZVD
	 XZUnhScBWnuXxg9d/EDLuG8W4Dwzh+FhoJwn4GmP/pp7NOl+EseYhElb69Ho4lzZFF42J
	 A9ZU9m7Ae4UevN2207X/STKVWkQMDhtaT9Ar3VH6gaUcsjDRb2kQ6oAHEzYx/OPLTbo0k
	 oQ4XlVEll4MWWqwdEGIL0IlWgTZU9RG7xZcre+rYr2Qh17BwfLrgOvRiSaSkfmN/LBoen
	 bD1UU5CQSqkTvk3afNyVw2WEC9BNNdVC2B5UqDjXNt54H+kaRJc3sKqqI9WBNfYc04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYrPWgi4;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53A4606A323
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53A4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYrPWgi4
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so406077a12.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509884; x=1798114684; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j71YPCG0gFuk+kPurTfnUKer/f5wlo2O0KPp+xovltg=;
        b=JYrPWgi4BZTDz2PpOmyN0AUeMkhz3LhdM89xBWL8jzSD/3QRvK6KYWc6s8Q8ejkP/r
         i6mjJdO6JqK0dTJGlzu4tAsDwg4UzUMeqBE/kbsE0UpW2p11+yQax07o97oM3D8VVzwe
         lX6hkEn5eS3qbFdncUSAcUAMLF+QFCED6/Mze+uYWdPk135vGVeKUDvZVSiapfRoM6Wl
         GAXqhNH3dzVi7fFJTJ7UMYIGR62QasCjI4XvOn2p29GxxTgSIU/d6tTr1wAmymg10bcF
         Vvu1wQdCOeTdz3IimjLL2BoUiZp+KQp6B61xl62zNjW0vBjwalzezNO6v+0R0FoELX9v
         zeKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509884; x=1798114684;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j71YPCG0gFuk+kPurTfnUKer/f5wlo2O0KPp+xovltg=;
        b=Ihusr26ijqWvqKW6r3Tp/mYIpKT5bfbNts+MKmHmmf9Zhx+71WGOJ3cAzvuvSJDrS8
         t8upJ2B7eDadRb4jIReV1ncNv2FCp5h1dci5hdaX1/IZ3JedZMfzyfIapS6hk17770bv
         0mj3odG5n9Snn63ZAEUlSCRJToPBA33vozug7xFkAp0Qjxidg0bGkgCDW8dZlitbEJb6
         zDmYq8ZNm//LS3yIb4r1ro4MHwraopMboj39nfrEUJ6utUPbWrkDo+C4nkB5lY1EkGJK
         xdUskIO/ge9rF3EItl8FNBts0YBcuwFBjfWg5s0Rg0XTz+Xd11YnrUp+SMCq1jn+fbb8
         TB5g==
X-Forwarded-Encrypted: i=1; AL+hErFhfTvyBeG/ZRSN5mSDuOHxb6K8oS+lQ+PIoFJJqiMDvxtrUg5EUyYBL+ZqI7Y+7x6ahJ+4e4H23NX1y+6Wa0ID7fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrsr1AGlxnLiQrDWjbGVLeMFZdJrKBsrS0f6UjbBkGrpyu+9DH
	Uq37TUjxMZ39WiDauovnBK82DvzrXH0JOHb5/6Aqe6UkPIOi3hpEHgwV
X-Gm-Gg: AZFdTZcoxeLMxEm6Sg070C+UIZLpL5FrhT11PcYfc00FXhPM9GGWzYC/+8aENFGYs4y
	UR2zela7rxtyeDMefp274zqZtuQY7z+S1bgPQY/6cy4j/vpve9xipcP87xiDghRuHkneZHoJ4cA
	GQnO5akGb24su9/j22ZIbcU+ppTmyNYsHGlCajJ8e/pzIXf8AEWPz7z4FGkyD97AQqp3rh6gRZ/
	d0MgFTUALlI6rdyaqFnA8N3lYEbIH3AMet9xJzSpf9kU15TX0knc28oMV0Rhb6PJn5FrCdvy9FY
	9frB7uOd3r6x2cEe66dCysLIX2L21pOgOIPLu5ZxVxoKZQRs0Qniu+Z2GstbeIGwRB05ZLAxu5a
	sKmhzEFJ+XNhbVa1ncTDHYW7gdv5PQ9Nn6aNpAenNYeUYyMXzUkurq2KEJ/cE4s7Xw/oDCH6vHJ
	vhrPR2yDb6ne5mUJPxYbQRbvTMr9iwp2Byx0iH4vBwkgJ3AEWouhzNbT+sfmtAae1SjVOsvTvq3
	Ta8ONG2c06L78rND6dpwQbPEFsOH/ttdXRwSOY0t1g4P6tMJCGbI8aNu3yPeS+ZTgSBy0lzClJU
	dGwT2cnVHSF7T0LfmiOv7CFvsOIqeiajs258x5uD3A==
X-Received: by 2002:a05:6a20:b798:b0:3ee:afb6:c3c2 with SMTP id adf61e73a8af0-429eac967a5mr951101637.71.1797509884030;
        Thu, 17 Dec 2026 04:18:04 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:18:03 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:04 +0800
Subject: [PATCH RFC 3/5] mm: thp: partial: support transfer to huge pmd
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-partial-huge-v1-3-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2

Add the partial map and unmap refcount. When the partial mappings reach
the huge pmd condition, transfer them into a huge pmd using a lazy TLB
flush.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 include/linux/huge_mm.h |   3 ++
 mm/huge_memory.c        | 130 +++++++++++++++++++++++++++++++++++++++++++++---
 mm/memory.c             |   8 ++-
 mm/rmap.c               |  11 +++-
 4 files changed, 144 insertions(+), 8 deletions(-)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index eac7e1f7ee25..917d4a2279e1 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -357,6 +357,9 @@ extern void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *v
 			   pmd_t *pmd, unsigned long addr);
 extern int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma,
 		 pmd_t *pmd, unsigned long addr, bool locked);
+extern void partial_thp_dec_faulted(struct folio *folio);
+extern long partial_thp_faulted_count(struct folio *folio);
+extern void partial_thp_faulted_sub(long val, struct folio *folio);
 static inline bool thp_partial_vma_allowable(struct vm_area_struct *vma,
 				       vm_flags_t vm_flags,
 				       unsigned long tva_flags,
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index dcc5c5df69cf..cd8faf9dd5ee 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5431,14 +5431,17 @@ static inline long partial_thp_inc_faulted(struct folio *folio)
 	return atomic_long_inc_return(partial_thp_faulted_ptr(folio));
 }
 
-void partial_thp_dec_faulted(struct folio *folio)
+long partial_thp_faulted_count(struct folio *folio)
 {
-	atomic_long_dec(partial_thp_faulted_ptr(folio));
+	return atomic_long_read(partial_thp_faulted_ptr(folio));
 }
 
-long partial_thp_faulted_count(struct folio *folio)
+void partial_thp_dec_faulted(struct folio *folio)
 {
-	return atomic_long_read(partial_thp_faulted_ptr(folio));
+	if (partial_thp_faulted_count(folio) == 0)
+		WARN_ON_ONCE(1);
+
+	atomic_long_dec(partial_thp_faulted_ptr(folio));
 }
 
 void partial_thp_faulted_sub(long val, struct folio *folio)
@@ -5680,6 +5683,112 @@ int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma
 	return addr;
 }
 
+vm_fault_t partial_meta_transfer_huge(struct vm_fault *vmf, struct folio *folio, pte_t *pte_base, spinlock_t *ptl)
+{
+	spinlock_t *pmd_ptl;
+	pmd_t pmd_entry;
+	pgtable_t pgtable;
+	int j;
+	int bad = 0;
+	unsigned long pmd_start = vmf->address & HPAGE_PMD_MASK;
+	int index = (vmf->address - pmd_start) >> PAGE_SHIFT;
+	pte_t *pte_check = pte_base - index; /* point to pte0 */
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+
+	pmd_ptl = pmd_lockptr(mm, vmf->pmd);
+	if (!spin_trylock(pmd_ptl)) {
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	/* Re-verify PMD is not huge (another thread may have collapsed) */
+	if (pmd_trans_huge(*vmf->pmd)) {
+		spin_unlock(pmd_ptl);
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	/* Lock folio for rmap transition */
+	if (!folio_trylock(folio)) {
+		spin_unlock(pmd_ptl);
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	/* Verify all 512 PTEs are present and belong to the same folio */
+
+	for (j = 0; j < HPAGE_PMD_NR; j++) {
+		pte_t pteval = ptep_get(pte_check + j);
+
+		if (!pte_present(pteval) ||
+			page_folio(pfn_to_page(pte_pfn(pteval))) != folio) {
+			pr_debug("collapse_partial_thp: verify failed j=%d pte=%lx present=%d folio_match=%d faulted=%ld pmd=%lx partial=%d\n",
+				j, pte_val(pteval), pte_present(pteval),
+				pte_present(pteval) ? (page_folio(pfn_to_page(pte_pfn(pteval))) == folio) : 0,
+				partial_thp_faulted_count(folio), pmd_val(*vmf->pmd), pmd_partial_thp(*vmf->pmd) ? 1 : 0);
+			bad++;
+		}
+	}
+
+	if (bad) {
+		pr_debug("collapse_partial_thp: %d/%d bad PTEs, aborting\n",
+			bad, HPAGE_PMD_NR);
+		folio_unlock(folio);
+		spin_unlock(pmd_ptl);
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	pgtable = pmd_pgtable(*vmf->pmd);
+
+	/* Remove PTE-level rmap for all 512 pages */
+	folio_remove_rmap_ptes(folio, &folio->page, HPAGE_PMD_NR, vma);
+
+	/*
+	 * partial_meta_fault sets PageAnonExclusive on each PTE-mapped
+	 * subpage.  folio_remove_rmap_ptes() does not clear it; stale flags
+	 * on tail pages survive promote and cause do_wp_page() to REUSE
+	 * instead of COW after fork + split.
+	 */
+	for (j = 0; j < HPAGE_PMD_NR; j++)
+		ClearPageAnonExclusive(folio_page(folio, j));
+
+	folio_clear_partial_thp(folio);
+	/* Adjust refcount: 512 PTE refs → 1 PMD ref */
+	folio_ref_sub(folio, HPAGE_PMD_NR - 1);
+
+	/* Deposit pgtable and install huge PMD */
+	pgtable_trans_huge_deposit(mm, vmf->pmd, pgtable);
+	pmd_entry = folio_mk_pmd(folio, vma->vm_page_prot);
+	pmd_entry = maybe_pmd_mkwrite(pmd_mkdirty(pmd_entry), vma);
+	folio_add_anon_rmap_pmd(folio, &folio->page, vma, pmd_start,
+				RMAP_EXCLUSIVE);
+	set_pmd_at(mm, pmd_start, vmf->pmd, pmd_entry);
+	update_mmu_cache_pmd(vma, pmd_start, vmf->pmd);
+
+	/*
+	 * The deposited PTE page is not walked once the huge PMD is live.
+	 * Clear stale entries so a later split withdraw sees empty slots
+	 * (__split_huge_pmd_locked expects pte_none).
+	 */
+	for (j = 0; j < HPAGE_PMD_NR; j++)
+		pte_clear(mm, pmd_start + ((unsigned long)j << PAGE_SHIFT),
+			  pte_check + j);
+
+	/* Release: pte_lock first, then pmd_lock */
+	spin_unlock(ptl);
+	pte_unmap(pte_base);
+	spin_unlock(pmd_ptl);
+
+	folio_unlock(folio);
+
+	/* lazy flush tlb*/
+	inc_mm_tlb_gen(mm);
+
+	return 0;
+}
+
 vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 {
 	struct vm_area_struct *vma = vmf->vma;
@@ -5692,7 +5801,7 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 	pte_t pte0;
 	spinlock_t *ptl;
 	swp_entry_t swp_entry;
-	int index;
+	int index, faulted;
 
 	pmd_start = vmf->address & HPAGE_PMD_MASK;
 	index = (vmf->address - pmd_start) >> PAGE_SHIFT;
@@ -5798,8 +5907,17 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 					RMAP_EXCLUSIVE);
 	set_pte_at(vma->vm_mm, vmf->address, index_pte, entry);
 	add_mm_counter(mm, MM_ANONPAGES, 1);
+	faulted = partial_thp_inc_faulted(folio);
 	update_mmu_cache_range(vmf, vma, vmf->address, index_pte, 1);
 
+	/*
+	 * All 512 pages faulted in? Try to collapse to huge PMD right now
+	 * while still holding pte_lock. This avoids the race window that
+	 * exists if we release pte_lock first.
+	 */
+	if (faulted == HPAGE_PMD_NR)
+		return partial_meta_transfer_huge(vmf, folio, index_pte, ptl);
+
 	pte_unmap_unlock(pte_base, ptl);
 
 	return 0;
@@ -5913,7 +6031,7 @@ vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
 	 * The partial flag on PMD lets do_anonymous_page's mTHP path
 	 * detect this is a partial THP and bail out (goto release).
 	 */
-	new_pte->__folio_index = (void *)folio;
+	new_pte->__folio_index = (long unsigned int)folio;
 	mm_inc_nr_ptes(mm);
 	smp_wmb(); /* make pte0 write visible before PMD */
 	pmd_populate_partialthp(mm, vmf->pmd, new_pte);
diff --git a/mm/memory.c b/mm/memory.c
index 2237462f2c9b..094dd709bc0f 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1793,6 +1793,12 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 		/* We don't need up-to-date accessed/dirty bits. */
 		clear_full_ptes(mm, addr, pte, nr, tlb->fullmm);
 		rss[MM_ANONPAGES] -= nr;
+#ifdef CONFIG_PARTIAL_THP
+		if (folio_test_partial_thp(folio)) {
+			partial_thp_faulted_sub(nr, folio);
+			WARN_ON(partial_thp_faulted_count(folio) < 0);
+		}
+#endif
 	}
 	/* Checking a single PTE in a batch is sufficient. */
 	arch_check_zapped_pte(vma, ptent);
@@ -2170,7 +2176,7 @@ static inline unsigned long zap_pmd_range(struct mmu_gather *tlb,
 #ifdef CONFIG_PARTIAL_THP
 		} else if (pmd_partial_thp(*pmd)) {
 			// clear partial thp and go to zap pte
-			zap_partial_thp_pmd(tlb->mm, vma, pmd, addr);
+			clear_partial_huge_pmd_lock(vma->vm_mm, vma, pmd, addr, true);
 #endif
 		} else if (pmd_none(*pmd)) {
 			if (details && details->single_folio)
diff --git a/mm/rmap.c b/mm/rmap.c
index 79ba99efb2c8..bd449404a56a 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2377,6 +2377,10 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 			}
 
 			goto finish_unmap;
+#ifdef CONFIG_PARTIAL_THP
+		} else if (folio_test_partial_thp(folio)) {
+			partial_thp_dec_faulted(folio);
+#endif
 		} else {
 			/*
 			 * This is a locked file-backed folio,
@@ -2766,8 +2770,13 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 
 		if (unlikely(folio_test_hugetlb(folio)))
 			hugetlb_remove_rmap(folio);
-		else
+		else {
 			folio_remove_rmap_pte(folio, subpage, vma);
+#ifdef CONFIG_PARTIAL_THP
+			if (folio_test_partial_thp(folio) && pte_present(pteval))
+				partial_thp_dec_faulted(folio);
+#endif
+		}
 		if (vma_test_any_mask(vma, VMA_LOCKED_MASK))
 			mlock_drain_local();
 		folio_put(folio);

-- 
2.34.1

