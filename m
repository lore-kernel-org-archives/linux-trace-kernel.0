Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057306;
	b=f0j6jxhG72lA8jZo9t381hJ7tYScy+UduuDzu9QeaYBtfGIEYPgs0gdU9cvSjIqxpY9C
	 eQGjQrUK6yBrvjsYulmdZFG9pyfnXw5/xHg76iZpQvwHP/LLu1BWY+9ikwVt1poS2joL5
	 CHyqaTf84o6xBn/qCbdQhSvv/Ke5wHxfOTkGCQumPO4TfB92/hcS2mzoYGJ+ziuZd+7dA
	 ZQDCfi3TYtnwyT6JElWSXAmPAkcyKk8egVflK4SFKElysiGR8IZgdxQ1EfHQs2U26fRNA
	 DUJGHCYaMhrapE9nmOuaedngtlJC7SoLL9CWiFxQJclDN5MllXdmRBnUDxLwN8L3QzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3vM0Ibb9B5+5rZNLG8AguoS6Ud8rB3eN7IxDxLTucMM=;
	b=mq6uJ49IzvEmEovkET3oDTicvg5f4d2s2Vr1YxtCb0ai7V9J/NvIsLXdpxL9hHk4XaCI
	 Kb9A3oIl1xuD6l0FceK2KIllHB9m0I6zkYq8E/D5ZqmvW7BlA/FiSo1nMf9HJkK9jZ8RP
	 AfUamRV584cUCW55uN60HKsSChGQoFG2a8tVaV0nZywktRrBh0XXT6CA5kPaaC7RYxaub
	 dPxerLq3biGlFtIXtsK6Itlvs/p6yq0FsfdKpxb/w6g8q+ZbNraLauJcRtzaJQCcwpAqt
	 yjiwoAAoLVHyCwXMbsdQAjzHXGfuG4hSpe4R1rvqo1R2ySYULIMc+2DakF2HtAIBC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NfThiaK;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498E0606A32A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498E0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NfThiaK
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-84a248254f4so6296321a34.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057305; x=1796662105; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vM0Ibb9B5+5rZNLG8AguoS6Ud8rB3eN7IxDxLTucMM=;
        b=0NfThiaK6dr4krpNlciB2KV3QyrqpTtZGVS5oAfsNyckGEq15iozNu4OGbC4qf+QtD
         wk3xF+9QthUl0FCbOvW1oq0mg8gWvF/2aJ5Shd/OV0I/yOD5cYAJ06rCKpRsv60ebDJ+
         6gPKp0xXtQb2JfTS1Fg8AcrMXQFRahPZuaQWdrkkazTHWanzvlhRXcHfpk6n44XcfXnV
         Jx9Ins9I+8NLRWZOqRmYjXDHbz5WKuc7haIrfYW0D9AIpRDr0V7/MLQYmxqoJ1ELAXWB
         SBU/iMhkeEWlgHk80W2cmj/SUGCOXo8ugjdntaQmu9rkli+J5hCPX9LlbFe4jfx9mUJF
         zrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057305; x=1796662105;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3vM0Ibb9B5+5rZNLG8AguoS6Ud8rB3eN7IxDxLTucMM=;
        b=eX151hJuuCnFqVruDBKIzkW/n93FRB30iMGnhGZLeDsgbKSy2kw0zDjNKXtPRpvHUH
         WmQN0aDwzZ+PMwf5bONPBnIoCdrGXpRAXJAhT9YoAJOivSJsjD/CA89XEiD80hJr9KTR
         PvnWgHsVrNEY45JS2jaljQGTLlpZosqwxjo7YdCd9cViMSPvvkgPpG6GX5YurO0rBmQa
         v27EAGa9IlKHORnyI4mqF+uXg4u8ctP+LaZPTNjYw4RxR/bvyX4iKfDefnSoMkOXwEC8
         sFNxOFnLyUKz5XP8gEBS+g+kqkmy1G2DZ5tZ3yWXwhABxXrboEChHqjfF21mQ3CZHelE
         XOdQ==
X-Forwarded-Encrypted: i=1; AL+hErEtcOb7FR+SU146z2Nzp/NYX+7xBvtuwoJy9ZAM2yg86mya/H9GzPSyXz+GDCpY6M7kBuz7japKag7PqO9s6lmHN+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+viMe5eOxxcCfNWQVImOoOLhvw/30qw/x1+BfjqTSvluWePuGs
	+ZQ0SFf1Nb8iI1qn1g21BwmFK55OO83h9nojQllSeMzbfSSsjhpqeWmS
