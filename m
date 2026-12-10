Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864809;
	b=1frQ6dzbXSigHerfUk77fkL8qRskOeToH1/bON4n+XwatnYQ9A1DWRqBs+6GnWkXG8zz
	 JLVmcDRSi7c+R8hMAHy124VdwiS/bRP1sXfKAigqvz6iE+ULjp0L9G232tWSwSQOWAQoE
	 YRetKc/69vbmdtgRxXz2C4lswETgSKh6lyTN1nFIDaP5B9vZXiHaFPaWKOPQ0CC2BeWg/
	 djGrvL2+cT+8D945Pis640DOBmN4cOM4D6QcNDxl7q7yWweeK/wTaqiWPJld9p2eYbTiA
	 wZbv/A7uJBW2ioNzm3f0N37hcZRxOceEmhgu4++BIVngi1Q+gVSKMcVLPzHtfbs3P9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=3jbsgGL/CsoTS4AB5Olaeui4LcUWku8TG7X4CMtkL4ZpvlBxbB1N7d4b+r4wZt59rHc+
	 AUGaIw+AeW/UiQKOYb+2GGL9HtyMFAk2Zgg8mUsjm6ElMVeQB86OuXNZ3x/lhnw9NM9A/
	 1b1FAc0QzPTWhia52Sqw7nx5Q7tGy71s6ZLCWXgiTRWluiVut91FnKGkeqwo+o6JvZLTD
	 cbDGD5F9LtNra1qN3p4WX7oWx6B4DhkUjH8791e1KwsTMxSc7Jji3hP7pXSHF/jW54Rde
	 3Mp3NnQ66qDEyJTpcyLVZvInCj/F1izewzKugfYN6j0+QQZxdhF3/YfaHqfBapgryXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CFE606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67be1e468a8so1198137d50.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hf0tY6OY7P9od2Qi0C1L0DPtT0SQOcccBCNawD2CUhwqpON6W/uXJWy+qrLu3AdSsx
         F2WubRSiu66liaqNNI+dccFMNl6NlqpEdLyKw/8LF7lEKST4z0KFcsUhR4U8vEeQFstq
         Hs0njz29EhkgMcLpGPvE15TxxcW5rqW62wcu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=YxQWVwveszjYl2hMzvs4j0hNaFzvIdeF9SVVaVMc2Sqm7bV0z2AzBNKQ0p3o06esET
         HX/8aR3NgWlDMbKgodW9aTkYa/0u8/69t5OedXL8u7DKIBNfZsDf2fderA7btjDFV0rn
         8BXdCVXhbpdK8QB22fpUdvIvkYUU5osrCKwIVIGrSCNJydjK5e2Sb/jA+3nYmIBxGa0E
         gNqatxkVWm47aUmlkX+OHU9eiodCGPxGql8ciaLGiGKB9zLteO7TNjFVO+wiZzNJjW4f
         /URUVz+NRAeVJ/UMO1GeaH7qZ2Ztr8RytL8bn61lxKNdz3fe7wowoRI7m8/fNq07BG3h
         wr0Q==
X-Forwarded-Encrypted: i=1; AL+hErFH7oDoEh+Ec6DG4jtO0sB3mU48qtvj4q4Vbk3PGqCx1+6c6eP4dNqPSOW0CLOqPAxT8TvFD76BhttU7x0XO3fvgA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eOnuFol7UAu3ngoF5HKhgaqv5w1gDVVHjv6BIOUDZIb4b1zVr
	uHJNsDBWVPvtlnpW8HwV0D1ufn3IOtRtv1T91U+h6TF2bbJh5wiQ7izQ5KUqAlUmiu4=
X-Gm-Gg: AZFdTZc3rG2DAbwLBSrxaLtPkHAVnRrpCKc6vzJAzc8Pv4f6H4e9HcasGVHCjT85oT3
	Lz5U+dGzaAU5s+pcL4XfQQXGxWyNLOuB93uYlbFUPtBHoieXNcfz96lgh4izLHVgj8wyEF/GZro
	JcL55iDsgVSK0bN4nD8CsiLoTJG+tOhO8VWNlwykASLZjiCyVfT7uCvhEKsXyISswmsoXJVsCWN
	XdjUUstinffM0cSJ+ZDLivmcq7wttl3gAOq1lqAk5mYfDnFLljZ+xIPNnhqRaYToyIxv6HICZGh
	TACqO5GauHlYiJa77BGp4Wcg1mDlGoYvdnXJD3gx51sSI/dDZ67ZW1hKktJqVox3xa0XZzoLvbS
	csVtrwZGN5mveV7rjiAItm5A5l/IP5iZOjlQrV8s8jvuKrgBh86udySlYyzKxVX1bTNJtYYTn79
	FQp0qzFbisKpgxfrBNYTkXZUekSjkXSKlwCxJTu5hH0AUk8iNEcZmUxT4tXrZxhdN6cAp6LrUhc
	unjO+eI0r+dZdi4da4qbil5aVby2/WO7glx+Ry4thvU8sN1PsndYWUKuOO4om1naj4wi9dWA8Lb
	ORT/TBKFC8+GqpOjjhxw+Tn8MV6A2RTtkXvS18/9vPjiOZc3lU4kWsQXNHimVkojZSt1lARDvEN
	gnIsG1q6zyI7lgMYPwZvy/pzd1OTGpZiRQJefBQ7cx8rZT9rq/lVMetaoisdPfSgN5/POYjnXp6
	/mUXBYsat2V+ioaMewAqfUrJQ4+/co1MC7sSTtGSGxn0pC8SJ9ox6+UikelFchUEfASpeOghuRj
	+ElFKeigLclEJiWRe7ENo4w85ikZ/FqfoS3rcXI
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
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
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
