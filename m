Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767215;
	b=H9328BgbKl3RHIlVy2s/nOrccG/XUm3aHBeWBm4KGrAFjS9Qc9Rbqe8/aIe5I5V42g1d
	 903hqkmg8GQZiBkeOOl57PXoKNsIaroUp+iox0eSGjgJrDsmbkIAKrOl+62iMM2L+q0xQ
	 0tqElQiKjjhI0nhloFDd+FaeIjd5ouT1IOrE016VdJku7/4A1yT0nWkijiY3Y5D4wtdhV
	 3SwAaQsfVBfytabbW3K57FP80G/9iuc6FaIFR91IysKK6+hxewUjbSgeiVxd1zEPTr06T
	 ybWdGt3DPe9ZWF1dPnGpcDhIDCrFqpia35D3R2+vXHVehUAFnJfBL5CSAoCvDxyHuJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+wSKeHfb/cGF3HoqqMv5J9jKdmyVnpKzY3F/MEYMfGQ=;
	b=DyCQS7h2gv74Xyfc11IhujX7KZh0apV15tDT5jGpgkiOT5x3eo7RrWs0fwdVtwLNHv0D
	 m9icX8sIaqSznK4TupDXFOlAPEYpVMF5y4AAKZDoPuwM15JIjaLl613pliZG0xHy9t25U
	 rio0QaGHlsXbeu3d/wblbumTUUdQ7LW273D/UZH7C3xXNrE/XNkrUWWxrdp8TuHHHMHzI
	 vk8/u+72rV39xzeidhegLVC2MxslH6bG80UrHH99vupgvwglCvWQzDsox3lwksNyIJMxT
	 NWkEfMXyNJANZVC8h3hQpUreyPXxFHvI7QGkR3D0Tdr2qk6a6UuGb1pSLHIfwLLWN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2RrxDYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF70E606A334;
	Tue,  8 Dec 2026 22:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2RrxDYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321041F0092B;
	Tue,  8 Dec 2026 22:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767215;
	bh=+wSKeHfb/cGF3HoqqMv5J9jKdmyVnpKzY3F/MEYMfGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U2RrxDYIT3KPcaWkNJbXKcCBAkKMRlYTlLmouVZCkUZb0YGfKtsXqs42mw8DlpLmB
	 rTRLzsJGc0DXKzTiUUqBs9XV0cowim6roAFhalcOd8pgp34F6THXYUOKUfAUhrwWsE
	 SlWoi8+icaEAC3kmZ1kWirCINqV8VNOGlPVhHIhbRVZgVSdDrkTz0vjsQjEgd0yPmF
	 V5Sf0+3mV7Eo09+SinzTSkY4e+Ie+UkKU3PK594HnSL+QXBRIy23cT9Rm1/VLVRjM5
	 6Ci6Mhtx1LpmsHWhP+GfJsu9MpPTaQZimzcsb04pkSxD9sNhmG3lHB9UA8MPirHFrT
	 1sitsb8c/URPg==
Message-ID: <sashiko-outbox-257573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208213000.2441599-3-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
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
Date: Tue, 08 Dec 2026 22:00:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/fpu: arch_read_user_simd_reg() repeats full os_xsave() on
  every read
- [Low] x86/fpu: arch_read_user_simd_reg() comment falsely claims kprobe
  safety
--

commit 8ef95283b12bd513624218c4d88010b02d3dded4
Author: Derek Parker <deparker@redhat.com>

x86/fpu: Implement user SIMD register access

This commit implements arch_read_user_simd_reg() on x86-64 to read the
low 8 or 16 bytes of XMM0-XMM15 from the current task's fpstate, and
selects HAVE_USER_SIMD_REG_ACCESS.

> diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
> index 80a7f41cf3ad9..07062cf56ff07 100644
> --- a/arch/x86/kernel/fpu/core.c
> +++ b/arch/x86/kernel/fpu/core.c

[ ... ]

> @@ -492,6 +493,79 @@ int fpu_copy_uabi_to_guest_fpstate(struct fpu_guest =
*gfpu, const void *buf,
>  EXPORT_SYMBOL_FOR_KVM(fpu_copy_uabi_to_guest_fpstate);
>  #endif /* CONFIG_KVM */
> =20
> +#ifdef CONFIG_HAVE_USER_SIMD_REG_ACCESS
> +/*
> + * fpregs_lock() disables bottom halves, or preemption on RT. Check the
> + * corresponding nesting count before taking it. An unrelated critical
> + * section can set the same count. In that case we drop a sample.
> + */
> +static bool fpregs_lock_active(void)
> +{
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +		return preempt_count() & PREEMPT_MASK;
> +	return softirq_count();
> +}
> +
> +/*
> + * Read 8 or 16 bytes of one of the current task's user XMM registers.
> + *
> + * Save live user registers to fpstate as fpu_sync_fpstate() does, witho=
ut
> + * changing TIF_NEED_FPU_LOAD or forcing a restore on return to user spa=
ce.
> + *
> + * A kprobe can run in the middle of an FPU state change. For example, on
> + * guest exit fpu_swap_kvm_fpstate() switches the fpstate pointer back to
> + * the task before restoring its registers. Reject nested fpregs_lock()
> + * sections before taking a snapshot. Under the lock, kernel_fpu_allowed
> + * and is_guest tell us whether the kernel or a guest owns the registers.
> + */

[Severity: Low]
Is this comment accurate in claiming that fpregs_lock_active() makes
arch_read_user_simd_reg() safe to call from a kprobe?

include/linux/simd_regs.h requires a user probe with interrupts enabled
and forbids kernel probes.  fpregs_lock_active() only checks PREEMPT_MASK
or softirq_count(), missing irqs_disabled(), in_hardirq(), and in_nmi().

An x86 INT3 kprobe runs in NMI context with interrupts disabled via
exc_int3() -> irqentry_nmi_enter() -> do_int3(), where fpregs_unlock() ->
__local_bh_enable_ip() would hit lockdep_assert_irqs_enabled().  FPU
transitions with interrupts disabled also skip fpregs_lock().

Updating this comment and the commit message to match
include/linux/simd_regs.h, or also rejecting !in_task() || irqs_disabled(),
would keep the contract consistent.

[ ... ]

> +	if (!test_thread_flag(TIF_NEED_FPU_LOAD))
> +		save_fpregs_to_fpstate(fpu);

[Severity: Medium]
Does leaving TIF_NEED_FPU_LOAD clear cause arch_read_user_simd_reg() to
repeat a full os_xsave() on every register read in the same uprobe hit?

save_fpregs_to_fpstate() saves all enabled fpstate->xfeatures (including
AVX-512 and 8 KB AMX tile state), and XSAVEOPT/XSAVES modified tracking is
only cleared by XRSTOR/XRSTORS.  When a uprobe reads XMM0-XMM7, every call
re-saves the full xstate buffer just to copy 8 or 16 bytes.

Calling update_fpu_state_and_flag() without invalidating
fpu_fpregs_owner_ctx or fpu->last_cpu does not force a restore on return
to user space on the same CPU, because fpregs_restore_userregs() skips
restore_fpregs_from_fpstate() while fpregs_state_valid(fpu, cpu) holds.

Using update_fpu_state_and_flag() would limit a probe hit to one save, or
reading the live XMM register directly would avoid os_xsave() altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213000.2441=
599-1-deparker@redhat.com?part=3D2
