Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356923;
	b=v807NAUVPYyMcKpvnmTh7lBAorPal+sZWMFjQGhvvPG2uhyeuZGeF0RTbX/tcxAUxB+h
	 Zy8PcJ/7ULqtPC8QwdzKMjqII0wS1XAAlvaCqp7lY56HK/WMSueOUVLLwALyqdtBQuQLT
	 YSe/RzrJ77r6gX9u9ALVfhGHeYLuQcGnHw62eQKm7GfTNLuBQisRwU60kS2sR4sUvDG/b
	 sCnCMh+yRNlaq8GRM6YAbhJr2u/9vLLLkmFyMxbrlaNvZP6PEe5QWBJjFxzodZTSIY38N
	 I8pu03uD9qK9XU69NhANer9IWINVio/WZPMZljTlzJGzRuWOpdxSQ4bqy44OQPN87uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
	b=kRBa8HgdWC2YfJtp2u8JB824GONsnFUtGYe2rZGdfaWZPRqa7DgFQ0RLK/sDyUmZUdRV
	 3HVRqFZrnIxCZbNkjHyWz/as79p7ofHkiXJQFKHPj5a48X8kgdpxuDwKDWDlhF6aTQ15a
	 aLJhRT4+mWalwEJwJH7cHRoglSrsj8wKE86m4ADFx/KXrOQtSqvJvDi6bbcWjG/9CPPlA
	 uRSifskFe7KFt+XqHd+WGs8hKDHgMa9eay/FqHp+cM0cZ2tbR0x0bBpygGo2T6y+/rNKg
	 2bwJq9W8F+EHmh8uvkf+LB0bnNS9jJq+0i6U98HyoCSqBhqkEIWdyclhdxawFPbBoVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE96F606A330
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE96F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2f59de176so428787b3a.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356922; x=1796961722; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=0q5dp3bj7kFe60IqDIeRDNGon7prEL+XSEAc0fF2QHY/1rGmKCtWtySS8km+1JHJ71
         HHuKWq2e/rHBFPfrEX4h8MaVscPrEtZXna8qzbFF5lCdjEo9kh2gGufE4mVzr+XWAW+1
         VaOb1PyFDArFQD5bEJU0nUdEeZr+h887KkaCLiVyUs8sXIwIVMH15Ojid4SPjSvQOQk1
         AYv2TokZGw7hrbjCTMYKrnBaGt3JX5tpB2MFCayxi6+JAY9BE/ABWx5pxUB2o4lCl6Ti
         Fgco3E8YBVIK6OtqcMH/5Tq+HkAd085sNr+UZtNA3HfO6x/rJB7tWyOaI64c85cvJJWm
         X1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356922; x=1796961722;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=X491DvK3uSF57Hskmis6UTf1gQH0RKxGjeZf0vLOJYvUEKcBzWUkKG+J9ZJ7jKRIjD
         k2FBc1u1AfG6EwOSPz8kGtHELZ1B7FCksEUPoaKFVtgBCKF2IOVPeNnzqoL4WwJ8ARWB
         p2oqmviUA00rdwxbdOPprHT9BDvQTuPBPTL8hRk9rjyiqsKLIWSMyz2o4D1VXNcR0ISo
         jzcfWSBM19a6CCLT0eyu0aKCE8f7/PB5txaQmXl0F+Kl/j2QDoFCCiWP3xFRyQlrvbJR
         CgPe+wQN6pPVv1Y2dw8W+izPdzsf1JJmATVJAYwkAaEctQkmFJr015NhK9DSLem4bXrq
         v4Ug==
X-Forwarded-Encrypted: i=1; AL+hErEh/gOEQLq6NpSNsdx+gWNNMHCXlT6ypSNlAjPgoU74ZtbedMghg8BBBLX8Zp5QHecb/BbvUL8pMLWXjsrQ5mAsI1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z97mFf2ogU4m6mRf/FT1plY4sTieu+Ii3Ds1HDShmD5xfqP1Hj7
	ZlvIFuXIvQqjNLu3liIoFHHbCbfGYHVqP+85xh5KcIVfEWEojLWf4HuN
X-Gm-Gg: AZFdTZddqTehfBOpAZOYmhh8AqwGdQVSwuIsDN8OSKRgrGR4baozj46sQtwnbFixRTQ
	nmOaYwGZ8MJ2RJSNTnTpi7IcPp35/uabqs8TidVhsynwnO/knUk61s/fyUPdXmhua2B2OVDwLqd
	711gYtPDRFGKuJni8j/WRZDznHPy6/dJL2cdanQdRFt7eqT8LvsRdTIWN38MxSN0HlL2R3GVmpK
	TxSliacMMHlwpkCMjW3L5TOsHPAW3ge3BoflQa8fC2S9hnvlAsT88nlnUkvaJz+voLKDJ3mcTuI
	0u9QBkoxOQvCfzXYekpC2YS4Igt8k65PSYIPqodDCiI/He0C721jiMc7jkbRbRUoQae4Niar6V6
	dL9isdIUkDTP7GFoVXiyXKSZ8V3yAsfptzMu/rXPjgqhjnSsL/OPGD6hLjzNLOgHMTUA5DyedSH
	spyu7a65xPoQK3vxBJdHSBJeDaLgGv0/GD9owktNQcqWQL2ZfPUP1GKdYuWHM6rbPhgWV+tlwsp
	vlFBFS96p/rg/F0Pxh55Pg+sCtqDqsFwHecd1okwtF50kw3xXC1/nI1LPJkaUCtRGEPk0G9kVUs
	fVhxoRbwi4Vi0/SjQEOCw2O2Q71DG2MkCaCqjeIAastbWlCvGFlmdGrne5S3ZN6im4jELaxPTbc
	9Qnd26GZdExZyH2vLfwqw613r4IdKQmbyAQ==
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr687212a91.34.1796356921571;
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm6994057a91.14.2026.12.03.20.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:02:00 +0000
Message-Id: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu"
 <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark Rutland"
 <mark.rutland@arm.com>, "Alexander Shishkin"
 <alexander.shishkin@linux.intel.com>, "Ian Rogers" <irogers@google.com>,
 "Adrian Hunter" <adrian.hunter@intel.com>, "James Clark"
 <james.clark@linaro.org>, "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski"
 <matt@bobrowski.net>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-perf-users@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Leon Hwang" <leon.hwang@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
References: <20261202153739.57959-1-leon.hwang@linux.dev> <20261202153739.57959-2-leon.hwang@linux.dev> <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com> <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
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

On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
> **errmsg' to the perf attach helper, so it can return a static error
> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
> errmsg was set.

It won't help.
