Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704207;
	b=2M5PEWs0LsB1s0xDDD2EEnGm5edaEqu0MN8OnAL/x2n0AJY14MVFRwVtB/nkfW0Y4xBI
	 o/KNYHRoTYGK3JKVxaPaprcuQ/M3jOXveCCfo0K8tz++Iwoa3L0eYsGZQjL7YjfLhydyu
	 i+3XWranaZZKv0l9lWf4bBSL3v9n0BYDdelL/qJz5+SgMoNPLwzfR+NIDUZUxXSO8FAeO
	 XqU+SV8RJXaJA49jPUa2XQEVDXdhgyUPsbUw6wl0+BvKHtCZm5lRBIUy1IuKqyEpo6LZs
	 eeMG95Zso54TXwTgPdbJzSkPSYOB58TW6nOwdxl1EpmZzTfhOggl5u6h69cxh//SgzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
	b=X48eJrGbaXidzj9Dtuniz4Gi8/DzodLbZvgTDkbHQotUqSjgvbskDWT3z8+ojmFhiKA4
	 sWhM0sMi/K+0FaatJiP+HG9ppPePio4z2rvOpBElWX8VCfwWOm/6sqDw5U0x0aZQJx4jK
	 +eJ/DEte31yNtlfBcekqPI7AZytbQIfhCZ4P3JXGDuPxN9IYRnncwVkNbSxB1UPjcYi1e
	 /twQX5jrx6OcdT5o167o5Lr2mg5lUB5wUBCGc7QgivtIK2jmOWLuaSF+1D8LxDwr88XqN
	 +njc8J3ROpjVI45UG1RLtJ70PBYQH2g0Jh9CAgf/CmISq8dcTT6C+0xFhD86HGsYHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04F2606A335
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04F2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3230136b3a.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796704206; x=1797309006; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=zHDEfsSSV99W4CYpjCe9mR9CglzPMSo9UbwbuMXvB4xqN1jqekL3rKKK5u4zOfPOkE
         mgwg90rLs+7IOpeqKUa27ACyWFY4aMCRx/xfI+wUb4hU8scCFsaUEzlU6Q9p2ooja/q+
         lRtCjnNqtdW7j0NtOZy5V2biByjlcCnaaoAfbLB9Wvr36/nnzsF6ln9hVpfouLyCRf+n
         AIQRnPCp+weEPSTTQ5p5VEfpF+f0yPmotDEwiSDIPvrPYH3n/mIJ3sfuTyWGD9INna4e
         lJrPmAv3QTu8RMxLvJykyXaqD/DwgXweb9TMK7aZLLW8QD/xTfJ4th++9+Ol2VmQkP66
         UZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704206; x=1797309006;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=aXyoVlSGnqWKZe37nIuIYamzxLrlBMgk6QWJ+d8ttOYAYPsmt7mNI0a6rs5V1tRc7F
         vdU030gRvpe9IMQoSp7zKogzgIE4hY7NPeQK5PK0LJJc6krER95t3ADF5o3yUxUTSAbc
         zyisRLltZBBhl1CzolD1O9qHsczPqCrWkUCGA02u6Jty+JUtaIn0jSGO8xG+n7r2sUaZ
         rsYSxm1qS1ibACbaLQg26cgtQfyqusClQFfjb0irzo3yh5NZuCiusCyJRA0oQURh3qHk
         qFjTQAXBVZZQZizS7WIObHTPjHdG5+iBoHwWnTyFaBIciMcYokco7dD/YCh/PE62sg5Z
         OdzA==
X-Forwarded-Encrypted: i=1; AL+hErHreSCyZ5nvtTj7iECGFjasSu9GODsSnAxBKAMjCTlam17wO4qF7q0lankfkAHaNKmMTfKsScbCODSszotafEOnHV4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nHJjb3xn+5YiEHUJ5NW58R8M6Qd8WfB5bMDTI9TuzwciTtQlV
	0gwOSrSKDkfVyFkvVC3ZZKEJO5YtSnbZvDwNYLEm3vYDtkEN1/6Aa/g8RcxvNw==
X-Gm-Gg: AZFdTZfh6ptx7V4OtpJ0uJbZBCO4zVDiEVNojENsL+IzJS/Sk1QB8kV/LnWhdjVyMT0
	FkWu9Dx9C6ycLI9T8m8f4JSDSFoG3PzSR2QfUjwF72tcSxNjvzGegePzJ/zzoqqqBmGfS0o+G07
	HY96qLgjoJjQXyqtJXgImlq0wSGL/riTUVAzjfWf48wsTZIs07aP6c0JOej2ivkjund8Zdy99rL
	vIIO8P0WBeyMR/e0UwYbsyBpKaFgEgedMgV8Sygc2rNW6VhErBKMPixXK6paKvYfzVaUTg0ZDU5
	+VrUf9xKwzEhMzCMMTdq7jg8aRshvNbbuasgYt0H20ttcznWHToGX/oqwgD5ZnqehCnY3jW5yff
	q3O64Q235GevSvvrVJQxTadBwSJBrRLWG2a1XPUUra1InMIgOYBAvfLE0L+3ICOAaY+7J7xW0Wo
	c9MwOIILO7UlTHkrUw+oyqv2NkAih1TH+iQDTgL/V3YVjpJwcT9lysgr8nEtSRIXqlDwQdr9ovv
	/3GhJXzGfF61ScOTvpwxNB6V4tCrOkikJBK5TY39CFrY8s93zGgQifip6fCoIt2pfoJrFx40O3T
	4n/ul6t3TXDhyue1zVUC01L6hLbbgIU8GN9tMXUrMeksfO9RwIXBCYFihsB98QMCV1aiMe7fXY/
	PeIw3xw/wT3gZOl3RNjRl9FQoAbP3OyzYeLY=
X-Received: by 2002:a05:6a00:929f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8de2e8bb411mr11881511b3a.55.1796704206036;
        Mon, 07 Dec 2026 20:30:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm7126512b3a.44.2026.12.07.20.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:30:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:30:04 +0000
Message-Id: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "JP Kobryn" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <oleg@redhat.com>, <peterz@infradead.org>,
 <mhiramat@kernel.org>, <jolsa@kernel.org>, <akpm@linux-foundation.org>,
 <liam@infradead.org>, <ljs@kernel.org>, <surenb@google.com>,
 <david@kernel.org>, <vbabka@kernel.org>, <jannh@google.com>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Martin Kelly"
 <martin.kelly@crowdstrike.com>, "Andrey Grodzovsky"
 <andrey.grodzovsky@crowdstrike.com>
In-Reply-To: <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com> <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
> Are there any plans or would any help be needed to move this series along?
> I wanted to share that I tested this series as of e34ea5098071 on
> bpf-next/for-next.

Thanks for testing.
I didn't get to v2 yet, and you have the rebase already,
so pls take it over.
Don't care about authorship. Feel free to tweak patches the way you like.

