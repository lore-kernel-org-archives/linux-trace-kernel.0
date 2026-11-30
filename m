Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072002;
	b=nlyLpJspmlDXFvtbXkEmw8pAW0DnQPhiVoM6zC7xqPE5Zt8p6aKsldZwpaWrzPBcrNs8
	 JNFmZBv/LOvNG7//FYq0urdCiZY1VK2IGZdBRWGUardiUl1q2meE0ViLPLwAvgKbMGpKc
	 6VfN+IHhMlmD7pZsA/bqB6iQZXcFVx+5tuG9FBEr97he9vAgTtwcHPFn8Kds/sLN9sn2A
	 mtiuk+8L+dClBXhGmSjmcZg7V7N068DowAaUMx7XmetE4ed1083QxqJkVrecKfz7bQ7ov
	 kJOhnUp6fgNkZZu/H6M0bM3odccvvoL5fvOPfA2iv1tePT0Jg8h+mwWsDP+7piv70rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072002;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JdT4Pp9TGrNfRkylbHswL1MHP6GxrUYvbPhg5Io3gz4=;
	b=Q6ZqpfUwMfS6rabIFVZOyRhnhX3H9Zce7SDnrXeNkX1mBuljs16bDMqyNg0r7B39cnkW
	 eGuUtU81DP0Xv7iyBqt7id96Xah3CrRDWaPMYMgqx+K7hWgQ+9UNKL/XJyqHM+lwdBVYo
	 ccrzxwVwFny05Ic3GCfuGE9MW5S00nXfu7MQ/MiHTEH4cWbN45pl5uSCZwrpXLjVmpkPb
	 /GqKEo3S8S4argm+JK3ppjgB4MmmppCqWOKonJ7Vdj0gNuJw7kP2ygSZKD70KAykb94YZ
	 Scj5OOvS8UIU9Nfhv0ABxJTdHpul89SixKtqAQZntbNrT/L/dZ2Gg1Uq/kks5GdxTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NulA0Gi3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCFB606A325;
	Mon, 30 Nov 2026 20:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NulA0Gi3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7021F00898;
	Mon, 30 Nov 2026 20:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072002;
	bh=JdT4Pp9TGrNfRkylbHswL1MHP6GxrUYvbPhg5Io3gz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NulA0Gi34uL6pbD7URX8FIXjNN+kjueU4xIVqCKljPKBOpcwSUwqssz6K/t3em+eU
	 plaY4PxDxHipIEd6c/efMy2vJ4ji0TTUl/pb/zFS60+ePwD4N+fwogFIjEXAfrtlkF
	 JlljCSlRuEaqG8QojoFc3azMYGbbb1k1DbvuyAn/TqjRRwg+Oe/Gk7W+pUUVu5FgbZ
	 jxFj6GEp6woeEqe8ph9xpONCPHMCKkjE91iDG5Vljnd0n09LJLGR5VG85sDUHAxpXc
	 V2ofAiVzUmkbCucfRtUOGeoBZa1slqKao40bpBg/r7xtn8cT3XUq805V5u9lsi2yex
	 f5DPxp+L0mJ9Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: David Windsor <dwindsor@gmail.com>
Cc: peterz@infradead.org, oleg@redhat.com, x86@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, andrii@kernel.org, jolsa@kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] uprobes/x86: Recognize user ENDBR64 without kernel IBT
Date: Tue, 01 Dec 2026 05:53:17 +0900
Message-ID: <undine-1796071997131643212-cbb058cf60144679@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261130122035.1586780-1-dwindsor@gmail.com>
References: <20261130122035.1586780-1-dwindsor@gmail.com>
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

On Mon, 30 Nov 2026 07:20:35 -0500, David Windsor <dwindsor@gmail.com> wrote:
> When a uprobe is placed at the start of a function, the prologue has not
> run yet and the return address is still at *regs->sp. To capture the
> caller, the unwinder checks is_uprobe_at_func_entry(), which looks at
> the probed instruction for a push %rbp or an endbr64.
> 
> The endbr64 check uses is_endbr(). On a kernel built without
> CONFIG_X86_KERNEL_IBT that is a stub returning false, so a uprobe on a
> function starting with endbr64 is not treated as a function entry and
> the caller is missing from the stack trace. Most binaries start their
> functions with endbr64 since -fcf-protection=branch is on by default.
> 
> Whether the user binary contains endbr64 has nothing to do with whether
> the kernel was built with IBT. Compare the probed instruction against
> gen_endbr() instead, and move gen_endbr() out of the HAS_KERNEL_IBT
> block so it is available without kernel IBT. is_endbr() is unchanged.
> 
> Fixes: cfa7f3d2c526 ("perf,x86: avoid missing caller address in stack traces captured in uprobe")
> Signed-off-by: David Windsor <dwindsor@gmail.com>

