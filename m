Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066293;
	b=sV7NLupa3GuhBMdvIfWywE+YQ7TamIlcG4naTgMBJfi/C6eXOBWLUm8bnMymyL9xKGXo
	 OpdamOEhDCs3MrNCXChK1yt3q1zBLoEB/ej28v/s1Qs0XE9KBvN8U9Vc7EMD2HwEmGp0H
	 ZAK+a3NjRV8LSEkCljFKZFNH+uBhw/A+wbZAam2yNHP9Cq1gOdgYEHhc+Kn4qrPd7TKBq
	 M1wz/thd35We1OpbAtrWYpKZaX18qhdb77dAfk6CwO8fqCh1sqYhEoEtho8qoaRpwuWkB
	 3fB2C58gvYCR+4KhCRRkKUJ+QwrHFc32PONA7D3o/FbTknUKKZs6y8y6Q/sBrqNKaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
	b=JAx0IsJQIJgJjukk8Auv9vduhPum7tdRj2/OGxMt8lOyxMT/4fIMtQrM5+WbFvZYLUwU
	 0I+q71CbFKtohz2EbKurXRkO6+P2BlMLtYIibtV1XUg030xgAWP+aQKCujSek5Xb60UFZ
	 mu3hAuLF5cvrqjRIfbxUzoPk9h5SjDwP6IYyt2khcIilNcEAHBSU+1J1MXbr9JC8qXYsv
	 PxYuZjiJO5k8PmVIuQ5uJjmSvahqT0uwgdzw/NZTAy8hinCLucEHGHwseuV51ht6hc2kW
	 Om93JYWrsvJazwwkWTcPXaYfDaOoFssY8LBZj7urLyv4qUItn7nq9eVtCpuftAAKUpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urQoJ4gq;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B33606A68E
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B33606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urQoJ4gq
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-847ac7ccd85so6049430a34.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066292; x=1796671092; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
        b=urQoJ4gqhD63nOmumzC/OciKJSOynvG3kPFnEPWsJaBBm2vTwN92Qu3SQzpCSMGeAj
         LWPS4FkF7I1wIazKdejwj6cCFffSIaxe3Q9IcKq5rWezPKu1xULesjAZdFywTnQx9s+f
         LQeyUmYVH28GkmbogKkuu7dSXOLPUQbxc+O8PYoplt3Iuy7BqnwOyL51+I1xdCxs6sDZ
         06ikKDp4TvBVY2HxAjc+Q/0bq2WU9XHXFVD7+czsGjkGBNJpMvtFaswjCNbpvbsah+bv
         GffedDXG/fKK+2jM5bGhnYPEw7yIXTO+GFYX9Yy4JWG45d7+CnFTMe3wJN9z8awo5Hsc
         PKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066292; x=1796671092;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
        b=lzHXhJpYsf6f1KC7AKGDSnyzoaWTd2TrDXurkVqH75fDtCw1njlL1a0etdRn9qmR7C
         eTgBzqqi+0cQbw0/fXIVZa6kN0DKThasrw8MMk7z0eqGl1pBl+OckqqU5S35kSP6OL2h
         qrTbSzXNsNeIRgPttny/vIWRSFEMlSkXaOt/fSRsA+7t0+KzeJvWdVyCMJ6eV6lCcIi5
         WfUjUkwpz3L96VSt/xLxkL3Q6ptBO4aX/aKOOA8HpS26q7iQSsec4UOQ2iEHZOF8XvZ/
         zHOb3KPGvMa1Jg7jax2nWL83erX2Vr+MWX3wVFK3tO5NoX4pwwWSGGtuyYYgQ6rntAEh
         pZCw==
X-Forwarded-Encrypted: i=1; AL+hErHfQd4y6kmd4AKvrYr4v2UoMotindwOBOVeuU77UUesGaAqmmik6rwDN2W+8Wv0O9U2f72QP1vHFNI4IZMO+9VAsu8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dq0xim8m53c/fEjiOHPDOM/ix/vmpZY6AoVw20XVgD47AnxcQ
	ASYUvR00LyzcMvFbLD+2p3rh5CjrdWLmMGIT/Yt8xrZUIUBpUp/vOP6g
