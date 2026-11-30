Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068780;
	b=rOxtTWor6o9BOnXyx1X5mTAi/1VXzGH85HS+VUjShtNfC84CCustipgWDmnq2rfvbzij
	 PE5U04fFWajB0P9Gi8WEMDHv/iDmrP1dR+xQbxtO6vdGlfVG3PH/hkUAVTA9ryOVb3Cl4
	 0XHY5JnhjKGrWw2C+CVrw8lnnfj1EL4s7bIbAjSeYVi68jrq8Do+XqKHQw50tGzkZ4GOV
	 owyVK21iDbDKsaJSghn0vMYnNZR/PYxmy8pVgNFVfbjsXIQxrj5pHcNODc4GQuYuVcaGF
	 LD4AP41AaEjik/yunyCVk/NeMqL0KJtSHAlvoY7/Xn+0iNJzD7v3lYRowQ2dvVfhfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
	b=xqsWG495bQB0T+ri5i+SRVl1Vshuj3g8/HYb/uuNlXoHfINtwVjTUsuIzcBHH1DLsaEK
	 HX24ozWO5Szp0TGdqLmwYRTVd0jV1pKeX5C05r6Ht8okdK7wirrAAooMAQBLyEMBWZg6j
	 8lFSXW4V+z6QPBctM6txZwvtmOJhjBY5VkM7BSnVDTyv7AHK3UOK/XY2hIEoLB//RuX08
	 8eR6SJ/ea0+QxArHQBI9poRvqCx6R+aUxlafIa0R3GlYX3xAQEyHXWi5beKiCMgyKYmfG
	 A7VC1m+vJaPxNvh1ArqsmOgePotXsoXPIwNrm7aRWOBpVVJazChvRoSMPOEPotYhJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFD8606A320
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFD8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f3c616c84so838162785a.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796068779; x=1796673579; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=ik3yhCgVA3t9bY9VAfKag0UjqWRi72YHk/qB+SfuWNHSEO/DOU4yv/hCjYGMH65Xkg
         H7vp3cmcpxA0MO36D1ZS36gjAmSx3VOX9+QQGjVqrv09z+gb0Yvinp2wYICmveJVC95d
         tNeQfVefu6Tz0jqI52Xk55oahsUDPbVrqNRR4k1nN/Harf5i5gmLyd7gCNuIuatR72v7
         fCYrctzcXVfLDRnW9Zc1nmCbxOP7zuLCSZlcuWXEIDuakoTPjA6ZM+xtGTwQj5eOagCg
         MqmACyFhVzilgoGAmx5G1+e6/hz3Gn76cBXqVBcH32mMZTSo1Eyrsz6122mUdRJGmuV/
         HwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068779; x=1796673579;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=z0VCIISiaOHaHKYrVGSzdlBDaH9Y1tFPPQhj0wpqL+vqvGuerkj3gsT2ZZt3BSLrxl
         T7ZPm8IRK40pRfH1LwGN0KdC66yJH/HKqxPoN4i2xQYjIkUNPtKEa0KwWmsz+LnA6vFR
         tKzzp8us9P8N6JcfdHyZBo/ksdGEZAOQzmrL19DhJIH8mXrQCQYEv59fSfwgkIutMsMx
         7B5cih92r0vYrN19E1EFy7BwZcKpO/p7p0nh+iTNwYH/+k3oPciOESGDdtoCIFXFJRQi
         StwZ3uxzsgYjGEAXLvG9vkNWH6T8QPTIGaButT2SMYdgemacExR8Wta+nltDGSTBdxBO
         ic/w==
X-Forwarded-Encrypted: i=1; AL+hErE7thLINnYO3UmGzK0KbUaMWzvzzh8V35RsT5RzJc51T5Jp8xTKg7pJTwVtHjYjT57NZbqbSnKr+axcs40ZrNiw2oE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gG5DizfI7+1YUamj6ztutRW1TgE9BmTrPh55plHXda6NPKpHd
	MXpG992uJi/3XQbA2FmEGtjgTAXwO/d2uKCmgg7jylw5oNEe65v1lS6tPzQ4igLMaFo=
X-Gm-Gg: AZFdTZcxjL3OsHBHmYm5VFlAsDxj1MjhCsxsm29LsPAuFzMC4ip0uArWfageujN0oyM
	kH3Oexzzzu2jVI46glU8cTMN091xfujSR/pu96cqiNGEXgLxQUGDvS2NQMZLgKJSrFQgkJn/9q/
	rvYnwCP5Kpntc3yLj3bmU3eenJdzJDdvI8VDEHW1+grMveCT93A5MgsDzPGn5bGpH/P9g1o0etF
	S8zBqpFVoR3VY4QXCasscbi6NcG0E0p3RSzw9mJ8OzYgUuHFMbnbCk9me49/6d6BtoEstp8OPis
	XYj3Kg24JvvkI7K9HfTCbROAymEK4mWhdON021GGl6FQAgYv8hxFoT+fOrZRP+isrZjLfYBgFM6
	HcgxgbOMAZhyM1V9Y5oNZQovcVwC6fzqRu2zeviiTyLC4B3SGivsu+3bf7JGLtudRLGLk37wJ9c
	pFuELDqHCA9iYxH7rDIdJR4FCu8VNsAiVSlF0cT1H6HwGHcoUoVbrrSdi3zipCzXXiRdK7HBsIo
	1vnH8HTBnhvK0h4Xia58qBZ7CXrtcIyHIvKPy0mQQpYSKReFGfCqe0wr+LBTWTe5GM0naYB/MDc
	QafHunRVfEcNwv4y99s9Dm+xBWBLEdqKoJxZfyYrClwfZ18iuy/KQZsMfVanYcnvWWXneKtzfKg
	q7J3UPRI=
X-Received: by 2002:a05:620a:a982:10b0:949:c532:c427 with SMTP id af79cd13be357-949c532c487mr4233863085a.10.1796068778834;
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2655922785a.22.2026.11.30.11.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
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
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-12-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:59:37 -0500
Message-Id: <179606877701.412063.14508847057119050581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros like Ubuntu default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask operations
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> Simple switch to the runtime nr_node_ids might hurt users configuring
> their MAX_NUMNODES to reasonable small values because the runtime value
> breaks compile-time optimizations in the underlying bitmap API.
> 
> Thus, switch to using small_nodemask_bits, large_nodemask_bits, or
> the precise nr_node_ids, as appropriate.
> 
> Bloat-o-meter reports 1-8KB decrease of .text, depending on NR_CPUS
> and MAX_NUMNODES. With nr_node_ids == 2 and MAX_NUMNODES == 1024, basic
> operations like nodes_copy() are ~4x faster
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

This breaks cpuset.mems :

2 node host - {0,1}

echo 0-3:1/4 > cpuset.mems 
before: succeeds - result: {0}
now: ERANGE

echo 0-1:1/_ > cpuset.mems
before: succeeds - result: {0}
now: {0,1}

i think nodelist_parse probably still needs to use MAX_NUMNODES or the
cpuset code needs a change as well.

But this also has me concerned there are other non-obvious, silent
changes this patch produces.

-- 
~Gregory

