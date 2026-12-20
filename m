Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=PyiPo9FF5uxXBsNaLLCV3yD7XRPo/N4ftttKi3W3pA7wpXelxMFgAXr4oTqyAREZKGm7
	 wnDnKhWXxoK4e85D2bS29j6TKY8WagGoDiuB0mDzCkYa0tafRIWsAoA6ZbIDxAeJBOdof
	 CK8s44ezX3cp9ZsPbCg0yBwSKs+4Y/VgwyS7npO3VMEjO4Ks4Sxn6500LZ46idNzGVOwk
	 GjWDWsqssu7AI7RcGbZfSOs/G2ZftGeGOQR9x30107I7mDKkZBVhnZZOyJCRQcCxQ3pn1
	 hegLADMwrboZU+48RCBoRXtBQ53MsgvnH/x15z6Rj8uYudSDZD2niyBJFZeXSdo5uXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=ZQIohIyVQEdSRm+E+pABd+hmmszLoVDGU59PgzS5lWhA4S//tXH9cTB0uF0s2Iq4LSv5
	 U8NMwZGBefJGGsIlJX8yqK4fMOzFZBi9XpedTJJ9cFO72sXsQt4h7mXX89O34gRqLElXw
	 +/xBdT+dfDnzwB9Ek6KAHOEL0ziI1p0kCsSLMo7VehfVjWZYzCiP6AzqQtQ6nbSycDxli
	 xlfUCBTWrc6TyZ/tek03AAw7cWz9YDJ3QS76l10gP4KQP24UP5G2QPnWk0dLJn/EXy889
	 DnzIGSufiLAjvgN/D9yPgGUN3B4URDH1oqZfPVbKHqHtiVnFY0FZObliZGdQGZbi4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4B0606A33C
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4B0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23946775e9.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=uU6DiCrp1cG6nHzsSRtXEJDlMEgJClTPoQ/QeVLQORqLkllaMDUD0j4YU/cN9lB62y
         U0dhCdzFz0a6xGkngD/48gTzt01c4tPK6aEzycW8dXXooGx9bP/iMaw+fe5sYf88KK1f
         lMl7w90T86E44rlTvbLQAi299VIXKW0sJE5X8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=ecZ9gFkLB3KHD3/XesCb0hRGvDsC7BtSrRz5Croo6BhAXe1EZFPYNAw9A8XHWcrfAn
         co9YVO9j7zxcKEaT1//BcwWYgmhePv0X1e1mKHQnK4/EismMXAjFdgns//539h7LaKCs
         POHhmBml02uJfT6FPEB3qtHnPf9NsXn1RGi2iVHGgZKxNRDAz4Y5kj1t+3U/ZRwAEB1h
         fSCyPa2TD0Ttke/2uCGgJ4mZ1Qk06qBPIDwHdUWMPvn+FAofEtiUi5Tjg4cgstXH8oh+
         H1lp4q30rAVUrN4ZPlHzfBuYqDsbVbufXZnAIPTjefUg24a5njIpAmS+YByIAuQZgl8O
         VKrQ==
X-Forwarded-Encrypted: i=1; AL+hErHjLv37c4BOg/yvT/jR/grP3bDPil5p7n/nAPfcB1tFriWLw/NSiURA/5kRrbe6aRJu2n/2QY81gqBDOs27UvL0Z20=@vger.kernel.org
X-Gm-Message-State: AB4q+uGphRnK3vzcPMTk3XknYJ4WgtMyc5Gb1gxguHChmgM0EpE7F4rZ
	H3cNT+frg12og+c7SQub7tCA0oGI4TBylYV054lO/p0ZvIiVoJ5htLOIkt81vZwNYpk=
X-Gm-Gg: AZFdTZdM/wL5FGVVUvix52GqsHyZrKtuUTqZPb/BD6CrNfHo7uloq5LyE/ghIZSFl8M
	NkmLEZeTk2VT8/05f2ABhKIeb6YMGBlX7anRwj+cDDGLCzW2gfeRObzZNcvdhzITNEeYUVHeB6g
	2BSNTE/AQrOmQIFbLbIy9GLxJsxQ0hCiQz9M8ACDBaKkMQFY7m+Yu/EbSZZ4KUzet8TU7qVkk9O
	v62veLTEgtAfYJhFVXfIMhrHp0Ws2ghvw2kq3TGNNTrcwMjCW14kPW3iUWwJhomWuUxZTHXfxFr
	cIE+4mOP9FX/KcsWf2A35SOYZK6wTmrw4bBdWVkTyurozxD8IQOk8y5ARQszFjZ8Yauo2SKPU5c
	uLEGDkfUm2Qj1bN93i6TgXDie6QcHnHtNgj8ZHdJjwyW2spWJaJnJJJ6oryL7OYnnnl5jEIh4tY
	mF98PRZKcfhvkGw6nw357pql9DDlF0bZmFM+KBqFlaQeFA0XyM82myB7nxAbuc5bxpQAJLJdgJx
	YG52jCF2GefsQR8qt0fngwvnx/SFcVAa81hvROpO1SJ8ohKa1dMMq5TjgLcSm6cwm0QDNN7TpsY
	hfIqvRjol/d+0pD7Vj9E/CVzGsVdmyP7JkryE2f9UiB7dxrH3ptw4SIM5B6V4ClTyKe/nSbGeeP
	dEl6noGgpAFUyFKpLymmu+tsBuWnVFLhydb48P1M63+bBD9VXn9qQZXYCOjjvSKNis1WmuGuhXe
	vcpQb7Mes0RpOuSwGaEOOyBmAl/IeFGBr0XWBEn4fS99fvC4SR3wy3R3j9vwJhWvh5AenBnk9cC
	8Pg6W+lZvU7tBveZug5GHKeHT4AYTC+ASRwI+hc5tw=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	Peter Zijlstra <peterz@infradead.org>,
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
