Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299969;
	b=tRrxWC5EW0ABCQSXn6Zhzavfm9I8LN2dkMM2b4dPbd5Q2DhyN4xpWYe4NDd3sMmtiBkm
	 BMhJ297JFiKveHcXaLCdMpz78muyKX2UxFupENbPdOki8UBmlwbCoyHY5UC/3hUBsYltt
	 6kfzxCxNye3sJb9g1/XyCmVxSa2RcSclif6UPY0XXcjp9oUetZfBM3J5mHuEtfO88K20D
	 4xqN7z6Gvwh4lS2go62QQFpDBReQuLwdawabkTdR123dWffwATobOkRl8lfAIIUxvVSFg
	 vo3vsWCx5BbxY86xbtWokBMSDYIs7HxQqB4g5MTX9KSF1GKdsOqywgzDy7KMvUkqcFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CHX71yssRBz6yg57B0O8CcKECGMpNtZOeZenJ20awiQ=;
	b=BTRjjgY3DvqzgS5S5gikttNSCqq8sJP0gNMSY7IK7xaeiK6+/P9slrgFZx0YiAkUEOlp
	 9rVM0mQQJgWwmiJLWBBhisUQ1sUUfXR33gQW1oY1HDYEENbi6TXn+YnQ60KxjycpbKwkH
	 2S6eFjbol47LJscI4UP76LkWckFixjXK9RV36A/lAJVCJLMiNy8+PwMHkhM7QdnkabAnL
	 enyXS14Siht5gvMjyhrNQbHat8SBLDcQuKuIQP0K7dyQ9mR4oLEyukf5IEBPBN0Z8myak
	 jkPMLrc4iCTCIj37N/qBhXkbpHMZWMA/YI2rAEfgQueKvapHU04rC07+hhhOKI1VMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ip0Sa6y3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759A2606A31D;
	Tue, 15 Dec 2026 01:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ip0Sa6y3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDF5F1F00936;
	Tue, 15 Dec 2026 01:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299969;
	bh=CHX71yssRBz6yg57B0O8CcKECGMpNtZOeZenJ20awiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ip0Sa6y3HyBO7/mzdq7P1JZsfyyYWVndrdG86MOSNwkboQMui4pN/xbuJ3cGCyUEc
	 7vSEHA+1WRmtrC+Dq8mkl5kM4xlGJ0uxNIBoBvu2Xcyu7HTnFPTcf5JlhrMdqmwrMK
	 qwAllEKOfXNP67jDgNNFSs9KDrC8yVC88K0X4TPdvLlR6QNF/Jvnl/rVrp6a8UwnHc
	 rfIUWvZb2B35ZG58n5hJi2CrssgYSAcqtXwNMFvTY22EDZ7+l20OCk+S/m17jlxjgo
	 jMb2SvxOJkGwBAYk7c3L2nkQRJEl1qUC1E55mUVlQYeAEjnFB2wvLxsPybRiHFwcBe
	 CmV6RXHvaKATw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on panic
Date: Tue, 15 Dec 2026 10:59:24 +0900
Message-ID: <undine-1797299964249855577-42b163742d6c16fb@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <056be5fc-30de-485f-8393-7d6ac08afba8@intel.com>
References: <20261211085052.19721-1-mhiramat@kernel.org> <c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com> <undine-1797289769047759810-fbb99a4910802191@undined.local> <056be5fc-30de-485f-8393-7d6ac08afba8@intel.com>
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

On Mon, 14 Dec 2026 16:27:21 -0800, Dave Hansen <dave.hansen@intel.com> wrote:
> On 12/14/26 15:09, Masami Hiramatsu (Google) wrote:
> ...
> >> This is missing something. Do you _need_ to flush all the CPUs caches,
> >> or just the one this handler runs on? Your LLM waxes on about how
> >> CLFLUSH broadcasts, but then you also do WBINVD which does not broadcast.
> > 
> > Yes, as Steve explained, the persistent ring buffer has per-CPU buffers
> > written by every CPU, so we need dirty lines from all CPUs written back
> > to DRAM before reboot.
> > If the wbinvd() is misleading, I can drop that because it is just a
> > best-effort fallback (and that is not recommend to use this.)
> Yeah, it's super misleading. It just plain doesn't accomplish your
> stated goal on an SMP system.
> 
> In other words, you _either_ need a WBINVD on ~every CPU or you can
> CLFLUSH the range. A single WBINVD on a single CPU doesn't make much sense.
> 
> Please do fix the changelog to make it clear what the data structure
> being flushed is and what the goals of this patch are.

OK.

> 
> BTW, the other way to accomplish this would be to actually _do_ a WBINVD
> on every CPU while you're shutting it down and completely skip the CLFLUSH.

At this panic handler, IIUC, we can not use IPI. So we just warn it and
skip if CLFLUSH is not supported. (And need to document it)

> 
> >> Also, if you *really* end up needing a >2GB clflush, fix the helper.
> >> Don't hack around its type.
> >>
> >> Convince me that a >2GB flush is sane and we'll consider change the helper.
> > 
> > Indeed, it depends on user's configuration. I personally don't think making
> > it bigger than 2GB, but 1) we don't have any limitation of the size, 2) If
> > a machine has 256GB of memory or more, 2GB amounts to less than 1%. In such
> > a case, it wouldn't be surprising for a user to want to create a ring
> > buffer larger than 2GB. Anyway, if we limit this clflush size, we should
> > limit the persistent ring buffer size <2GB to avoid this contradiction.
> 
> Well, I wasn't suggesting limiting the ring buffer size. I was thinking
> we'd change the types on clflush_cache_range(). What you have now is a hack.

Ah, OK. Then, let's update clflush_cache_range() helper to support >2GB.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
