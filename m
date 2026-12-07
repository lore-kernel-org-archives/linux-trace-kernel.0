Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665970;
	b=evxCx77cj77azQ17xxa4SpTEa9Gvkm8CprXtxxvRjn6Q6sN5p1Ysdqq74gs89uyWkVPx
	 SNzbzJKEyRHWpFUWRVspHJKvAANsda44xO7BVc9LUleaR5XkJ2E+Z9j6INDWg2sY37tG9
	 OD4brT13rCA2R5/qkJcPxbik1aeIKPZdkKh1WioqAL+ZnALn/gQbbCj31k1dGmy6Ql/C3
	 wHDUQI2dJDdMJ7Leu9FmsYDAsb+wgwb/IKKDSIFhVNN7wrH1czxZWftaO1pkNlTNZ1JzZ
	 vLrfWWlWqMIbQqrsS3NicgGpolW6Su7COHBEnzOssxDWV7nEamHt2kSzGefv5L4Q07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
	b=I6QAdkFqabf1hfcWwCKuVaq75HREGB++OsC9STgo+LzbvydVyiF40qcNcYDUNTVwgH15
	 IYjN3eqHqCVk21czqZXMWay4pioKOIP91WS/Fsv1BSUUv0OzU4e1u9D7tIPvY+vr+RGcr
	 LHK2Gup6rF6hI5faQUQ8N8GmGCAbicZkiJwdr3FbTDeAvygE3/zNMQIYDhibKfOfLLcLm
	 1pTGpJVTMU3S+xh8LxK66bWELy3A8deYcCgFLqGFsGmYI/2/7OkJEvweCr5Na3L9ckng4
	 Kzd9afKpSV95lBK0Y7ISMqj8dokzQ9zKtuLTHCp0VAWFUAZ6I5+gWyNvoZjpzhlwyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p9VUnAVy;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20988606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20988606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p9VUnAVy
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53644b28706so62116441cf.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796665969; x=1797270769; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=p9VUnAVycp+UIVFA6PHX4p/efL9mcfTG6y4N+Qw9DgubUDzsRT01Xv2i64d+qhYTZ3
         JFioEOZzg0gvR8KvP98zWh9EDfcNbp2+RQEc33A6PmRaFyxCvQXUPhtqMun6b//3Bq7E
         f1dLpMm4OliLE6V8n5253RroTgbXPLsHHZHvw5h4DROLE/x7t2bybw/FmarW6SGaXVMw
         Z5g7s7Wr3QlanB+69O77dpm+sYOD0SHGqQgbizZN8e1451J0JHGnx6q5mf8CmIlmgnZd
         +iC4G9KTZKc//sdZlz6sE5hNWYoi9QvBhQ70pnmaT+pZ9i/+e7BMjXpuvWiS8pO7DtS8
         RnkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665969; x=1797270769;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=dBbqhGyzLQhUKQH5srLtbLdHPw9Dq2/FQ+zdeXf03MxW5Vp8h0ko+/s2ks48GQ03Vx
         UxA+rIzLFRd74qa7mr7uJ+4ICU8bskYc99ljc1UBsq3H8lGZ14yVw8me+4yRzgOPy2X+
         moELchzEnxdtKtFJmVKt5Gz/ifIGkq94HtIXhrVnWlQ8tJxLsMRN1/GiclHPOkAK7Ogc
         bVSo+lPy+wtXZtkASe9WFksas6dWVKTmFAzn8PfFTt8Lc6//bOQ8SMV7rk/KQpRoc7Lk
         t9r76LMIp3qWjrPJbnnBmaBkDMpr0Huf7DFNxT/eu+11jKKIdiKxv0xovEZ9pqr9PMoD
         O3Dw==
X-Forwarded-Encrypted: i=1; AL+hErHNnZqN/VN8YWs2gMtmnWEwPMQr1e+yfHFyhZGQdDtLMqb6qK1R1F0EX+WcptyiakEH1zI8Wx6XVeXSKLM9OFo8trg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8r8xh4AgMP1CnmUH4FDkS7isH04LRRZQe4oDIA4+/8auSUwlIo
	V0nAaIElcqc1wsBLWqRZPEXO/x26I+BI/XVjsHK7rGllPBPPt49I4T7ylnRg+fz9SvU=
X-Gm-Gg: AZFdTZeL0kaMEa5hWr+pe/XdIYBr2jLDmrBwFRWU1IhNLiqC/wQrKZOShPKt2NLGxNo
	CjFhD66ohnhI1pSxyP+K+AK6WXNWppa1XWk8boFVG91mY7h1139GsFuCXN8gh6LXCMTYrqzM6il
	/komRClvjIFXi6Z7zEJ3RaaUYI4ZX7oRM4Ti+C7ZMugKVpvkf/1ynW8eOJNBZU+r3ai7D8iVe+t
	9yzet03TcGQJZ04dP/qyXH9FWvcyB6PHDN4q5MvzERjCtQfczVELAHwUMh3Y7Bud0ua8XCsk+ue
	aWuv8DLJTnmBGXAEWAWW95jlYXWGn1dF2znvha/OlSS/2tNYhIq5XUKtKrpeLGXXd2WbOsOrURA
	bwnVNYkkpsCwn0ICzidNs+YpDpHWOJWeArgl5xgJ6Esqd+1VWiqr2Ek9fZeop68XWQEP0MFyY+i
	0H/SwXHf6BYmTDtIkJ3d8Ymlo5OgVHsaCWiaFdXyDBE8dFLpY8hdFJosdBlFm2Jr9egQPltU6t0
	XyqfgXFaYFIBYDZO9ncAkq1HcTopLJFfaCMO7KS4q3Uxf8PgQKyKOlAqFiM3OgERsG6+m2dtW3k
	QXVjZHQn+TMHWpQqrSZA7rz4Lm/j2+VpcL311E5RbRlQ0/kjKAjpJedEUWqWkw8NpUebqjzebJB
	drbFDwK0=
X-Received: by 2002:a05:622a:4d3:b0:535:a5f7:d586 with SMTP id d75a77b69052e-55e38d7d996mr152829651cf.64.1796665968307;
        Mon, 07 Dec 2026 09:52:48 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm93587736d6.38.2026.12.07.09.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:47 -0800 (PST)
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
Subject: Re: [PATCH 05/11] mm: switch to runtime nodemask length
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
In-Reply-To: <20261127230128.111933-6-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-6-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 12:52:46 -0500
Message-Id: <179666596673.2841792.5088745516095122436.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking conditions.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

