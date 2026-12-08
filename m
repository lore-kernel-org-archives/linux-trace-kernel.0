Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724091;
	b=alh9fCPG2+6ct6KLv7emJAazWU5WfRnY/YmDZigfish6dSl5fMzd+d7zUvU8jv4oOjIk
	 DTMCkjnmueVYG0kJu08VPKXx0m5yedbIbmXg1fyhd+FbERoPBeVvXjTKzVAaPQyg9iZ2r
	 VU0E7xYAJOe3l6BitjkET6GqKn66QTlBoouHcogf1QkCxGZb7vR5hjfgbEEWV2RObd+/C
	 v1LtXa9kPKx6wjHd/xwfAmYbIIxDaLlpLzUtdmW+1KyTq1CPEVMGkRHnxA9xdgXIWxXmu
	 gfIdOfm9Qo2oIH5UH6KzmVG8YLnxtiosvupMmJ0/FFatjYDUp+v+IbhevtrD1t9MReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZCeez9FaE08u92DlL0utyg7oWygYh5aJefwmUG7wodo=;
	b=rPD+uE3ZW9b6TOIRcSrYR6OpCyr3UHkgEyRPDc6N1VU29utYk0gCZVfL350HAdum7wou
	 kwHKn6n3jeo4F4CSMs7Hjh7BaZqrNWLqU36FAgSQOuDMfzSI/PONt4QMCl1UuXuSp0anj
	 jElrKcJItGkjw+eA/qD9/5+sQvMx6E8HNmjUVDSNmpzNhxZp5l+vMagL2qQHDEi4ZJmTD
	 QkwF4nYbSDEZk7rPNMOj5FGIrcIgNsNq25qxWeKpKHHDEscs5jeI4RhZzi4gi/8P1Lx1+
	 smyaw2Gw+NMcL6pQFks5qGDODE3pg3qbs+8t+FcboqRwPvCambNvgXC5zHkaXe2CmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/paSBWD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9761E606A31D;
	Tue,  8 Dec 2026 10:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/paSBWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36EE71F00A04;
	Tue,  8 Dec 2026 10:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724091;
	bh=ZCeez9FaE08u92DlL0utyg7oWygYh5aJefwmUG7wodo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B/paSBWDOp9kyOuBZywPznZ4rjE0IW89fq5c6g9Abr607HUXs5CHWFrux1xT1UfCh
	 /+CfObtisfFrBZ0/2jIrjsZvKZsJN5iAY6AUfSwTHzHJoB153feZDCRf2KTIZNkvRr
	 Y40fdaZYWhAVXbOw48qxVRC7/gDO+6mte7qlKPagPrCqq87ArrTW5BIp8CqpvT9rLf
	 lRDP95cSt7B78IZybXXqgfFYSe4P829FNYsBIcVXNhRXA5VaALOKSG8/RAd6GD2tbx
	 qwHLq4Z4Q7M4fbBJPXfpL04HuOIRoXDbHxQYA7CxK3okpxdkfhjVrX7T1wAfB6epFm
	 hsHTLhxxtQYcQ==
Message-ID: <sashiko-outbox-256131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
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
 Singh" <balbirs@nvidia.com>, "Justinien Bouron" <jbouron@amazon.com>, "Peter
 Xu" <peterx@redhat.com>
In-Reply-To: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
 <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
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
Date: Tue, 08 Dec 2026 10:01:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm: do_page_fault() masks addr on mmap_lock path for perf
  faults
- [Medium] mm: moving PERF_COUNT_SW_PAGE_FAULTS to mm_account_fault()
  changes UAPI
- [Low] mm: mm_account_fault() kernel-doc omits
  PERF_COUNT_SW_PAGE_FAULTS
--

commit bd1b4e471302ad875f3f720211fa19a580005da7
Author: Nam Cao <namcao@linutronix.de>

mm: Generalize PERF_COUNT_SW_PAGE_FAULTS

