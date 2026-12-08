Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724093;
	b=06ZRqgOTQG+Tj4IFPL2FHfGv35fNI5kPnASTzj2sphl+RKvM17BhZMIIk7JxZ/kwH1sD
	 uruus0FAZNhx9XaqQX9h0A18Vy1L82xYnSn5Fgzrtrv9yt3hNUTzw8beR1SNA+kFdWTs2
	 H3SrBklHO/djpQQzT/GGJynbwmQAvpgDgeefWmM8T8qGM4Ti8rXVLXV2r3AjSXqkSs5io
	 xEQoUJh7YPtQVCAfRqSG8M3Dd5pj5AnG6nC9+cLWYXf5QZuQGqgz4lYXWW8JU8AzjlNDP
	 17t6zGbdoHGsJzExNJx25kHB2F+I2oegSF/4Fu02kXEG14iKQ4qiye/Xbplu8+CCSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TeewtjwoBatxzQORmJ2cPKifSnZX20TRgLzi3U4MIFY=;
	b=0J6dieluzRmQ+0ML+/oeKJ62chv8vYW9zu2ChjJX3uCtkVhVVEXE2h1fzrLb1F80GKKf
	 YB3Uk3hyQ5MhzzU4m10bPNCoUukvJfIjPiZvTS6PcovD5oS6SLLF3Sm5FZJtkjPePKaiW
	 YmOtuznEpuySLFLvbdSmM3ZrLIp9paLFoaIDQ0nb67GcGHv9uatIwFI6JoXTOXi3TdhuM
	 hpn6vg7CC/GT/e0kS5EGBCytqUnnEy8K80JXDgpb+5eI9lQ585+0hFcxuXLxE91/bvDh7
	 EwL2+7U3dpnBWW025M4gogm/0iNebjwj73neDpb8yhLTrGgEMLDc5K6IU62fUwySE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khjs4zTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AA6606A31D;
	Tue,  8 Dec 2026 10:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khjs4zTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA571F00A04;
	Tue,  8 Dec 2026 10:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724092;
	bh=TeewtjwoBatxzQORmJ2cPKifSnZX20TRgLzi3U4MIFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Khjs4zTvTXb/MGha4I/8iImW9i25D4Hlxy8uOYuT/Wz/3eNnjL6VaEQsOK+lTTpsa
	 T7ODytvpTdnWYCxi4MZJyD1iw8vOXjF+wImFZZ3zRyGNZ6M5Va/8yLiCXFUG8BZF0h
	 t6ZULVp2t4pNMV52+h+OkY/ovzEE7B1bVhTmczQfWc7q9fLbQ1GhLYLjgGP4m9DT6a
	 UYbt/ZN/ghlafSZiXDcvVbrSP8dRK4hKIbsln38Tyllbnke5XXd5TlIo5jvBFswQ9r
	 wWzAZv4zxKtpJ/iMJih+CdMJh6t2piINrgIc5Ht7DtnzOeMFl79/Vt4XHoJXHX3oRh
	 WGf7Nffegj8+Q==
Message-ID: <sashiko-outbox-256132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm: Generalize page fault trace points
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Justinien Bouron" <jbouron@amazon.com>
In-Reply-To: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
 <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:01:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm: passing FAULT_FLAG_* as error_code breaks page_fault
  tracepoint ABI
- [High] mm: mm_account_fault() drops kernel/failed faults and delays
  tracing
- [Medium] rv/pagefault: post-fault tracing races with RT/PI-boost state
  changes
- [Low] mm: mm_account_fault() skips page_fault tracepoints when regs is
  NULL
--

commit 3ee73ef90149400e18092dbc8fe5268e4ae5058c
Author: Nam Cao <namcao@linutronix.de>

mm: Generalize page fault trace points

This commit removes the page_fault_user and page_fault_kernel tracepoint
calls from the x86 and RISC-V page fault handlers and moves them into
mm_account_fault() in mm/memory.c so all architectures share them.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/

> diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
> index 6e769477bf4db..a6cda486ee153 100644
> --- a/arch/x86/mm/fault.c
> +++ b/arch/x86/mm/fault.c

[ ... ]

