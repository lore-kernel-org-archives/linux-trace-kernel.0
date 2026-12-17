Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509874;
	b=Pjzimr9lZyxqabM53rySg2ErZD4GVvPNRlr5AD1JmWFHpsrxcy5QlwjeifcmbKeCG8ct
	 hVtqvP7qdisXjOw1cGrsJk1uyDuxy0bDDPWOEvU/WAaIkIeDHknTdjGDGKP0ElEyRQ+qW
	 YkdcUnDcyddFleQBfkfHxwPrdH6UsFGwxdUqEjm6xW0rEGmIqmbI3GsJh+yDXjvJDjVV5
	 sq/oBb8ZBSX2Q03gcZqBT7H9Z7gOm9b7mIObzLEJ2r2/m/clhUuIIlmw2S7Hrvy9YqyAQ
	 1gBQ+EwceAeOJ0yxb655P0GaGDf0tJa2163vNFxpf3nwdYf2rM4gXlMhLId3YFT480A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Cnek9SQZSD/KHOQqZiBeBhRByDDmcsEZZwyUkX0D6ZM=;
	b=JRDLqd4G/Oz1p1M9un85o+dNNo5U4FZgRiDnWS9z97webN2NoccaLb+C4PrL5ORn9ENT
	 5VzthzlfsI4YzXYSecNMkuOSlwY8+GDk6ojmAXDmNrYn3drbdXqRc1ItOLyp0y9v3X2a1
	 aoHjtK2ElOV08NpOYUyyh20w7H+qtxAx5Tu2128/lw79pBIZE7CtxIOYVGKtclnhUHJOE
	 VnfPg5KRnr5Tlg/irlcpg1aFm2/AD48fPeKSkra5wP65Et0VcW2wZyP+cfBnofHu4oDph
	 ICGAWYq19fDBqQg+bt3WgC1y1XNm71HmjUWoF3s6n8Tjq8ULm9w6NrzfngY5mfKE6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qBB48k/m";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD9606A323
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFD9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBB48k/m
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so610664a12.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509873; x=1798114673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cnek9SQZSD/KHOQqZiBeBhRByDDmcsEZZwyUkX0D6ZM=;
        b=qBB48k/mhltBbaStDVB2T7vZgNU1J6r++xLB/4eHvSXMGGpRZ4UOMmbJfGmLfQbnQo
         lEktuB4HOkE3ddQA1FWABXdaLrnpxHX9iAmiFNq6tTkX5vjrwqnm0m8ve4H/LnUvukwZ
         WBw7bMdAw+oIQiO8qdxhJqThGJ4myk/0Yk5bBiGPkS3A3na6WqaluYXdU3uM+so26ZLW
         ZgkVe9e3dWpmqYxlG33C5qQGabTzctUiCaotdoN0Z6gjtEo88Ae/4bmnYOuV7731jbKW
         riyhmSIrqFcM/Z3hN/q/+G6ZX5tdqa3bxTXcvL06stbl76FS6JQ868x46vvjzHIO4FTy
         kgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509873; x=1798114673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cnek9SQZSD/KHOQqZiBeBhRByDDmcsEZZwyUkX0D6ZM=;
        b=ocK3DeUgaRJyfHKgsvdnQVbrGwVefIBgqzGIwkkK+HvmUEK/VMMaiFIiKb5dN9IOSH
         I9SgpgVfsHOedtvQhP573/TVUYFNj/x0Exf6fx9kB4WnkYynXN5p4NoQrvEPGwZq1JiD
         a0llfCFUjQj+ZU2i491vuvt9pFz6bnYbQ8kv5SybpMKHAkrhe8rFvO0zFe2t8f7XxoVw
         qaKOY8o20kBOYO+kF8UlSNmi5LE5uSz2t1ktW8bpNLa/2pwS5oOFzyO51TvxHTnDlR1J
         xsRWsxHlTMRbCbpO6ANV+Drav4BRQ/loS5Ve6VKbXhlnbaVJSQ0mPisxd5pJTj1Xsdqa
         mzkA==
X-Forwarded-Encrypted: i=1; AL+hErGIypQ1DCX2hCTaH8XyURO3MWfbShzTSt2s5WKMnUVmUWls54o2Qm4D04KQ7wyhAaz1ihX3VgHTRTAMz5JcvSMzDt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1NJznJxkfK5OYH9604b15q6SPcUL4oIO9n+z8Ap04BLtHiFIV
	LSom0oA5PHfWZ8vAceZLumB6zmzR7SU5nTnWt0LfKv7L76TMipx4bETJ
