Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664273;
	b=RRrlSy3D4Ga5pqQszqUPg2AswKj8knt86TMA/YiT+ZEUIPzKUIxgPukC547IjX5w3Hw7
	 McTmEEYjeCyJeFivWEonWaQxQgoGS9ZWGh3dTjvxtbuoja/wZjH1MXSpz1JyBYr/Pzfz8
	 pWIbcsYYytGRTHecavQZmueP8pq9pkrI5ahjwCIqISfSLFfoFXc48x+WWm5sk2A+lZ+aj
	 96sovojiGf8dexnV62GlEEixJW9e1STesvVWrk+Yn/XilpYNUJGiFilj2Kizj7wWdfStf
	 KaiTbN7yIPKjtMFLpH3el37quumK1jrdkl2jNQMOYBwL2NsDpRwzp3e5ToGyjaDQRpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
	b=xKHFwzvGA+y5Ej8E3hEgAs+lZd/aA3QpPTilLTa5uXtKLXMfmM/zfs2iIgRCaQ2Ozd8g
	 ToeMwo+jcId631pYvPbZWYQXIGv2//wQq4/L2oO8r6gx246asgOMEhFBcuSONTp80voEn
	 Zx0D0LQE+0Vj3i8qJVGW0F+RNii0SFj/l6gvdLsKnA+2b843CcMScT6Rls9RGtYE9uGCV
	 M2Ttm+wTiAgUYo6U4Emgjre9W0ixCbyW3IQp8SSb7+T6wKPMODT1agfvXwtZ85fx6DGMJ
	 thCqqNtUDbcOwaW9A8CQl3VLftf8ah1YoVQ3TZDnhSStpMjEOCO3dOr41dXbwjHtYew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA01606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55ade1de0b4so37476141cf.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664272; x=1797269072; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=uwKEx7Z+o29TuGVSSWd7irQZ9sg8M6q3vQBtVc55JjtIJRG+TRNo/SC0K33GHEFG+3
         uEtgjS8r6eWr1Pj9aY1spWkz+IafbJlMYYfb85+MpOvwittJ4u1s9gNQUSUcp+kCAmTe
         qIG+dSbku0+XawEZgYjbVO6Tt5dA+heBiAXl0VZnfJFgBK+5YemUa+kyBVBL/9KWfkpf
         RUxfOc4N9fVSn7aRv9s9a2poYud7BCue2lmU1uTKYZt8ipm3NLJdP0q+ysCU+8yKQfOb
         cGW5VNjaT2Cpz9EQx8AvzQNiNx/zV+mUQYcViRsTUxqUDrj/aNSfSXKLASmW3rdCQXrk
         RYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664272; x=1797269072;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=VfRieQtHMTabH73dM2lUrPVHfjQ+rWqGrXPEmEXILCi7owHELykZDThhl2PqpBLN3K
         Yl7QiS2S7cFkLvgx0zR+iPENgpaFuEpRYLfAOXLd70gchzU3l+8IIqBhsWbLRLn3FD20
         Ux09sFnYJ6+dVZcWmJ/2TYVhetVjrX6QTripXmrS0Yq1jsg/PESCvYhIFIQbTaQL58Wb
         IsJHjIGi6/fIkxPlJcjv9EGqI4xq87Paq/iQa1Vpp4oytMPpQ3XMmcLyEVPIGtqFPSJL
         fs5ytrUODDWiXkc1U1wLIDraYyvCY6PmrAfxFCzfJVch6XKRAVC1kmZitRTFDQVuMhxY
         eqHw==
X-Forwarded-Encrypted: i=1; AL+hErFvTzIiV0gRZm/r+E6JClIEoXUB0aksiaD4/cVl4xkFL9SztZCEqLIYoPh3KIqw2Lahob4UlH/xnm9/BwbZcvkLyTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ssc9ULJ48RSJXqZ6fS5AK5tbzGqjhEUwXLLRnM15IKfOaJ45t
	mYJDsN1d/10CM0jVDvi4/LB3ywivlQ9UMim/MHXJzPI79pY95YvWe/HH99QXbRbgHQs=
