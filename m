Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862788;
	b=4IKnRfLMCpGCPaQzMTKYLn4cSW6+OQSQeLx5jc5fxTEwqj+pAsTNq/gJbn5xRBx1cCI3
	 w8EMaXZIMzAOaWbDqjoiYAs3VPnR75ggx5UHtxtku3+jNRohl51uA0Fln1+DE/Gibe8G+
	 iK1s3q9BftVh1WaP0LZ+5Q7MkJDrk81c/U4OFxkBZ3F2tyFxtZAfh7lkbapmA4PhHzZD3
	 +nAx7yybwAfu9AqxV7mKEpWvGMUb9ShDM61C7tf854yHJpIwGr9noC6nh4dju5+5RN9IP
	 n2XI3epCPt6mJOHGN6nKvzjN2lM1p6+RnMWJ8yxa2RnVms+gEBkvNJnZAkfYxC5zCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
	b=cbuINM6hLbPAtc2/umHptcKxi6Nkap3ImKKErXJCEXH0o8x4DHnJyxqvMrfegWRiTThW
	 GPcsSLKz35VMjJ7H/cgP8UmgDOF8mM1iBrNYO0ws2yQaeBM4QGe1cTXW2z+zfDbMaR8Po
	 P0a0+Kz38JjbdIrCNL5EYrqZdbROrFu51sEsw3wHN3btZn+UmIQvkgdZFCBOM11SyMLQy
	 j+KK6H6c9Uio7/COdI6rEsVkysHooTC/pT16UTOZureWy+l1BEx4AtKWyfCNVFEFN25iq
	 zykV6lvH7rzLCUFjUSAaGCvni2AdHTohsldabTIuosHhszQD/tiYoYHXadQE8XP2wpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmKUim8I;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E834606A695
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E834606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmKUim8I
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b724a664ebso14645247b3.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862787; x=1797467587; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=YmKUim8I+vm/UBGwsOQDtUXUypZT/EgzDIizTy+fLbU9RAOpsqYXaHXNX/Wfu8p6u4
         96J1bAryT6/qRKi5GPZeR96GzN1UOjM9ZX8RFNIa/h2WBAJ3gkd0f0r+2p28EMb2rsEw
         TYWYt+UGtwxEe7/+DkUjrFGcSak9XzillRgfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862787; x=1797467587;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=moeR/oNkt+b7jM9eLYqKevfdWpcgW6Xse9LVSMMmw4ONC4yxyZxHkrcyVKN4/A5G5V
         hknyNG3OHu3UtxbQIDgigg9pBLLNy6OfZ6tpfB1Fjx2Hg0qK+nE09nGctoKG74RBCc2B
         8HrrHVc6AK1mQYbsc8PusANjrRKtVLUIYSIVVYoihNqjAIGZJLPveccIOBC0MQh8r+Z9
         bTlQHDJAQb22ONuWo1R1fLMoihnNbXilc07L5bGo6hmO6WjDOVTCJl1DOeX4p3JN/512
         ymNrqRfhN+LeCMXRjTlNsjiZTqx8OpKYuEQ4+9btaXPlhInbZrXMIV7XRnRnvCb58awA
         AH9Q==
X-Forwarded-Encrypted: i=1; AL+hErFct+RY/DnC4Mq8giLuRaXLlp34g+lzN4rnPQAN3c+OxqALgjTSsqbVIgb5I1J1Dw2bka9DybZZZG69FHuZgQF2S1Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qPMSVAZtHiGmAnAkStrB4IGEgxWEzSCeW3mqaq64G9C25S2mA
	jHm1Dhzt4/WhEcZH0B1BgtqG1ZO30lJLMRNcx4qMFWQS9dftHF3aLjsf0b6LeWXXd5A=
X-Gm-Gg: AZFdTZfc5vouMpkWQUBeONQwmOYPMHQ/j1v7rvWtMQGQqjkkhLqlsvmyDeTIXg8GphU
	+tcACGaNB8HtOrXKHATkBMGn4NM9ibH65BK4S2MwtjlNqebYONQWy28J5AUMB+7lckGZRaBA0xw
	WRKrPUBCO31m6sqF7dy5z2aTurU/2yp+ffuk0aFvqLvRSLmsDcjPI4lYQnyMCcMPkZT3n8MTjG0
	DI6nguEVsYblHMm8o2yplanP/dL06yVfbuLQws3dv2C8T0cKHsqu03lhda65+pBdpswbwqrDeK7
	T5kIu2etASZfKC/MpdP53fllCrCYOFk6meaS9J6I+Wf6wtsJCJJdAKS6IgMh75PINdZK4j2O2Nk
	JiCabXHEgBbKqKeCzDdGEdcRLajjj5qtYEVVE1lgZH58zio5QrMRm00bEAn/9puql6IGv4q2QHu
	6nPwsEsOpi8+Xx4JoQVOdXUsvu3Stel2QFW9SPR9rFVlSiL9qpgmkrmmI2V14qgKrbfxy6XPr2K
	n2k8HwxW3asfnMtb8Yf3P2KXTLMOlebhwS9cnhyOCQGJTGjsIMfBy90SAfEXYGvNyl4vxhiWiTu
	/0w1llIf9GL+5f2FWmcyr5O2mmTBBd5FfQIJLC7fRKpDWVaY3R6dKbhB4KFTFpVd8ZHkQD0S07k
	JZvHIE42tslqUkJjD3PFvfKL/H1k/iHouknXT/2rxV0x0Weskw03/XhCJkQrEpZKQt1h+vaG7+C
	7bGCHFgTtU/NECgcS3dc9p438fvYJAIPLzYHt0AWWpKnlHJjculSLgObbeyxRdNWzqFNuZIbHzH
	Ppu7Jl7jBoimvz9fZw=
X-Received: by 2002:a05:690e:12c1:b0:67d:ac2c:4002 with SMTP id 956f58d0204a3-6802da8cbc1mr1610083d50.52.1796862787383;
        Wed, 09 Dec 2026 16:33:07 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm17441167b3.36.2026.12.09.16.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:06 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:04 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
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
 linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
In-Reply-To: <sashiko-outbox-257990@kernel.org>
References: <cover.1796692823.git.chris@chrisdown.name>
 <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
 <sashiko-outbox-257990@kernel.org>
Message-ID: <axnzQEhZXRQkQPEF@chrisdown.name>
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

sashiko-bot@kernel.org writes:
>As reported by Lorenzo Stoakes (ARM) on v1 [1], should
>config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Yes, that's still planned. It's left out of this version to keep the
series down to the core (as the v3 changelog says), and will follow
separately. The same goes for the identical comment on patch 4.

Cheers,
Chris