This commit removes the per-architecture PERF_COUNT_SW_PAGE_FAULTS perf
event calls from arch/*/mm/fault.c and emits the event centrally in
mm_account_fault().

Link: https://lore.kernel.org/lkml/20200707225021.200906-1-peterx@redhat.co=
m/

[ ... ]

> diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
> index 0a09d4ff77185..a177aff4d0d5b 100644
> --- a/arch/arm/mm/fault.c
> +++ b/arch/arm/mm/fault.c

[ ... ]

> @@ -382,8 +381,6 @@ do_page_fault(unsigned long addr, unsigned int fsr, s=
truct pt_regs *regs)
>  					 mm, addr, fsr, regs);
>  	}
> =20
> -	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
> -
>  	/*
>  	 * Privileged access aborts with CONFIG_CPU_TTBR0_PAN enabled are
>  	 * routed via the translation fault mechanism. Check whether uaccess

[Severity: Medium]
Does removing this call cause 32-bit ARM to lose the sub-page offset in
PERF_SAMPLE_ADDR on the mmap_lock path?

Later in do_page_fault(), the per-VMA lock path passes the unmasked addr to
handle_mm_fault(), while the mmap_lock fallback masks it:

arch/arm/mm/fault.c:do_page_fault() {
	...
	fault =3D handle_mm_fault(vma, addr & PAGE_MASK, flags, regs);
	...
}

With PERF_COUNT_SW_PAGE_FAULTS now emitted from mm_account_fault(), faults
that fall back to mmap_lock (such as kernel uaccess faults or VMA-lock
misses) report a page-aligned address instead of the exact faulting address.

Since __handle_mm_fault() already masks vmf.address internally while keeping
vmf.real_address unmasked, passing unmasked addr to handle_mm_fault() here
would avoid the regression.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c6..f9dd5b084880e 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -6866,8 +6866,7 @@ static vm_fault_t __handle_mm_fault(struct vm_area_=
struct *vma,
>   *
>   * This will take care of most of the page fault accounting.  Meanwhile,=
 it
>   * will also include the PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] perf counter
> - * updates.  However, note that the handling of PERF_COUNT_SW_PAGE_FAULT=
S should
> - * still be in per-arch page fault handlers at the entry of page fault.
> + * updates.
>   */
>  static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs=
 *regs,
>  				    unsigned long address, unsigned int flags,

[Severity: Low]
This comment still says mm_account_fault() only updates
PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN], omitting PERF_COUNT_SW_PAGE_FAULTS
itself.  Should it be updated to something like
PERF_COUNT_SW_PAGE_FAULTS[_MAJ|_MIN]?

[ ... ]

> @@ -6916,6 +6915,8 @@ static inline void mm_account_fault(struct mm_struc=
t *mm, struct pt_regs *regs,
>  	if (!regs)
>  		return;
> =20
> +	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
> +
>  	if (major)
>  		perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS_MAJ, 1, regs, address);
>  	else

[Severity: Medium]
Can moving PERF_COUNT_SW_PAGE_FAULTS into mm_account_fault() break userspace
that relies on counting faults not resolved in handle_mm_fault()?

Since commit bce617edecad ("mm: do page fault accounting in
handle_mm_fault"), PERF_COUNT_SW_PAGE_FAULTS has been emitted at fault entry
across architectures so it covers all faults, not only resolved ones.

Because mm_account_fault() runs at the end of handle_mm_fault() and skips
VM_FAULT_RETRY and VM_FAULT_ERROR, this drops intentional userspace-handled
faults such as PROT_NONE write barriers and UFFD_FEATURE_SIGBUS faults.

Making PERF_COUNT_SW_PAGE_FAULTS identical to MAJ + MIN removes the only
perf software event that can observe permission-denied or failed faults.

Emitting the event at fault completion also shifts PERF_SAMPLE_TIME past
mmap_lock contention or blocking waits, can record samples on a different
CPU after task migration, and changes kernel callchains from fault entry to
mm_account_fault().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796634200.gi=
t.namcao@linutronix.de?part=3D1
