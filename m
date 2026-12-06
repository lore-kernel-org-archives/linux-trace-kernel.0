Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581515;
	b=ccY3lf7aMCs5e7ZUltYqBBBE9ysB2J/RFk7OswjpAF49nx/5bIks33Ap6h935s3FKnF3
	 f5ePmB8IDdSLL2v/c9vC3rfQHoLGQZM8IXIxRFlQ0uxXoYTz5KgD3nlgj4vF/5bAVgne+
	 +9/jNayJ6z9A0o2smS4d/hIQ9+M7Lgl+cvdHjarT1HFd5d5eClinRVDLmkUeP92hvIk3j
	 HdkLbSi6cRIOYq4bx/5YItsV+3Zx9U6zgBFTt2FfsBcLoUSSGy79hPAalWQrmyc4V694s
	 rjgS0DWInG3MRwW/KgR/JEVl4tQ/neLe1d9+c3ydGOYrUWz5UZISZSplEyVJ2kXIhmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581515;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=psxhbi+uTnairvtG25VkoDNKWlanpWBWoooJsGUfzAU=;
	b=0Llq6buN7l7oXMUjti05bvtzujcXOBKr66XUwPFipvlbgmMnMTveAwILFGeFcBrzBuLo
	 n6yI2+3chync8iQYHe1ycsnSpYuiopgSFmfvEMq8cQl6jQrcl4WmG6F8wUZ88jCBW80+n
	 T9TToWE2HVxks/wkepCCdselfCVbJb3MmTYPbg+fdyuIBfbpddtowNuEMaKi+65+u/0id
	 jwEa50JqDVkjUxUedkdp4A+xjh2UfL5E3SLqpo8fWCaBWZ2imA6qdNygqvAUZxnAdylBv
	 KBJVdILToIAkMSAFilOvbGH1T/jmbUEisWftJM+kZ60aFD3S1iYeXHwFp43SE3DGRnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhxCFRrc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48436606A31F;
	Sun,  6 Dec 2026 18:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhxCFRrc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3361F0093B;
	Sun,  6 Dec 2026 18:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581514;
	bh=psxhbi+uTnairvtG25VkoDNKWlanpWBWoooJsGUfzAU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RhxCFRrc7mh/QeDSVimd1DDS/3qfV4rJKk29TzD+dri8nbSPyM8Hxc/zIpW4gpVLm
	 DbDEyKUu22swY0ABJLdSxenruUpXA9kjIsBz5rZllZYqw/313rQXT6P74T3lpCPj59
	 sVk/bvFaAjbuBh7sEcv2IaSOTII9ju76iAJzJrW/V5awWuBye+HWsGfI2OsCyNDkTx
	 zcagM3pO5aJeOwk090lupa/iaSfWuok0XCw9gwKsa8c2UD5lYoElDJYrfKcE+KXF3D
	 2aHwSG1AAFXYAlgWMBw3pB52cvkG0nJ4S7C+be4JIv0v0bzhjaP0aki6QhfbVC+CUp
	 QoWKQJIYVuUtA==
Message-ID: <a68a2407-ad3d-4be9-9b64-1cf47a19c99b@kernel.org>
Date: Sun, 6 Dec 2026 18:25:09 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC bpf-next 01/31] x86/ptrace: Add
 regs_get_dwarf_register function
To: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Masami Hiramatsu <mhiramat@kernel.org>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, x86@kernel.org, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-2-jolsa@kernel.org>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261202123035.10335-2-jolsa@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 12:30 PM, Jiri Olsa wrote:
> Add regs_get_dwarf_register function that returns value of the register
> specified by its DWARF register number from pt_regs.
> 
> It will be used in following changes to read arguments of inlined
> functions, where the argument location is described in inline BTF
> with DWARF register numbers.
> 
> The x86_64 version maps the DWARF register numbers as defined by
> psABI, other archs get the generic version that returns -EOPNOTSUPP.
> 
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>

looks great! one question below..

