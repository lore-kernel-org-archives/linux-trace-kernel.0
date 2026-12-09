Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845504;
	b=PW/021XOvR5eKKXAylPXy/bs1zOwbNyvsjjF5IZKPJDUqpMxhLQWstQ2FtnL0KHJVqv8
	 +4j/BOEUA5hpR+P6FAZsHXuTFGJf1Cm4VavE5AayYYbOwskbIWgtVtnz+i1RnwPQMN1oc
	 CosxiuoOPzucdy+zXyN//Ao6JW2CWPQ5I3bGFtoLyn62MPyAAmfwavby4UoPD1yJ/GLTz
	 BIrYoIdMncLsvQmcvNoHu7mmKuZ2tC21mZtcamdALH3Dkr0S+lsOkkb8Ue7UFz4LT2Icg
	 avQuix9wWjkyg44DcXvs5qMi9aD0jEEcTpSA2QRO3cd5f4xULqs5C7ZCrnNaZZnocSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fbieh8Ayje0MPpmA4H+ty/gU4RJ5xcmPLLwuwJiIxtk=;
	b=G3Hmp6qD2KbRzjk7UYeUCHrMhHRLX76dJ8VmQ7j122ciMw0sWfifHWA8zAah37tTYQ2T
	 NYq4kRAQRi3vGULd+rUo5w1JikM7m1bLzOlmBWp23jpMPoMs1A39qPuEnBYdcbAz0nruj
	 QfQHTG9c060sx5lXwAcbrh6DHLqj3lxi0nqP3GNrfkvHV8cshL2niPmDKiH7rkwKlf2tc
	 SwazBLG1Oe0x3ckvd5+eZ7xsRr+HSac7l9jpIs2xP050ahW4NCMXipGcJ2eNcBApbMZeM
	 sGRA9MywL6VVpxABo0M9KFBi17YtpRGqu0h7x/RmLjPVAkvPkoQMmEXpCSVGccpTQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctjZzy1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDE0606A327
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctjZzy1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753881F00A04;
	Wed,  9 Dec 2026 19:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845504;
	bh=Fbieh8Ayje0MPpmA4H+ty/gU4RJ5xcmPLLwuwJiIxtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ctjZzy1KZUnUUmCwP1f1fMc28b8nkrSzCpMtSZ7HWWF/x7S8wzoqGYNeWOU88fA7j
	 9g6sdMIE5js6SZtWJfmZ/TbxAPXpM+DV0OrwOz9zLB+2ZCKsIRn1ALqHfVMvExXIVc
	 YRp0hC+3ygEM/0uUf/kiC3QFk9qzibHKC4WhdMLfUcB7nZMA5Ci5+TfkrazgOypqtL
	 K0HZpDEhxgy51WGLVTdOalGiAT2rPLHE4PgOU67BpMYPRc74VnGqJSEbvJJ68Aehbp
	 cGUcHAd9fAKipa0YvZxEB/yaKd0rg2WP27wxB9ELTWffz4XQUv3tr8vEWqH7AOXwAA
	 LBa2sSuWZUWYA==
Message-ID: <sashiko-outbox-259536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/5] docs/proc: say what MADV_UNFREE does to
 LazyFree in smaps
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-4-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-4-liam@infradead.org>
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
Date: Wed, 09 Dec 2026 19:45:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/madvise: madvise_unfree_pmd_entry() skips migration entries,
  losing data
- [Medium] mm/khugepaged: skips MADV_UNFREE folios as lazyfree due to
  missing dirty check
--

commit e47b03239b90cfaaa8be3d42c5e27585e911bd72
Author: Liam R. Howlett (Google) <liam@infradead.org>

docs/proc: say what MADV_UNFREE does to LazyFree in smaps

This commit updates Documentation/filesystems/proc.rst to state that memory
taken back with madvise(MADV_UNFREE) is no longer counted in LazyFree and
will not be freed.

> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesyste=
ms/proc.rst
> index 8696359b06498..b2857f88a7e40 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -537,7 +537,9 @@ are not included, only actual KSM pages.
> =20
>  "LazyFree" shows the amount of memory which is marked by madvise(MADV_FR=
EE).
>  The memory isn't freed immediately with madvise(). It's freed in memory
> -pressure if the memory is clean. Please note that the printed value might
> +pressure if the memory is clean. Memory that was written to again, or ta=
ken
> +back with madvise(MADV_UNFREE), is no longer counted: it will not be fre=
ed.
> +Please note that the printed value might
>  be lower than the real value due to optimizations used in the current
>  implementation. If this is not desirable please file a bug report.

[Severity: High]
Can madvise_unfree_pmd_entry() in commit "mm/madvise: add MADV_UNFREE to
keep what is left after MADV_FREE" skip a folio undergoing migration,
leaving it counted in LazyFree and still discardable under memory pressure?

In madvise_unfree_pmd_entry(), both the huge PMD path (!pmd_present(pmdval))
and the PTE loop (!pte_present(ptent)) skip non-present entries without
waiting on migration entries:

CPU0 (compaction)             CPU1 (madvise(MADV_UNFREE))
try_to_migrate_one()
  install migration entry
                              madvise_unfree_pmd_entry()
                                !pte_present() -> skip  <-- missed
                              return 0
__folio_migrate_mapping()
  PG_swapbacked stays clear
folio_migrate_flags()
  PG_dirty stays clear
remove_migration_pte()
  restore clean lazyfree PTE

After migration finishes, the destination folio remains clean and lazyfree
even though madvise(MADV_UNFREE) returned 0, so it stays in LazyFree and
can still be silently discarded under reclaim.  Waiting on PMD and PTE
migration entries and retrying should close the window.

[Severity: Medium]
Does khugepaged still treat folios taken back with madvise(MADV_UNFREE) as
lazyfree and abort collapse with SCAN_PAGE_LAZYFREE?

madvise_unfree_folio() sets PG_dirty while leaving pte_dirty and
PG_swapbacked clear, so folio_test_lazyfree() stays true until reclaim runs.
Unlike smaps_account(), __collapse_huge_page_isolate() and
collapse_scan_anon() in mm/khugepaged.c do not check !folio_test_dirty().

As a result, an anonymous range taken back with madvise(MADV_UNFREE) and
read without being rewritten is repeatedly skipped by khugepaged, preventing
THP and mTHP collapse.  Adding !folio_test_dirty(folio) to both checks
should fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D3