X-Gm-Gg: AZFdTZctSXpfWdVDOar2Kgau95UL7Qw/3cp2QQfi189ykBBwrkXlXOmcvDTj0MYuGp8
	7cjvRY02nP96k811D9d3Kq+nQSbhU5WhNQqg9BPMqnNwSBUwprmlGqpa5zKqhIu+0qAlr592Ijp
	FN87oojEyRK5rggI6MQYFDAD7Fwhzr+k6Ihc0TuYGGh54vcqeDYIZZTimNSdtSNw1yk9rbOOgom
	N9dh8ZqRUggCMRBysKtsRxGHpItNzkPm1l+9q8I9Yz/c8zZXA11GDCM2BTan0Ns3oYAJf5/ZXH+
	09HIO7dJDPePgJiHXhLtPRGfcp7ET+L4Utc8p42T/XOyxJ5B+QWcGE4onoC/DxSzXBCYxMwORFv
	44kdJdRgXhGqVPw0kqByOKOXktNjtcNTfiJJK5pcZhjCaZr5mLn5VNbiEizGyohq20qWiaIYIkp
	efvLvNBmkhj2RPbiS2JGnDGTXLF7D5O6aT+IqeJaLM2pjV9+5m9TMey7pgrnvyh4RvFAw1Vg8Wb
	Ghrv85yLrxoeML4wyWQoNL6Z5QK917+GfpoKEHLCnHYChh4xf3PchTmarHpbrwh4GBltHdOE2Ac
	BmvDPNHbBhwfZ2XXXC05GPw5Ya0zBXlOq5jIjFZ7VeIyhXXmouQtj0k1cU0s7gA2AT2TO9DeuJE
	APZb9CdnX
X-Received: by 2002:a05:622a:4017:b0:536:5696:165e with SMTP id d75a77b69052e-55e384a3896mr169053781cf.2.1796664271440;
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm96458761cf.4.2026.12.07.09.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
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
In-Reply-To: <axbL5UqJuopSuMZ1@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
Date: Mon, 07 Dec 2026 12:24:29 -0500
Message-Id: <179666426957.2841792.12489590114591138616.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 11:12 -0500, Yury Norov wrote:
> On Fri, Dec 04, 2026 at 12:53:03PM -0500, Gregory Price (Meta) wrote:
> 
> > if so, calling set_mempolicy() is not particularly hot-path behavior so
> > this isn't really useful data.
> 
> Lorenzo asked if this change has visible userspace effect, so I
> demonstrated that with the most obvious syscall. I'm sorry it's
> not a hot path in your workload.
> 

set_mempolicy and mbind are not hotpath in any reasonable workload.

generally people aren't changing mempolicies at incredible speed,
and if they are they're likely migrating memory around and that's
the primary overhead.

Patch 5 has a lot of runtime hotpath changes but they were using
MAX_NUMNODES as a terminator which was likely being returned by
helper functions when nr_node_ids was already reached anyway.

the answer can be "mostly there's no real observable change", and
that's fine.  However:

> Nodemask_and() measures like this:
> 
>  Configuration  Unpatched        Patched 
>  1 CPU, 1 node  0.2567 ± 0.0043  0.2580 ± 0.0046
>  MAXSMP         3.4804 ± 0.0408  1.0016 ± 0.0073
> 
> Now you see, the patched kernel uses runtime nr_node_ids, which is 1
> vs MAX_NUMNODES, which is 1024, and it makes nodemask_and() 3.5x faster.

Seems great.  I imagine there are some hotpath uses of the ops that
will benefit.

Don't see a reason not to go take this as long as the uapi pieces
are dealt with.

> In the HTML attached, you'll find more data points for different
> NR_CPUS and MAX_NUMNODES combinations. The overall conclusion is:
> switching to runtime number of nodes would accelerate most nodemask
> ops 3-4 times with this series, and switching to the sane configs
> would save another 4x.

There is no HTML attached and I don't open attachments from the list.

-- 
~Gregory

