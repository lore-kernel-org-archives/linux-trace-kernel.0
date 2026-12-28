Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421653;
	b=b+QXQqaZxIXH+SOY+oARNGULgoF6afDjwjqMAxNMdpOPcapLBaZTqN+lFA2wjDeKKVJj
	 5SOElnt1FGr7r/DRhTz7vlAbSugRRqzUOBrh5fVFOO/EVvOBY9Zo46o2HW/5qqHdlhglS
	 kdAaDkJODHqyljIVRfL4mLVmKVoN0vHVIcL7TmdY5Kmc0pjkI5Y+uDoi2n1r/6zUHH7lI
	 PpqzfqP0tQ118mcgVpDFrAzaJ7c9yXG9JDkoasszUpBTQdDS38YYkEvJr1mq+m0VOJWXf
	 4n+Lo/tjRCySBD8H5lKH3IP0LX7UFTEt2oKE2UgNFwbPOzC+NINnEmGdNjVJmCD4pSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VC+FVIeXrKnJpEobAb5jBdu1ute3+dCIEm0Pi87YzkM=;
	b=OKj3CrfsFdXTxp/RsxJ8MzjrosA43Ov/O95ARVeSe89k61znWbUz55CJy9WBmJOh6zmM
	 B7Z8RG1xAqbYjKi/pGxPdnUajsX7qa1YEexC2ZiciQEMn5azKQn6JYZ6ZRUL+UMeQd92l
	 9wNKqWefz2XOyTSYUZK4cOBJ9vdMwE6VL/rNv3twdokRLA4vTHF2hshSqwAkKCNW3gNm+
	 FFjSoZLSX0MMk6ZOTDM3HqFzP77mYiZvXf7Pyct2y8n6VtkUhB98bIhHRQdNoOEgBF3S6
	 PvgUwMOi1HsjP8+8jvf35RmU2h8gSEqeWhrgiqx+XaMKfZhfto6PMGE1D1v/DTXBXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKef9xN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C31606A31F;
	Mon, 28 Dec 2026 01:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGKef9xN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8A71F000D9;
	Mon, 28 Dec 2026 01:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798421653;
	bh=VC+FVIeXrKnJpEobAb5jBdu1ute3+dCIEm0Pi87YzkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oGKef9xN2+xjkGfDYCANpmq2WftQl32rA/6VUYfl7IzlrWEeN9Mo9ZqX8IxxJk/Dk
	 UxSQoQWYUFmPrcE1SkmYXOWUurOHBiyIM5crt9ERicw/bGQDzFP3+xE99f73/7pur5
	 ZNBSiUJPlQ0lo1amGnlgDEwp5ox8OG4nGzAdI5hgdCTMcyoG/6K/xpUVfcWEKDlhW3
	 Ei7VciKm/9ONGtDL5BAbID9yBdCgKhqYuDbBsdBNjY9kO2ADFOWZeU5bPYGxuKw9Ek
	 7ZMeUCJjguMy9YXIRAyvspPIEIHQwwbrQe0oXTEeV5Y+pad636qOOryTL4gPHWiBiB
	 YVdSvGscCJAww==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: daichengrong <daichengrong@iscas.ac.cn>, "Oleg Nesterov" <oleg@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, "Oleg Nesterov" <oleg@redhat.com>
Subject: Re: [PATCH v2] uprobes: Restore original return address in uretprobe context
Date: Mon, 28 Dec 2026 10:34:09 +0900
Message-ID: <undine-1798421649126834221-054c2dfcce93e254@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20260810080140.96587-1-daichengrong@iscas.ac.cn>
References: <20260810080140.96587-1-daichengrong@iscas.ac.cn>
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

Sorry, I found this is not picked yet. This looks good to me, especially
non x86 arch. I would like to pick this and make another series to fix
this leakage problem on other architectures too.

Thanks,

