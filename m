Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=2eV/tJb6EyXzwgRYnppNPY896N/i7PQPWVqD//H0euzUno7R6nBqGfg2Rmo9AmF9voYd
	 6yAR/Cm05teQrzWVxX8/gkZOfrrDvmTiSflw2jAkU8iBjZ/lP10v3oeG5u08OLMkheXYm
	 qmw5KtPJl+n4zoHpClDNlfADGWk/oP48G85wkghKZ4aMPdbKSmxRjyMULyHf0++zkT9uM
	 z3yx7vXwNrG6eop2Fq4sxPE8b1cqPvjWQxpumFTalHadAcn4KwieEqWo6m7MGZQlUBv2h
	 yUgRsIiGbDfxU0F5kIwxU/xEfZe3APrhfBWH5dMESra8gEXEYr01Hl+gW5+YvHtESPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=t0Oel6HBZ5I56f3sP13vsm1LX7oQRbW1x6N1Q6rnf3QQEw2pB5ugbmA2WeD14HMUbxwe
	 qciSf08ph1vpDuWjZYCkuspo8qVmWT6mgzcv7EFW4zMlIwcFZjsa5YJBbAva6qYOQsQ8Q
	 MJPHp8fHLZJzp8RhULM05fIbkvX59zHVaWLuPGmucO5EQE1VQs9vlN8rrdblNYXq874Vb
	 kz1lYrI+65ikAfx9wbgIfE1z7y+ur6KOwhHCCmYBEguwkOBxz4IG3YpXPii0UosUiy9ya
	 fmak2l04dzLDcbzOIF5g+HoYQF0KW/eQkYWQqL2ZI7fOsWQkAtDoWiVN8ImRJJeNwog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C46606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b10d24345dso13753477b3.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=gGhz7cH74RGO9IIu9qT9DDLYInq1Lz9ISFkDhPHzz91YfPRISX4ctsThrv62lK5xvx
         Itee9jgZuEYBaz6jtXVoPByo7AAq8hOdD/Kdp4ckZrwJhQ1wZ/kPII5ByoWmjgAkNgf9
         EktEFe6bPji/S1dfScPF03VwW3AokACugLf/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=HHE+zmyoJ4JO7Nmb8QXNKWP5bOgXvd1huMktcJYk0g1KJSPrd6DHXUlyuGR7OnmCvC
         jeEImBC5PokPbunVrds9DdColHe4cypOL4RP+kW2gRyh9OTGKv9QOVaM+P7CzXHM67Qr
         H/lBGZzM2ENYKN8TFYHViymP0nxEJ5MoP1I1wOWFqgVFeV3ZiA5974mlDEsTe+t003Yn
         bEGP0F5Fw1HIaQbR2MCJly5P4ItuGm4R4LmAmst4KpcUdx/cCfrqGQBJrz1BADZXO68E
         SQ7/RO0uMZYlRkjgUOMrz7k8J/GazSHIg7nivTWtiKZD938KbYdumcS0kkzk0xOqglQb
         lSFA==
X-Forwarded-Encrypted: i=1; AL+hErEHW0kLXQN/cZ9D/kYcpCaY2maXUhCCPb24hDOCTaUd/JqURjEVfVF+j2WRKsf+IdsD0y8RxDHWDT0RRflPzY3iL5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xCeAIz1yONOcoUOiJVrbl+oWZfRSITJG1XRA3K6uOeH1IDI01
	iIdesgEjAN95IIxe1VGj7ZNM0RMDXzF6ZsAbBoTd7KY/oIDYk5vvpsDaJuXxqAO3A5w=
X-Gm-Gg: AZFdTZc+DhHpGFLE75AlcXeZokksCjijnB46fOYSDZedUyiDV2yYpmR3acKqA24yp3q
	45ERvOoeBkjS2XWL21glKioqFgf5FAwdci1pfX1TuHbFjNoKD7a+mJYVSSXh+AxQJ+Mt13ExJKV
	QwL3IjWDueui9mLo+dCF5AhBOuByKULEiV6OkFV8CzvjzHqgu6KsJcBJnAiM6ikUj9jw5/LdBWX
	BVLnTjjqRjlTjV4H47wZiVYroCZvOI1AYePXmnPtJq2RfyDzCp5VDcIjFQvK/K35BfsRtXI1X+4
	PEsqPQbBt8vUsqiEJnaSNpUqyjfcwBoiakZqBs8NRjbY6aNl3aN8cwiym7pRCuFWNCT196EYWvT
	Qy6JoZB8Wb/Qc28fmZ/n5k6txt2AbJuPHp1OmKpa4WTGusEupQOwrHtTz+GaYhe2rOKKmfg7u+v
	n2gxns4JctlSbMnFSnlFPpiHfHfGlgYkR2EC0hBJYykCU3q2Myev4DVtAn9iH7YgKSqkfTk5Tvs
	iaovOENVwHr8HTc6wIBNRG1NMEs9TLogrVGibThRaNDiH/cQ8lwcRvbLJg26VSIy5rFjZ8VEF8P
	bes/DgKmgtYcHUUSmB4Zrahj7BNVo2/IQANdC84Ksq2OfhdxPeQhVn67yCfKYDC6hlNXD4bXZ8u
	cUBqM7GkUZ6/o8B4Lm3RVCQsNq21fBMTp2/E7IRLwdUEYB9WxPEvaKPWjEa8+1YCx/TaF2lzZ2G
	OrnP82gda8jeWb7DqxjAUUC2F+0gsnT1C/ccmDjwnm7MmaSRc8khkIq2n5hJexfKPRom8GQsORO
	rDFbq3JFxvNrJR941j1
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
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
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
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

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
