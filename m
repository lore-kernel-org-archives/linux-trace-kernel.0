Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=TzL9wTxlCo5jtaBGpN+aPvIKsWHeO8SaqrLfrsbC/ub+Bt93lSmnzyIV7eGA9X20L/Nr
	 u2A+L2sUsOuK5nByIvDwTjw3iyi9ps8wSUkbSxmOLQReMW5urJZgfAJq8EWL6w2c6/l+S
	 ZQNhZdnbwzb9XN2lwj222mOzb8v+GoKzbjCEFz6NL6EKjIpmqtVOErFWh+ECm7sMHvBNM
	 JofcypqDUPu1Xh+NgX6uyYwkl+Z74xp5wZi+O7wQGDHaQF+CEEgu4IddLMHnHSXljsuKf
	 LadgZcst6Q3MHswusmG9THN3idOnGFnECuB4+6c9a8OaetPTrztxF39sXtqOMdzyhnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=JgC2vqjBmVY/UJRduePCFf1adZ/XoGdCftN+L7ZkqGc0jJccJGc7WAaVqyLGAeeIEB4/
	 N7q5xji8EFTEzjXUE7+hkqdbzZilNaA80ShM+vMIY4pU12khXp7Mx0YlTi8Ii72Zgh6qO
	 IzK+95WfLhcYRxuJHnUjC4HrjcR6YR28MxulGeZHxu9jUeHO1LQ4KjzlA13QSGUamAw6W
	 2ZbXrcqMCsxFJkafeVdk1jSKXgcItlJfQ4vKDHMCM/T7yWpCUMry6uUTE0mUZUIiBhsPN
	 2Kagy/IS3E9RE2fkH6jlzq8CDmI5mTQUtTP4jinZJQsbHbYADPfoccD7u4zVzH5h9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9DD606A33E
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9DD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so624994f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=w0lChU5ny5M8Uh16sXqSJnw1P+lYPNtuszNTKiBVhSPprHS3vlJLfEOoCEmPZNfuTA
         tw9Ko7/CaAP7QxRVRbsTidgvp55k7zgxpo5vcgONw63CD71fA2ryLOCzNUd2fwIYtmKD
         Rf/YoGXzMprU9yGHLRd5xeIIkcYqZA/Mfg96I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=fHtOAR9WcIqGe3XOZgem8+gi7phVv7Qp3b30bm0P565h9xdtvYFjJX8wAcGiRiNwtY
         dslIlHo6yx/qyGRIeK0oE6Ud6jQYZ7jpaFPqU/u11RzKcDljJ09tE9/lSVU5b5B5PQ1y
         Rr6aTXX67Ifo0WY5gk3OfCyt+/3cLudjRin6/o6MqX9EbiUEt3siDQ+ti3w7ubUQAsP6
         h8cVPEvwKKGXC/RuD6PI1gDg2NLQ1NQZeSbsQA+SVrDXNJqXUcQs85ufRWTGa0mZ/msb
         OCljjSAjiSKy+NDe/gop9jr2S10yTUjN+IzmHZSUG5ykBBT4jy8AFoRYm9dLkPhZrImk
         2FOg==
X-Forwarded-Encrypted: i=1; AL+hErFKko5sGFxTQ6WU36WslKOwf0Zl3NMKKWeiip7z/p/E1rXkBR65aZEpiWAIHk/NqDq7y2EGDQwvlRqVhzpXodcBYC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkKk3YAO6qNxQ/3RexuRG8KfAFo3Joo6tfyN2LqRN+sJvE81+P
	IrIofyI2VPGdbdOEZ4JsjitTXYI5XPDN0QR7m1GBxc0SbnRF9ujr89+1Xj4qC2TeIvg=
X-Gm-Gg: AZFdTZdhyAsdWKgp2XKfLftoqlvFMoYb4zX7c2/DXE9RxSiX5+m8nGa3yYblLZHYpXS
	wPS8Fa+aQLzEIX7I+0LH8KzCYR3/KSZo1fcZlSlfrX9Op+8bIM0+Nn0PArv9k2uql/w5tUDuUhW
	qgu/YIlskjeUD12VGQ3LSrainWgfo3yWGt61VBK6ybeGfjGzcfK+V11sU72AZABc2aMj1b0lREx
	IlFA7kUfolLLZY0QouYPxzEl6IHU8Gffug0bsHwjUKbDWbp1pJ/feWzhDdyQLg7ZogqekWSOvOW
	gRarY6UM6deLk0a0XQ2x0BOqGUlWh9eBqA0W14ig1jt4YSjEPqVi1SMEgOwJPzUV1pkWbdumshX
	IJ7Po7aKO8pBE5cXNVUxRPsxmBm/LRh4hmIHO8IHfYfg4cEuROxGFAey2cNiPzPnTjg0wGgIiYh
	P4vvvXVFuDBUm8pgyUP3CDOQgKB0aEkFUkNePy3Eygz7DFZCZq4fyoQY7Y4G9sM1JuMPtB1AYva
	qL6FQhq4Lvo+GzRZLs/cTa2rMNHC2eFvtyUP3D9Fvuf1HX3gb8xcxMmlNee/7k2J46C4xJzumPd
	v0xviHtdjsah9476Ekzr7ViR8Ka+Cn1Pd8YqLrmiVGxNvwkdVIXEVOv5XgDmdTauwTq0itveZ+I
	J9/WJY1OPGie0jeNSHYOSysx0sBNx08S2XVgHWoqxe+CGicIEbM1+21i5mVF57IIu4gKJ2p0TkZ
	IGcWRU5NJaZ2KzGcaEkMFH8UgJWC2Uf4201bETrocXifwDdEGVBPher7YW6ZOO7vonw18qebjS7
	6Hy5xnofvufCIdDPFDy5GFVNUvBv3d9+1PcUNV+VcUukbUIpYMuRW9xhbotmGFk
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