This looks good to me.

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Peter, can you pick this via tip tree?

Thank you,

> ---
>  arch/x86/include/asm/ibt.h | 39 +++++++++++++++++++++++---------------
>  arch/x86/kernel/uprobes.c  | 11 +++++++++--
>  2 files changed, 33 insertions(+), 17 deletions(-)
> 
> diff --git a/arch/x86/include/asm/ibt.h b/arch/x86/include/asm/ibt.h
> index 5e45d6424722..c0cf481d50d5 100644
> --- a/arch/x86/include/asm/ibt.h
> +++ b/arch/x86/include/asm/ibt.h
> @@ -17,6 +17,30 @@
>   *
>   * When all the above are satisfied, HAS_KERNEL_IBT will be 1, otherwise 0.
>   */
> +
> +#ifndef __ASSEMBLER__
> +
> +/*
> + * Not dependent on HAS_KERNEL_IBT: userspace can contain ENDBR64 regardless
> + * of whether the kernel itself is built with IBT.
> + */
> +static __always_inline __attribute_const__ u32 gen_endbr(void)
> +{
> +	u32 endbr;
> +
> +	/*
> +	 * Generate ENDBR64 in a way that is sure to not result in
> +	 * an ENDBR64 instruction as immediate.
> +	 */
> +	asm ( "mov $~0xfa1e0ff3, %[endbr]\n\t"
> +	      "not %[endbr]\n\t"
> +	       : [endbr] "=&r" (endbr) );
> +
> +	return endbr;
> +}
> +
> +#endif /* __ASSEMBLER__ */
> +
>  #if defined(CONFIG_X86_KERNEL_IBT) && !defined(__DISABLE_EXPORTS)
>  
>  #define HAS_KERNEL_IBT	1
> @@ -41,21 +65,6 @@
>  	_ASM_PTR fname "\n\t"				\
>  	".popsection\n\t"
>  
> -static __always_inline __attribute_const__ u32 gen_endbr(void)
> -{
> -	u32 endbr;
> -
> -	/*
> -	 * Generate ENDBR64 in a way that is sure to not result in
> -	 * an ENDBR64 instruction as immediate.
> -	 */
> -	asm ( "mov $~0xfa1e0ff3, %[endbr]\n\t"
> -	      "not %[endbr]\n\t"
> -	       : [endbr] "=&r" (endbr) );
> -
> -	return endbr;
> -}
> -
>  static __always_inline __attribute_const__ u32 gen_endbr_poison(void)
>  {
>  	/*
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..bbb71ec44c6a 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -15,9 +15,11 @@
>  #include <linux/syscalls.h>
>  
>  #include <linux/kdebug.h>
> +#include <linux/unaligned.h>
>  #include <asm/processor.h>
>  #include <asm/insn.h>
>  #include <asm/insn-eval.h>
> +#include <asm/ibt.h>
>  #include <asm/mmu_context.h>
>  #include <asm/nops.h>
>  
> @@ -1928,8 +1930,13 @@ bool is_uprobe_at_func_entry(struct pt_regs *regs)
>  	if (auprobe->insn[0] == 0x55)
>  		return true;
>  
> -	/* endbr64 (64-bit only) */
> -	if (user_64bit_mode(regs) && is_endbr((u32 *)auprobe->insn))
> +	/*
> +	 * endbr64 (64-bit only). Compare against gen_endbr() rather than
> +	 * is_endbr(): the latter is a stub when CONFIG_X86_KERNEL_IBT is
> +	 * unset, but userspace can contain ENDBR64 regardless.
> +	 */
> +	if (user_64bit_mode(regs) &&
> +	    get_unaligned((u32 *)auprobe->insn) == gen_endbr())
>  		return true;
>  
>  	return false;
> -- 
> 2.53.0
> 
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
