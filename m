Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=PM2WTYg3Bdt3jyAHhjvOGKfjGfuPOqmCsQo+cbRCagGDEmuXsnOQaSFm/4DXzD5GaRqV
	 z4gd2r9tGwYW3cDB289LX8s+faHX7CguCSyml+q7OkGEeZWPZGrM7/i0w20ZxnQoj0Va6
	 Xud2OUZFv3yhR1H3EliGyAxI6hFlj3j8W2YYNwRgrLAmhTpXgHRBX0d1YBhXI5rh1Mo7c
	 MHxJsTVYE2U31WeVYpLPskzjU6RfjlNbeTQOcHk5U6RpG7A1JPViASQkY8uUATwzGvofp
	 yfM/EDWFPV6g63CTk6Mo7QUqwZUjshGuZFJeNx/8U9UJ+6aQomj/bey2AWwrnGW24tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=ejPWE2+oHixyDdcg7cZTzhuC6DwMtzKqTOgZyw+puxEIcr/QXqPTGabbnevEZUCa39jI
	 DRiY+GrxyoMu2zMa2J2gxpalAvKN6jnyC9T2pcJXbFp5/+4rPwOzMHnYsO42B1VC8nAkx
	 PFN1b1LnWUvMP203WWLH8h1MXFiQz7b9Ck7rDLBRxUydWd6wfEVnBm4eZsFCbfx/we1my
	 1SsF71rE9jeYURY1pEsGqtDXKv0I064BQt4T6HkhqA0ViY+fHG/NrU+Do0F0raR+B6lp6
	 xc+YCvn262WWi46SBBhMuZAZqEmkG8wtN4TZX6fR3E4qUHRJ945mEPgfWDd8lHKCeFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="HJ3/uIiW";
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B17606A323
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B17606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HJ3/uIiW
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-675617e81f9so14674793d50.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HJ3/uIiW8Hm3AGWD5Wa8iM6y70SDU0U2nf7AF2XP5fE327AOZHzwvCOWyEjuXgL7qA
         +/9xeQzqfyMPv+3+/etbT/q0swasoQnviNh7+8cwbXi+XQLHzQt5Dt7uWQK+5Oe3WiSg
         QrV5cFDDE2ZxbiZEwwy8hORuZ78//UkVw8WZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=V7hDlNKGSH9Ou2lDWwpI7e8Tww/jpCAFVFwoSbSyVW9B1U7qZN+xt2FIN5rynuOWo0
         HInse/gIhyUWg2M1YXK0+dHJSNa2f1s7XqeCLxxsyCj3bX/bXiBiTU8kMIzIn2H+3pWN
         +gtC8kFQejuCQPEUhoV6kLkS77mYJGBLLFfwcxGJDvXlNdfI0pJPI56vh7yQbf2mr6np
         d2GSHVoPp5WNUXE9MMzNWe8qhrKUjw7jGg9EgYQ0Ve+99vo1GB96PCAksLFnoEShfUQR
         47O54gjWbgUNakk5PKPMThtKH23KWULd5WMhaovcbr8hxt7Od2y9Ws7GvkDW1GKCd4fF
         nnxQ==
X-Forwarded-Encrypted: i=1; AL+hErGDn9e9yuDRn6YIn3wiN89ED6QdeSjgeHRdebMvIrVzG3UBFVlX47Mrc7fon309SSkAec0jo5aeweFdleHGItRF0Do=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MOhGUdYbORVCMUfssSBl/MLsOhFlre8jJk/YLt0qcC+l3Maqr
	CcxMoH71QoFSBoKyGWkYgihdltKCohI43QflFDyi7Cq8iaXPVjky1bXquZZZVR9kkig=
X-Gm-Gg: AZFdTZd0BIIz60kdKkvVOJIhpOxc+gU4yJFekgrP7Vn/DNmCzmQLrHr991MtDGsA8w1
	e5p49KU/kKbfC7yE1lp2dSFM1RHgZzg44+o2XkJMc3XLmlkBr8WSUisyhOrOqe7EnW9VJH4Kc6d
	efb6aNGzeLaPGl7lPONdun50Ry9GtGfe0klj92l6T3wQ+IuvkEWT1YqitbEhGlgzWwR08JomuMU
	4Xss5rMkm55TVfqEf/SEeOjvh2TZ8mO+RHU50VG39p2McSlWP6bph4ckuNZMuz+laS8IoKxAACu
	8ztEEtL9v1jG5hkP12qPEpVUR+FeDHSqcRAkAkBn3Ql0Gk0fOVSra0jhyZZdUWNyR6IlJwq5MmJ
	UqnfBHdUpi+tRDZUaWs7In1g3AzqGh1CmhFy/6i6JY3IHjPGgYH3AtykIZjjgPLscY6z7Km13Pb
	FvohxtV3WQ3ih06r9HWC/XSs8WxwvKLeQj2VAdNUeRWGoIwXt/6GJ8RvMCYPlMpToTcbq2e+2Gj
	N4LiyorQdvGGEL4O0u3IYSGETVsMvpLNPfuAtQY2bnlI0QdWdR5lEwZbYLZoHNt2p5Y2tYOmgpV
	NEUdkoSiBfWMAFA6F4FsfbA2Cb7E5tdGyKNsh3WQKcfjk8tjvFEuV/liENAaNolHqllGKRihVgS
	2ofcpjXem1rxI5QrgluEnDWbZ7TpzrHtP2kp/MPWCxxFbwoWVp+aXR9paTERD4MfXCFxN6DBR/j
	Y6MAhhFF0jQVwGAUxM87sTd0hMlTw1DpIqi8z6jgKmBRtpP6ISmoN4ceibcgB/Ww7l/leV/xjJM
	jbCP6ZeGtyMRJiNQj3R8ow=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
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
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
