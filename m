Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639667;
	b=PLowtpfiI097COrDnXp6DXCDdSXX6eAYSrF9rFDx4sPIgTjdKiPeO+oIheq8ZamejHHU
	 j8vKdXYWXAB2McsdQpXp2WRJWXjMszbJtD1P/aZ8Cf0/qpJObOe1+nsrD2W73uupIcNmg
	 oVICaZYgGPYPUYALX4Wg5RXPQ7rALslhDCAarf5wQGnI+IiIAPX1plCk9y+Qtj2AdyC21
	 ZLGMVrsGM5K60WAxg2st5FyyOd45G6IAhY62DtnHWOLFLpP9DDSvwlGKDbs6c+bSV7E11
	 Cmlvl54uUQ2UEEGqgKT4jQqgK9ycBUn8zk/+orDn6nprCNHDksY0NfnlmsM+JSZulmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5m4BGtg/zIWUHZGvSeUlXhvZzoq8l8HB6sXIJLUu8AQ=;
	b=XnA+CJL4XTsDztuVMrNYlKq+R8liPyzgtjWofvVqLfjLZptbVmyK/C4GfnOO2jvDPbY3
	 874zZu4YX0JBgnHBfq/zaXXns2hl3CoOdX4Oa4YFHWam5mYcJKzd3pnsHjOTnHM1/u14H
	 fCDTVMf3jW5HoB52X67u7XsjnLsENv/+ZUL4jN2Ee9YhqlPEFAhIgsCQQ4e4OSJ3O8yra
	 U/EfRfKI6ePtXWtvJw/qkN+b5gS6Yazx7KKjyItQ/Al/Fbjk/WAbK7gMpmwmBdVLFF6eq
	 QRrlcyGTd1SY1GhG/VZC/AYiQPw+6xuPzMjoPm76eMPbbEvmZhjYy/y5/004xEF1fNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fq6SqRtP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9308606A31F;
	Wed, 30 Dec 2026 14:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fq6SqRtP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53041F000D9;
	Wed, 30 Dec 2026 14:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639666;
	bh=5m4BGtg/zIWUHZGvSeUlXhvZzoq8l8HB6sXIJLUu8AQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fq6SqRtPDu7ETzJodPq6620kFwLIaaszA7ZpQziAmn3olUoEp9r0CUm8u+rRBsQ8I
	 qPWiEzh6urjtvOk7lHeBPz1pm6dl5Q9APaHNr3P/B9L4da9xB4PQNNYfrBFRfDTGIb
	 uFBnXzQLSh1Xake1y1gTSN79wEFvHgyssNeAWmY8aEW8dFfdt9izRFBtkUrTmij/Zu
	 5hcXsr5itGQITdg1bp+/bkLG99lJMJCAxU9LBhFfLVX8nKpWiOmSUG6vxtrZrxIx3Y
	 +r7SYgr8WOJlLHCM3atEoZDyczs5oxTJtPvfjk6c6xxaVliLhsmc9MNVDJn0tbiqNQ
	 CLLOVHhGgvKwA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 20/26] fprobe: Use unaligned accessors for shadow stack header
Date: Wed, 30 Dec 2026 23:07:44 +0900
Message-ID: <undine-1798639664390808761-996982acae86448c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291899@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-21-mhiramat@kernel.org> <sashiko-outbox-291899@kernel.org>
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

On Tue, 29 Dec 2026 17:11:13 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] fprobe: unaligned header accessors degrade strict-align
>   hot-path codegen
> - [Low] fprobe: missing Fixes trailer for unaligned shadow stack header
>   fix
> --
> 
> commit 6abcf45778d2e841ad3422d02e461dfaa27fce6e
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> > fprobe: Use unaligned accessors for shadow stack header
> >
> > Shadow stack slots returned by fgraph_reserve_data() are aligned to
> > unsigned long, so 64-bit fprobe headers on 32-bit architectures may sit
> > on a 4-byte boundary. While 32-bit targets supporting fprobe split 64-bit
> > accesses into two 32-bit operations, direct *(u64 *) casts still trigger
> > CONFIG_UBSAN_ALIGNMENT warnings.
> >
> > Use put_unaligned() and get_unaligned() for reading, writing, and
> > zero-terminating the 64-bit fprobe header on the shadow stack.
> >
> > Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> [Severity: Low]
> This fixes a CONFIG_UBSAN_ALIGNMENT issue introduced when the shadow stack
> header switched to direct u64 accesses.  Should it include:
> 
>   Fixes: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")
> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 8dab8843111f8..bfd332bfbefd5 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> 
> [ ... ]
> 
> > @@ -160,17 +161,20 @@ static int del_fprobe_hash(struct fprobe *fp)
> >  static inline bool write_fprobe_header(unsigned long *stack,
> >  					struct fprobe *fp, unsigned int size_words)
> >  {
> > +	u64 header;
> > +
> >  	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
> >  		return false;
> >  
> > -	*(u64 *)stack = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
> > +	header = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
> > +	put_unaligned(header, (u64 *)stack);
> >  	return true;
> >  }
> >  
> >  static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
> >  				      unsigned int *size_words)
> >  {
> > -	u64 header = *(u64 *)stack;
> > +	u64 header = get_unaligned((u64 *)stack);
> >  
> >  	*id = (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
> >  	*size_words = header & MAX_FPROBE_DATA_SIZE_WORD;
> 
> [Severity: Medium]
> Does using get_unaligned() and put_unaligned() here (and for the terminator
> in fprobe_fgraph_entry()) regress hot-path code generation on strict-align
> architectures?

Hmm, indeed.

> 
> On default portable RISC-V and LoongArch builds,
> HAVE_EFFICIENT_UNALIGNED_ACCESS is off and -mstrict-align is enabled, so
> these accessors expand to 1-byte-aligned __packed struct accesses.

OK, let me make it a pair of dedicated functions to read/write the
fprobe_header for 32bit.

> 
> Because fgraph_reserve_data() and fgraph_retrieve_data() return opaque
> pointers, each 64-bit header read or write degrades into 8 byte-wise loads
> or stores plus shifts and bitwise-or ops on every probed function entry and
> exit.
> 
> Since shadow stack slots are already aligned to sizeof(unsigned long),
> accessing *stack directly on CONFIG_64BIT and splitting across stack[0] and
> stack[1] on 32-bit would avoid CONFIG_UBSAN_ALIGNMENT warnings while keeping
> word-sized accesses.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
