Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067862;
	b=pFp3q+Gf9shoRCct9GubIn/mvllEetDiN+UryqQQfZzh5e2r7mbLlBp3rbpdn+J1ZWP0
	 QpaESIbgE4aUxoKOCNxELEPS/Sn3FgYlamqovCo29sJ7qEt8MEz7WimW20Uax0oFjp/tC
	 ntku0kv+C4FhgRJxx5z8TPTaT4MY0HneszDdn1qlYbox12sG1wpNHncrx5U/CRjWSI4yT
	 8w+3GJuUM6I2gAdokemvh994FSoKEsVNQNpS0WJQWrZt6TDW9lIyoczYG12EgV5nEoImu
	 +vpjHZ8rF0FbIKFTE+LsGHkKKAP10QQufqt+BbcJlbF0Xk7oSvYkEgHzOewrykpGfjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
	b=Ghys48HWXkClFLMZ1pCr8pQ2wRrgdPmIZKlsF1tEgCB5W90bXCa1lPTAkQSkkP+rP1ym
	 AXBKo1b3lcA99eNVDCkz5lR1Mu4IvKwxQ6+9MTa81DPensORlldA0X7dCYRTHb9zzH7WZ
	 2CQkc9RsANBtYSGA2YpjfQ1o8huzhL37mNv493yRS3i0ki1NcguRtW9efepB6ztf+V+X8
	 BS0HD04N4Yms+IfORFwksC/u3Iz6Omh2glBiCkzIOnRz8EobGCYtuEWYJqeaOAyh9b5BX
	 SRgz/bACLsszR0p8Uk02G5kOv1j+bzi0zkG04103zC9xqpYlr+VIPiVjIhgJBMEhveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB7E606A32C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB7E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9217fbf97fbso51540426d6.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796067861; x=1796672661; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=koU4ndb4k+B8k88hd9HhWnGJYV60APqA7+gZIFPfVbTmjnrxB9RPqcPizKeLYD/vtq
         QiuGajt48M2TGr6ExdcZtKrS6kipWoAfY10GsYhlhcKw08bLaqEaVT0wljhJmivcJlvs
         vuKJE37tmOxwWp99n4Ikv7zMieBHIuppNRmi6VW32OkV3EikCPd2t9IaTBZ87Dnpm+v8
         h3kxc4nsmF9j2Yaf/MklA/BdgK6kETnN71eBWFNqefqdzvDUedk+ybmDzDPMBPA7pjUY
         2FHpnwPcsiWaPn/5fhyk0LFEMxNFb1RHsHkO3AEk971jr9E0//1hxC+MnIgL07W8L4GV
         NhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067861; x=1796672661;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=2enLedAEe/UhaKKfdupblqttwmYZDgM978FqqryXDri/JGW5e4Ufkg311V2ppuXf+I
         jfHK4bAmKhbLtAHYSQhNmiXItNd3GgVluwJY4mnMyAGY/bgbShClFFon0VyoyBIUL99x
         4KBvvwYrDtS6+G7JRReqw1/ugD2j0MulZ8IPeyZUNybpzvb0tenX39VACV0B7zeHf9om
         paFOyjeFgPdEG7487mGTpIkLZmXI7SM7X8K42nrJbxQTHPCGpFaIOzCq1ej8M7NQMAVW
         iFdMxq0Mw/BRqiagc8JOlnad70Lwy2ESjMntl/ZLKL54y4D3dWZKKA4roP0ne3mJPe2P
         kq7w==
X-Forwarded-Encrypted: i=1; AL+hErFwKlLt+diyUioj3+iaL37LWTKanLdORMF2rEMV88YMBctBZRDNjv3O6iaDNshoglbgdtfQ6r7nBCqM1qy1c2fYmdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+T25XjE13uFt8xn5yUSGEwvvqYYqRJa0voeYf/S2m/A1Wk4KdV
	J9sdkHh3VyTj8TUUAl8UjgRhH2//u6uudhj9LIwZcjmWo9GPRXxDZd3XzfoTCfJoiCo=
X-Gm-Gg: AZFdTZdEwMOJ/j5ajZB/irzzmB3PmGNYzvTxhwEq7oZqRkH9wMaC6PaBkrWuLCErus0
	eunFpIm84S/516BcOWahjByrMqYJisbqvv7bkljk+jAbHlZGpVcYvdPMBS/qH8gb/9fr8IzXyZD
	EJVjEQV5nWcDFdHXpJBOjGVmEq5s2Na+b7ln8eQdAdGd5B8eQKdh9dBpuTVWuS8U/ElrkIFaBLM
	eUKgicF5OPwjKUWx1E49WmE9r4Xesz3oI5acRFUAqJl+WL2qYloHLYc0D1Qlauz+YHwk1plXxzQ
	tGSJrEcNz1f2cb4YJIq0XFNN+BqspwzwHiXSWIwXCwDUov+hziftmIGTIcm86Y+HHAfIZSTaMIB
	BLeSx2/QWWzR92CbLefX8J6f9u5y0OjlWgwUyRTz53w85Ao4+oLICbsAfZZ24GtWl0EGInb69AV
	lpIkb9CVSDWs0huCUz7LFOm7cuBlg+maOZ5uvV/5fNCtrZk2SzSg0GiEM1kBEj4lLX3w4udkX9P
	/z5aAeRbDsKKtip5BI0eggSCpnfEqs1LVsoyYtYEgwk9ZWXJ30eCo62rqa3cyoxNFv0hDwY4NI2
	K9lPJdhHZMYs50KzDzuYgMZ0pt3a5Bkq77E70Wk7ckff0/r1kReu/nPjlmYyhFy8AVI3JmOt/eV
	uYZithDzxRafrfsLr96RUejuuT7Kj
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr146460876d6.38.1796067861223;
        Mon, 30 Nov 2026 11:44:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm300319356d6.9.2026.11.30.11.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:44:20 -0800 (PST)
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
Subject: Re: [PATCH 03/11] mm/mempolicy: reject migrate_pages source IDs
 beyond nr_node_ids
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
In-Reply-To: <20261127230128.111933-4-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-4-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:44:17 -0500
Message-Id: <179606785774.412063.4544398580306436192.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> The runtime nodemask conversion limits source iteration and weight
> calculations in do_migrate_pages() to the runtime node range. Reject
> userspace source masks containing node IDs at or above nr_node_ids
> instead of silently ignoring those bits during migration selection.
>

So previously a migrate_pages() call with:
   nr_node_ids = 2
   possible_nodes = {0,1}
   source_nodes = {0,65}
   dest_nodes = {1}

Would have successfully migrated memory from node0 to node1, and
this change now returns -EINVAL.

> Check the full MAX_NUMNODES-wide mask after copying old_nodes and return
> -EINVAL if any source bit lies outside the runtime range. Keep the
> existing destination permission checks and the do_migrate_pages() API.

Can we just strip those nodes from 'old' instead?  That would keep
userspace behavior the same.

-- 
~Gregory

