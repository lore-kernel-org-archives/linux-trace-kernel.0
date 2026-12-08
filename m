Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767852;
	b=L+jDf8ptmCKEHSSSZfAgOTaJNE3g7rgamBvfil5UO87J33wa04dWWu1lvGm9hXPWuQk0
	 6YQKUOJTf+OAxwgGmemnCsJ2NZxxvXxBn8r+f2vC+5P+BWqfRodNuvWtfYtyS17uC86O7
	 NrvXFkAbTyCu2sDiqrwRPNSXz4950U1LawmFVlCSCog+qsq/YrVlvMBw5ZhU8Z59UtPTB
	 pRsp08b5fKULAkRodS+WtUTcwSEkl/8G/bMS3SaG6O98j2+i578fikp43JRbwN2S5Pwfq
	 f/zDpiDBYBR0R0oUN0IL4SfJ1AwxEXNuIOkuh/Xo25j6xGZ+tiB0vHMP+n+jXg1+dPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767852;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=+6lZ4P+SppzCpKx7GVg7JyediY4+DGNyOEhL/JEiks4=;
	b=j+Z9GzB7NOCcTLoIAtcVKDLT/rCddL+CUQhCKbOT7FhnnBpZGsoTf5r1EeAS7DV2zykL
	 jNknsLUTWXNFc2zTaCbQL61TeKsukGcPWulTFOKcHaa5Kyu836bmZXxkzYtS3iYjf17Fs
	 CUxcpATEOUB34DYP8ZP1yUduhvuL7j0S2b+kOLH/T98bzSVfL/ATteBB74gcL6Ro70rIF
	 BrQCXjeEItl/QW2xHwkFlDrr4zSeAY4vZ/qlWdJwgk0srCwZccgQRKymHTzyjztgvLlWx
	 eGzoiATBkdkabGf/SzK86VTh5uzKoh+Z8lQRZj/Rza1pq1JcfHczqbK4b1HQ9yMb3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B5G/HAwf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDE3606A31D;
	Tue,  8 Dec 2026 22:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5G/HAwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18FFA1F00A12;
	Tue,  8 Dec 2026 22:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767852;
	bh=+6lZ4P+SppzCpKx7GVg7JyediY4+DGNyOEhL/JEiks4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=B5G/HAwfP15fpmruxrjYc2iNZ14TDY58kmGAbz0llHivt3DfLdoqQ4BSaJNQV4WaN
	 awCljjeOdCvqDw27aEuKIJITXR+ygYMhY9fpBIG3HRAxj69HrmUpwFnLNpHPFetpNa
	 iokWXvRcA5kinIfsTwOlISzfaV2amPsRa/h9ROQBlRl9bnkvkfHnRr95pCUiC9GfyG
	 cGbbd0FryaFlEd/ifzcaz/Az1yECZyNV5dOAK27w5fXccepyLDGc0biZ1qYmkRK5xh
	 MBlgUUa5BucVleZqNm/IPES+PVtyuxStB3vu4F3fkDllYJGKK1B9uYmZFO0+G98TBB
	 uupJW4Mq2Pblw==
Content-Type: multipart/mixed; boundary="===============5591920491707235219=="
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <421dd61287aae10c0d538f0fea47eb9e099a2a5542b7670e0cdd47a4ab5dbdce@mail.kernel.org>
In-Reply-To: <20261208213000.2441599-4-deparker@redhat.com>
References: <20261208213000.2441599-4-deparker@redhat.com>
Subject: Re: [RFC PATCH bpf-next 3/5] bpf: Add kfunc to read current user SIMD registers
From: bot+bpf-ci@kernel.org
To: deparker@redhat.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,tglx@kernel.org,mingo@redhat.com,bp@alien8.de,dave.hansen@linux.intel.com,x86@kernel.org,mhiramat@kernel.org,oleg@redhat.com,peterz@infradead.org,rostedt@goodmis.org,linux-trace-kernel@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 22:10:52 +0000 (UTC)

--===============5591920491707235219==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add kfunc to read current user SIMD registers

TL;DR: Nits only: the commit message doesn't say why the
in_task()/irqs_disabled() and KF_PERFMON checks are still needed beside the
frame check, and the is_user_task() test in bpf_get_user_simd_reg() may be
redundant.

>     bpf: Add kfunc to read current user SIMD registers
>
>     A floating-point parameter passed in a register may never reach the
>     stack. Add bpf_get_user_simd_reg() so a uprobe can read it. Use dst__sz
>     to bound the write and select the register width.
>     Legacy perf-event uprobes and kprobes both load as KPROBE programs.
>     Record the BPF frame while dispatching a uprobe program. Check that the
>     current frame matches before reading the register. A kernel probe on the
>     same task can have uprobe task state, but it runs in a different frame.
>     The same check covers multi and session uprobes without casting between
>     run-context layouts. Keep the task and interrupt checks and KF_PERFMON.
>     Keep register numbering and FPU handling in architecture code, as
>     requested in the earlier discussions below. Document the x86 widths
>     and the weak kfunc declaration for use on older kernels.
>     Link: https://lore.kernel.org/bpf/20220512074321.2090073-1-davemarchevsky@fb.com/
>     Link: https://lore.kernel.org/bpf/CAO658oXvAN12PFQhAQR2UXs78K-1vF3tAefd6-ToEzzQucNM=Q@mail.gmail.com/
>     Signed-off-by: Derek Parker <deparker@redhat.com>

This isn't a bug, but the sentence "Keep the task and interrupt checks and
KF_PERFMON." reads as a note relative to an earlier revision.  Someone
reading git log will not know what the checks are kept relative to, or why
they are still needed next to the frame check.

Could the changelog say why in_task()/irqs_disabled() and KF_PERFMON are
still needed alongside the frame check?  For example, irqs_disabled()
rejects a call made inside a bpf_local_irq_save() region.

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c

[ ... ]

> +__bpf_kfunc int bpf_get_user_simd_reg(void *dst__uninit, u32 dst__sz, u32 regno)
> +{
> +	if (!in_task() || irqs_disabled() || !bpf_running_uprobe())
> +		return -EAGAIN;
> +
> +	/* Only user tasks have user SIMD state; the architecture checks too. */
> +	if (!is_user_task(current))
> +		return -EAGAIN;
> +
> +	return arch_read_user_simd_reg(regno, dst__uninit, dst__sz);
> +}

This isn't a bug, but can is_user_task(current) be false here once
bpf_running_uprobe() has returned true?

A uprobe program only runs on behalf of a task that hit a user breakpoint
or return probe, so a kthread or PF_USER_WORKER should not get this far.
The x86 arch_read_user_simd_reg() also repeats the check:

	if (current->flags & (PF_KTHREAD | PF_USER_WORKER))
		return -EAGAIN;

If it cannot be false, could this test and its comment go, leaving the
frame check and the architecture check?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48169198490
--===============5591920491707235219==--