X-Gm-Gg: AZFdTZdw0FKCdvzKy1p4bIHS4fg9trI8ZvU23PalG+js3D6i1/4lPetD1woE2TEpcan
	n4UGU77u2ujA59J7aiTkeXtDTPW7jjEkbr+30W/Pr+K7SiH2UjJoQosUb1DDThQUX4C1gjMqnjY
	bMVqo2W8nDdGaYUAZ/qXyTZcRpc4ig5NGSciAuPDHwtfFawQBBu4RECnvw28q3hTHCr0KalkTLk
	a5HyIviaGwr+74JFR5Zbtv2FVD6V7i018r8wd7GjUTOSgeOLc6JqtbyqISLAhbjZkMYVEaPMzX5
	qI8AE8dtcByVNBDAYmPmk7UXgYLQdOBzgE8Fk3sDDqnD2wQJWkmMkHsLgG7ZITVgQYMiZEt8rV2
	xI+CZyubEXtsE+tDlMWG0/xHsyZ3uqqJuUKiv1FIj5V5ieEZ+7P4fcYE+Bp/cL0z7dC9Z3iDdsu
	CiRwWhJF3QNVXxbTxQXi7FnNgG4445V30JgUrXNSyoZU08wDUhRDu0Xei/bQssrxV7V9vD3R9n8
	VuhXVzaiV5tg0gEYc1/uWrb+0a9n5iTvC+++gEogteRjC3T/2+6GEtRoivnupzPot2uzAlBCCg/
	g/dPLV6IDsn8HRbYIms2i49+3c9h/wKrgNR2kWZXYULTibqBIi416t9VlkTslABIBd7g0chJHld
	QQA7d
X-Received: by 2002:a05:6830:82f6:b0:862:bc33:da95 with SMTP id 46e09a7af769-86315995c28mr35880490a34.20.1796066292301;
        Mon, 30 Nov 2026 11:18:12 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm23287210a34.23.2026.11.30.11.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:18:11 -0800 (PST)
Date: Mon, 30 Nov 2026 11:18:11 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw3LaAMBnwKKz_Um@devbig011.atn3.facebook.com>
Mail-Followup-To: Yury Norov <ynorov@nvidia.com>, 
	linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>

On Mon, Nov 30, 2026 at 08:48:24AM -0800, Joshua Hahn wrote:
> On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > nr_node_ids describes the runtime node ID usage.
> > 
> > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > actual number of nodes is typically smaller. All nodemask functions
> > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > on every traversing operation.
> > 
> > This series switches the kernel to runtime length of nodemasks, which
> > also saves up to 8K of .text for minimal config, and accelerates basic
> > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> 
> Hi Yury,
> 
> Thanks for the series. I think it looks good and a 4x speedup on the
> nodemask operations is pretty awesome. I had a question that was a bit
> orthogonal to this series, I wanted your opinion on right-sizing
> MAX_NUMNODES.
> 
> Something that's been bugging me is how much memory is wasted by
> statically allocating MAX_NUMNODES sized arrays, e.g:
> 
> - mm/page_alloc.c: node_load[MAX_NUMNODES]
> - mm/mempolicy.c: preferred_node_policy[MAX_NUMNODES]
> - mm/hugetlb_cma.c: hugetlb_cma[MAX_NUMNODES]
>                     hugetlb_cma_size_in_node[MAX_NUMNODES]
> 		    hugetlb_cma_percent_in_node[MAX_NUMNODES]
> ... etc ...
> 
> In addition to the script to build the configs to match the local
> configs... I was wondering if you've thought about this side of the
> problem too. To be honest I'm not sure if there is much we can do, but
> I thought I would just bring it up : -)

On reflecting on this over lunch...

I did a quick check and it turns out that the static overhead associated
with wastage coming from MAX_NUMNODES >> nr_node_ids isn't really that
big. I do believe the real cost comes in the nodemask iterations, which
you handle here.

Sorry for the noise, I should have checked before commenting!

> Thanks, Yury. As for the series I agree with Lorenzo, I think some
> additional context for the cover letter would help me think about these
> changes.
> 
> Have a great day!
> Joshua
> 
> > Yury Norov (11):
> >   nodemask: add 'small' and 'large' compile-time sizes
> >   nodemask: pass nodemask length to node search functions
> >   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
> >   mm/mempolicy: preserve full-width userspace nodemasks
> >   mm: switch to runtime nodemask length
> >   MIPS: IP27: switch nmi_dump to runtime nodemask length
> >   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
> >   mtip32xx: switch next_online_node() to runtime nodemask length
> >   nodemask: add nodes_copy_and_extend()
> >   sched/numa: bound cpuset trace masks by nr_node_ids
> >   nodemask: add cpumask-style operation size bounds
> > 
> >  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
> >  drivers/acpi/numa/srat.c          |   2 +-
> >  drivers/block/mtip32xx/mtip32xx.c |   2 +-
> >  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
> >  include/trace/events/sched.h      |   7 +-
> >  mm/hugetlb_internal.h             |   2 +-
> >  mm/mempolicy.c                    |  55 +++++++++-----
> >  mm/mmzone.c                       |   2 +-
> >  mm/vmscan.c                       |   2 +-
> >  9 files changed, 123 insertions(+), 73 deletions(-)
> > 
> > -- 
> > 2.53.0
> > 
> > 