X-Gm-Gg: AZFdTZdiq0JJKdQuAGfzyo6hgoazURNFwwLFnDletNqE3Np/c1iwod3M6as5d2zrK3k
	DIuAuJGOPUweEXG+3FKAJYkdVRh5oGL2+96cctk/OoSFqbB8AcJeohV3urFBh3Glblu+/4kGzOJ
	fKTddXHDJ6RDeznPwf151PseiwBA9PTi1BJ2GartAZm5/idM4QxuVdwiG4eoRRmQQLXAsVThq/r
	Lb/9/ISQFv/jSKKW2kE8ypbvk7ghJ2APsACf7TeWALehmbokZZjE1z0qE0MpGRnM7e8vCJUaYHy
	LcVzs7ULOvPO8OCqj2oALs9pkZt14LwfDayqew7w6TCOWxIwcdvnZ54A+S7nxeNA07+Ck2i9eFq
	w8/7RLQoxAA+CexXgEAa7AZRjWwJ87xGsodgTocCVIFEtze4D9Oq4/kBGliY4HuETxzskPhSOMs
	miMt91E00PnnlUVGx9pOrOIHD7Pebe2qUt8RIvGxrkOS3GlElV4zkKggnIQrKPyHffv1yfGuJN8
	vFYWBF8K7VDtmztXpRXyAwQN+dLnuYsI2zox9wj3rcTU/lmipcBtANq+y7u96MpSYiAZb8/62pf
	PDq9OnOsQe9anC0/o3VDKa9TpmxnuMm/ChepOKunsKoEnfPwtwxbcrjb5ckWqlbMzQBZn0UbNMT
	TtMSJdQ==
X-Received: by 2002:a05:6808:4fca:b0:572:e0b1:18f4 with SMTP id 5614622812f47-57a0a405395mr36392452b6e.20.1796057305169;
        Mon, 30 Nov 2026 08:48:25 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:56::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34252251sm26279822b6e.6.2026.11.30.08.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:48:24 -0800 (PST)
Date: Mon, 30 Nov 2026 08:48:24 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, 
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
Message-ID: <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>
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
In-Reply-To: <20261127230128.111933-1-ynorov@nvidia.com>

On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask functions
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> This series switches the kernel to runtime length of nodemasks, which
> also saves up to 8K of .text for minimal config, and accelerates basic
> nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.

Hi Yury,

Thanks for the series. I think it looks good and a 4x speedup on the
nodemask operations is pretty awesome. I had a question that was a bit
orthogonal to this series, I wanted your opinion on right-sizing
MAX_NUMNODES.

Something that's been bugging me is how much memory is wasted by
statically allocating MAX_NUMNODES sized arrays, e.g:

- mm/page_alloc.c: node_load[MAX_NUMNODES]
- mm/mempolicy.c: preferred_node_policy[MAX_NUMNODES]
- mm/hugetlb_cma.c: hugetlb_cma[MAX_NUMNODES]
                    hugetlb_cma_size_in_node[MAX_NUMNODES]
		    hugetlb_cma_percent_in_node[MAX_NUMNODES]
... etc ...

In addition to the script to build the configs to match the local
configs... I was wondering if you've thought about this side of the
problem too. To be honest I'm not sure if there is much we can do, but
I thought I would just bring it up : -)

Thanks, Yury. As for the series I agree with Lorenzo, I think some
additional context for the cover letter would help me think about these
changes.

Have a great day!
Joshua

> Yury Norov (11):
>   nodemask: add 'small' and 'large' compile-time sizes
>   nodemask: pass nodemask length to node search functions
>   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
>   mm/mempolicy: preserve full-width userspace nodemasks
>   mm: switch to runtime nodemask length
>   MIPS: IP27: switch nmi_dump to runtime nodemask length
>   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
>   mtip32xx: switch next_online_node() to runtime nodemask length
>   nodemask: add nodes_copy_and_extend()
>   sched/numa: bound cpuset trace masks by nr_node_ids
>   nodemask: add cpumask-style operation size bounds
> 
>  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
>  drivers/acpi/numa/srat.c          |   2 +-
>  drivers/block/mtip32xx/mtip32xx.c |   2 +-
>  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
>  include/trace/events/sched.h      |   7 +-
>  mm/hugetlb_internal.h             |   2 +-
>  mm/mempolicy.c                    |  55 +++++++++-----
>  mm/mmzone.c                       |   2 +-
>  mm/vmscan.c                       |   2 +-
>  9 files changed, 123 insertions(+), 73 deletions(-)
> 
> -- 
> 2.53.0
> 
> 
