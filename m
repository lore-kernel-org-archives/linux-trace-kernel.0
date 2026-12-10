Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=EGNF+3aNoR07XHbE+6ChxMSs9Mt7VPhBC2boZRVgv8OsaAtqnLng77+cWeTY+x6Hx8GV
	 JrJvNPEdanE8wJa+8f2r8Q3l9kxxfOh5C52bVLyb3EHNK6DHA3VByCpI5ZPXabM4Wj/Mv
	 NkVbipKjV51wXoDigMZc6AANIc4Cfg7aRFywMjBzb2dF/DXceIGvpqpaDVN8kIKsgKonF
	 yTetM9/SOLmyOcLkwLFfSoY0yYfB43qzo7ESbVVlZrFHt9kYB9mopENcbJZYYcDX3YYHO
	 LpT15krXUaB1oOKMBVM27Nb18IryZKs8DbmH/+XtouoXS2GvSmpMLtQh+gFMQzcc+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=u05hzEmtirRtgfxQrjUxOY+HvC6kiCYPHCDQKORVx92VdlSszRGOG6cuNmDmFwAZlZ0p
	 FOV+WPZcEq0Dm9EJ6T+ZKzVMi9DXQ5/JhYv8+LCvgKMBnZ3DmG3DDU8Z3pB86v12Ry9f3
	 6W/UE1jfcZSqpdIL4zsAihHxGvk7F+DpOPeFDM0swGHRoJ0k9PzeN09hFfeH2Hi3TjA2b
	 h1zrGx+Efe0xwaHLf67U5YW7Qsa5/0vHo0iytMGBrglZKAZXmfQ2vnwhTJMVUqpX6ZD+2
	 JzWTFsfBUgaOhHwiDdVGh5viBxVwvTQD4idcA0KUzd+sACkzN2XEK2sy64Xn+tJkziQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E13606A680
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E13606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4c2da74c0so9940257b3.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=YCOXzJzzsJQ8bXrTFNg8GqbG+aU5sSJYx6mMfRA1mL/GPSqCWqdl/vx5hAR1itKVqX
         6aXIR4i37sowEbBoDTy0Jlfm2TMfWMS2+gfxT6Uho84/lQTe9x15vdG8VcubuYb3+TAl
         UZMZ7OQRYsAuZTWYiywlYjEWpTbcT+kGPSNK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=pOaPnYv28VLwHfuWt6u1HS1BJWLJH5jzPPcYJHTSOAqf3VFPSvAKQJZ2OJwEjeFwMC
         VJ07PsyDy5XQYGPhi8OFNc15d1cuSLc/nwQshjpyckLtERSqojVjHTEPZlK8aKRPXSwr
         ibpOInVimrQJvwqCLWoRD+tI3qL2NxfsALEH5pSbWYMfnaA534VWG/IppXJPZAhpZA1L
         W9GT07la21OmvMYjskvXm7+oHJj+/Aq4IKeeT7Tf3r7MeMUlfwqyEcxGvpqXYL+kcbHi
         B4627Jhi4gw8zKZLxdKgAfLDXC4N7Z+wHBgUKQHLT9Or3VCdu1FTKaZez7gc7Swc4NfD
         xoXw==
X-Forwarded-Encrypted: i=1; AL+hErF8EWpkQEZgrD8Atnh8C6VITcFuqh+pHxdqJYsn+Ezkl23B5mxpju96/ZNffalb3KG4/Pgj7VOUipRvsvQbtQ2Q2mM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dhCke0Wak1KfGJjj6/hemfetnxKZo/kPOtrm9CM4y3anJw8uV
	EZKsM9r3X+6N7+pgk3T4ijyYz5vlF9dRb5j38vK3FRZWzBaVa6uOolDig+sU5005V+M=
X-Gm-Gg: AZFdTZf3Th6hakJ5nfD+1on9SoTDNccaKuXcX8sQW3zbP3IpAyI/iFU0DNGwq7s0ZO5
	NDHhB5PuECO7cbNmISMmYqt1cTe9/7i0UkKrUAO6g7t9EHjvT+2KxRIQYdyIuvm92d4Io4yFJ86
	EYueEpMwqIMmi2yML6hV61Tqx2o8T468/fG4iN7lWQOxDTWaaw/1dhqaK2PBb0WE9sic4E2w6X5
	FcfJPbaF2TZCLCr10jIUasQiJfVxF1SB/WCZ3eyuxri0xlb+dOGyW1gYVeGWJpZRZLQRONN7aUE
	1L+HFomJd5PQZNXu8C7mV/FhRVwSK2PV/6sjQcnLOS0LMbkK+ZpMEbJMwbiCDalFUGLA28eNCmB
	AaI0QbpWS6SV4CVsQK++MIzVfgFYqi+hBv6/s8zuv8QVVfnGt3mu5AogUZjK9CQqe4d41LpJ/TH
	mF87lA2FT9xY2LciqyfmMDu23dt4c1snIC4cqTSM7f5Mpl+e6/YoEQXWumo3YPDjhFDrRSctZCa
	fs+KcraGXKKte6sGM8jYuJT51GsgnmQ4Llwa5v3yXrvJfuyDaHpz68qfxxGsLkukGsorCM0wCAm
	4HKd58bgf5l2BzQE+l4uCWI9zy1BNop8PUEBlCvyBguguFHJC0BQiZ5PAVfPurE1mbCDqmJA8B9
	xesFaxNxYMWXDj5cQu9E5retKlRt9W+89ywPkm5nhsoA5EG8w0L6xgmFBgjx7/JtCVOLQYctFmR
	m4+jykhADFzVI+itrIgrse24ePELXPPuaV4h6wX+0HCyhfdvydu6brVgEnKohuLM26qY/Jctpir
	PShtrdSq5HUb4pD7mc=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
