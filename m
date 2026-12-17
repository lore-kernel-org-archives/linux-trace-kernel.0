Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513240;
	b=i2ccbn9rHNIOkqCw+8aAoYT3xVkTETG/HzJcJ2Wqm/VC5K8GAQaB1lb4U7BUjNF1lI5a
	 kd3hHT/4bYQxpiqC/v85r14z20MfcEsPMQpKfuOa1H2qRn3Pc8Kwm25Zknl/dTAWzbDV4
	 YNwv8/d4TIrmY61CgID1PLC9Il+5msyFcMgql0Ixw1pxockgGhrnG58VnNzKXHmZ9tkDS
	 yDU5XhkjssuTNfqdLjqWG8Q6nm6bschzR+JECFXJRN37rBOyZWz1GQprkydZftB1Qb2ge
	 zy4o7YYKUkivCagFFzSHns9SoTB7chjN/2hgjeHPA1oD1//GsR+xC36gvjlVywLcKLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513240;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wDVFavIkuigJb/0G7hlLCQl3kp+41vOHGwJIReZVHqw=;
	b=GYlXhqm0twPNGVKuaIX0Jo7WqDVT+vm3M9M+APOcCs6TJIT96s5FuwSPsDQTXXM7T4Jl
	 eOI982oSUD+BsAriv74myo/Fw4a8Ce9fIGa3rH+lYDH2TVBv/ztdMAkkNwA8Q4G+MDdn/
	 ORhBH+GzIVS4Ta8wbdq3Kg2LtUTrXavSUy5thCNF6PodpwWwllbw6/r0qQQ/SUUOinUnE
	 HM8+I8MXcW8pAeFVH6GZyjExVzku2Cqtix0KSO74w8vWFu34VSjuWBVzq1Ebe4rIFo6Im
	 3g3qj/S1SYEBx2sxZWqa9w7cbDvKMfL827/PBw0tTSn+dkiXUYmpVWN09dGvSPE7g9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6WWH6vL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84637606A31D;
	Thu, 17 Dec 2026 13:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6WWH6vL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60611F00936;
	Thu, 17 Dec 2026 13:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513240;
	bh=wDVFavIkuigJb/0G7hlLCQl3kp+41vOHGwJIReZVHqw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=O6WWH6vL2OTXCAfcDxO7vPzZDaydeXnXJW9KmQAiGVzy7bE7aYHYPXzxS3h1PkCcj
	 tfIbf9Mq6KA/fDauevgZjNDEr9eFIhDp1jXh/OUHfsmCD0LlIgOme06p2NeRYtEkd0
	 q3BtwYVm1eHGcR8fIoA1agf1FIbbpOHypBUXzX7vvFrvqWQcnbm6MS+zMKXeodPZLy
	 oV0TQ5rooOTvciUFrMSZTynUQ+eVubbSU37SemGzCzp+xpaS8c5wxYH+2BGNsQ8Q/Y
	 KeMahvmebedWz8vTCe499ltuw35rMcLc2KRUM4cODJoBudEzFY1qmDTFebPIbc0dnA
	 GQggreWKzPLew==
Message-ID: <1d2b0181-f3a1-4799-bdf4-e6f22706b0c9@kernel.org>
Date: Thu, 17 Dec 2026 14:13:47 +0100
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/5] partial huge: early-reserved, lossless promotion
 to huge pmd
To: Olice Zou <zoucaox@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Zi Yan <ziy@nvidia.com>,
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
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 13:17, Olice Zou wrote:
> This patchset implements early allocation of 2M huge pages with deferred
> promotion. It was motivated by vLLM workloads where large amounts of memory
> get pinned, leading to severe memory fragmentation and eventually OOM. To
> address this problem, the following approach is taken:
> 
> 1. Aggregate huge pages early, instead of waiting until the khugepaged
>    conditions are met and then doing migration. When all 4K pages on the
>    machine are heavily consumed, khugepaged can no longer allocate 2M huge
>    pages.
> 2. Promote to a 2M huge page losslessly, without sending TLB flush IPI
>    broadcasts, while still guaranteeing TLB coherency across multiple CPUs.
> 3. When the machine is short on huge pages, perform a huge split after
>    memory shrink to reduce intra-page fragmentation.
> 4. Compact multiple partial huge pages that are in a half-filled state to
>    free up 2M huge pages (TODO).
> 
> Real-world test results in production:
> 1. The supply rate of 2M huge pages increased by 30%.
> 2. Machine-wide memory fragmentation dropped by 50%.
> 
> Core implementation:
> 
>     write(0x200000, 0, 14)
> 	     |
> 	     V
> 	------------
> 	| pmd none | ---> partial fault -> 1. allocate pmd with partial flag
> 	------------                       2. allocate huge folio
> 	     |                             3. set pte0 with swap partial and
> 	     V				      map folio index 0 page
> 	other fault
>     -------------------------------------
>     |pte0 swap| null | null | ... | null| <=  512 ptes
>     -------------------------------------
> 		    |   page fault in index 2
> 		    V   folio_page()
>     ------------------------------------
>     |pte0 swap| null | pte | ... | null|  <=  partial folio fault map
>     ------------------------------------
> 		    |   page fault in index 2
> 		    V   map the offset page by folio_page(folio, index);
>     ------------------------------------
>     |pte0|pte1|pte2||pte3| ... | pte511| <=  512 pages of huge folio mapped
>     ------------------------------------
> 		    |
> 		    V  later it will be lazy transferred into a huge pmd
>                 ----------
>                 |huge pmd|
>                 ----------
> 
> Olice Zou (5):
>   mm: thp: add PARTIAL_THP base operation and configuration
>   mm:thp:partial: add partial large folio fault and partial huge pmd
>     transfer
>   mm:thp:partial: support transfer huge pmd
>   mm: thp: partial: support deferr split partial huge
>   mm: thp: partial: fixed some pte leaks of partial folio
> 
> arch/x86/include/asm/pgalloc.h       |  18 +
>  arch/x86/include/asm/pgtable.h       |  21 +
>  arch/x86/include/asm/pgtable_types.h |   5 +
>  include/linux/huge_mm.h              |  31 ++
>  include/linux/page-flags.h           |  16 +
>  include/linux/rmap.h                 |   8 +
>  include/linux/swap.h                 |  10 +-
>  include/linux/swapops.h              |  20 +
>  include/trace/events/mmflags.h       |   9 +-
>  mm/Kconfig                           |  17 +
>  mm/huge_memory.c                     | 764 +++++++++++++++++++++++++++
>  mm/madvise.c                         |  14 +
>  mm/memory.c                          | 113 ++++
>  mm/mremap.c                          |  11 +
>  mm/rmap.c                            |  74 ++-
>  15 files changed, 1127 insertions(+), 4 deletions(-)

Hi,

please explain to me why THP maintainers and reviewers should dedicate even a
second in these busy times in looking a hacked up, way to big RFC implementation
from some random person that never contributed to MM before?

Especially just before a well earned break?

You are correct, it doesn't make any sense.

So happy holidays and /me marks thread as read.

-- 
Cheers,

David
