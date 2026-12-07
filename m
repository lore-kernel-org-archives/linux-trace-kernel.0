Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681713;
	b=b5IltVyx7WbahY61v2+RzuS2kloHNTgRVH8c320+ugb0ZNCfmohgkVw2/uEXtQRAnpMz
	 LqRtWDPRq2CIRr6jrcFUUoR7lAnzDUG6sf8AtTAjLV4U0njhFqmG1LVF/iuduqiul05Vj
	 6zdZdbDAu50XE9mc9+/KCKZCOyS79bPjGU31pTdcgGjvvTI/xSMEDUTSLoB5PciyiriqH
	 dAA9sOzx9M49746a0djdVCUVGDkGqLih/AMHdZ6JlxIswME9ei4SxkVWrlDN0r4PamUfK
	 /CFfLuxXKqbV+s0Vau+mGGOgImeu3tDNzZPo/O23LsU55VxvApXzK7nREfdUeoxRywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=e2dxlO/FiBKqqom64+t2Te8VadeVOSyKcGDiC3rJiAY=;
	b=iVC1ZS4Crl3ab7Bgua6PZ17c/kQvf1Z5NH9zulWV1p6EcNO4Z57f53vfXICFWsA9iN3b
	 JBuEWminD9zT98nxcsD1EvJUqycihqh3CSY8NaFYVXq4OCoNK58h0n9l4USPRIz6qYfqG
	 EH/v/2z/VD5wNO7JqWolZFmKz+zwy2S4uM4XCtpmkfB1ERQ2bGqOVp2GnmQlZPZSJzJlx
	 IbR7IVcPbJEeCZkeOWBBtrVAgcoBnWGkfwhg39D8xWBGiLgsJXz/60fPvAwcwKRhBlX95
	 +PALZmBMKM7Y4vLMVIovyXKmS8fAxuhl3mN/wmovOXTXJiVd/4GYf1MBDbPb6XLBKSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQfeTU1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A422606A334;
	Mon,  7 Dec 2026 22:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQfeTU1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C151F00936;
	Mon,  7 Dec 2026 22:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681713;
	bh=e2dxlO/FiBKqqom64+t2Te8VadeVOSyKcGDiC3rJiAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQfeTU1LTWLnt9R/X2uX0LLKAvq+JZzOmBrdNqJTJgPzZmI73E8VboAFr4OSMhZ4B
	 r6CA0zBPPKGTwRDAIDPdSV5OEOCpKpZbRxcKHtfYW1qacrlpwQ4APoiaCL/3NHxvlg
	 9ea1wHbojkUdy25kUQBqyBO8dfH9aofqb8UO3Q+uHIURqqovpqFy+t/XNT/YoQmTmf
	 MbdNGwHOeI+o15i9E6YRZVTNeWRSS5JoxQYlyagfisWrisVyASBTOA5Hg8+X9dXFcA
	 lgfg2e6hLcWW2GcpARjO9cyreJ5HAQmCcwAMPxoo205gGwx0GQVHdSsHcBuQLAkO5O
	 Zislxs09wrxhw==
Message-ID: <sashiko-outbox-255259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 6/8] riscv: unwind_user: Support Minimal DWARF
 CFI and FP user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207212625.1532012-7-irogers@google.com>
References: <20261207212625.1532012-1-irogers@google.com>
 <20261207212625.1532012-7-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:15:12 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] riscv: unwind_user_sigreturn() misses nested signals at
  sigret + 4
- [Low] riscv: stale ra_valid triggers empty vDSO FDE after sigframe
  failure
--

commit fe5961f484061b54c96d27d8c469171ef798f167
Author: Ian Rogers <irogers@google.com>

riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding

This commit wires up DWARF CFI and frame-pointer user unwinding on
MMU-enabled RISC-V kernels, adding arch/riscv/include/asm/unwind_user.h
and rt_sigreturn trampoline unwinding in unwind_user_sigreturn() and
compat_unwind_user_sigreturn().

> diff --git a/arch/riscv/kernel/signal.c b/arch/riscv/kernel/signal.c
> index 6f6f3315bc095..bf798263ac931 100644
> --- a/arch/riscv/kernel/signal.c
> +++ b/arch/riscv/kernel/signal.c

[ ... ]

> +bool unwind_user_sigreturn(struct unwind_user_state *state)
> +{
> +	struct mm_struct *mm =3D current->mm;
> +	struct rt_sigframe __user *frame;
> +	struct user_regs_struct sc_regs;
> +	unsigned long sigret;
> +
> +	if (!mm)
> +		return false;
> +
> +	if (IS_ENABLED(CONFIG_COMPAT) && state->ws =3D=3D 4)
> +		return compat_unwind_user_sigreturn(state);
> +
> +	if (state->ws !=3D sizeof(unsigned long) || !mm->context.vdso ||
> +	    (state->sp & (sizeof(unsigned long) - 1)))
> +		return false;
> +
> +	frame =3D (struct rt_sigframe __user *)state->sp;
> +	sigret =3D (unsigned long)VDSO_SYMBOL(mm->context.vdso, rt_sigreturn);
> +	if (state->ip !=3D sigret &&
> +	    !(state->topmost && state->ip =3D=3D sigret + 4))
> +		return false;

[Severity: Medium]
Should this check (state->topmost || state->signal) instead of only
state->topmost?

If a second signal interrupts a task at the ecall instruction (sigret + 4)
of __vdso_rt_sigreturn, unwinding the inner sigframe sets
state->ip =3D sigret + 4, state->signal =3D true, and state->topmost =3D fa=
lse.

On the next step this check fails and falls through to the empty
.cfi_signal_frame FDE in the vDSO, emitting a duplicate trampoline frame
(or following a stale ra) instead of unwinding the outer sigframe.

Checking (state->topmost || state->signal) matches unwind_user_next_cfi(),
and compat_unwind_user_sigreturn() in arch/riscv/kernel/compat_signal.c
has the same issue.

> +
> +	if (copy_from_user(&sc_regs, &frame->uc.uc_mcontext.sc_regs,
> +			   offsetofend(struct user_regs_struct, s0)))
> +		return false;
> +
> +	if ((sc_regs.sp & (sizeof(unsigned long) - 1)) || !sc_regs.pc)
> +		return false;

[Severity: Low]
Can returning false here with state->ra_valid still true cause
unwind_user_next() to self-step through the empty vDSO FDE?

When a task is sampled inside __vdso_rt_sigreturn and sigframe recovery
fails (for instance sc_regs.pc =3D=3D 0 after a NULL function pointer
SIGSEGV), falling through to CFI unwinding hits the empty
.cfi_signal_frame FDE with ra =3D same and sp =3D same.

Because unwind_user_next_common() allows new_sp =3D=3D state->sp when
state->ra_valid and signal are both true, it advances to state->ra and
emits a spurious duplicate trampoline frame (or follows a stale ra)
instead of stopping.

Clearing state->ra_valid or setting state->done =3D true before returning
false (here and in compat_unwind_user_sigreturn()) would stop the unwind
cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212625.1532=
012-1-irogers@google.com?part=3D6
