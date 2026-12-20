Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782780;
	b=FGOscGRQYq385396SmajuPQzWLCgTGMnLB6yTX2dW9P0XvFFidsTlaB3YDXuXdUClqFI
	 A4ZNYS4Aoh9kO9u6JU4j+jRQCO8HOFRxJfxGo0Pm27xWnH/lR7+h26VUD+olfB6mH9gd0
	 rVrMdOtBBgd4agGinYMbLtDFp3aiXswzTVCXmOpLhCtMYIXobvKF4Q55MlUA1QlH8uZJA
	 tCkvdCImtU4IQklZ1hF3biwqGj63R/OUzAs5E0/pQYEZy2mnFmwflHLTfXFek4zZnqjHW
	 TZMn51M3Vh+aV3lnJh0KF/xZPendZmiohHCD0bOB+ehpFPFOaQ9L6ahBLcqGDwvfz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=3lfZxoT972UVxL0VpQuAePHHKs421MxKoljVR8M7nxbbVhRRMEKJ/f2GiTSvk4TglFEb
	 qCC28S5lQKx6qrlxwSLkxpaUchR4T/bu23NCZSsyVjAv1UwoYim22iC5pv6xMqCwBF6Sn
	 wAh6MY/D2hfgQdkdrtstgw/fjmNdLATGv7M+dMSTU+P5dx8XHsb5lQQ5PncqUG6W04uoC
	 tmLk1teBg9WIFRHT2t8KwJ3riSHRB+SGMhHOif0nQQQEogyHYnaOkMKujnS6FqZ7jsNbp
	 GL8s+sjtSxCxWx7pz+aGekd/nfru77qz5YDWuBo0s2vZLoMiued/UQ+XQe3MDTlP23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A179F606A682
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A179F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so30755425e9.2
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=en8Wwtr3hJGFsj5RIoWTwy1ALOac6LHgPrf1l1U5Swyasp3PmmYK5VhuwJzc0btsSy
         GBTMjC8Y23Iwlcymoin4TkEN+uG0yyqXDQMwn2dlxpyKFCOgqbLfccm0s9W60DcKWm8E
         ZB0HbrRAM/Uuw7hu7hlmeoZcZDoy7tWoR1p6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=u5GAgsXxdajjYNC5qjCLpqESh2Wyyn3YqYG3+VFt7cU65xqKMJF2tPwkeAyF85F+eJ
         KjmwwkOmLoqJ0x/cr1FkIV1d6thfyC+YKqmgY2pJtpHKlpUGB+hQDqYV/HSwY3PGFrG4
         lRXQUt1OpJ7s67vm3UawFDej1QVUdlJNIlnzOCP1CjMBgfSAW4tDrdYLiI1DXYYyVPKL
         WfMRhZ4vH2oUtTcqGmJmNyPYqG9Ou9tu//qywINW4xt4cPUn4f7et1qGYySciPE85B+d
         uT8Ry3qhsQK4XSSnfpZimb2ACep87OpsvZcLKHvqEUPc3U31ajxoLB3Wqh4cBMhbJssZ
         RyXg==
X-Forwarded-Encrypted: i=1; AL+hErEbfXYG1Npt0wzAQCeSEp7uIHmyzfB8+WYzk5P1B8bke3V7R3tGn5NuL7bx/fT/VXlXFR5SAaUtxCHEadmGu7QZ9jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkVzb+o+gIpdbhVKAv+2mQgz2x0pkC01D4ss8tqyyTuAxhXpDG
	8WPiEZDYjFpaB1kn/eXXaQc2Md0buDLFcN6X1m17AkVq37yiGRy/KbFNydZWaIncuQ8=
X-Gm-Gg: AZFdTZf+BIHCfvwlfVnMNDXdac8c7/OahbI7O4FgPuw+6TEWXjdrZ4buYDWquuKSd2Q
	t7zt+hriXx+18VDEDKngKALzvB9/E5NAvYiSI0t4Vyuf5VYeIdoczrgd8Hggq1jHJgGzdRxE9AS
	XkvAuK8c5CfFsaSvt0xd4YESdrwPK1B4VosFlttUk1212iP5ZKGqoEg+gf9e/cVpDM5nKY8ZzMj
	I+TLcf5i6N2WMPX5mofSmWt2E20lsHX/jeuRWd0H1zX+NAeYW7j8bMTXig4/re9AsSab+giQgFT
	/Gjw2dGptO8kdoaRX32np//ChwEIRFu01c8vDjjdN1FasU8/o+RR2wyZHmqD9+1yckHK21vcKiR
	rB1+qMWvJv4SB8P4jkGzAfgut9Hs4kuN9rA3c58iFLOfJgqB0uXBP0lARIYecBayhGWMO3BSapl
	xKr+KgkNW4yJm+1iZhDkXkInUeMKn/pGnRKThLX31j6mO6a5oltCSlQJ1R73rM/yHAGGv8WDX5V
	bV4+cZYMb4/ucUFZl6r6JKt1yYbJoHFwXVNYHaHjtTHAG81dvepH5nKwPLpjoc5YBMVCANzqQC6
	pKfrFUNtRJe/coUrdjVGbfsTqjGuL85XZpmhWfPVfaePsUXAAZFbFWuxRyFwbACQWKX90bOXgrx
	BT6XXK1AF3/DrT4PxCQd10dscvyimVN/3K7u0KfydHo4GDLpWnpMHcbv8maUFI7lyManIEYQDQv
	95M5ChDIyMLW47/yRgVqIhQuxMnW0eloOXsg0HHQjT7klK54w/k1HsUpR2E2pxi8P7o7elhzq8w
	Me7Twk8y8VvHNHEbaXLbW5RTOk8XjNiG31eMwM+nudoB1To/yjaLIIXY8IKK/Ny
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris
