Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509853;
	b=ejUw60pGYF2SNkcd1/My347wH+NeKjMVHFUZbWFAW4EQtOSy4WS32hffGAnpgHdETWxS
	 HlSzibmRIvvq3slM6A9hKtbBsFMH5c3v84Sdw0kAyieRzr27zP4rpeQ1elVGy+lmojU2z
	 9h9YlhGA8KGj8pbssqSoDCIXLYkh3RQkmlrLPKE2jdxfJWldk0uRN+wjUmAL7X5P4JN52
	 MLyA0H+1mVSJ5uhelLKlhDhee0tz9qze7IaG0NMIWShyRJXi3YR/XQCw0Q7tU94qeD5np
	 yMNe3LKqBwvmr+RrwLjJ7kluiNy4VZmvW7KjVQ/rFgnimP7OXFqw4suiGEymxX8iaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=Z5GIbw81R/nh35+/iDQQDfWl9SKfAvgzjANQ9JiBZ1Q=;
	b=I1WIZrRPdVxJHF98IubgrVa1Z5LtqpwbjXZliamqCzYft+ZlTbrxCwCJG7I7ihryaXi/
	 67FveT91Q0FvEMLqjS3t32d9t7TSZRqo1kTNk+g848ZmMjLJgheWLE3lUQABLl+skfMTo
	 fWrEGEW4BvYp7feGcaWT41tSAv6lo9T1wDrx6V2miXjnjz9nWstdcXSihBRBycY7gJ/88
	 4mSkDEFfsULbnHN2i5QdrBsuhPQ6MgH9oD6Ss8KNLFWzlqJkByPIrKVcjwDMWNz79yyDI
	 hZ7sSTiDA70engY6Qolh9iNFxDG/AAyhmeVz6QljkJGgm8rWPEyKXOd0xEW80uvh4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYxf5PKd;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADC4606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYxf5PKd
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso322769a91.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509852; x=1798114652; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z5GIbw81R/nh35+/iDQQDfWl9SKfAvgzjANQ9JiBZ1Q=;
        b=ZYxf5PKdFi7xUI1E9mCIek4eabfeuQjYvU1Y/kB26oGJB37RH5W/YiuLKFN/PPlJDV
         2IqwQDdPDsFecxb9eizb22Fe0hRTo6RM9vRnGTMufn+dDz0+d4uC2gBV3emgFOuA+m+s
         yBsMljxAZkdM7O7yNH3yveZC5ayirjQRrL1I+mWaBLS9y0PPcm+/S3G/aFXJuKpC0/UM
         5FLiIwKty7wdVKpLODljY2sHWUw/vQVRJmO3fVK5o0nBVe3MlcY9wh/WPeCwctsOOy9P
         fO1En5eeH/5ZJ5ZqZp3AfFhJxclvky4k66me6pU1W/+eg12pN82CVeoNq09/Xh7YDPQZ
         gU/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509852; x=1798114652;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z5GIbw81R/nh35+/iDQQDfWl9SKfAvgzjANQ9JiBZ1Q=;
        b=R5oSxouCtsiHMNsylHIh6Z++CnBUnQs0PHmHpUbceluuC/RNyIejOHrm/cJ6FUFdWr
         uWFH32WlQy38PwJeMJDLCGWofT12UkEh2sDjkDo5wXc2A/5EkSymBPXSM2cstU1o+aRk
         Su15EvAbQ6RXPOzcus04pr2VKP6KNoXtKjzHq55/XdPYrf0pD4vjGbTWcFK48vRMe5je
         H/xoqtBAvISF5a1MYdoaMQyv2yJdufx0gA7ZmqNL/VbAOjU/DcHs1iAKEOJujHHSBMhe
         KqFI1jXj7p8DKUb9inyZ4cqVtuCdwEzMD/ZIb1+DNYXPDXpEINRpdZgtE3HDSYtfmO0L
         H/fA==
X-Forwarded-Encrypted: i=1; AL+hErG6ykbbANyrWIhUePQZSnvQHnUBJz94kzGPOsJCnyTf3VtmyuKoqZmQAWlsPqkG3jm9I3frLKDzlpT1FGjksPQdpVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbQC3wQxanHD83fVoQ//BvparU8OUCbOTnMZh1NwfOh+4Rn2w4
	Mg1pAuPqS037vIwFUnu75UG2rLwqNwCYa8oD/XNIxdEPaWGswcUHepey
X-Gm-Gg: AZFdTZeJqhj1l+XmT8Xs1sDEtkiyl2DEhNmAR2SX82pauCmYKzCJzSItwePX4VkBLvh
	w6ZPH7WOaN4MC2CGmsAFP5A2M9BGAJzkc3z5s4jDyRgA4ILep0eg2W4+LBnIy92+fBfQ+Mr3eVf
	/OBy8z1eZhvv/vEJ92ZZf+2AXdhYSIiXPzCoL/VSHCq6z52YYwkuk0rCWLOQWzrSsKiqUB942wz
	ofppq4HLYY5osJ/yT96sz2JDpvBrA9RgAgc+CJ6AFg+US/THyHVnkS3KBfdI5iREGFT7grvHs4v
	Wv130rxrtochsa+qD7TJR+w9whT/u0grSnj22GUt0+/OemceK3rDdQmc/7A4kD22guWS5nuUG6C
	fuDIVEkS171WxAAKwzMGupr7pGQI67B68ZZnDCaxCMhoTidXeFQSXTKm/hlOS6OI24zD5+klGr8
	fclc2kKY2F8nAzNgGJ9U/6JtV0VpYP+PPB0HJuYeo434IcddEHEt5Ia9CKHOwgJOMEOifayqbSO
	A6MEr3f5H9rX+guluIy6AZaGRLWEZC6KWc0pnkoUEeCNapPRsoPLZSvmehU6XzCFlbL2pJyeGoC
	hAyD46bLMMbyeyvszPFdRXjsghARKMIALmri+5clugc952dBU2aaLDvmUPjkU2s=