> ---
>  arch/x86/include/asm/ptrace.h |  8 +++++++
>  arch/x86/kernel/ptrace.c      | 42 +++++++++++++++++++++++++++++++++++
>  include/linux/ptrace.h        | 10 +++++++++
>  3 files changed, 60 insertions(+)
> 
> diff --git a/arch/x86/include/asm/ptrace.h b/arch/x86/include/asm/ptrace.h
> index 7bb7bd90355d..56e8aa589d35 100644
> --- a/arch/x86/include/asm/ptrace.h
> +++ b/arch/x86/include/asm/ptrace.h
> @@ -317,6 +317,14 @@ static __always_inline bool regs_irqs_disabled(struct pt_regs *regs)
>  /* Query offset/name of register from its name/offset */
>  extern int regs_query_register_offset(const char *name);
>  extern const char *regs_query_register_name(unsigned int offset);
> +
> +#ifdef CONFIG_X86_64
> +/* Get value of the register specified by DWARF register number. */
> +extern int regs_get_dwarf_register(struct pt_regs *regs, unsigned int regno,
> +				   unsigned long *value);
> +#define regs_get_dwarf_register regs_get_dwarf_register
> +#endif
> +
>  #define MAX_REG_OFFSET (offsetof(struct pt_regs, ss))
>  
>  /**
> diff --git a/arch/x86/kernel/ptrace.c b/arch/x86/kernel/ptrace.c
> index 953d577ebadd..3c9f1dab294a 100644
> --- a/arch/x86/kernel/ptrace.c
> +++ b/arch/x86/kernel/ptrace.c
> @@ -147,6 +147,48 @@ const char *regs_query_register_name(unsigned int offset)
>  	return NULL;
>  }
>  
> +#ifdef CONFIG_X86_64
> +/* DWARF register numbers as defined by x86-64 psABI. */
> +static const unsigned int dwarf_regs[] = {
> +	offsetof(struct pt_regs, ax),
> +	offsetof(struct pt_regs, dx),
> +	offsetof(struct pt_regs, cx),
> +	offsetof(struct pt_regs, bx),
> +	offsetof(struct pt_regs, si),
> +	offsetof(struct pt_regs, di),
> +	offsetof(struct pt_regs, bp),
> +	offsetof(struct pt_regs, sp),
> +	offsetof(struct pt_regs, r8),
> +	offsetof(struct pt_regs, r9),
> +	offsetof(struct pt_regs, r10),
> +	offsetof(struct pt_regs, r11),
> +	offsetof(struct pt_regs, r12),
> +	offsetof(struct pt_regs, r13),
> +	offsetof(struct pt_regs, r14),
> +	offsetof(struct pt_regs, r15),
> +	offsetof(struct pt_regs, ip),
> +};
> +
> +/**
> + * regs_get_dwarf_register() - get register value from its DWARF number
> + * @regs:	pt_regs from which register value is gotten.
> + * @regno:	DWARF register number.
> + * @value:	the register value is stored here.
> + *
> + * regs_get_dwarf_register() stores value of the register specified by its
> + * DWARF register number @regno in @value and returns 0. If there's no
> + * value for the register in @regs, this returns -EOPNOTSUPP;
> + */
> +int regs_get_dwarf_register(struct pt_regs *regs, unsigned int regno,
> +			    unsigned long *value)
> +{
> +	if (regno >= ARRAY_SIZE(dwarf_regs))

Do we need to handle BTF_LOC_PARAM_FBREG (0xffffffff) here too?
(we use a clearly out of range register number for it to ensure
it doesn't clash with other register numbers)


> +		return -EOPNOTSUPP;
> +	*value = regs_get_register(regs, dwarf_regs[regno]);
> +	return 0;
> +}
> +#endif
> +
>  /*
>   * does not yet catch signals sent when the child dies.
>   * in exit.c or in signal.c.
> diff --git a/include/linux/ptrace.h b/include/linux/ptrace.h
> index 2839d5c8eaa0..04f6e0fa7447 100644
> --- a/include/linux/ptrace.h
> +++ b/include/linux/ptrace.h
> @@ -398,6 +398,16 @@ static inline void user_single_step_report(struct pt_regs *regs)
>  #define exception_ip(x) instruction_pointer(x)
>  #endif
>  
> +#ifndef regs_get_dwarf_register
> +/* Get value of the register specified by DWARF register number. */
> +static inline int regs_get_dwarf_register(struct pt_regs *regs,
> +					  unsigned int regno,
> +					  unsigned long *value)
> +{
> +	return -EOPNOTSUPP;
> +}
> +#endif
> +
>  extern int task_current_syscall(struct task_struct *target, struct syscall_info *info);
>  
>  extern void sigaction_compat_abi(struct k_sigaction *act, struct k_sigaction *oact);

