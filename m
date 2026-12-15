Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378638;
	b=qg8P2SOnqXNyzVKZxc+WqKL6XJcYy3mL/u0joLPhk/eKHRYOT/6uZZVLEoN6DrSjfijL
	 Wg6vQJ22PnsWbVrbSq2EfIWFS12KWDaW1q7JtmgdP3Wp/6V6w2B6Y84t/qM9q9zUXxONW
	 Az7uIGfNWMqMZICAiyrD42p6xsNq6VcBze+Rl/FiXRuo/NZEdTy4hrjPoCFKt6cuTTJAC
	 y4fQ5l4BCEV7mgz8DLrTDIqpOuQ66KK6MrDWYPpatuLFhdc871NR40CMsbkVt9f7c0aAX
	 TNSygY6KPHo0+ZKNCPqKJD7WNptP3JAFW1kwwWKyz80/hhSnKZKQXBdeKMgXM+kjoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dWEAZNIpWsOF45yFuVCXTMKwx6Gy8Hi3VwHvZm6Zsg0=;
	b=SMSBYbWy10dCIM2/feTczQSorNV5PzgGvHo/OHpFjHkj4usAC17Q6Jn0cHCaFNt+zF0b
	 XiIRvTq1Qcbb43qB6efplNfRZmLFG07igl1AQqHIIkhyvTT7U8ldzVYP4LOdd8HSA/N67
	 TfpkETVAeQUUCKpAfWeUgjnHsmcw+PGc3EfH0FgrEnGXicXD+JNdzqZHGrA0waoCrmBWL
	 Z+TNM5w/g26pN8TvJOnPnhpVWHSHaF60bBIyjQZy/DUumhLQX4RYheN8aCa6mx+124Puz
	 32Q+taTINCELjQzxz0NNR76cEDwEyw1TH7LixMyg0XjnLS4sn+HWoL+4uMXOp3SQ9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4S13ZlM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE82D606A31D;
	Tue, 15 Dec 2026 23:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4S13ZlM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5AE1F01565;
	Tue, 15 Dec 2026 23:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378638;
	bh=dWEAZNIpWsOF45yFuVCXTMKwx6Gy8Hi3VwHvZm6Zsg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S4S13ZlMfvFnhDBgjmLVS2f+2o3PAyA1o6I/e+QB3W+5ThjmaZfKtWp+3YzOz+/mm
	 jODYEekUqSuqU2pU9aPDo1OY3RAIA1Eh9V/IPjIo5BZHp9LxhAucZ6u9axAy8r8VVS
	 YUZqDAkGD3qvs7uNfp5OI1Nexqca60qtDN5uinKTqOZs1Y1tyCUPE6waq6ei0gkLvU
	 1BGnRfAq3mQpxEhA8KL2T+E+a2edWlsroNV3JUB5CUTAwGSJjpycb0Hxgu+oSz8uA7
	 5iBGf7d1fbLECr5jRrpNAeVRsjRupHF7DYet+LUkL2XwoDwGZrrHV7E8xtsPR/CTBY
	 gLjxRvpF6RGEA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] x86/mm: Change clflush_cache_range() size parameter to size_t
Date: Wed, 16 Dec 2026 08:50:33 +0900
Message-ID: <undine-1797378633294298156-8e6422af9482c76f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261215153310.55349-2-mhiramat@kernel.org>
References: <20261215153310.55349-1-mhiramat@kernel.org> <20261215153310.55349-2-mhiramat@kernel.org>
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

On Wed, 16 Dec 2026 00:35:01 +0900, Masami Hiramatsu (Google) <mhiramat@kernel.org> wrote:
> clflush_cache_range() and clflush_cache_range_opt() currently take an
> unsigned int size parameter, limiting a single call to <4GB on 64-bit
> systems. Callers such as arch_invalidate_pmem() already pass a size_t,
> and upcoming persistent ring buffer flushing on panic can also flush
> ranges larger than 2GB/4GB on large-memory systems.
> 
> Change the size parameter of clflush_cache_range() and
> clflush_cache_range_opt() to size_t so callers do not need to truncate
> or manually chunk large ranges.
> 

Hmm, as Sashiko mentioned [1], would we need Cc: stable for this patch too?

Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/all/sashiko-outbox-270996@kernel.org/

Thank you,

> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> ---
>  arch/x86/include/asm/cacheflush.h | 2 +-
>  arch/x86/mm/pat/set_memory.c      | 4 ++--
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/x86/include/asm/cacheflush.h b/arch/x86/include/asm/cacheflush.h
> index b192d917a6d0..b3a2b5f1bef1 100644
> --- a/arch/x86/include/asm/cacheflush.h
> +++ b/arch/x86/include/asm/cacheflush.h
> @@ -8,6 +8,6 @@
>  #include <asm-generic/cacheflush.h>
>  #include <asm/special_insns.h>
>  
> -void clflush_cache_range(void *addr, unsigned int size);
> +void clflush_cache_range(void *addr, size_t size);
>  
>  #endif /* _ASM_X86_CACHEFLUSH_H */
> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index b1d5c5a0ffb4..d115a9afef47 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c
> @@ -325,7 +325,7 @@ static unsigned long __cpa_addr(struct cpa_data *cpa, unsigned long idx)
>   * Flushing functions
>   */
>  
> -static void clflush_cache_range_opt(void *vaddr, unsigned int size)
> +static void clflush_cache_range_opt(void *vaddr, size_t size)
>  {
>  	const unsigned long clflush_size = boot_cpu_data.x86_clflush_size;
>  	void *p = (void *)((unsigned long)vaddr & ~(clflush_size - 1));
> @@ -346,7 +346,7 @@ static void clflush_cache_range_opt(void *vaddr, unsigned int size)
>   * CLFLUSHOPT is an unordered instruction which needs fencing with MFENCE or
>   * SFENCE to avoid ordering issues.
>   */
> -void clflush_cache_range(void *vaddr, unsigned int size)
> +void clflush_cache_range(void *vaddr, size_t size)
>  {
>  	mb();
>  	clflush_cache_range_opt(vaddr, size);
> -- 
> 2.43.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