X-Received: by 2002:a17:90b:4d86:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b97013ddb2mr1301855a91.10.1797509851563;
        Thu, 17 Dec 2026 04:17:31 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:17:31 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Subject: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
Date: Thu, 17 Dec 2026 20:17:01 +0800
Message-Id: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAL3SI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3YLEopLMxBzdjFKgnFFiSpKpRYp5qmWShRJQS0FRalpmBdi4aKU
 gN2elWIhgcWlSVmpyCcggpdpaAH441aJ1AAAA
X-Change-ID: 20261217-partial-huge-2adb58d7e9b8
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

This patchset implements early allocation of 2M huge pages with deferred
promotion. It was motivated by vLLM workloads where large amounts of memory
get pinned, leading to severe memory fragmentation and eventually OOM. To
address this problem, the following approach is taken:

1. Aggregate huge pages early, instead of waiting until the khugepaged
   conditions are met and then doing migration. When all 4K pages on the
   machine are heavily consumed, khugepaged can no longer allocate 2M huge
   pages.
2. Promote to a 2M huge page losslessly, without sending TLB flush IPI
   broadcasts, while still guaranteeing TLB coherency across multiple CPUs.
3. When the machine is short on huge pages, perform a huge split after
   memory shrink to reduce intra-page fragmentation.
4. Compact multiple partial huge pages that are in a half-filled state to
   free up 2M huge pages (TODO).

Real-world test results in production:
1. The supply rate of 2M huge pages increased by 30%.
2. Machine-wide memory fragmentation dropped by 50%.

Core implementation:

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
		    V  later it will be lazy transferred into a huge pmd
                ----------
                |huge pmd|
                ----------

Olice Zou (5):
  mm: thp: add PARTIAL_THP base operation and configuration
  mm:thp:partial: add partial large folio fault and partial huge pmd
    transfer
  mm:thp:partial: support transfer huge pmd
  mm: thp: partial: support deferr split partial huge
  mm: thp: partial: fixed some pte leaks of partial folio

arch/x86/include/asm/pgalloc.h       |  18 +
 arch/x86/include/asm/pgtable.h       |  21 +
 arch/x86/include/asm/pgtable_types.h |   5 +
 include/linux/huge_mm.h              |  31 ++
 include/linux/page-flags.h           |  16 +
 include/linux/rmap.h                 |   8 +
 include/linux/swap.h                 |  10 +-
 include/linux/swapops.h              |  20 +
 include/trace/events/mmflags.h       |   9 +-
 mm/Kconfig                           |  17 +
 mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++
 mm/madvise.c                         |  14 +
 mm/memory.c                          | 113 ++++
 mm/mremap.c                          |  11 +
 mm/rmap.c                            |  74 ++-
 15 files changed, 1127 insertions(+), 4 deletions(-)
-- 
2.34.1

To: Thomas Gleixner <tglx@kernel.org>
To: Ingo Molnar <mingo@redhat.com>
To: Borislav Petkov <bp@alien8.de>
To: Dave Hansen <dave.hansen@linux.intel.com>
To: x86@kernel.org
To: "H. Peter Anvin" <hpa@zytor.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
To: "Liam R. Howlett" <liam@infradead.org>
To: Nico Pache <nico.pache@linux.dev>
To: Ryan Roberts <ryan.roberts@arm.com>
To: Dev Jain <dev.jain@arm.com>
To: Barry Song <baohua@kernel.org>
To: Lance Yang <lance.yang@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
To: Kiryl Shutsemau <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Chris Li <chrisl@kernel.org>
To: Kairui Song <kasong@tencent.com>
To: Kemeng Shi <shikemeng@huaweicloud.com>
To: Nhat Pham <nphamcs@gmail.com>
To: Baoquan He <baoquan.he@linux.dev>
To: Youngjun Park <youngjun.park@lge.com>
To: Steven Rostedt <rostedt@goodmis.org>
To: Masami Hiramatsu <mhiramat@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Rik van Riel <riel@surriel.com>
To: Harry Yoo <harry@kernel.org>
To: Jann Horn <jannh@google.com>
To: Suren Baghdasaryan <surenb@google.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
To: Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-trace-kernel@vger.kernel.org
Signed-off-by: Olice Zou <olicezou@tencent.com>

---
Olice Zou (5):
      mm: thp: add PARTIAL_THP base operation and configuration
      mm: thp: partial: add partial large folio fault and huge pmd transfer
      mm: thp: partial: support transfer to huge pmd
      mm: thp: partial: support deferred split of partial huge
      mm: thp: partial: fix some pte leaks of partial folio

 arch/x86/include/asm/pgalloc.h       |  18 +
 arch/x86/include/asm/pgtable.h       |  21 +
 arch/x86/include/asm/pgtable_types.h |   5 +
 include/linux/huge_mm.h              |  31 ++
 include/linux/page-flags.h           |  16 +
 include/linux/rmap.h                 |   8 +
 include/linux/swap.h                 |  10 +-
 include/linux/swapops.h              |  20 +
 include/trace/events/mmflags.h       |   9 +-
 mm/Kconfig                           |  16 +
 mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++++++++++
 mm/madvise.c                         |  14 +
 mm/memory.c                          | 113 ++++++
 mm/mremap.c                          |  11 +
 mm/rmap.c                            |  74 +++-
 15 files changed, 1126 insertions(+), 4 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261217-partial-huge-2adb58d7e9b8

Best regards,
--  
Olice Zou <olicezou@tencent.com>

