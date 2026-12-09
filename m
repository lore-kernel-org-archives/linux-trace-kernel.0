Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854808;
	b=1PZmzWhpKwgKJ/jI42u/q33IhH086ovvUy3iig6PewQKh/Cef2Rh0JWqcly7GOSGk2Oz
	 aZG8G6q0dSIXSuGYh4tYVpru99CuDGdsLjS6jXVRKYkYakTIDSK0dHv+aXmh65exqt/oZ
	 p8bF87Q7Ze5165Lb3ktkHBcFPyD+vE1hiDlqaD5P74+akUbjhqEgWJahCzD/nS8stHMc9
	 rMQ4C3dSSpLLvCG5WLXzOdYufPYMQcqLhMsqkapJ5Ln2U87RNMDcSI5+BSWiylmElvmDu
	 5FkJEqJeU43PoB1ZShq2Gv/p8T5PMYgQpdTkv7Hv2HS3GBgafkP/bm4563H3AdMRtlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=sAQTVQDAb02rWJIXTtqF0y/aB1KZi5Aq802jD0v5UfDTt8bYAGSV84/M4uv7BqTQFp/X
	 4arsVVylnmSqomP6cT81DqLxLZs1OlEd+54PAI9Xdvi6L9DTBAbuBEXMz332c0iVpKxAi
	 16rSXwmJD17xI/PR3AoaGvxFVPMAF2/8gWTVhJBnhtxuXvLjluWhzRrrsNfvYui5wFynY
	 YP6XSy24aolw+Az3omuLuVD8W9bXjM27MoHkf86kd4AYx7MQ/DwCi/f6TzLYmEdNmE1fr
	 uFtS+/58wLgJTa4qndnWAmMN5XajUBqmTT7Dp7XMm8KuLIV5rl0rgmZEIr/HuUpPM+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 160F8606A32E
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 160F8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1212669f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=x6H214zNKet77Zny0ptVMf1yRf/2rJ1TYO9dsc6eiUWbGltW0p3XWJkuTA3LmtMPXf
         FDz20R8PBJ+ay/E5CnwvzXLo9DtRBIe1SZI/z5Te7jh1OHbuCqnMGKNjtRt13qAHeRyo
         wpIA7eayUFQdqXxoeTg5uQv4MHcMdCGFKEnMpX0SscT0HDvUoAmnNtPv2RGofLfhtxgv
         +MaLttq4ysreX6HUr1AI2QXO/mMh5O3mh9VjyahN9+aoAntYZiH8WIvq5GiXel2laNV0
         D3ixXgBs/1wGq+KA9dINncH4fS/vUx0leb8/Oa/+Hc5fTAWqOwzP22Fmu7s5kf8zknnz
         HbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=RhV9RYifrGC9m2WS2ZkuZ3GVOvU+YjuLptqoCG0emZpse0dlSExPq0FTs2cIwrigKx
         jxH0S+4kSBeCMuVIYLHXo/2BpmnRDekYthRXdRn6kMTmwJqkXZyxMk5AFHM5fysTx8JI
         jwiIFvitYjkn153sX6n5xzRyL+ptPhWzBpE+/iUbvSI6cpfaH/cq66oLerllTC+da+qE
         yHwaqDQNC6Zh8hSx6TsDTW152bg5NHiohCGrKbp7+Wg9aS3mKwjQfvsllwgZeU16d169
         U/Pqa/eBEYNHa0P6opUEJiB+b+vHR7k/u4x4w1q8uueVIvc4LJDd5cj71tQgeKqMtlDh
         PbmA==
X-Forwarded-Encrypted: i=1; AL+hErE+uYsspogELDNIXS0SRe6xgbpL17Z0dtC6ZvpYBqLvKJP4FHngScqizMsiJOxJQKfZjVqYqw8rmfIS20MZsMe+cN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuwaCjdhWhtAjRmmxybscbe8NTNy5tFuEVAHXuo1Mt5sXqZRwT
	CwmgQuSoyFkvd+KgAccGw9IMgqESFSSLCCMcis5lvq3m0c/70AcF7e8E
X-Gm-Gg: AZFdTZdBhLIUyZBhTRT9Yw8RQeftm5mCC6fLQAYsiuoPA0q0Ibo7r4jRH473YlpMrM3
	xqKDzHaM/ycPfrLY0z4yKObDGGJ1r0ZpiMjHjTwepcaEup9q50nSJPhfcOpEYZ2fFNSvrNAAKBZ
	YJWlqE4zE4ygcUx7aPzAept1Wqrw3Yb8RgTGkXe9EsNdzm7D6pJyfHWqtrGa+XgUkSogrVieIhj
	UM7NUoVEQjuti1h0KGiwGGPYvpLg+vzv3MMw4rfDrB1C66AbVutEKHmmJBoHQ9HdxJruktcH3+t
	DbFWokEsp6nXJwPJM35lTSTum8IJBiNXfSVOpxNKA7FLkjPF+n/lLBZMXoCE9abxF7EEjCXZmv9
	Wp8Ttt9202tCnSLnPXOuX6MeUDb653eNESGZ2/8KDXDOO36uPkIQpFuuLmaGO4MxsUfTjhYcq1D
	YC6wmYoR4RsANEjvMU2KjLMiwGg5EcHLWTLl9WXh9wfgvdN9z1Bsxg6gV6F7BTJrF/pmk42X1B5
	825Vtix6JhKCBb9FSOBTy+/JqnFjY6RnCybFCb/hxUkySjbCvoO8VjvEuBOTBJ5VwJrU8Hm+l9g
	vtShMy0o4P8pHzo=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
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
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 
