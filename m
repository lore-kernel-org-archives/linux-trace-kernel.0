Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670735;
	b=r+wuA4YG5J+7yzM1Xyp3oeetsu+8O/87IsYwzSPH7usRQFA87GLkoCaFrXHd4ahGPKvK
	 IAzvjQ+3jBE3HJf8kL5Ui7xW79pO9q0Rdd1t3gLhcrN8DWpCLCzmEiPrVQwgnDu7JvydX
	 7OIuQLwbSAWhZZWROyWSWuFS18jwvIS4UTtJDWEqXjz0sRXgeuJkLrTaFfJ9UeNxXKnn+
	 6LUnQfpgCQMZzD4JSsYzgJDtR5KkgqxKNUM6LeLGjX8cRqN9unLIGDuCLKSvfbSOHvGD/
	 eqOqQqgA8knT2rVBeCpBCnevLQXn72VAgem8U/bgzr8nZ64C5aZOTIM7bv3XZEp3yDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B1VbYENJU9y2fCC6w63dT6iarxrivZ5B9vxTMZsYKtQ=;
	b=lUrILwK6gOPuykT7d/EagM0NwbtcQYy3kRcG0egzmuu5EOgBMxQtfDa3rwZ7nv/b96SO
	 /B7BApAbqIX6joYqKa37ftN3IMGivdbccgsx3nZPwhuAIMbB7+TGiqXAY4keVwALBIgO2
	 oPkoc0yMX8PGWvP+/mhtghAfJfeLVzF5Sernc9Zz2t1MJqykU31G7ZOVjfXrMdcmisKCB
	 b68pNVkwH5xVtmqaTyFGmvEtborG1KGs7gsIHM2CNxgB3yorCiFwbnOOXRygNtH31YY2j
	 rwY5jOyuIcQQYO+/W9+oJNq9blcpzjA9HAtOHWvLIysucPB93xvuTzHM8jshNnZdBOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aev8ozc4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9007E606A31F;
	Wed, 30 Dec 2026 22:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aev8ozc4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E6C1F000DA;
	Wed, 30 Dec 2026 22:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670735;
	bh=B1VbYENJU9y2fCC6w63dT6iarxrivZ5B9vxTMZsYKtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aev8ozc4IzDqTgNfTwgIK1KIkup787Sy0SUX0JrMx0WhLvWHvd+pjpmPP+2KF5EF/
	 8maM+RfP4aHpRqh4sx9q0Ejllc+pnnLe3uabtnvCKqCEiXeySvyxSu3JYhUsmlDJMY
	 WCqrLZiCvnhcmZjj3f+B78Ls540EoQ/eygBb4Q3PtrqIiF7bUJuecIhfBf3yjiRPZl
	 Ce/JvJNrBVXl22yf3DfGdhi0Jbnst83F8uHew+QsN0YeRvBwzCkuLVWzfxtVJsMDUT
	 9ifAk6njnVO9QWJ5dLrcGfI0XVvyv9+fjSvgieNkZlOb4spraT22uLacoFNf6/fELh
	 pPuWreqVdHOVA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 20/26] fprobe: Avoid unaligned 64-bit shadow stack header accesses
Date: Thu, 31 Dec 2026 07:45:31 +0900
Message-ID: <undine-1798670731623970595-17d740502d2021e5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-293031@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org> <20261230150245.82233-21-mhiramat@kernel.org> <sashiko-outbox-293031@kernel.org>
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

On Wed, 30 Dec 2026 15:52:23 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] fprobe: 32-bit header helpers break FPROBE_HEADER_FLAG on
>   big-endian
> --
> 
> commit 396227698689372b945988df7d3a5e7b7653d845
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> fprobe: Avoid unaligned 64-bit shadow stack header accesses
> 
> This commit replaces direct *(u64 *) accesses to fprobe's shadow stack
> header with unsigned long helpers to avoid unaligned 64-bit accesses on
> 32-bit kernels.
> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 0ae19b0100b4f..a9b0431269336 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> > @@ -168,20 +168,47 @@ static int del_fprobe_hash(struct fprobe *fp)
> >  #define FPROBE_HEADER_FLAG		BIT_ULL(63)
> >  #define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
> >  

Oops, I forgot it.

> > +/*
> > + * Shadow stack slots are aligned to unsigned long, so split 64-bit headers
> > + * into two words on 32-bit kernels. The header is private to fprobe, so word
> > + * order does not depend on host endianness as long as write and read match.
> > + */
> > +static inline void write_fprobe_header_raw(unsigned long *stack, u64 header)
> > +{
> > +#ifdef CONFIG_64BIT
> > +	*stack = header;
> > +#else
> > +	stack[0] = (unsigned long)header;
> > +	stack[1] = (unsigned long)(header >> 32);
> > +#endif
> > +}
> > +
> > +static inline u64 read_fprobe_header_raw(unsigned long *stack)
> > +{
> > +#ifdef CONFIG_64BIT
> > +	return *stack;
> > +#else
> > +	return ((u64)stack[1] << 32) | stack[0];
> > +#endif
> > +}
> 
> [Severity: Medium]
> Does hardcoding little-endian word order here break FPROBE_HEADER_FLAG on
> 32-bit big-endian kernels?

Ok, that should be fixed.

Thanks!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
