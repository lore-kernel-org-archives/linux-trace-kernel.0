Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782786;
	b=VNtvHEBmP7MQmC3WKVG+xPxrMOGcg4OdRmqlVUnz9/td9ogip0KvF3mdF/zUM3Ysxa4a
	 rjJDQuSpEBKIzVb9sjiMcx7+OYZ2rZbY2X6+yHGQnxT/qIBdkeVx0skUQIMgcknhDFXdK
	 yALRmBt0b2EixkZw9BybWF6XCagtDX2cOYl+AVbknVjLXb4cXge5hJcAsQw6CBwJPCnZt
	 tdIIbLIykfEs9yQR6Hf0a1qYxEk3U0EEvn72e+qAVyOlkKkunXwEZLkTBLwI+q9I1x4os
	 4jvEMOzPA36m7X26c0qjaMzarpPPK63lBaLX1uoP5pPwgznhKs2ujop3kD3qEZQnqJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=KaFdbfIhL2ENYmFgM2t1ZTjW7e8bI+x6S7S+AUigIQ1S8ddkXszyju2O2dTbGVvwzR7N
	 +m40TlRMysxbjechAzCS62FJYLUqmXUKqiIf4rIbGc4q5ec4vli3iLL9pLEvY5cZ1dgD0
	 mio1rCThWvQIDP8Wb/7k3dAZMOCCPI6G/aAs7Mc9ObcmemuuQPwpkSVLz5BmZ3/DQDZwa
	 DBow4qM7bF3gzuYrpnc/3hXIsAxjB0wbqURnEpS7AuZg9oMAIm/iq1+NonYxgZIyzoxUa
	 tTQ8+NGPS5DE2O8VoUWOoTDJPJSjcUyOQVfM4vWslptTa/wvvM2c+MQGRVhbu1RRNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E37606A336
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E37606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so30142435e9.3
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=RFrL0ESeHP7sMYupKvtOc3y0ICr97F40iVHvM48pPFfqjkM2BDdcPyUjftW5Gd5oh3
         N+1Qo52qn/iGxd/oU9xQRvIi+uvwTOaSv6iUJcPH2wi61Hf01S95hM+q1GS1k/h5gqnk
         77MQ8SUOsgIvOIp+KtlHsDfS62o5j+5bzVMQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=Z2F+BuSeWnryJ/7tmQdnbXtxepZz2bsD+FuJAS0d74m/MTTNPF021OlAvZp9gkK4BD
         CohAZJy/5YUWQ8DrH/KhVFewigSEkA58wPkahLOY6M2nxSxJG1Hlrr9ftkkqY20JY2W9
         6Zsmc6hqHUQWB6BVsiP/5CnosbI4Aj7ps+qDqBOleZaC5RZ/06hul2OsxCFuj4l5Vvx1
         /0QwRI7yPYOUyte0LgelsUEq8SoaJIxbpd4dr5LXOcZTLYQH+If1fqFLSE8GZL6s0qbW
         pH1AOrqYyDNLlq/O+x3Ow1qTjEZv0BwE1JN5Y8EBTuzbw+hq9GIzFmSzjLF0tZ9kh0bS
         Rzvg==
X-Forwarded-Encrypted: i=1; AL+hErEbuzJtlE1+Z3dtZTCCLCazxOeyELGdetqbeVCkhRoD4AacsiJSj4Ug/1KS+UcFsHSXF5iANuI76hJubHMhiA7xsBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp18ikFcvwK528DD7BKRtIzaOdBkAMu99eE9RKtDs6/ytnBkin
	dAiqYJxuRuhEaz5Oi93U07YlM7vj3cIyjW1lWfBi2LaST2ywBnhCBx6h5eez822rvTE=
X-Gm-Gg: AZFdTZdWvHsi7twK1lxeGREOPM7Q8S0t2njAEUzioD3tIJx9BAij2yqVaNsBlgvCFPE
	hvldgFlLM7rngDJLBWuthCpTVxc+E4t7KlVdCcnN3gsHvN4/1vbTNOkvDi5dg9XoxLEOTPYaOBJ
	aJMitPIgBHINPsRFFUrNSCbo+2OX9qWW695+nkYaRRIDubv+XXljZoBIzN4VQ69yaa0Lf8+vZte
	/2OHFRyrhoLf3/knFMn3Jd5eIS5fJ+DraEw0n1JE++wq4nM3U5Hj8b1cdMstl82o1fn7E06vQLl
	szKQyYudg4NdWj+GcD40bSGfzu7ds6V8ZAKroaVfGJRoW1zYJ526fX3bYrO5jDPoU+xbRN7KX+4
	nvXBz2OTjcTBlGJlTkfTyXzDTliUnR7S5X24wvU9kJA1odcw/akiu5SqW3h1EuDoXgUzjozhH/L
	jV/niKQnQw+bfx+//MSkvuHIK3795ve/oiWf0ybkV/D1QzBBO47k+JRshr4xHomrVtMmtolEa8G
	PtIBPLAISuv1Pqjm9FUNVk9MwpnW9ydrOyCZpZl1irJ+Z/AuPnCfYbprKY03UwK2EKNFEgyRMKz
	QW56SdLOR3pMskmXt23tX05Q98geuLiC8OgvAX1tSm14vw959uV2L7oHc6VHeC6LJO0KiFCevTn
	8A3QWPI02Wq3uKDiKAye7ANknfxiEYH1lpfiAErQW7vsn0OIOloyrWzv+H4e9daVx33aqBQCbQ+
	ed4ODUINoQLj4gwe9I57/aeko7/OFiSIHfnUhX4zybZ02gXiHSuWFLPs/J92VqomGLiVlHZ85hA
	sSHLfwMpGI/Of8E/a0y4f9BWmuWU8xWbOBZuy24Z4U=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
