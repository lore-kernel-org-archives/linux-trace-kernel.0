Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882936;
	b=sLthURy7FOLR9IrYQ1VAXeFbBmPEdon8pFGZ4lJKoWY3HVN3XLPv06tuvf+QcAsv9/C7
	 YkpciDOM6/k14XUOdq2H1LJubZxtdwnzVit1kbJ66elLeB0Hzqw4JNRf7EDNcKGa7GWqh
	 W0SL9DwP8d9r4fG9jnteCHJMuBgTMomMgji1XvLRbxnUQ0FJX4hS0DZsX3YiOQ+2DWfvz
	 sHNLkwaPGO+kcopwTB7Pm6zEXHsVl1cz0uYykIY6Rh9QHoerWtPuuAkCgvqceVeMOuMKR
	 lROofADt2vAxPF1+YnFNUcgp5FzE/tTjFgbfuJ4BiIuKculTRiSRY4bB1DuchYu3lpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
	b=JgInesGvboVd2J3R0lStZ7zi0uyADWFgsnS+OBuAEt+IxyXX2i5QH9mA14L3RBsyju+p
	 R526XxqGMnBam5LocUviJ3Yzsf/hMdERJXfBLbm3M+WHmaoTL1Ykf6h0hfrCaaTKYS6AK
	 fUoA/Jd5iUItFLMYQ1JUBuke/eicKDAbVOocuZk2RRMau/KAht4tFkMc/CBkP/BEha3UL
	 k5S5UGjskAi9Vfl03cuMkdXWLahL+TTz7jZbks600ds2Eptv/pU0Mpir1qPCnVEHhhEXY
	 PrDKvWTb5VHTyCMq/kHoNjysnz3X0i4dbiOIvDjNUTCh34M1gXYw/ZWkHNbqzJhg6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WpCz5QBo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CDE606A336
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CDE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WpCz5QBo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so1121085e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882934; x=1798487734; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=WpCz5QBoS2f9X7Q+JoUwNXjJvXkrXDE9BmuKn9VppbXOGy9oyIleEI64dOspFOxNP8
         vbGJgJc4AGA/Dqd3y+wp602pE8XHHlZVeQC/cBDggAYbIiWO0finpNaj51ce4sdp9exl
         VLtv1sAZvDx02fikWzfcKiv5QfLQ7AkTTMa8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882934; x=1798487734;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=sk8tZkqsiUiiqFHMpfvUZ/CbwPTgi4Usg3JO5wRuAZHxmbFHnNX6FKhIHZmAodXfCB
         JPuP08DFkpnCCgovXkGIVZG4cyktkwHpyTjkij3U99fUAAYzYfhMXGvEj9oC+XQVYi5l
         kNQwYQKOro9MBDA13Y4WLUecSGsB01RV4ax/oMFv3RojAyJ6lBKUFqnlnT2U7JlqXIp9
         1EBHU1/NEuZIQf0WhKDlbJhUpcodeBMWlm2qOwNYvJmBc39PJlxd086ip+BpruVe2PMq
         GOwXv/XWaDi283qxsQCZMoiJMDWQOEFGqRFDWXGGnhyvVP0JfY0AvMNhJC2D6aheKf5h
         5IVg==
X-Forwarded-Encrypted: i=1; AL+hErFAvLYJ4i8Xxo6pQ38oQpmvbaP4kkSWMWgy/kEkyJeKWU0Jql+7UCp0JgYzDJh/fapNEuaSmAR9+5162ZNEtHHtdJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdI4VwnTT7aoqCmCWPcNJHdZGPxJXresLnvLGSzeYij8MQq8d9
	ynTtYDyh8QA8t414wdQ8HSFiRqCYO8DX6orEkPPl95xKwz7hBXEdZAXWFRoaSa21rBA=
X-Gm-Gg: AZFdTZfVuYJ7mXfxuoFZs+ubcFe8192g9C01lvvkiT2bV27RvXZ3q5ECv6/sSqw3bd1
	hzjnPTlZ0sN+ciSImkI8bIxfwX5GZcYN4wtRldqY9EQe+C62ULXFaR/tuHMZlA/0ADnJUOV4dqn
	UufI5F/ctGojVIZUqhulzjOF11HoSjT6pshO6PCt6AKQK1NbC18NLu55CtEX0T2RZlSxRlAG/hE
	3Bxg2h0gRh6dwf6IAcW6oqR0EEBdXBfNye4fOFP4zyhxlYoR+5C7PLu3fN4SAjIJ58SRlWj3qJO
	y9hq6gaUX3zIag9nEI8h9XUJCCV2R7Xl1vrIhgUCaDsppW1zAr85iuEbb8B2Hm8Pk1juH3rrKiy
	6JpvSy0qZR+7z3H+xghQDXE+chW40itqQwC2Cx0WOKtZwptKnCaSPNkXgYGUToxJpC5EqPImTP1
	bwzVvgjf0OevyWRyKx4V8jBxfIM1xQc2dgDrVzyltGl65Vcnccp7vMok4fUHNCD9dgreH9acHkO
	ZtSULpbzEPmPij4M/dX+yx9dE5QuIPFVmvXOzHZw/My6KxrVRsWyIUQ0pqA0JvTSElJo5SvW1+x
	8N5CrFzuCbS1PCWujdQTVw6DXABIXvoC9Vq1KM0LSF5S3m1N8yNtxUoXn3TyiSrOls4X6VTVZIm
	retqYC6j0napp0FkAA5tWghU2WNOF5FoBBY3dv8VmylqF3otPQz8e65Eo9a2rCNMZW9NWjH5Y8B
	XaNA+8x7YwOZ/usfRUOmq/6LwWAjXuozBNPCn4alw3RuUvTPomnt5BO4uQr9owD4ngaPzQc+fcX
	Gx0wy3OGQ==
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr107000935e9.3.1797882933769;
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm219896215e9.15.2026.12.21.11.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Date: Mon, 21 Dec 2026 19:55:28 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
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
	linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-s390@vger.kernel.org, kernel-team@meta.com,
	Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <aymEMILQVNwoKht0@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
 <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
 <sashiko-outbox-282073@kernel.org>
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
In-Reply-To: <sashiko-outbox-282073@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Although CONFIG_MSEAL_SYSTEM_MAPPINGS depends on 64BIT so the branch is
>dead at runtime, this violates the mk_vma_flags() bounds contract and can
>trigger -Warray-bounds warnings or static-analysis failures on 32-bit.

Right, it's dead code on 32-bit, and neither GCC nor clang warns about it
on i386 even with -Warray-bounds forced on. Still, mm.h is clear that a
bit the bitmap can't hold shouldn't go to mk_vma_flags() at all, so when I
resend I'll add a VMA_SEALED mask next to VM_SEALED and use that instead.
