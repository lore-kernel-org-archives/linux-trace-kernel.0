Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667318;
	b=pl3CIyrENyxTtOvMioaah2r/CCyYSVSRmJMN+kz9qNy+khuslloItWeDbrM6rdYTwwrU
	 Qlkosn63zHAFouR+VITX8SWV3HosbFpQRDQaiVDdEvjIsk8AamDoGpsTef6gHW9M0RcLb
	 JniNm/LmHOWisrYbVgxkCRJZj4q+z9lMMidIa7Fa0BvOTutXxsKjfc5n6mGvmdGRo8S7F
	 tDo1x0DgiZoOiqyq9fvB99uYp0WOzSkuVqYkcFqXQlb4b5iyNfp3h4l0nCvfNaFghVeFj
	 zPd3C24q7IhVBbz4oJUjrYNCucT9wLbUz0mETpeS70FTK1eVctMoOe2e3Rnj1uYO5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
	b=LpZ2g9o3oGt++C6QGH3Gc4AqbwSSW/HaYzNKJ0Fti6ux/qkcKw/vH6SOgu3Wyf86rfcl
	 TsxcNBl6eSWPKWJG01U7rkvZV5r2+WTMRijfIi+Uvma30abXR20uRnyu3PvsFNl49MfGv
	 XVQIQoGceTLc7NqQWUgh9we+XKOGSvxTeN0fFsu+7Cs1qvg80V0tNGpxaRpFeJ7N9AtOL
	 WjmXgpNniw8Il49TS1s81HMTbICBUBn1w60I48//QPpblcDAwQQcEdRLGVL9UYznOD2Xg
	 n7hx7wy2MtZH3vTguJzZNraDeUHN1ByaQ/zkurdk+InXtkjONAOJzS8koohE8Xmne1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D4C606A333
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D4C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949680e6d83so322535485a.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=uELIKIYlHgJoAZoughXMOU0bIO9cTFfLT+9VtltGFKlaCXBxI/BQLAzg3MotodvlNl
         hOVhkWTAJKFxXg7cUPqiRuPYyxii0U2jr4hV91wfezorBMDf2wPk/hcgIFztMfMmeqcp
         lMF5KBanYJN32NYAcVBYOkpdnx87X4lKl0jcE//5bVMwQrWdcmxBlcuQjZlcqMONeFk+
         ZY7xDZuopwu0X38FKRHV5cn8/p3C6/geAsIBnFpJCh6b4dBBllL6x3sOcryOe/X2KSNG
         z8mA3XkPoelzLp1zwlRA+f9d4105a40iNiD0FZrfzJbLApq9UBDY2ljuXDVPI74+unks
         LMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667317; x=1797272117;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=v3QXEg1+YrtTxqql0rpuFG9Lrq5tmYPatwbfvM827XhTDtlzESudq7/OFsa5/CgPUD
         Sq34PNzbpmapBDKUL8SoeVVjGQyPb3c28Ql4SsDCHz3jLpk3y7a3dTownhi3j9W3exkK
         X2oUDGzWMSMIHivDBQrOPCoit9R7AteCZoaOUg6pqouf5UOR0SDG8gBPy8BQ3kX0ebu4
         shZkZpeMXRaqLYz3mNTC/9O1mdx4HjeEPKfTQVauiJez+YoqzwY0eS+Bt2z6LoucVu7f
         CZG7Otrrh0JHB8wyh+j6KrWB3oaQITIM5xtPDQH5WAVUQo2Z9UMqi4lPTbgq2NOJkLNM
         s51Q==
X-Forwarded-Encrypted: i=1; AL+hErHQDjypuEjd8toh/lP321tPGOwK1IW5SBwsw2uy7SGFp4BtzQvoeniym2qxV2oFexHpTucuhVxJBQ9p9yehOqK6Jdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q1ZdCtZy2G5V17bKKvaAW9YBUBaXbmK6g7ntct1hZbfULGa7/
	YGYQoRFr/vb3NFpqGgeZ/grNXQ6LQcNAuHmaDsqheCw+BLodNX+QmgQgufl5vKAaCZM=
X-Gm-Gg: AZFdTZfHGMLByQwldc+L5btuqmCSGPOEwSoHMo84Zz/FFKsb12E143ba0eTd6SXO6zK
	vLV2n59jV/aNLMaqZu868IdU9qfv4ywNLuko5IbcIiEXTnWtyrAIpR5HgJpP/rpTgJGH7/Hu5+8
	kNkXGkCDv4CYlWIlfYcCGzSy07hpM+x+SSQ82wYj6tzE/JPJTy7+xVX6vcM7PXlhpwQYUI1v1UL
	E5actzR4XOwqRP9sw6mbRGG5dTqDd25iUFODnBv67L/n0ycGbJtXdHbaI+tJm7PEiBpFRXDq877
	zrJHaPaBQNP/20XTR7TWEk9uOk0Lf6BuqREqWu2ktRVzt/3JcO0hjVzauehtpqN1krcrRZtVm0x
	VbYVhlyj5t94Ty0TyXJl8gVv4Spxq2/KhRs7Ui19qWDiJ1OH8Vt0Cs93LPcdwL1qDBFS9/AHKo2
	OmyxFy/vKPk+Fyohie8BeBaNMO5tOCYSX0yjebJ+CQIK14/gDGuCiT7BT4HVRu68PNkeZi74g97
	RJEpJKSUynpCR9P2ar3wb1XwlnnwTP1l4pHM2otCMVQjJOXgYdABAgnr60Y9JclrqCvpDUb40mV
	Z+Mlzo+idxJckw8vy9VreL6bqLm6T5qfCocrJlPTQ6TMkwgkvFQ8sI+Y+oaPlPYByn0CtJEhjEF
	LJs350lI=
X-Received: by 2002:a05:620a:618b:b0:947:8354:c694 with SMTP id af79cd13be357-94a82df5783mr1643579585a.49.1796667316959;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f2c5sm977321185a.17.2026.12.07.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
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
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to
 runtime nodemask length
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
In-Reply-To: <20261127230128.111933-8-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 13:15:10 -0500
Message-Id: <179666731037.2841792.15795392216532420375.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  drivers/acpi/numa/srat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/numa/srat.c b/drivers/acpi/numa/srat.c
> index f5616830f5a9..d7acb2e973a3 100644
> --- a/drivers/acpi/numa/srat.c
> +++ b/drivers/acpi/numa/srat.c
> @@ -74,7 +74,7 @@ int acpi_map_pxm_to_node(int pxm)
>  
>  	if (node == NUMA_NO_NODE) {
>  		node = first_unset_node(nodes_found_map);
> -		if (node >= MAX_NUMNODES)
> +		if (node >= nr_node_ids)
>  			return NUMA_NO_NODE;
>  		__acpi_map_pxm_to_node(pxm, node);
>  		node_set(node, nodes_found_map);

This code is used during __init to actually fill the nr_node_ids map,
which makes this confusing if you don't know nr_node_ids=MAX_NUMNODES
during __init.

That would have been helpful in the changelog.

I doubt we'll ever allow adding a new PXM at runtime, so this is fine,
but please update the changelog to reflect this nuance.

This is another example of "subtle changes" that aren't laid out in the
changelogs. I agree with Lorenzo that these changelogs are incomplete.

-- 
~Gregory

