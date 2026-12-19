Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797690403;
	b=eZSze+r8yFrQSy9DIyd8X+pETQtIgUEqtBbmdhV2vZFyBkkkdGWqivZNTaJcuxPwC5aK
	 2T1NbVe4pyqM2ukuHDUUFOF7nQQYOh/n3fmtgdOywbroCZgPE9mS8UDBMG7sLUl8HGgPe
	 zZZhYoxI8GAtzOy0L2K8wNx/gtporaKKCo2EfZ4OMdejsKOgVAtF6NOPMW6QmE8hpczwh
	 npc3pF+xVJAFriYEgx6LQNyEn88VQu4lf5FRtMi3pAcFRcsdxkSz/HKOQI3QeFTdsNe7S
	 VAbnl2Il+pE7lHIh9VGVkvsqTzuxMuer0qKsB+N4jllMAdosrAUbRxFAstZVkOqBRyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
	b=ZNaJojd0bdNh1BT5EDzJF9NMhw3AE+rUks626i7YQnq4UsdRPW18nsmT31mozkLLtimP
	 /FcjpbJc4FUM4J0GSfHoNteDwOHc7iK0MFSZcfjcvlB1KhHAiCxbDJmFkpzrOgJVrRNqS
	 3S0/unOPCbK2yCjp1tfaVclLJ6KBzKuctLM5sr2pn+xRv4FdyTWkttdUvlo1qV2/Uzk7Z
	 s5zt3uZhO445k8ZD5102MEzB3XaDkBEDuOHthX6OAW1YA6UFpiWv2rYbSUPNC0WtU4fuZ
	 tAgtqVwcsxcB0XSMS1rs+jYBoKuxfgEkd9XZKtsmxmB/ppm1y67+pnNtwZzub0YSHeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BD3606A32F
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BD3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-48eee44b908so1787781fac.1
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=HgoFf/8xwqgLKQCGtMMUJJcfja+VhRNtBTZAgvFzzkx3zy6+iRMHjZk93iEAovqHBl
         0SKUX/oG/n6mMYzhRFiDXn+SpAi3ZMaIbuLUEzWUB6VKyrbX9NtofrrA8J9r20u07+8d
         ehPVp0ySailmWzq/NY/DCRJ54qFl6C1HVXQSW1tUZV3vMdhSC7XZyssdaB3Pdz4CEq96
         UxgjALFVWfsi1r7uaW1iV9JK0YXjjfRYsSKg8+vVVuFfmul8x4YZToXrYdKsoCKp+7vk
         12Qb+L5DBJTZWnk15T3mqZJ6eT4KtNoprk4BvJzz89uvghAoT16NA40OpGNatDsyGPmY
         WyXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=DgfdRqC+/Wp1KLbj0hHw+/NcgVKy6co6ncwLpGhZHOs=;
        b=G0BxDYL7zlVSzbSyUawOCS1/JlsWAH8NIcnCCD2pO0oHnrZTEFOQ8AObmNpncOGflx
         Ml168NSOHzAWmmlRiVAoPb2bJXY5JImhJLmD14y+abgjY6WqNSBaaZStEJk7YtA0zGtT
         408imb0wf/69mBrCHVWZgurM9AW1GsY3NO59ceBC/N66oR5V4hiTUTv6nMKBG/XyCmhz
         MHO5vQeeYY/c0QuTyt34EiEhf3fqpVGxOZwwFhTntPdwrvFWybiB4ROvvHeMwlO+u8eJ
         0HU8I8y/ekZoi0Kw8wJy1ZOqJX4Gfzmr4TKdHSa3L6h9YIgsAHFCL4qf6443R9twS+qx
         EPBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=EYyFw7wsx6OW+ziG5Zu7Np+ZiAGFZN7VkhczDxqD6hmeCf7kR6kvxOtBsZNxegqN0P
         aC0i747L+5pIIZTbHthAdThCvFQhElnpbqfpdozKGhGCzmvk5Ue58b+B0d7VYTp9x3My
         LoZfDjZ/vqGfO+V/2Qvr1glLl6E0s7yP7blK+70AP+BYhyKCx5kk7Sn+74EOr073nV7L
         cLujk9IkFRsUD/D4YJKP1cVnufHQtsuZMUeX7ALiH7ohx5Cvr//rH6CwBNzLmrpyn9cc
         C/fQQciYtNO7IxT+QZiX9/g69mKbETL6RgMnnRCJ2BJHVImbbIoAd1dvKVQmylU7BvA4
         vfyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=pjA9inolxhbdV8jF2RyMwXW/ow1k2ylEQm8eBjNPmAxJywA1Pm8EExZJDWcvfIPVyt
         rWjEFqw38OuHJkHdZVHMHORgvgiFESm4RF+5/8FXh1JAxITD5XCXjYkZ+PVlWYhGKn0H
         uGuB2FzeSJLnuDdy+qH3tyYhOWLAV0xzk8rxuOhKzBvHn9rFd5xeQERyMLW3PZltw692
         nEycTx5yU71IicjrP1KXl9KSW7AzyizvvlXRv6iturFIHlxh6z6wTRhBndDU4sq5YW1y
         PhZW6oFOlp5ggpaL1yiS8qqdqhaRAWEUE+/fya+R6HJ9GdBZL/sonkYlepwcqxlL/GNH
         slaQ==
X-Forwarded-Encrypted: i=1; AL+hErF9lwq6ptBeuZ9MgG6fOYKoKDablHCesZnxyuSGwxNj8+Yo+xbDREOMpKuINcIKNWKtjhjR2KIN9GbG1d4px1aZ3kw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOau2YAaowmdp/TmqTbQdbRr2kVEyjQU60eC7HZVKg5vXh2IIM
	mgH0tPIi8Wv0UR8xGqnJVFZfgEetN9j3KpN/EPG8H4wu84VBtMu+euf4rq8ZwPwrH3BdswLYgwb
	w3i3naE7V1vFBh22DhSQQpGjAyEQtLsM=
X-Gm-Gg: AZFdTZfgPwBdtTHJ6v8Egmt/yf1iCRV3U+jg63wYBqerkwdLkLEfD4F4meJxnAjbVIP
	DGNyhwNRaUk2Bi72+E7XmJ1IftHRNAMZSIszdBeHGKNOudfYOlxp63NJR42NG+8BuHQHTt0mypb
	UXzj7/dlWm8Bkuo4g4For9tmIK8E3UkVDe2IU167aUBOwS4oSrlnEbzJsTmTRc5k40GfLtcI91I
	ypIQ9Ng77gYJMKCvkshZJQkOH/rPQefUGx84QFBxOt+WDROViIBhTGzXP0uHB0k9mOO8dIRWCeE
	3YuYojKc8SSQ4khvfRpVLzBo4GvOH4n5Qpo82aM6FDQyiN7MJKa7rCmDWI4CwgKMU6YGqLQlBkM
	xH/+VXFwtUOjmgA80GuNQgQY3WuH9pqhGirkkccobLNllQqnH+EbR07es3ppL
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:33=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy, keep sealing o=
n
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.

If CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy defaults to enabled at boot (with only
an opt-out via no_mseal_sys_mappings), major distributions will not be
able to enable it in their kernels, because they can't break existing
userspace tools (CRIU, gVisor, UML, rr, etc.).

I think you need to add another config option to specify whether sysmap
sealing is enabled or disabled by default. The default value of this
option should be 'n'. In that case, we could even change the default for
CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.

no_mseal_sys_mapping should be converted to a boolean option
mseal_sys_mapping=3D[yn].

Thanks,
Andrei
