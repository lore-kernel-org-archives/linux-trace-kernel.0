Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937592;
	b=1EyYcuYz4pAGlKzgTQWoF8DQuZWS9SjEDbRG35iiRUjgGz+eeNBmt5ac/g5bTIruxTLE
	 YI7dWumRvGs78nZrrSiLq1t1QBVeTOWzgkjttDpFEtFpaKfnHwmgUsMmgyMLl8g9K7pfN
	 uyfHmyO0i13jfEl3TgGVNXJ01NM4flVOjQNH514YQlXZMBpoFPmNMNlEwSxjdKJS37VI6
	 OneRJWS1qTdU83sgouWSXnWg+LS43N/avSf3el4EkrMAgXwSIJp86FOu8wXFeBqUmE7Q0
	 ZhNAw+gAOj4aa8i+HFc4eiOY49UL+LWcppBuMz9AkDr4nv5c1LGcuXf8z0Z0ufWYuGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
	b=BR8TpN8S1aSryr9R6558DshZo9uqYZCIoBdWQ88kcQZoZyGrJretMOUc/PsmPvGsWVqB
	 LiHF7Nluhn8NZeT2m/dLLJAL2zWRJkh+v3Cb82FX3FKSvL0c+yXd8Mua+0nYkiEPMH/cu
	 FQYcIsc+QQ+33G2yXsuHdQY/4/PXKPbsyt5N6kXuu9D+qzwEkhNNX33k0XgvoKqsEs+PF
	 puCi5yEJw+SJXAgncGgr4Lnug3fQd2ij03oUfKK1BKyU45mRPv2pnw2tI5QEQiUYmbJ06
	 cneEbpdgKOjgA5TqXFEq1m9UCEgSkFhctNladaHAJJWj1hksJ1ictlG3Asx5m1cMI4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B29F606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B29F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so121624f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937591; cv=none;
        d=google.com; s=arc-20260327;
        b=JvZt5bTWWb3GPVrXZVqSRIn0ey1MNRwDnibnRGqJ1p+Fg6LAKW+HfwFvXtF+EsLraL
         RwV0RGeO5xpCv3aMyWh0rBdVVD0KB8JI55edzLfsniy5f9kI4QbfiG96RkIxcmq5MOU1
         4Jj3G93HSix+cFnyWCjckG7nHJe5NlSpiDNr+OHc9Cu2avfM2IDXwwKMd5WS2nlW9hZ3
         hgJYXhXwJkUJxGEzynLMV5PlqRbFpbGllMhIwbqGhfvNcUY8o3yFy0PmiJyhYVVjWqx9
         55RTlM5IT4FuyrrHoOwSSWjHEVic1A9vU5/lLmO3Ay1Js3FfLmYkJK17Wu9OMiXQzH72
         b7Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        fh=2vaSU6iGkkZcyiEH2ByVCOxnI2A7UpTFK5YR/WLD+mE=;
        b=IMWhga0IfdF34v+tgcVZhcFDxFf3VTIRHtsleVAzwALcgu8uwEa3wc20RzmK4uOcmU
         hFrVyfMfNNSAdj/NY7+wR0TuGywle6ZYuYYWUGNFDRhi8faCZnK4Ov+1Q1vD8bM5unhK
         FwXQGV7V9XEwdQbL1R6OH0R+kQBZlGuxTV4mx/cMB0IQS+sld+m9q2e4DZoC1zqTqvmw
         zLud69Za4zSQ4FaoxWbMuB8ZA/d2Yk6njxWOwQK2SKETmDifj+OZtenyh33QHQNDFaaf
         6DWvPBNWYc87iC7XegKjy48jxyHstYhInegi4wtRR4Y3OnDSs/nr45xL7+ueOYuTeEZm
         c4nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937591; x=1797542391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=XQZL3EOwN1ysXu9Qt3oyr8vSzTMAQVLn7QSwrvwjlOSVqFd1poF3ozn4MavMvz3ZoJ
         0EsXiF/mC5gt2Sp5TIqOU4oBfS7w5gixjtwzeAM3s8xKQA3tZlhxv5JkAvQl/g5cSkeg
         3shyR5zaOPH6LKpYdp/egAIUNDhFQX2Se3+rrFccXCp9Nmod5/bUT0TSRdppi3MGwBlO
         6SpWhkbArmLYr6fX1xYCBUbtm3yZd0AGqlIvTG677LHZQmQOAJ2DP0e/qIWnrtgKRS5n
         GDKcwdPx6+RmX/S8TBcvte1UQ9NoseSb6+5ewYunQ8ox31f2WpiS6s2yOOjPAEaRq9gE
         SrnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937591; x=1797542391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=ztRWxnbsby2bCx4EqRyabegXCYyT/D4iHGCVe5RiD5lr/77lNh0DyOpF5CcOAhdf1B
         W2MyuErBYHsDdIDfmSPnJ8OCsefsYjo/tlQl4dpyuo6kadXgh5eVWqQttmNQfuPDS01M
         fcRC43NUxP+inWnzQOtjn/99s4SiUdQf5wR4U0vzCoO3hR/32X2WVPHFLGC5T+jWaA42
         U//VohJGkwfZ7ACqGAMpk3BsOP4lelIBf4ls4TlS32WkvgBkmfy7jV1bT/4+qIBdeDs/
         WdQvj+vHY0Y4DPUBJZIKHwKt6xN9vLwE3RoMRVyWzRH7/KfHEkAcinB5+0DrXWN6z1W/
         cR5g==
