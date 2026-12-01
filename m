Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087521;
	b=jkiBl9k0kCq+g4++GejEU70CT7SpwsLiEO4v3TwCNiwZdLZXKPmyEbZRAbAcC8VJ54yj
	 YN5iWT/jz7y56MtXOaLCMV9jKjKS63gPmDdbRqOdoADOLL8q8z8xq3GqJNcbei392fYeC
	 wWMVQLncAdloqgWE7VdE9iKC0ImRza6a99SluLxTAKiswKLtx1tkxdWm0QAgAL4fB97Pk
	 8wDh/DPgJbBJD7TIjjkvy7FSl0Lz4mkK7xRgelZk/pht6K+JNoZauraeO6769XS4qVn6I
	 ndoTWICFLiF9Cl3SDX8TQW9C9NsroNUMbxAuTq7iKi6VKFvtxiYiwNk/xMAQ0MFkBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nXm6GIo8dYW6QRzx3TP7g4nqGXrjS7ZfHWK1nj2tGWU=;
	b=VV74G0vqjmtR6WMB4jskyu5txd9xfcAvdiGRTfAdC2e3uQarZLVOyYTYrGAAZVrOaWa2
	 Ju0R2WLLlxn5+zkhehrC+ZJOHWopYEYVjwoEHhT4WfF8bPJTlqTJcoDr4rX9VnYCYfl9z
	 MxjKwdq+w/btUaUWvAgneOiDOLRqPtkho+WtXxq+LNfFwr+XnyRpOf5pzSo1TVRSqSxBC
	 OQHll34RtiEaBg/J80BraQosTBmTZxINus0pcsvaVOVC3jnacmsJW2SgtIoiBJFe5uSMI
	 U8HL/vGVsCmuOCOLQDjgejyPrMkKN/Mq8NVDyGfyT8JxPfRgC45mOz9GVrptGQi0hXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7zWwG+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB163606A31A;
	Tue,  1 Dec 2026 01:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7zWwG+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F721F000C1;
	Tue,  1 Dec 2026 01:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796087521;
	bh=nXm6GIo8dYW6QRzx3TP7g4nqGXrjS7ZfHWK1nj2tGWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7zWwG+S1LvLdUJAMP+KBLI1gX0fJsy52j3nano58wYY40oIPk4goX9gxRKfgFA3+
	 4e4BC30wD6Gzgb/frvU4+2aCJ4DOZAdhsAXY91shd9/l2sEyqcxlucC0pbt5Oa40rd
	 dLh4pOZgdk2TKdyn+VE6cKMUhO4tjKPjBRwQYmXvGPMKKpxETANlEldwkla0ymmyEA
	 qUlB/3OrRT7mQ/hMduZZRUG/AKILSpkEubMH3xfEtVeRa6VFL+/qrRUGMHspM8pPqV
	 s63J1EwVbOFrSAlJGz3BWEqU2j1HVUssfusD6/tJymZiJKSOeDpXmp8Sg4QQs5SjHd
	 e16cTf9kBB2jw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Oleg Nesterov <oleg@redhat.com>, Keenan Dong <keenanat2000@gmail.com>, Keke Ming <ming.jvle@gmail.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, Reza Ghanbari <ghanbari.reza94@gmail.com>, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org, linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] uprobes: clear extra_consumers before pooling return instances
Date: Tue, 01 Dec 2026 10:11:55 +0900
Message-ID: <undine-1796087515677170493-e3c1b6ccbff40b1e@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAEf4BzanZC0Zwf2FDVUjv7JxDvL3dQ3MKvJ=_Wz5k1aADD4y+g@mail.gmail.com>
References: <20260408100247.2065245-1-keenanat2000@gmail.com> <awRRgnRmeMDUvUWz@redhat.com> <awR4plQC_oIvoc2R@redhat.com> <CAEf4BzanZC0Zwf2FDVUjv7JxDvL3dQ3MKvJ=_Wz5k1aADD4y+g@mail.gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, 24 Nov 2026 12:14:53 -0800
Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:

> On Mon, Nov 23, 2026 at 9:32 AM Oleg Nesterov <oleg@redhat.com> wrote:
> >
> > May be this has something to do with dup_utask() -> dup_return_instance() ?
> >
> > If cons_cnt = 0 but ri->extra_consumers != NULL, then
> > dup_return_instance() -> kmemdup() will copy old->extra_consumers, but
> > but kmemdup(old->extra_consumers) won't be called?
> >
> 
> I think all we need this just this:
> 
> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index c47b1ee266d5..f265527e6897 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -2118,6 +2118,9 @@ static struct return_instance
> *dup_return_instance(struct return_instance *old)
>                         kfree(ri);
>                         return NULL;
>                 }
> +       } else {
> +               /* old->extra_consumers can be a leftover buffer from
> ri reuse */
> +               ri->extra_consumers = NULL;
>         }
> 
>         return ri;
> 
> cc'ing Keke Ming who was going to send this as a stand-alone fix
> earlier this summer.

+1. UAF/double-free happens when fork() shallow-copies a reused
return_instance with cons_cnt <= 1 in this function.

Clearing ri->extra_consumers = NULL in the else branch directly fixes
that aliasing without losing buffer reuse on the hot path.

Note that I also just replied to Keke's v2 thread [1] asking to split
this dup_return_instance() fix out into a standalone patch with
Fixes: 8622e45b5da1 and Cc: stable@vger.kernel.org. When sending that
standalone patch, please also credit Keenan (Reported-by:) and Reza
(Tested-by:) from this thread.

[1] https://lore.kernel.org/all/20260822150906.528208-1-ming.jvle@gmail.com/

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

