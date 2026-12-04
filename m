Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406790;
	b=GClRgQbP6uiEutaC2h+uWrKJVofBo5oFI6jUqowH1sIPx4gCbeFYedjV9jAFqo3KxmN1
	 LIh5PVutG1AEWjMfg3iOBMXlr4kZx4ks77wJEHwDLou+SBKehaToX3HA1Np3FVl8Seq5K
	 2/9TSdc+W8ZD2l8NMHECDVdRhdNFxoWfbPqTp5GswmxS/aCYEMCxZgcJJI2aIfQBmkyWO
	 MFDBpkJRaPX1XR5hK8ikro4zNpwxoGjaM2cdKM+4JfPDbWQDZIJsw2Xdc6Om1DrpyrFcx
	 z5dW/bN1Akc+d547l6Tgh8hxqM3W+U9UKvMJJC2Rg5/4o0ifJy+zlh2t1nzQJwK9FiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
	b=u/BuksM3Ot2Ji/lLIBbBEMXDzbhju/XUJ/9vOJM2OXqSU77trzV6sKqkkq37zUEMmS49
	 DWTdXb811COUyBWUUChHrg5a7NOG2/Of1zo//6Nho2fbtVdU/KT/r74O/U7Za9dwBzxJF
	 rfOAlS5LxJuCZ9lWV1olrfOdcEvPuSQAYX4exv2qXHCybg6JpBdggHl/HxkhhBYHj41Mp
	 uJ/2J/r/D79UGEkwxfGKBzcR3sSixxo4EmtJkZBkr+vP+ozF/+2pbGV6ebFom41nHYjfw
	 gvVMIZ+Ctv3q+lAvn1butpzeZl5Ug+5kAUhwXXYRSM2c1K6wJk5IdCLSJnAKki5/KpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="D/gdCxwf";
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67794606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67794606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=D/gdCxwf
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91c1f548f87so14861396d6.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796406789; x=1797011589; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=D/gdCxwfQt1nm1pLaG+lThpd8BO5yvXQ3B7IpqhyL8IhqLW7SB+ttoad4s0bWIXx7W
         fw8boH04FM/y16SaCSlmLFNHbOjM3LjgjmrAgSR2/fzIQpUe+pHVu5hYUb3lVhBgOiWn
         7rWXy+MxJ9xuDUX1ipY6OZFQJKA8/x/63q6AU2yqhlhI6Yt2StF0KVZulxj+1spUV/8T
         TFs29eN6PRiPN+CCLwhmu8Le4nT7qO6y5OYvhUYWPjB9HpDbAS9eu1c/BcA6ys9FzAYu
         R9D1hxp2FYESk+h2s5q9aDlzNDDKFpJxaXnHC2+AQhEDBAtwmpW+0qPoFY3/IonAzlOU
         C+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406789; x=1797011589;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=DJbkwoxi1NDiQzCYZWzDGDeKRwGzKmZA+xl9HL61kwK6R/fzBL2zbCo/ifNFjQy85w
         56FjuZY3fe6SatDjmUtmuCHJ/24xQLrO7DAWQ/nQug37cOuIvcLna0SxN8Cql4BUzU1i
         Lh4WPkNzKC1kUivGR3+Yo6Z6nErs3LJrMlUxHK/UxNBvfYop5yy9KIQZT5Yaey/xTCoM
         RxTd2lGN1utWtMmOt/Evot67f1aY3NurxQe+3LqbMbUDJfB+G0ghE71hziAWKLdNu5+c
         ahlhRWHTij19V1IM5hPWVP0szL7Bjz7tq5Xn7GA3XIZuxj9RuCmp96L7ss3kwOnzTfPz
         y+LA==
X-Forwarded-Encrypted: i=1; AL+hErFNh3q/9RiqT10CdTyzQ54Pf/Z+XXFUmUC2UvzwdPhXOr9YrvclLmr1F6v3BL/RZF3LqRkckM193ONpM0aagnBD0oU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFQHokHszritMFcbaOUkOZwTvYyiNuz9wCwLzyuo1ECuYW4QpM
	n+SJzkaJcY9Rh04ES9yKbfiAW4Fh+uDeUmiHZfsxslU4qQwM+CSsTlE2HBZpeKhb21I=
X-Gm-Gg: AZFdTZef7jWFbSZHpiFykS2ORCq991Y5zVIgagdSJ09hrSmRAqhZ9gafZl9s1zev5wi
	JEhmjQGDsHhiCeSDfoM1NMZtTfyZEBL/d9b8mXtT/TaNUIo2A+oYwwoppp2eVwHF6AaxKH4TmhL
	b2tvsvga1upQne8q2bnNXJcLQy+O9nAj9fAL9OgCve13NtmKAQ0uBu5I8wjtXmawQqcOTU4cqII
	FzzI9FrsGS54G4b8wvCByizL1XY8INijQVM4P0rdy4IJNg1P8ZURr5H5+6czIuoKXOoUwGTiQ48
	u3bK9oywURVg3fvMi7t+WS/qtnagaiUgx3dSzL6FmuWZPPEo+Nr1F3c4Rqjmdr5MSUekABKs+7D
	YFB2MFUi0ZSfRPuXm807aQt46v1eyAqVZ1QD8uVQD/HiIgYAUUnO3Se9UEjojPLkZTjJl5MxHvL
	k0yM9kDSfSjWrojJmKY3HrkYg1f+TH1U0XNXKCDsv2GRFPTLtPkhIXZPw8+nPNXbxmelCwu6zFr
	r5buBNxzH5CvjQ9I6mfX3NOcFxEfjIO5mRwy4HODVDjW6x9HUMnUn84hkXJ7clsEjeQ/wlrwC/O
	Pot5zEhy+xLcw4OwacpP1yFOyhQmsbaUK15ENcAe2lG+RYy/DQejPQfPnmL5iChkeFrsvduiWN3
	P/4TGz94=
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id 6a1803df08f44-921e269d0e2mr46847126d6.24.1796406789293;
        Fri, 04 Dec 2026 09:53:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627efsm27335736d6.15.2026.12.04.09.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:08 -0800 (PST)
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
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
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
In-Reply-To: <aw8XThqaTZg_yJWR@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
Date: Fri, 04 Dec 2026 12:53:03 -0500
Message-Id: <179640678376.2841792.12783333256826172134.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 13:52 -0500, Yury Norov wrote:
> 
> set_mempolicy(MPOL_BIND) is 5% faster with this series for MAXSMP.
> 

just for additional context, you're saying calling the set_mempolicy()
syscall is 5% faster, or some other operation associated with the bind
after it's put in place?

if so, calling set_mempolicy() is not particularly hot-path behavior so
this isn't really useful data.

> Performance: MAXSMP vs 1 cpu x 1 node
> 
> Baseline:
>  - cpumasks basic ops are 3-10x slower;
>  - nodemask basic ops are 10-32x slower;
> 
> This series:
> 
>  - cpumasks basic ops are 3-10x slower;
>  - nodemasks basic ops are 3-10x slower;
> 
> Before/after:
>  - cpumasks: no significant change;
>  - nodemasks: 70-75% faster;

This data is confusing.

Baseline vs This Series are both slower? slower than what?

How can the baseline be slower?

Before/after what?  The series?

Please help me understand.

-- 
~Gregory