X-Forwarded-Encrypted: i=1; AL+hErG4s8OkuVBNA39JKVolGC4wC7L+C/xIzgWlB4/dFiv9KO9XdwoTZmM8bLmXmcnslTQXJwrL3Va8eRvXI/u2QqhpSk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+zW06rvvUTxTPoqzJIwLd5nqkAve2y0F+4wM0oCHXloBrg+g3
	lzgTAIxlk8U9Bash3JFz66Bs+F2ixlOqx2cCQN9SEzBOS94LvQlP25SgQBj8yYPIyFZjdh/sA9C
	aYwOXaN6mK/bVqZ8NTzOziUSEkmPy1w4wyuYvdDQ=
X-Gm-Gg: AZFdTZcWrkJ/eW9y7v2mvU8TllE9LbS0hx6wtAsplLaobxGHbZeplU5lZFlIj3GQLco
	WfEGYSgu6Y1wZsE6JMVtxwiG1dirYCM3G1AmX0P+Rnvr7edKPrUls+dtKfMDBddQkSMWlb7FpTg
	ZC2vK4P5FuBQOxpMHUVO1GMItAiTMOk8ROAVyIyJlhrU7zrJ1aFMBLhuEt+7skwmaEAvKzpGOB2
	4e/uzs2kXdfoJiBb4y88hiVoQaV42gHVOMna2mbuZ7x1JtAvaTHMpSv/9ocrp/FkvuHCy7k+R4F
	mB0JXoKdVfuZUvJDNpNNaKNnrfjp180xpicUi/sraPs/Ek/THEhWEWXqHy0CIi9fYNzFXE33arb
	1cAdAAV/zT6Ouh3VpKTbwdSN5gX7jGCnTsU+VWhb5M+cA0yz/5Ppwvqhzp6UkNjHJJlCWdoPMIN
	kwd+tQJ5ME1hkpeDw37YcJTg1CwBmaikfAzCQIkRqB4ZklhtXpAnE+tXQqGFwTO54l5NhZ5+6Sj
	B2F3HGuZXvc79mvivK/iPIqhihhiPTgSJSjWPC0IWcCP+Y887nBJBzuTxbS5uiTATKQ17nCZJs=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id
 5b1f17b1804b1-4bc279fdd3amr11000565e9.7.1796937590409; Thu, 10 Dec 2026
 13:19:50 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org> <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
 <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
In-Reply-To: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 13:19:38 -0800
X-Gm-Features: Aa3M54qRPIYIu7CCymqXbUPG3MIA5Mv4VkGdTywOCwmiVFHqvLKnd4ULa8FFjWY
Message-ID: <CANDhNCqB2dmF4sHE1gY3peFVUBJwQ_ed6NpJy9p1BgiLTA=6Ww@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:51=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
> On 26/12/09 12:56PM, John Stultz wrote:
> > This may be a little more complex for applications to utilize. As it
> > seems to require them to always have an async design around the task
> > being stopped on a fault (potentially even after UNFREE was called)
> > and having the userfautltd thread to id the buffer and do the re-fill
> > (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> >
> > So I wonder if it might still be useful to have some return value from
> > MADV_UNFREE to signal pages had been discarded?
>
> I don't think this is too difficult to add.
>
> ...but the migration of entires will delay the call return.

Not sure I'm following this bit, I assume it's the cost of actually
evaluating whether each entry is still there or not when marking
UNFREE?
I'll let others with better context comment if that's a problem, but I
suspect its not a major dealbreaker as the old volatile ranges had to
do a similar iterating over the range.

>
> And never written pages would be reported as a lost page (does it
> matter?)

I don't think so, you have to re-fill either way (or intentionally get
zeroed pages).

thanks again!
-john
