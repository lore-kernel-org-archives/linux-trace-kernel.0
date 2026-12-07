Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680883;
	b=OH+4qHMdq3xLgqL3nDksTa1P9G8f/EZDcr4hUFcjZiA9wiAXXQ84TKo9BI7I7rwzITha
	 CL2uK96mbAQOghs6cK3z5nPIJW8qj03Q0WyhdmyWGTUpdSl/1EuvRxlUX7OuejZ2LhPm8
	 BWVmcHAOY76cxvMSq+/yULh+YswEVBfO7ddzPv5WIOET0NTmsJ8aZBiosLl2OBhMW4h+0
	 qged/G/bZzEV+S6AeLPgOC3EppT/r8D50I/TwTcdgSa3KPF6g2noLE8r304PiYJnDfPN4
	 UMwNPmDSsw2E81s7EP2srM8wjVzk8Cv6G8TTUqRIHsNMd/ZMNAmX4EO+9439lbp3MOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3FONU5f84D8dFVQ400sA64olPTmo/RYn7yWz49aNgZo=;
	b=sQB50eT67lhTnNdWxLlqXloioZL9EvAAIo0BMSogUdcQC2ToIB7L+5Exkavo+ifI/Q/3
	 3ipDIeR9AopdadSc+BVVjyodUOvpk5D8G5srzm0I6loAIzvMmPaMHaViX2QtdVMH/Ep1v
	 rPtsWEpYaAsAyBM6oCoT0Prp7laiUhJ4OY/8KkNo4hFBZxcvttm813s6MpmshjA9vKrql
	 RpSXnb0xSD3E7bTKbuoWdgQT1phs+GvubkiZuGLd8mTuf1fpgxOXe+A5Z+yXBkqz/wq9P
	 ZEM6+jsU1563yjJQ9D7TCVpuiT1pLdRHk3imxCTJx0wcIn/5M22qpjkI2HHFdAKcNrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLC3Zw2s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCC9606A31D;
	Mon,  7 Dec 2026 22:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLC3Zw2s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA851F00936;
	Mon,  7 Dec 2026 22:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680882;
	bh=3FONU5f84D8dFVQ400sA64olPTmo/RYn7yWz49aNgZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KLC3Zw2ss/4RxmPhQrSWoZw6748MXvVJayS5WfOudBZrLc7Ye8LJ5il01KE37RAMP
	 fnJ5YSkkwrfrR8CeklQrTWy1JRot7facfawfcAfNImeVVhbnhXmiBsySK05fpmhVpG
	 eP4cj0YMHI3/Vs0IDT5QOPNo+nVXPvGnjxifFE/Z99nfWYVOjcoWnBVeTdr+Y7OSCN
	 Iyi5lhaMvAyTwvfXTarMvMgh9h5igbAwLLMopMuNPyuwzTgn0BxBkayjmq3PTPn8Bl
	 JBsCHTvsSDPyWZxyPMfiU3Edjh+hELgahm88AlBdXTLePtTrPvmKj2TtuGu9zD1Iu6
	 2jsh4dUfsa/BA==
Message-ID: <sashiko-outbox-255229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 4/8] x86: unwind_user: Support Minimal DWARF CFI
 user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207212625.1532012-5-irogers@google.com>
References: <20261207212625.1532012-1-irogers@google.com>
 <20261207212625.1532012-5-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:01:22 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] x86/unwind_user: unconditional CFI adds per-sample mmap_lock
  contention
- [Medium] unwind_user: per-phdr copy_from_user() without early break in
  ELF parsers
- [Medium] x86/unwind_user: CFI causes uncached, unbatched, and doubled
  uaccess
--

commit afb309c733b668257a83dbbaf052294ad70af64c
Author: Ian Rogers <irogers@google.com>

x86: unwind_user: Support Minimal DWARF CFI user unwinding

This commit implements unwind_user_cfi_arch() for x86-64 and IA-32 compat
user tasks and selects HAVE_UNWIND_USER_CFI on X86_64.

> diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
> index 3159852fd6b3e..750aa61fec34c 100644
> --- a/arch/x86/Kconfig
> +++ b/arch/x86/Kconfig
> @@ -300,6 +300,7 @@ config X86
>  	select HAVE_SYSCALL_TRACEPOINTS
>  	select HAVE_UACCESS_VALIDATION		if HAVE_OBJTOOL
>  	select HAVE_UNSTABLE_SCHED_CLOCK
> +	select HAVE_UNWIND_USER_CFI		if X86_64
>  	select HAVE_UNWIND_USER_FP		if X86_64
>  	select HAVE_USER_RETURN_NOTIFIER
>  	select VDSO_GETRANDOM			if X86_64

[Severity: High]
Does selecting HAVE_UNWIND_USER_CFI unconditionally introduce per-sample
mm->mmap_lock contention on x86_64 deferred user unwinding?

With HAVE_UNWIND_USER_CFI selected and no opt-out, unwind_user_start() tries
CFI before lockless frame-pointer unwinding on every deferred perf sample
(perf_callchain() -> unwind_user_faultable() -> unwind_user()).

Because unwind_user() zeroes its stack-local unwind_user_state on every cal=
l,
find_user_eh_frame_hdr() acquires mmap_read_lock_killable(mm) for every
executable VMA in the trace, and re-acquires it within a walk whenever more
than 4 executable VMAs thrash the round-robin cfi_cache.

Under multithreaded perf profiling, this bounces mm->mmap_lock across cores,
serializes against mmap/munmap/mprotect/brk writers, and faults cold
.eh_frame_hdr and .eh_frame pages even for binaries with frame pointers.

[Severity: Medium]
Can parse_user_elf64_eh_hdr() and parse_user_elf32_eh_hdr() in
kernel/unwind/user_cfi.c avoid issuing a separate copy_from_user() for each
ELF program header?

Both loops iterate through all e_phnum headers (up to USER_CFI_MAX_PHDRS)
with an unbatched copy_from_user() per entry and never break once both
PT_LOAD (p_offset =3D=3D 0) and PT_GNU_EH_FRAME have been found.

Because cfi_cache is discarded after every sample, each DSO lookup per perf
sample incurs up to 65 separate copy_from_user() and SMAP stac()/clac()
round-trips on x86_64.

Batching the program header reads (or using user_read_access_begin()) and
breaking once have_load0 && have_eh are set would avoid the repeated
user-copy transitions.

[Severity: Medium]
Will enabling CFI-first unwinding on x86_64 cause avoidable per-frame
uaccess overhead in dwarf_cfi_unwind_user_eh_frame_hdr()?

In kernel/unwind/dwarf_cfi.c, the binary-search loop executes an out-of-line
8-byte copy_from_user() with SMAP stac()/clac() on every iteration (12 to 22
calls per frame for typical binaries) instead of bracketing the validated
table range with user_read_access_begin() and unsafe_get_user().

In addition, unwind_user_cfi_cache only stores the VMA bounds and header
address/size rather than the parsed table_uaddr, fde_cnt, and table_enc, so
the 28-byte .eh_frame_hdr prefix is re-copied and re-decoded on every frame
even on a cache hit.

Finally, on an -ENOENT miss for a non-topmost frame, unwind_user_next_cfi()
in kernel/unwind/user_cfi.c repeats find_user_eh_frame_hdr() and the full
binary search at state->ip just to check row.signal for signal trampolines
without a leading NOP, doubling the lookup cost before falling back to FP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212625.1532=
012-1-irogers@google.com?part=3D4