X-Gm-Gg: AZFdTZfA7zIF0J++mQxsAcOzu3wYdzNtdqZmoXGySCUPbtES13IxVrig2wM/0lKbYcW
	H8V5qekUT2Fdktw6vzXAEUL2dMJc05O8l0LkLH7b0/OJ2Cf2xiROnRCtte+gsanDy3yUol6HsgI
	0H4xpnGyy+W2fq8MvVt7LFJGXq3ltn2ZpDeOFxH+1rDJoGNom7f/5T81ZCxlb7GJb1PE6EjZ/Nd
	MlUHzxtudIWsXcDdUkEkZ8HMxFIchFb8rsk6tduBjj+QESxuTJPDZYrqSyyCZ7hSZsNEzHajKSH
	BqmziJH2TTFb9LaBoNUCgIkw1sNCNksWvI0FwzWuHeUy/JP0dl/IzbdhWUFzm+DGi6Ob97sTrE2
	U17nXwqZOMpKlpf57Yi+CVBCMadQdFcqE9+RQnwNc2W4crrB0hBgSNdoJkU1CxAFU8+Z9M2A3HT
	GXeD8gGZZYELpAsJULAAF2ROkSpOiDQQyN5O4XJELjJE5KUCLvA4OfDbtvWz/wlnANJj0NqKGlT
	ideFiyK4GgZ1odc95gqnzCBecQRgh8Emvp8wv1W8/vqRZGdx0deanWNEwM8BnfakPYxyCXCHx+i
	ULY2sdCIBG20yoCpG5PcrJjuUbp5oxDIoda8ZMcnIg==
X-Received: by 2002:a05:6a20:2d2c:b0:3f8:565b:b608 with SMTP id adf61e73a8af0-429e98a94e2mr1981658637.40.1797509872585;
        Thu, 17 Dec 2026 04:17:52 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:17:52 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:03 +0800
Subject: [PATCH RFC 2/5] mm: thp: partial: add partial large folio fault
 and huge pmd transfer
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
Message-Id: <20261217-partial-huge-v1-2-9a3fbb223444@tencent.com>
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

partial huge transfer is preallocating a huge folio in page fault, it uses
pmd SOFTW4 bit to set as partial pmd, it is designed as follows:

1. preallocate a huge folio and set pte0 with partial swap flags
2. all the 512 ptes fault is the partial mapped of huge folio

first page fault:

    write(0x200000, 0, 14)
	     |
	     V
	------------
	| pmd none | ---> partial fault -> 1. allocate pmd with partial flag
	------------                       2. allocate huge folio
	     |                             3. set pte0 with swap partial and
	     V				      map folio index 0 page
	other fault
    -------------------------------------
    |pte0 swap| null | null | ... | null| <=  512 ptes
    -------------------------------------
		    |   page fault in index 2
		    V   folio_page()
    ------------------------------------
    |pte0 swap| null | pte | ... | null|  <=  partial folio fault map
    ------------------------------------
		    |   page fault in index 2
		    V   map the offset page by folio_page(folio, index);
    ------------------------------------
    |pte0|pte1|pte2||pte3| ... | pte511| <=  512 pages of huge folio mapped
    ------------------------------------
		    |
		    V  later it will be transferred into a huge pmd
                ----------
                |huge pmd|
                ----------

there are a lot of race conditions in zap pte or pte cow, so there are
some place to clear_partial_huge_pmd_lock for clean partial pmd.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 include/linux/huge_mm.h    |  21 ++
 include/linux/page-flags.h |  13 ++
 include/linux/rmap.h       |   5 +
 mm/huge_memory.c           | 536 +++++++++++++++++++++++++++++++++++++++++++++
 mm/madvise.c               |  14 ++
 mm/memory.c                |  89 ++++++++
 mm/rmap.c                  |  54 +++++
 7 files changed, 732 insertions(+)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index f24a8bf8ceb3..eac7e1f7ee25 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -348,6 +348,27 @@ unsigned long thp_vma_allowable_orders(struct vm_area_struct *vma,
 	return __thp_vma_allowable_orders(vma, vm_flags, type, orders);
 }
 
+#ifdef CONFIG_PARTIAL_THP
+extern int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			pmd_t *pmd, unsigned long addr);
+extern vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf);
+extern vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap);
+extern void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			   pmd_t *pmd, unsigned long addr);
+extern int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma,
+		 pmd_t *pmd, unsigned long addr, bool locked);
+static inline bool thp_partial_vma_allowable(struct vm_area_struct *vma,
+				       vm_flags_t vm_flags,
+				       unsigned long tva_flags,
+				       unsigned long orders)
+{
+	if (!vma_is_anonymous(vma))
+		return 0;
+
+	return test_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG, &transparent_hugepage_flags);
+}
+#endif
+
 struct thpsize {
 	struct kobject kobj;
 	struct list_head node;
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index a1580df86e00..04ab1f56800b 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -695,6 +695,14 @@ PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_ANY)
 PAGEFLAG_FALSE(VmemmapSelfHosted, vmemmap_self_hosted)
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+FOLIO_FLAG(partial_thp, FOLIO_HEAD_PAGE)
+__FOLIO_SET_FLAG(partial_thp, FOLIO_HEAD_PAGE)
+__FOLIO_CLEAR_FLAG(partial_thp, FOLIO_HEAD_PAGE)
+#else
+FOLIO_FLAG_FALSE(partial_thp)
+#endif
+
 /*
  * On an anonymous folio mapped into a user virtual memory area,
  * folio->mapping points to its anon_vma, not to a struct address_space;
@@ -1172,6 +1180,11 @@ static __always_inline void __ClearPageAnonExclusive(struct page *page)
 #define __PG_MLOCKED		0
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+#define __PG_PARTIAL_THP	(1UL << PG_partial_thp)
+#else
+#define __PG_PARTIAL_THP 0
+#endif
 /*
  * Flags checked when a page is freed.  Pages being freed should not have
  * these flags set.  If they are, there is a problem.
diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index 74cca0e3c726..c4a307ee0b9d 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -431,6 +431,11 @@ void hugetlb_add_anon_rmap(struct folio *, struct vm_area_struct *,
 void hugetlb_add_new_anon_rmap(struct folio *, struct vm_area_struct *,
 		unsigned long address);
 
+#ifdef CONFIG_PARTIAL_THP
+void folio_add_new_anon_rmap_pte_partial(struct folio *folio,
+	struct page *page, struct vm_area_struct *vma,
+	unsigned long address, unsigned long page_address);
+#endif
 /* See folio_try_dup_anon_rmap_*() */
 static inline int hugetlb_try_dup_anon_rmap(struct folio *folio,
 		struct vm_area_struct *vma)
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index bac80f0efdcc..dcc5c5df69cf 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5394,4 +5394,540 @@ void remove_migration_pmd(struct page_vma_mapped_walk *pvmw, struct folio *folio
 	update_mmu_cache_pmd(vma, address, pvmw->pmd);
 	trace_remove_migration_pmd(address, pmd_val(pmde));
 }
