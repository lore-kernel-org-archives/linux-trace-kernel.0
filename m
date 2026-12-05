Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464214;
	b=RkSq55GdcwGmev/23bZQ/WX93GMFaIsTEfInOSVUo3jMd1I6XKvWmDUrFdVXMyzA66QS
	 NpBx94+KaJMTSwC7cq11pMg/oMyKmQmMQHucCg1j/UctnqsW4xURL/IjW5VFiYQtjEY0b
	 1bN9TNddJqvTJ/zcSVcGMZ+N6UP0jJwH6oIbgX15znk8Y+xdBRYO993tNKvaIGbw5k0uQ
	 y9+v1k/uhd+r+CyK1f8cUA1r/dtb4cmeF21ieqPcz6PC8l4OZPSpc3kKrONt1n8aHNDFw
	 e+J9hOHQHrWVcnRYJzNkcwWfLokMRuyf/GHbYStnhF+zPfgzu2k2VcjPThQU1liL/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g0rIkjSEWfPOGUKNR3XMFjt5RpgqvbsYAzGqoPyd4CA=;
	b=DWQWNO7ffHvdjgnUpDwn6erHGey2W+RovUWD39yDJ3MgJ7Av0Oeap7HPQNhwelO2f5mn
	 qek/DxCorTGrtL5fEa4xKYGZuOK+WPqXoRC4nY0NsrBOQl5c+TAVPMQjxIBIjYBEwkRHF
	 hSVPXsg1GYKojUXa0k/0Tnl2QgchdHt9Id1VduwqCL6H1NmVevv2ts22dPWVFMgKAQSO6
	 u0+Zcl+waNUvtx+/UD2x/CzCA6uXeNNhGLST4V6A7mVv5QlsBdvclV/cz4VaqlfvzksTw
	 J0M+r00lWjViMFfR3PMhPus5mceuxygO72ZAWCSyYXBsLYezz815FRFuCIqbfZ6ssoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEUAe9qG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FDD606A330;
	Sat,  5 Dec 2026 09:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEUAe9qG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8891F0092B;
	Sat,  5 Dec 2026 09:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796464213;
	bh=g0rIkjSEWfPOGUKNR3XMFjt5RpgqvbsYAzGqoPyd4CA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZEUAe9qG0puoH0pXwve8/16iT1KI5aYJ3Vvf7NB2PTBfB6QgOK8XJXMQ1p4Ynxl1r
	 pzMGWsZFeKSHb52wUDYziPbFmOWh6PVMRcp/OxeuBvznsYtZr5K+AjjcAstae2CN0q
	 w4yy+Ahltsd+KcT8bBL5PNq8LRlUjmuRmA8Wj4LOCvgT2y6f7FcKe/wvCgJxLzKaMU
	 rqgtAppO1MOlXQ0PeI/nTQmshgeSXCcasVYNb7uOPimgiAYO2Xo3RuMNsV1KclCQyQ
	 MZAhBzQizGXaH3UTV6B/vbSGUtkLR/nKAQvoYiR5d1SFdVps3Gi32x6RkarkiGBI10
	 Gf5iuDpxJLfOQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Jinke Han <jinkehan@didiglobal.com>
Cc: <linux-kernel@vger.kernel.org>, <dave.hansen@linux.intel.com>, <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>, <x86@kernel.org>, <hpa@zytor.com>, <peterz@infradead.org>, <nik.borisov@suse.com>, <rppt@kernel.org>, <laoar.shao@gmail.com>, "linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>
Subject: Re: [RESEND PATCH v2] x86/kprobes: Fix boundary check in insn_jump_into_range()
Date: Sat, 05 Dec 2026 18:50:09 +0900
Message-ID: <undine-1796464209447948645-0858f6f9e5a440bb@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261204051704.GA28748@didi-ThinkCentre-M920t-N000>
References: <20261204051704.GA28748@didi-ThinkCentre-M920t-N000>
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

Hi,

On Fri, 4 Dec 2026 13:17:04 +0800, Jinke Han <jinkehan@didiglobal.com> wrote:
> The range checked by insn_jump_into_range() is half-open:
> [start, start + len). However, the current check treats the upper
> bound as inclusive, so a jump target at `probe address +
> JMP32_INSN_SIZE` is incorrectly considered to jump into the
> optimized region.
> 
> A valid jump target must be an instruction boundary. A target at
> `probe address + JMP32_INSN_SIZE` lies just outside the overwritten
> region, so allow the jmp optimization in this case.
> 
> For example, with a kprobe at queued_spin_lock_slowpath+17, the
> optimized region covers queued_spin_lock_slowpath+17..+21, and the
> next instruction boundary is queued_spin_lock_slowpath+22. A branch
> target at queued_spin_lock_slowpath+22 is therefore outside the
> half-open range [probe, probe + JMP32_INSN_SIZE).
> 
> Before this patch, the kprobe falls back to an int3 kprobe because
> the boundary target is wrongly considered to be inside the range:
> 
>   0xffffffff823ebdff <queued_spin_lock_slowpath+15>:  xchg %ax,%ax
>   0xffffffff823ebe01 <queued_spin_lock_slowpath+17>:  int3
>   0xffffffff823ebe02 <queued_spin_lock_slowpath+18>:  add  %eax,(%rax)
>   0xffffffff823ebe04 <queued_spin_lock_slowpath+20>:  add  %al,(%rax)
>   0xffffffff823ebe06 <queued_spin_lock_slowpath+22>:  mov  0x0(%rbp),%eax
> 
> With this patch, jump optimization can be used:
> 
>   0xffffffff823ebdff <queued_spin_lock_slowpath+15>:  xchg %ax,%ax
>   0xffffffff823ebe01 <queued_spin_lock_slowpath+17>:  jmp  0xffffffffc0401000
>   0xffffffff823ebe06 <queued_spin_lock_slowpath+22>:  mov  0x0(%rbp),%eax
> 
> Fixes: c0f7ac3a9edde ("kprobes/x86: Support kprobes jump optimization on x86")
> Signed-off-by: Jinke Han <jinkehan@didiglobal.com>
> ---
> Changes in v2
> - Only the changelog is updated; the code keep unchanged.

(What changelog was updated??)
Also, can you Cc:linux-trace-kernel@vger.kernel.org next time?

Anyway, let me pick this to probes/fixes.

Thanks,


> ---
>  arch/x86/kernel/kprobes/opt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kernel/kprobes/opt.c b/arch/x86/kernel/kprobes/opt.c
> index 3f8fea52619f..a920ecb99381 100644
> --- a/arch/x86/kernel/kprobes/opt.c
> +++ b/arch/x86/kernel/kprobes/opt.c
> @@ -252,7 +252,7 @@ static int insn_jump_into_range(struct insn *insn, unsigned long start, int len)
>  	}
>  	target = (unsigned long)insn->next_byte + insn->immediate.value;
>  
> -	return (start <= target && target <= start + len);
> +	return (start <= target && target < start + len);
>  }
>  
>  /* Decode whole function to ensure any instructions don't jump into target */
> -- 
> 2.34.1
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
