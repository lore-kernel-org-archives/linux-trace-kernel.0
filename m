Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=EO7Gm/k4Z7NLX4V7l7nBVBpzWmAojXf3UXDqPk+pElgwfdkC3QE5bbXpEKegbEI675nl
	 NdcOaYsVXKFGoPZ3Zsu5fwjAiZvtWHLjLwHM4i2LXQ8HiIrwzihyP/djRZInEaVp05Lt5
	 RymK48S1sMQwDHVO6XcTSCB75/M/2+9Qo7h3xB6Kq2HSJl2kGxl/OyCyAe2OmNFOmt9S5
	 zN+2etwwg+kX2pJflX9hm+bmbBH5xZaOyUNLtIt8OenD+8Nw+xFufXc+7/cHgOkLXJWh3
	 Ab2bPQK5j6OWD7VUJVLRNXx5JctBhJUA5XB2E3uNCpBTLgfVwpaJtWnQqlSKfRGbGRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=xuHIaLZX84WwE7BtIsMlP85woQXkl5CPontDYP9DOoxCqizird0Aq1QndZB3Gk9n0IX/
	 bvIgHRjf00ObbbRmt0mmfDDfXYe2+jtatFFU0Y5hvRrezi1rIJkIzNW3N62UhrL4dTUpM
	 l3FhsJK6noKwWOUZInmaAODwBXV3ugiuo6jTzKFvS0I+Nyzk/6wCUP/mZl2piu6XgFxYD
	 mLQoexayyZYs7Y7Bs8FHhJln2XyFkthj3eVArv6DoQ324edJfLw7VHW3Uz3RprpN7Q1da
	 3LRn8Z6C2TFXeaEUpbQXp5r+p3kIHrXJh4SWZhXUy5aO5B/a5YXGg32xDhhUkjeCqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09847606A327
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09847606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a05b210703so5909890b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=qvAfesZThF2Ug1g7qxlMFM2KJ2H7K5p570EqovSarTZsZX2UBNgGN/6G2Z3FrT2m9k
         O8wIA/sjCMsypjrWDqIQD8E8JvyR3QS7L1NV/0SdxJi0To8N8uNnMpxuEQvS36TVJtwP
         0MORyj0Qx7pC82z1AYnEj33gHf3U+t4AZzUMQhIWz6286l8MJvAhxMKWQESkbfaQpEn/
         4BcYNGi0e/KxwHd7O2ihwvzSOyA+knukIzzJJabAJ3eAaknGPdHn17I1cd0RC23XW/5J
         s1M55DU8LXNfhG6NkvWatPS2f1mA9REt7Djk6bi6YCN8ZXkRwjHVZusynjCEQtyPBVmX
         F0hQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ7aBt3DXJ7TNAxZ2upjHYXVhHByr6qNtZ40gOLs5eRKcsMRv/3XH8lqpHF7d8PbWc/lbv4QS0n+lHtybKwde0U4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jEKBG2qy74EALFRJbyfgfQX7ZYyvlyr7uBh963jn3C/22yXF0
	lDAOTSgClCReVGyhbHHFFM9OmWWv48h3cv0EVgX/K0baQQ3wobMq1Ilr
X-Gm-Gg: AZFdTZcwp1x84rSWvH3EVvrYpPpvRGUaC0/dpEclT5gNqZh9IHa8AFQjTWbbZew6AEo
	67xvNSyPIChcdOQ3bhpit/pZAARUL+Mb8zgC1q6jYT0drNcTLDWUHmT6//Zs9BTynhCcochUFG7
	2TdiWl2l4CDsGqxK7x9AmcvfmZoDykblmxBLqLJ4x9wC08IiOhKntElVAd92fPkkelzELbQDrUF
	Ban9ygEy2hPGgf9hr/9WdWB2GI9eF0DTDqOFQ5OZY7+5pT4ikSzeN7bF71aYQpNWnyxAwBzLrQc
	DnvqUPWbCAOQTy2szbeeM8T5ESXeQpf0FGo+uwAlncv0R6PbKOY8Ikd2WrhM8E5mA8IeUVQHwoY
	PYj+tfAPZrPuHbolJm/eHWeZjM1DjFV7KLMvoIjqI8X1+hWIhcIoyslnp442yB9FjEZoNID6k30
	351QwuGCsKAbxFn+j3AujmV3vufPdKt3VnPyvznk66U+CWe6EVCX0reiT8rHSkTt2FrPW4wuB7f
	BsSWXHHPNxYQOJpL8KAdRsPndTHY2FUm70TBkabaPX5SnIqHTIVopMiFHfTzvCaoYHmgTxMpOfb
	J5b725mgP7kD1+pyKLSaWpsu2SGoco2mqGdSwLzfB02mghu7muXofkPeQLmDYhU9/pZLMVqLQXR
	Srm9E+31mbKvHHq68gVroDQvdNX75VdfzITEo47vTobWfoQh8etkgE88=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
