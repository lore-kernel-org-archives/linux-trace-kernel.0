Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=w9TrB7Nn3mQoCZdZy3bolWsUvWKhCcVhqUONuY3v0Bay/uxgULBTFYlFmhTOMOcxL89p
	 fiWV5ZH7AoO3kd2aW5oYaMoLF3pCgGWllu2c8ZoqZt8bfKjc9DM5VjIQ4736JBChEMJ1w
	 TFsWmS2WpASrbJ2v88Yk5K0ARhY4XY+gnT0l5odgNdY+nQ9PFI2jHlv1XbT+Lnj37Q8dh
	 BdARWauYirPredsJZZWXPd7puIbUyu6UNJkCS/AwyjWjMgEv3yg6Oh/DFsabuUDoweJYu
	 4h2s44Ltucfx8L05iHq8/rk/iH8BuQ19vOVZSGjvM/Hxs/uCPcJ4lYPFHyH5l152OgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=xTNlydsxjvFYMB01hjpsML3dMvPhN96Kbi9BrciqVLUdsBYC3EAnFaY3NORfSPZkzgNv
	 OfJfocOLC9Sc7HXR89kQ0wlZLcKOQ9AcYzAvYSJhU0uoDIbuAfesfeKkQu97mic6oxWEq
	 vFV14WCOpi4sP7kXL+z8gDNlfGbrTw1FmdvvcpW6F5Mj9PmWG+pU8EV2bPdRy20hKae+f
	 BS6uXl9oYouvack9zvA7vnth5Pq4TbVnNCvrUlAX+HZuGyOmnL1qnKU0wk1Foqf1bM4ID
	 zf0/FMz5+CnbD3+LpiLzyG2f92YjAqlqkImrgOb6ZU1TB/coFkKQeVxF7Ea4Tfb13Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002FF606A334
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002FF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35464445e9.3
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=GydHCw82YDNi73P8CQ5Vg6M1vuqszKCD1iEVNTDPk1F+CJpTJ0XYq7a67qBTMeoHQH
         1e3AKNcG/TI2ucqTAUbOZFAdiiD0xRUzM58lByOJHvwwxq+FKIhTHHzJi7vFqgaRCx11
         rXOBehiayG1IknIMUVR9PZO+qadc9B+8jd7lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=jwBigdp96j8xXiq0mNGU5sjnp0p4Hdsg5IqDpDz9z5rTz5T3i2CrhwAKOR0Fuw1Iym
         lsZpgB56KcS932g2GOiNdl43YGtH64+aGuotlQfb016gJ9tgGGtx9QYCWfmFrRP5nDY3
         fZ06C3IbSL05hF5DTl5xBKFLfbvCx4NZYk+6u8aF8oZyH02iFLafJQ/RujOcBxetooTF
         dSejLUpQdIlWegE0Mk9yHMNET7TdWaaN8JoVjuPVxvL4ZjMrd1K4ZSE9wMe8OnyXH9sS
         qZUFK1E26vzDGTjQQGtVpdylX8+fRMBvJ6GSXqsG64s6xxtreYU/ko3R3E8yz7UTw7Zq
         vZnQ==
X-Forwarded-Encrypted: i=1; AL+hErED1jdcOXLbEM3UiE/IDsSGneQwVV1Z0SAz033ZLRweuTZRpz3Pt3rvlAu5ESBmW2ZXbQlfyUMWGUDe46gFRv3b+pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxOL5bOdRSWDTeL3QftvU7iZZv+m+hhYnv8vDZ+0sEC1NIEKQU
	SkIKAR1+IcXOai9BMiJLmkARjWrgYBrG6Pjc0iTyWN/9rGXgPvl35TM/SvYvP8wwuTA=
X-Gm-Gg: AZFdTZfPy9jsOqcQfqz6uCugtvlNc9mzTZJb9UmJ7APqugY8RtKRElik+dAQZZCDxmP
	SQANFwPnrA9MuIex7U0q/W8DtGALYxrAB28fpwHcpoC3pUjTWDZP3ZpKY/3WUi0PYRbUdP0hwtr
	wrZXDJkL9PAaIXpPP6nJ0/rWsXE6ThaC3FmV2Ecfdd/MuTngWBYGAUmZFf+etfBemCydHk+ioPh
	COnFZD9f40qH4kJ6ouOrBDznso7WGTrfAb35ZvyVwTUL4D9gFVd4r38q1NOEAprz906fu2Mbkxg
	w+Y9oK5y4OsGcYZz2zIyrkZGnAxcsUfcbazsyvwkUQbgaJL8f0dLbxVmUV3w+Nbi9d6GsglcmOA
	Tg6/ebiUYxWwbCu6FomrCuBUDzkbNVdpdRbxmB51xlsIVyhdIKZrhskKjBEKm27anctQQ+meCWy
	+uaXpxpIXJj2xlBUlva4T64Gatwr8Rvxt39AJFXL+ASMk7ApjKX61Ag9zKGZgjEsuKZyTOFnHqJ
	rdZdxlu8NeFoduj03LB2hjzKeZ1JUWJ1Dqxv3UzpbmJZVl4o49SjvCBc/DV5KAq+8wF7Ew1zKCz
	GL2cuxAoyghKTlU/LBFuk2p2AsmW378VEfgSKifeQkkbT3u3rMjOPg1nWNxrECyGIY5vXY45b1I
	fiDnR/0l0o7YmawR5tD+dQWsOSgwMTl6/eUXSW79xt5jthZ+T1HSif/0ljSnmAT15WZd1JcrlYT
	eNbKis5q93LL6SLoXIrz8SZ9rCMjc4C6uzynlFZXdBRa4JoLFpyUNuNnGajft/9DpSEjES+4mJu
	4WwwlgPOz/9c+7oYLokAM0oHVX5B6XrwwndN2R+YOxueMOpw/bLy6UqUA37AZV9bQ==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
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
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