> @@ -1454,22 +1451,10 @@ void do_user_addr_fault(struct pt_regs *regs,
>  }
>  NOKPROBE_SYMBOL(do_user_addr_fault);
> =20
> -static __always_inline void
> -trace_page_fault_entries(struct pt_regs *regs, unsigned long error_code,
> -			 unsigned long address)
> -{
> -	if (user_mode(regs))
> -		trace_page_fault_user(address, regs, error_code);
> -	else
> -		trace_page_fault_kernel(address, regs, error_code);
> -}
> -
>  static __always_inline void
>  handle_page_fault(struct pt_regs *regs, unsigned long error_code,
>  			      unsigned long address)
>  {
> -	trace_page_fault_entries(regs, error_code, address);
> -
>  	if (unlikely(kmmio_fault(regs, address)))
>  		return;

[Severity: High]
Does moving these tracepoints out of fault entry and into mm_account_fault()
drop kernel-address faults, failed faults, and signal-aborted retries while
shifting the remaining events from fault entry to fault exit?

mm_account_fault() runs only at the end of handle_mm_fault() and returns
early on VM_FAULT_RETRY and VM_FAULT_ERROR.  On x86, kernel-address faults
go through do_kern_addr_fault() and never reach handle_mm_fault().

As a result, exceptions:page_fault_kernel stops firing for kernel addresses
(such as 32-bit vmalloc_fault() or get_kernel_nofault() fixups) and only
fires for successful kernel accesses to user VMAs.  RISC-V similarly loses
vmalloc_fault(), no_context(), and supervisor SR_SUM faults.

Faults rejected before handle_mm_fault() (such as !vma or access_error()),
faults returning VM_FAULT_ERROR, and retries aborted by a fatal signal are
also dropped.  This creates blind spots for the in-tree RV rtapp/pagefault
monitor and inverts trace ordering relative to nested kmem or block events.

> diff --git a/mm/memory.c b/mm/memory.c
> index f9dd5b084880e..a1a36dcdf0b2e 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -6915,6 +6919,11 @@ static inline void mm_account_fault(struct mm_stru=
ct *mm, struct pt_regs *regs,
>  	if (!regs)
>  		return;

[Severity: Low]
Will the early return on !regs leave these tracepoints silent on
architectures that pass NULL for regs?

arch/um/kernel/trap-mmu.c:handle_page_fault() unconditionally calls
handle_mm_fault() with regs =3D NULL, so UML exposes both tracepoints in
tracefs without ever emitting events.  sparc32 force_user_fault() likewise
passes NULL for regs and skips tracing on that path.

A few smaller gaps remain for the generalization: 32-bit ARM's
do_page_fault() passes addr & PAGE_MASK on the mmap_lock path instead of
unmasked addr, the comments in mm_account_fault() still claim !regs only
skips perf events, and RV_MON_PAGEFAULT still depends on X86 || RISCV.

> =20
> +	if (user_mode(regs))
> +		trace_page_fault_user(address, regs, flags);
> +	else
> +		trace_page_fault_kernel(address, regs, flags);

[Severity: High]
Does passing mm's internal flags as the third argument break the ABI of
exceptions:page_fault_user and exceptions:page_fault_kernel?

include/trace/events/exceptions.h records the third argument as the
user-visible error_code field.  Previously x86 passed the hardware
X86_PF_* error_code and RISC-V passed regs->cause.

FAULT_FLAG_* bit positions collide with those hardware codes (on x86 bit 0
changes from X86_PF_PROT to FAULT_FLAG_WRITE, and bit 1 from X86_PF_WRITE
to FAULT_FLAG_MKWRITE) and drop attributes like X86_PF_PROT and X86_PF_PK.

Because enum fault_flag is also an unstable kernel-internal bitmask encoding
retry and locking state, existing perf, trace-cmd, and eBPF consumers will
misdecode every traced fault event.

[Severity: Medium]
Can firing these tracepoints after handle_mm_fault() completes race with
scheduling or priority-inheritance changes in the RV pagefault monitor?

In kernel/trace/rv/monitors/pagefault/pagefault.c, ltl_atoms_fetch() checks
rt_or_dl_task(current) when the tracepoint fires.  Because handle_mm_fault()
can sleep, current->prio can change on another CPU before mm_account_fault()
runs:

CPU0 (PI-boosted task)            CPU1 (RT waiter)
handle_mm_fault()
  __handle_mm_fault()
    ... sleeps on I/O or lock
                                  waiter times out / drops PI boost
                                  task->prio reverts to normal
  mm_account_fault()
    trace_page_fault_user()
      ltl_atoms_fetch()
        rt_or_dl_task(current)    <-- false negative (sees non-RT)

Conversely, a non-RT task promoted via sched_setscheduler() while blocked in
handle_mm_fault() triggers a false-positive violation (and any configured RV
reactor) when it wakes up and completes the fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796634200.gi=
t.namcao@linutronix.de?part=3D2