+#ifdef CONFIG_PARTIAL_THP
+#define PARTIAL_THP_PGTABLE_PAGE_IDX	5
+
+static inline void partial_thp_set_pgtable(struct folio *folio, pgtable_t pgtable)
+{
+	folio_page(folio, PARTIAL_THP_PGTABLE_PAGE_IDX)->private = (unsigned long)pgtable;
+}
+
+static inline pgtable_t partial_thp_get_pgtable(struct folio *folio)
+{
+	return (pgtable_t)(folio_page(folio, PARTIAL_THP_PGTABLE_PAGE_IDX)->private);
+}
+
+/*
+ * PTE-fault counter for partial THP folios.
+ *
+ * We store the count of PTE-faulted pages in folio_page(folio, 4)->private.
+ * This tail page field is initialized to 0 by prep_compound_tail() and not
+ * checked on free, making it safe for reuse as metadata.
+ */
+#define PARTIAL_THP_META_PAGE_IDX	4
+
+static inline atomic_long_t *partial_thp_faulted_ptr(struct folio *folio)
+{
+	return (atomic_long_t *)&folio_page(folio, PARTIAL_THP_META_PAGE_IDX)->private;
+}
+
+static inline void partial_thp_init_faulted(struct folio *folio)
+{
+	atomic_long_set(partial_thp_faulted_ptr(folio), 0);
+}
+
+static inline long partial_thp_inc_faulted(struct folio *folio)
+{
+	return atomic_long_inc_return(partial_thp_faulted_ptr(folio));
+}
+
+void partial_thp_dec_faulted(struct folio *folio)
+{
+	atomic_long_dec(partial_thp_faulted_ptr(folio));
+}
+
+long partial_thp_faulted_count(struct folio *folio)
+{
+	return atomic_long_read(partial_thp_faulted_ptr(folio));
+}
+
+void partial_thp_faulted_sub(long val, struct folio *folio)
+{
+	return atomic_long_sub(val, partial_thp_faulted_ptr(folio));
+}
+
+/**
+ * split_partial_thp_pmd - Split a partial THP folio in-place into order-0 pages.
+ *
+ * @mm:   The mm_struct
+ * @vma:  The VMA
+ * @pmd:  Pointer to the PMD entry (carries _PAGE_PARTIAL_THP)
+ * @addr: Any address within the PMD range
+ *
+ * This is the partial THP equivalent of __split_huge_pmd().  It:
+ *  1. Clears _PAGE_PARTIAL_THP from the PMD.
+ *  2. Clears pte0's thp_partial swap entry placeholder and drops its ref.
+ *  3. Splits the underlying compound folio in-place via
+ *     split_huge_page_to_list_to_order() — no page copying needed, the
+ *     physical pages stay where they are; only the compound metadata is
+ *     dissolved so each sub-page becomes an independent order-0 folio.
+ *
+ * After this function returns, each PTE points to an independent order-0
+ * page.  CoW, swap, migrate etc. all work via standard paths.
+ *
+ * Caller MUST hold mmap_lock for write (fork holds it for write).
+ * This excludes concurrent page faults (partial_meta_fault) which need
+ * mmap_lock for read, preventing races on pte0 and the PMD partial flag.
+ */
+void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			   pmd_t *pmd, unsigned long addr)
+{
+	unsigned long pmd_start = addr & HPAGE_PMD_MASK;
+	struct folio *folio = NULL;
+	spinlock_t *ptl;
+	pte_t *pte_base;
+	pte_t pte0_val;
+
+	/* Step 1: Clear _PAGE_PARTIAL_THP from PMD */
+	clear_partial_huge_pmd_lock(mm, vma, pmd, addr, false);
+
+	/* Step 2: Clear pte0's swap entry placeholder and find the folio */
+	pte_base = pte_offset_map_lock(mm, pmd, pmd_start, &ptl);
+	if (!pte_base)
+		return;
+
+	pte0_val = ptep_get(pte_base);
+	if (!pte_none(pte0_val) && !pte_present(pte0_val)) {
+		swp_entry_t entry = softleaf_from_pte(pte0_val);
+
+		if (softleaf_is_thp_partial(entry)) {
+			struct page *page = pfn_to_page(swp_offset(entry));
+
+			folio = page_folio(page);
+			/*
+			 * Pin folio BEFORE dropping the alloc ref, to prevent
+			 * the folio from being freed if this was the last ref.
+			 */
+			folio_get(folio);
+			/*
+			 * Remove rmap for page 0 that was set up by
+			 * folio_add_new_anon_rmap_pte_partial() at creation
+			 * time.  The page was never mapped present but rmap
+			 * and mapcount were initialized.
+			 */
+			folio_remove_rmap_pte(folio, page, vma);
+			pte_clear(mm, pmd_start, pte_base);
+			/* Drop the alloc ref held by the swap entry */
+			folio_put(folio);
+		}
+	}
+
+	/* If pte0 was already present, find folio from it */
+	if (!folio && pte_present(pte0_val)) {
+		folio = page_folio(pfn_to_page(pte_pfn(pte0_val)));
+		folio_get(folio);
+	}
+
+	/* Try to find folio from any present PTE if still not found */
+	if (!folio) {
+		int i;
+
+		for (i = 1; i < HPAGE_PMD_NR; i++) {
+			pte_t val = ptep_get(pte_base + i);
+
+			if (pte_present(val)) {
+				folio = page_folio(pfn_to_page(pte_pfn(val)));
+				folio_get(folio);
+				break;
+			}
+		}
+	}
+
+	if (!folio) {
+		pte_unmap_unlock(pte_base, ptl);
+		return;
+	}
+
+	/* folio is already pinned (folio_get above), safe to drop pte lock */
+	pte_unmap_unlock(pte_base, ptl);
+
+	if (!folio_test_large(folio)) {
+		folio_put(folio);
+		return;
+	}
+
+	/* Step 3: Split the compound folio in-place into order-0 pages.
+	 *
+	 * split_huge_page_to_list_to_order() requires the folio to be locked.
+	 * It dissolves the compound structure: each sub-page becomes an
+	 * independent order-0 folio with its own refcount and mapcount.
+	 * The physical pages and existing PTEs remain unchanged.
+	 */
+	folio_lock(folio);
+	if (folio_test_large(folio))
+		split_huge_page_to_list_to_order(&folio->page, NULL, 0);
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+
+/**
+ * zap_partial_thp_pmd - Fully tear down a partial THP PMD.
+ *
+ * @mm:   The mm_struct
+ * @vma:  The VMA
+ * @pmd:  Pointer to the PMD entry
+ * @addr: Any address within the PMD range
+ *
+ * Completely removes a partial THP mapping:
+ *  1. Detaches the PTE page table from PMD (PMD becomes none)
+ *  2. Walks all PTEs: unmaps present pages (rmap + folio_put),
+ *     clears pte0 swap entry (rmap + folio_put)
+ *  3. Flushes TLB for the 2M range
+ *  4. Frees the PTE page table
+ *
+ * After return, the PMD is none — as if the mapping never existed.
+ * Use this instead of clear_partial_huge_pmd_lock when you want to
+ * fully release all resources rather than falling through to zap_pte_range.
+ */
+int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			pmd_t *pmd, unsigned long addr)
+{
+	spinlock_t *ptl;
+	unsigned long pmd_start;
+	pte_t *pte_base;
+	pgtable_t pgtable;
+	int i;
+
+	pmd_start = addr & HPAGE_PMD_MASK;
+
+	ptl = pmd_lock(mm, pmd);
+	if (pmd_none(*pmd)) {
+		spin_unlock(ptl);
+		return addr;
+	}
+	if (!pmd_partial_thp(*pmd)) {
+		/* Not partial — leave it for normal zap path */
+		spin_unlock(ptl);
+		return addr;
+	}
+
+	/* Detach PTE table from PMD: set PMD to none */
+	pgtable = pmd_pgtable(*pmd);
+	pmd_clear(pmd);
+	mm_dec_nr_ptes(mm);
+	spin_unlock(ptl);
+
+	/* Walk the detached PTE table and unmap everything */
+	pte_base = (pte_t *)page_address(pgtable);
+
+	for (i = 0; i < HPAGE_PMD_NR; i++) {
+		pte_t pte_val = pte_base[i];
+
+		if (pte_none(pte_val))
+			continue;
+
+		if (pte_present(pte_val)) {
+			struct page *page = pfn_to_page(pte_pfn(pte_val));
+			struct folio *folio = page_folio(page);
+
+			folio_remove_rmap_pte(folio, page, vma);
+			add_mm_counter(mm, MM_ANONPAGES, -1);
+			folio_put(folio);
+		} else {
+			/* Non-present: handle thp_partial swap entry (pte0) */
+			swp_entry_t entry = softleaf_from_pte(pte_val);
+
+			if (softleaf_is_thp_partial(entry)) {
+				struct page *page = pfn_to_page(swp_offset(entry));
+				struct folio *folio = page_folio(page);
+
+				folio_remove_rmap_pte(folio, page, vma);
+				folio_put(folio);
+			}
+		}
+	}
+
+	/* Flush TLB for the entire 2M range */
+	flush_tlb_range(vma, pmd_start, pmd_start + HPAGE_PMD_SIZE);
+
+	/* Free the PTE page table */
+	pte_free(mm, pgtable);
+
+	return addr;
+}
+
+
+int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma,
+		 pmd_t *pmd, unsigned long addr, bool locked)
+{
+	spinlock_t *ptl;
+	unsigned long pmd_start;
+
+	pmd_start = addr & HPAGE_PMD_MASK;
+
+	/*
+	 * Clear the _PAGE_PARTIAL_THP flag from the PMD so that subsequent
+	 * zap_pte_range() sees a normal (non-partial) page table and can
+	 * properly zap all PTEs including pte0's swap entry.
+	 */
+	if (!locked)
+		ptl = pmd_lock(mm, pmd);
+
+	if (pmd_partial_thp(*pmd)) {
+		struct folio *folio;
+		struct page *pte_page = pmd_page(*pmd);
+		pmd_t entry = pmd_clear_partial(*pmd);
+
+		folio = (struct folio *)(pte_page->__folio_index);
+		folio_clear_partial_thp(folio);
+		set_pmd_at(mm, pmd_start, pmd, entry);
+	}
+
+	if (!locked)
+		spin_unlock(ptl);
+
+	return addr;
+}
+
+vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
+{
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+	unsigned long pmd_start;
+	struct folio *folio;
+	struct page *page;
+	pte_t entry;
+	pte_t *pte_base, *index_pte;
+	pte_t pte0;
+	spinlock_t *ptl;
+	swp_entry_t swp_entry;
+	int index;
+
+	pmd_start = vmf->address & HPAGE_PMD_MASK;
+	index = (vmf->address - pmd_start) >> PAGE_SHIFT;
+
+	pte_base = pte_offset_map_lock(mm, vmf->pmd, pmd_start, &ptl);
+	if (!pte_base) {
+		clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+
+		return is_swap ? 0 : VM_FAULT_FALLBACK;
+	}
+
+	/*
+	 * Re-check under pte_lock: PMD must still be partial_thp, and
+	 * target PTE must still need faulting. This catches races with
+	 * concurrent faults on the same page.
+	 */
+	if (!pmd_partial_thp(*vmf->pmd)) {
+		if (is_swap) {
+			swp_entry_t entry;
+			pte_t old_pte = ptep_get(pte_base);
+
+			if (!pte_same(old_pte, vmf->orig_pte))
+				goto swap_clear;
+
+			if (pte_none(old_pte) || pte_present(old_pte))
+				goto swap_clear;
+
+			if (!softleaf_is_thp_partial(softleaf_from_pte(old_pte)))
+				goto swap_clear;
+
+			entry = softleaf_from_pte(old_pte);
+			page = softleaf_to_page(entry);
+			folio = page_folio(page);
+
+			folio_remove_rmap_pte(folio, page, vma);
+			pte_clear(mm, vmf->address, pte_base);
+			folio_put(folio);
+		}
+swap_clear:
+		pte_unmap_unlock(pte_base, ptl);
+		return is_swap ? 0 : VM_FAULT_FALLBACK;
+	}
+
+	/* Target PTE already present — nothing to do */
+	if (pte_present(ptep_get(pte_base + index))) {
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	pte0 = ptep_get(pte_base);
+
+	/* pte0 gone means folio was zapped — bail out */
+	if (pte_none(pte0)) {
+		pte_unmap_unlock(pte_base, ptl);
+		clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+		return VM_FAULT_FALLBACK;
+	}
+
+	if (pte_present(pte0)) {
+		page = pfn_to_page(pte_pfn(pte0));
+	} else {
+		swp_entry = softleaf_from_pte(pte0);
+		if (softleaf_is_thp_partial(swp_entry)) {
+			page = pfn_to_page(swp_offset(swp_entry));
+		} else {
+			pte_unmap_unlock(pte_base, ptl);
+			clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+			return VM_FAULT_FALLBACK;
+		}
+	}
+
+	folio = page_folio(page);
+	if (folio_nr_pages(folio) != HPAGE_PMD_NR) {
+		pte_unmap_unlock(pte_base, ptl);
+		clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+		return VM_FAULT_FALLBACK;
+	}
+
+	/*
+	 * For index == 0: pte0 swap entry → present PTE (reuse alloc ref).
+	 * For index != 0: target PTE already verified none above.
+	 */
+	if (index == 0)
+		goto map_page;
+
+	/* Take a mapping ref for the new PTE */
+	folio_get(folio);
+
+map_page:
+	page = folio_page(folio, index);
+	index_pte = pte_base + index;
+	entry = mk_pte(page, vma->vm_page_prot);
+	entry = pte_sw_mkyoung(entry);
+	if (vma->vm_flags & VM_WRITE)
+		entry = pte_mkwrite(pte_mkdirty(entry), vma);
+
+	/*
+	 * For index == 0: rmap was already added in create_partial_huge_pmd
+	 * via folio_add_new_anon_rmap_pte_partial(). Skip to avoid double rmap.
+	 */
+	if (index != 0)
+		folio_add_anon_rmap_pte(folio, page, vma, vmf->address,
+					RMAP_EXCLUSIVE);
+	set_pte_at(vma->vm_mm, vmf->address, index_pte, entry);
+	add_mm_counter(mm, MM_ANONPAGES, 1);
+	update_mmu_cache_range(vmf, vma, vmf->address, index_pte, 1);
+
+	pte_unmap_unlock(pte_base, ptl);
+
+	return 0;
+}
+
+/**
+ * partial_alloc_folio - Allocate a 2M compound folio for SKHUGE
+ * @vma: The VMA
+ * @address: The faulting address (used for NUMA policy)
+ *
+ * Also allocates and attaches the per-folio partial_meta bitmap used to
+ * track which of the 512 sub-pages have been mapped.  The meta is
+ * attached before the folio becomes visible to any other CPU.
+ *
+ * Return: the allocated folio, or NULL on failure
+ */
+static struct folio *partial_alloc_folio(struct vm_area_struct *vma,
+					unsigned long address)
+{
+	gfp_t gfp;
+	struct folio *folio;
+
+	gfp = vma_thp_gfp_mask(vma) | __GFP_NORETRY | __GFP_NOWARN \
+				| __GFP_ZERO;
+	folio = vma_alloc_folio(gfp, HPAGE_PMD_ORDER, vma,
+				address & HPAGE_PMD_MASK);
+	if (!folio)
+		return NULL;
+
+	if (mem_cgroup_charge(folio, vma->vm_mm, gfp)) {
+		folio_put(folio);
+		return NULL;
+	}
+
+	__folio_mark_uptodate(folio);
+	folio_throttle_swaprate(folio, gfp);
+
+	return folio;
+}
+
+vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
+{
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+	struct folio *folio = NULL;
+	struct page *page;
+	pgtable_t new_pte;
+	vm_fault_t ret;
+	unsigned long pmd_start = vmf->address & HPAGE_PMD_MASK;
+	pte_t entry0;
+	swp_entry_t swp_entry;
+	pte_t *pte0;
+
+	if (!thp_vma_suitable_order(vma, pmd_start, PMD_ORDER))
+		return VM_FAULT_FALLBACK;
+
+	ret = vmf_anon_prepare(vmf);
+	if (ret)
+		return ret;
+
+	//don't support zeropage'
+	if (!(vmf->flags & FAULT_FLAG_WRITE))
+		return VM_FAULT_FALLBACK;
+
+	new_pte = pte_alloc_one(mm);
+	if (!new_pte)
+		return VM_FAULT_OOM;
+
+	/* Allocate the 2M compound folio */
+	folio = partial_alloc_folio(vma, vmf->address);
+	if (!folio)
+		goto out_free2;
+
+	vmf->ptl = pmd_lock(mm, vmf->pmd);
+
+	if (unlikely(!pmd_none(*vmf->pmd))) {
+		/* Another thread already populated this PMD */
+		spin_unlock(vmf->ptl);
+		goto out_free1;
+	}
+
+	partial_thp_init_faulted(folio);
+	__folio_set_partial_thp(folio);
+
+	/*
+	 * PMD is still none and we hold pmd_lock. Other threads' pte_alloc()
+	 * will block on pmd_lock since they see pmd_none first.
+	 *
+	 * Write pte0 directly into the PTE table page (not yet visible to
+	 * hardware or other CPUs since PMD is none). Then pmd_populate makes
+	 * everything visible atomically. No race window.
+	 */
+	page = folio_page(folio, 0);
+
+	folio_add_new_anon_rmap_pte_partial(folio, page, vma,
+						pmd_start, pmd_start);
+	folio_add_lru_vma(folio, vma);
+
+
+	swp_entry = make_thp_partial_private_entry(page_to_pfn(page));
+	entry0 = swp_entry_to_pte(swp_entry);
+
+	/* Write pte0 directly into the PTE page (PMD still none,
+	 * so this page is invisible to anyone else)
+	 */
+	pte0 = page_address(new_pte);
+	set_pte(pte0, entry0);
+
+	/* Now make it all visible: populate PMD with partial flag + PTE table.
+	 * pte0 already has the partial swap entry installed.
+	 * The partial flag on PMD lets do_anonymous_page's mTHP path
+	 * detect this is a partial THP and bail out (goto release).
+	 */
+	new_pte->__folio_index = (void *)folio;
+	mm_inc_nr_ptes(mm);
+	smp_wmb(); /* make pte0 write visible before PMD */
+	pmd_populate_partialthp(mm, vmf->pmd, new_pte);
+
+	spin_unlock(vmf->ptl);
+
+	return 0;
+
+out_free1:
+	folio_put(folio);
+out_free2:
+	pte_free(mm, new_pte);
+	return VM_FAULT_FALLBACK;
+}
+#endif
+
 #endif
diff --git a/mm/madvise.c b/mm/madvise.c
index ebb4ce7daf6c..622b77df2690 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -713,6 +713,11 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 		if (madvise_free_huge_pmd(tlb, vma, pmd, addr, next))
 			return 0;
 
+#ifdef CONFIG_PARTIAL_THP
+	if (pmd_partial_thp(*pmd))
+		clear_partial_huge_pmd_lock(mm, vma, pmd, addr, true);
+#endif
+
 	tlb_change_page_size(tlb, PAGE_SIZE);
 	start_pte = pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
 	if (!start_pte)
@@ -739,6 +744,15 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 				nr_swap -= nr;
 				swap_put_entries_direct(entry, nr);
 				clear_nonpresent_ptes(mm, addr, pte, nr);
+#ifdef CONFIG_PARTIAL_THP
+			} else if (softleaf_is_thp_partial(entry)) {
+				struct page *page = pfn_to_page(swp_offset(entry));
+				struct folio *f = page_folio(page);
+
+				folio_remove_rmap_pte(f, page, vma);
+				folio_put(f);
+				pte_clear(mm, addr, pte);
+#endif
 			} else if (softleaf_is_hwpoison(entry) ||
 				   softleaf_is_poison_marker(entry)) {
 				pte_clear(mm, addr, pte);
diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2676..2237462f2c9b 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1062,6 +1062,16 @@ copy_nonpresent_pte(struct mm_struct *dst_mm, struct mm_struct *src_mm,
 			set_pte_at(dst_mm, addr, dst_pte,
 				   make_pte_marker(marker));
 		return 0;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (softleaf_is_thp_partial(entry)) {
+		/*
+		 * thp_partial_private swap entry is a per-mm placeholder
+		 * tied to the parent's partial THP folio. Do not copy it
+		 * to the child — the child will fault in its own pages.
+		 * Skipping the copy avoids a double folio_put on zap.
+		 */
+		return 0;
+#endif
 	}
 	if (!userfaultfd_protected(dst_vma))
 		pte = pte_swp_clear_uffd(pte);
@@ -1189,6 +1199,10 @@ copy_present_ptes(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma
 
 	folio = page_folio(page);
 
+#ifdef CONFIG_PARTIAL_THP
+	WARN_ON_ONCE(folio_test_partial_thp(folio));
+#endif
+
 	if (!folio_test_anon(folio) && unlikely(folio_ref_count_over_limit(folio))) {
 		/*
 		 * VM_MIXEDMAP may contain pages inserted by a driver at mmap
@@ -1339,6 +1353,10 @@ copy_pte_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 	do {
 		nr = 1;
 
+#ifdef CONFIG_PARTIAL_THP
+		WARN_ON_ONCE(pmd_partial_thp(*src_pmd));
+#endif
+
 		/*
 		 * We are holding two locks at this point - either of them
 		 * could generate latencies in another task on another CPU.
@@ -1465,6 +1483,12 @@ copy_pmd_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 				continue;
 			/* fall through */
 		}
+
+#ifdef CONFIG_PARTIAL_THP
+		if (pmd_partial_thp(*src_pmd))
+			split_partial_thp_pmd(src_mm, src_vma, src_pmd, addr);
+#endif
+
 		if (pmd_none_or_clear_bad(src_pmd))
 			continue;
 		if (copy_pte_range(dst_vma, src_vma, dst_pmd, src_pmd,
@@ -1901,6 +1925,24 @@ static inline int zap_nonpresent_ptes(struct mmu_gather *tlb,
 		   softleaf_is_poison_marker(entry)) {
 		if (!should_zap_cows(details))
 			return 1;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (softleaf_is_thp_partial(entry)) {
+		/*
+		 * pte0 placeholder of a partial THP. The PMD partial flag
+		 * was already cleared by clear_partial_huge_pmd_lock() in
+		 * zap_pmd_range(), so the swap entry now reaches the generic
+		 * zap path. Drop the rmap and the allocation reference that
+		 * create_partial_huge_pmd() took for page 0. No rss update:
+		 * pte0 is never accounted in MM_ANONPAGES.
+		 */
+		struct page *page = softleaf_to_page(entry);
+		struct folio *folio = page_folio(page);
+
+		if (!should_zap_folio(details, folio))
+			return 1;
+		folio_remove_rmap_pte(folio, page, vma);
+		folio_put(folio);
+#endif
 	} else {
 		/* We should have covered all the swap entry types */
 		pr_alert("unrecognized swap entry 0x%lx\n", entry.val);
@@ -2125,6 +2167,11 @@ static inline unsigned long zap_pmd_range(struct mmu_gather *tlb,
 				continue;
 			}
 			/* fall through */
+#ifdef CONFIG_PARTIAL_THP
+		} else if (pmd_partial_thp(*pmd)) {
+			// clear partial thp and go to zap pte
+			zap_partial_thp_pmd(tlb->mm, vma, pmd, addr);
+#endif
 		} else if (pmd_none(*pmd)) {
 			if (details && details->single_folio)
 				sync_with_folio_pmd_zap(tlb->mm, pmd);
@@ -4200,6 +4247,9 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 			 * old page will be flushed before it can be reused.
 			 */
 			folio_remove_rmap_pte(old_folio, vmf->page, vma);
+#ifdef CONFIG_PARTIAL_THP
+			WARN_ON_ONCE(folio_test_partial_thp(old_folio));
+#endif
 		}
 
 		/* Free the old page.. */
@@ -5070,6 +5120,14 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 			}
 		} else if (softleaf_is_hwpoison(entry)) {
 			ret = VM_FAULT_HWPOISON;
+#ifdef CONFIG_PARTIAL_THP
+		} else if (softleaf_is_thp_partial(entry)) {
+			ret = partial_meta_fault(vmf, true);
+			if (ret) {
+				WARN_ON_ONCE(ret);
+				ret = 0;
+			}
+#endif
 		} else if (softleaf_is_marker(entry)) {
 			ret = handle_pte_marker(vmf);
 		} else {
@@ -5621,6 +5679,17 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 	vmf->pte = pte_offset_map_lock(vma->vm_mm, vmf->pmd, addr, &vmf->ptl);
 	if (!vmf->pte)
 		goto release;
+
+#ifdef CONFIG_PARTIAL_THP
+	/*
+	 * Re-check PMD partial flag under pte_lock. create_partial_huge_pmd
+	 * sets pmd_partial_thp atomically (under pmd_lock) together with pte0.
+	 * If we see the flag, this PTE table belongs to a partial THP — bail out.
+	 */
+	if (pmd_partial_thp(*vmf->pmd))
+		goto release;
+#endif
+
 	if (nr_pages == 1 && vmf_pte_changed(vmf)) {
 		update_mmu_tlb(vma, addr, vmf->pte);
 		goto release;
@@ -6459,6 +6528,10 @@ static vm_fault_t do_numa_page(struct vm_fault *vmf)
 	if (!folio || folio_is_zone_device(folio))
 		goto out_map;
 
+	/* Do not migrate pages belonging to a partial THP folio */
+	if (folio_nr_pages(folio) == HPAGE_PMD_NR)
+		goto out_map;
+
 	nid = folio_nid(folio);
 	nr_pages = folio_nr_pages(folio);
 
@@ -6658,6 +6731,11 @@ static vm_fault_t handle_pte_fault(struct vm_fault *vmf)
 		 */
 		vmf->pte = NULL;
 		vmf->flags &= ~FAULT_FLAG_ORIG_PTE_VALID;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (pmd_partial_thp(*vmf->pmd)) {
+		if (!partial_meta_fault(vmf, false))
+			return 0;
+#endif
 	} else {
 		pmd_t dummy_pmdval;
 
@@ -6807,6 +6885,17 @@ static vm_fault_t __handle_mm_fault(struct vm_area_struct *vma,
 			return ret;
 	}
 
+#ifdef CONFIG_PARTIAL_THP
+	if (pmd_none(*vmf.pmd) &&
+	    thp_partial_vma_allowable(vma, vm_flags, TVA_PAGEFAULT, PMD_ORDER)) {
+		ret = create_partial_huge_pmd(&vmf);
+		if (ret & VM_FAULT_FALLBACK)
+			goto fallback;
+		else
+			return ret;
+	}
+#endif
+
 	vmf.orig_pmd = pmdp_get_lockless(vmf.pmd);
 	if (pmd_none(vmf.orig_pmd))
 		goto fallback;
diff --git a/mm/rmap.c b/mm/rmap.c
index 038435994b99..79ba99efb2c8 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -3202,3 +3202,57 @@ void hugetlb_add_new_anon_rmap(struct folio *folio,
 	SetPageAnonExclusive(&folio->page);
 }
 #endif /* CONFIG_HUGETLB_PAGE */
+
+#ifdef CONFIG_PARTIAL_THP
+/**
+ * folio_add_new_anon_rmap_pte_partial - Initialize a new large anon folio
+ *     for partial PTE mapping (skhuge).
+ * @folio:  The newly allocated folio (must be PMD-mappable order)
+ * @page:   The first page to map via PTE
+ * @vma:    The VMA
+ * @address:    The PMD-aligned base address for the folio
+ * @page_address: The user virtual address for the specific page
+ *
+ * Unlike folio_add_new_anon_rmap() which initializes a PMD-mappable folio
+ * with ENTIRELY_MAPPED (PMD-level rmap), this initializes the folio for
+ * PTE-level partial mapping: only one page is mapped initially, with
+ * per-page mapcount tracking. Additional pages can be mapped later via
+ * folio_add_anon_rmap_pte().
+ *
+ * This is used by skhuge which allocates a 2M folio but maps pages
+ * one-at-a-time via PTEs, potentially promoting to PMD later.
+ */
+void folio_add_new_anon_rmap_pte_partial(struct folio *folio,
+		struct page *page, struct vm_area_struct *vma,
+		unsigned long address, unsigned long page_address)
+{
+	int nr;
+
+	VM_WARN_ON_FOLIO(folio_test_hugetlb(folio), folio);
+	VM_WARN_ON_FOLIO(!folio_test_large(folio), folio);
+
+	if (!folio_test_swapbacked(folio))
+		__folio_set_swapbacked(folio);
+	__folio_set_anon(folio, vma, address, true);
+
+	/*
+	 * Initialize like a non-pmd-mappable large folio with PTE-level
+	 * tracking, but only set mapcount for the one page being mapped.
+	 * _entire_mapcount stays at -1 (unmapped at PMD level).
+	 */
+	nr = folio_nr_pages(folio);
+
+	/* Set the one page being mapped: increment from -1 to 0 */
+	atomic_set(&page->_mapcount, 0);
+	/* nr_pages_mapped = 1 (one PTE-mapped page) */
+	atomic_set(&folio->_nr_pages_mapped, 1);
+
+	folio_set_large_mapcount(folio, 1, vma);
+	SetPageAnonExclusive(page);
+
+	/* Account only the 1 page being mapped, not the whole folio */
+	__folio_mod_stat(folio, 1, 0);
+	mod_mthp_stat(folio_order(folio), MTHP_STAT_NR_ANON, 1);
+}
+
+#endif

-- 
2.34.1