On Mon, 10 Aug 2026 16:01:40 +0800, daichengrong <daichengrong@iscas.ac.cn> wrote:
> uretprobe replaces the original return address of a probed function with
> a trampoline address to capture function return events.
>
> After the trampoline is entered and the uretprobe handler completes, the
> original return address needs to be restored in the user register context
> to keep the register state consistent with the state before probing.
>
> Add an architecture-specific hook for restoring the original return
> address during uretprobe handling.
>
> The initial implementation adds support for RISC-V. Other architectures
> keep the default empty implementation until their corresponding restore
> logic is implemented.
>
> Signed-off-by: daichengrong <daichengrong@iscas.ac.cn>
> ---
> Change in v2:
>  - Rename arch_uretprobe_hijack_set_addr() to arch_uretprobe_restore_return_address() as suggested
>  
> v1: https://lore.kernel.org/all/20260717082331.27058-1-daichengrong@iscas.ac.cn/
> ---
>  arch/riscv/kernel/probes/uprobes.c | 7 +++++++
>  include/linux/uprobes.h            | 1 +
>  kernel/events/uprobes.c            | 5 +++++
>  3 files changed, 13 insertions(+)
>
> diff --git a/arch/riscv/kernel/probes/uprobes.c b/arch/riscv/kernel/probes/uprobes.c
> index eb177d0ce8ab..90ed8596e73f 100644
> --- a/arch/riscv/kernel/probes/uprobes.c
> +++ b/arch/riscv/kernel/probes/uprobes.c
> @@ -139,6 +139,13 @@ arch_uretprobe_hijack_return_addr(unsigned long trampoline_vaddr,
>  	return ra;
>  }
>  
> +void
> +arch_uretprobe_restore_return_address(unsigned long orig_ret_vaddr,
> +				  struct pt_regs *regs)
> +{
> +	regs->ra = orig_ret_vaddr;
> +}
> +
>  int arch_uprobe_exception_notify(struct notifier_block *self,
>  				 unsigned long val, void *data)
>  {
> diff --git a/include/linux/uprobes.h b/include/linux/uprobes.h
> index f548fea2adec..af5b633f92dd 100644
> --- a/include/linux/uprobes.h
> +++ b/include/linux/uprobes.h
> @@ -230,6 +230,7 @@ extern bool arch_uprobe_xol_was_trapped(struct task_struct *tsk);
>  extern int  arch_uprobe_exception_notify(struct notifier_block *self, unsigned long val, void *data);
>  extern void arch_uprobe_abort_xol(struct arch_uprobe *aup, struct pt_regs *regs);
>  extern unsigned long arch_uretprobe_hijack_return_addr(unsigned long trampoline_vaddr, struct pt_regs *regs);
> +extern void arch_uretprobe_restore_return_address(unsigned long orig_ret_vaddr, struct pt_regs *regs);
>  extern bool arch_uretprobe_is_alive(struct return_instance *ret, enum rp_check ctx, struct pt_regs *regs);
>  extern bool arch_uprobe_ignore(struct arch_uprobe *aup, struct pt_regs *regs);
>  extern void arch_uprobe_copy_ixol(struct page *page, unsigned long vaddr,
> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 6300b216012c..9a2e9ce4e398 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -1748,6 +1748,10 @@ void * __weak arch_uretprobe_trampoline(unsigned long *psize)
>  	return &insn;
>  }
>  
> +void __weak arch_uretprobe_restore_return_address(unsigned long orig_ret_vaddr, struct pt_regs *regs)
> +{
> +}
> +
>  static struct xol_area *__create_xol_area(unsigned long vaddr)
>  {
>  	struct mm_struct *mm = current->mm;
> @@ -2659,6 +2663,7 @@ void uprobe_handle_trampoline(struct pt_regs *regs)
>  		valid = !next_chain || arch_uretprobe_is_alive(next_chain, RP_CHECK_RET, regs);
>  
>  		instruction_pointer_set(regs, ri->orig_ret_vaddr);
> +		arch_uretprobe_restore_return_address(ri->orig_ret_vaddr, regs);
>  		do {
>  			/* pop current instance from the stack of pending return instances,
>  			 * as it's not pending anymore: we just fixed up original
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

