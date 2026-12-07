Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680328;
	b=q3l8v4OMDH5Kq9bF2K+6b0RVcLpqB/QzAzWcD6OHigMx0NgfVouHWVZ90lEKfmx/EO6I
	 +nKuV/vL1bHspzQXrlqPIhW/EmI0GLSmqVn4DpXeMT/EojfhuFjM8Yi5KOozBv4l6oRnc
	 psg7C1ofRpzQVzRgicPtTyQKHBIZ9XZwceLznoPTswefIsL8iVs6qsZWh6/B930bYBxAS
	 vN9M2+Xyt5/GLdpoSdrZ0d1zLLXnyHxdhHHupRxTHdxrJSLekNGlNHz1b7GiyFrgsPMRR
	 zeeU5Ufa4jxF8eKABXLOmOGJxT9hLTKWM+12C8FmiJ7piavukg9HSlFQbqQEPxXCBpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IEmShmrNGau0dMziGQk+zv7EztYo6/2OynXfUwhXMls=;
	b=A+sN7x44odZQ7l80kNT4AKxtsKF7EFOe3aaPwlz1M2Jh6OPgtTfD7b56GtYU6ThW7Y8H
	 vVzRepFP2gP4JYIXm4pR6CQrl82Uo6Mhc65jabfmgyzSbEVLTPXgAzS6tpax3WXpp2fZv
	 Vlx5KC2lIuoTYT7wkQFQb868OMR7MPXKQv/vEfNsbDg0VMfKivBGiROM17SkvSpmHrgKm
	 l6YualkmyI+pDgb2Pv4aSq8SQdDz2/vWLDFySdxrN5b3ZgKrU5aAiu5CkYlQjuJvxEvsQ
	 E592RMMMXynaMl8gRvIxMNeEJC6CCM9OcpY+RTNuKB3TlHiaM1lmDTqHNTBrfC+1yzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWC1VgnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D696B606A31C;
	Mon,  7 Dec 2026 21:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWC1VgnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8C11F00936;
	Mon,  7 Dec 2026 21:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680328;
	bh=IEmShmrNGau0dMziGQk+zv7EztYo6/2OynXfUwhXMls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MWC1VgnAxS5r0ZS5d0lAvBDGWIKp1iUNEWl3XYlX9USDUNT3jd1+zYjx9fmTSKm9c
	 r6Ja93VIvay2u/9KT1qIBau3l8VlQvXfzRLEgqvOKNynbreTSVF9C37bWOX18j9QEN
	 bDNgyrdYs5nGcLMzcm+Gkvy3W/jpJti072gAfL2h7TFBtKiKewwkOyPKgrNyK7JtSr
	 t8eCmrajDck2CL2LC4cRmFirOTsfxFqvcsGY0VFXGP6Dk3EANBkQeNRISD7y8bC41C
	 89MhW0eErmN0lybkNtV+WXLgiRnlSiI4GvAk8IFwalJMKr8Tx4UUdKt9BlUkIR5C/W
	 V1i9lZV3ZEEmA==
Message-ID: <sashiko-outbox-255212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 3/8] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207212625.1532012-4-irogers@google.com>
References: <20261207212625.1532012-1-irogers@google.com>
 <20261207212625.1532012-4-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:52:08 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] unwind_user: unconditional CFA alignment check rejects signal
  frames
- [Medium] unwind_user: per-sample mmap_lock contention and double VMA
  walk in CFI
- [Low] unwind_user: unhandled REGISTER rules in
  unwind_user_next_common()
- [Low] unwind_user: unchecked signed offset wraparound in
  unwind_user_next_common()
- [Low] unwind_user: unwind_user_next_cfi() repeats search and mmap_lock
  on ENOENT
--

commit 3a147d914becb096116f3dee6f6874dabbd23ed7
Author: Ian Rogers <irogers@google.com>

unwind_user: Support Minimal DWARF CFI user-space unwinding

This commit extends the generic user-space unwinder with Minimal DWARF
CFI support via ELF PT_GNU_EH_FRAME tables, adding per-walk VMA caching,
signal-frame handling, and explicit CFA/register recovery rules.

> diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
> index 90ab3c1a205ef..fe4c1726e23a5 100644
> --- a/kernel/unwind/user.c
> +++ b/kernel/unwind/user.c

[ ... ]

> @@ -26,62 +37,208 @@ get_user_word(unsigned long *word, unsigned long bas=
e, int off, unsigned int ws)

[ ... ]

>  	/* Get the Canonical Frame Address (CFA) */
> -	if (frame->use_fp) {
> -		if (state->fp < state->sp)
> +	switch (frame->cfa_rule) {
> +	case UNWIND_USER_CFA_SP:
> +		if (!state->sp_valid)
> +			return -EINVAL;
> +		cfa =3D state->sp + frame->cfa_off;
> +		break;
> +	case UNWIND_USER_CFA_FP:
> +		if (!signal && state->fp < state->sp)
> +			return -EINVAL;
> +		cfa =3D state->fp + frame->cfa_off;
> +		break;
> +	case UNWIND_USER_CFA_SP_INDIRECT:
> +		if (!state->sp_valid ||
> +		    get_user_word(&cfa, state->sp, frame->cfa_off, state->ws))
> +			return -EINVAL;
> +		break;
> +	case UNWIND_USER_CFA_FP_INDIRECT:
> +		if ((!signal && state->fp < state->sp) ||
> +		    get_user_word(&cfa, state->fp, frame->cfa_off, state->ws))
> +			return -EINVAL;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	/* Make sure that the CFA is word aligned */
> +	if (cfa & (state->ws - 1))
> +		return -EINVAL;

[Severity: Medium]
Should the CFA word-alignment check be skipped when signal is true?

Later in unwind_user_next_common(), the alignment check on new_sp is
guarded by !signal, but this check rejects cfa unconditionally.

For signal trampolines using UNWIND_USER_CFA_SP_INDIRECT (such as glibc
x86-64 __restore_rt, where CFA holds the interrupted RSP and FP/RA are
loaded via old_sp), an asynchronous signal arriving with a misaligned SP
fails here and truncates the stack walk at the signal frame.

> +	/* Get the caller Stack Pointer (SP) */
> +	switch (frame->sp_rule) {
> +	case UNWIND_USER_REG_SAME:
> +		new_sp =3D cfa;
> +		break;
> +	case UNWIND_USER_REG_VAL_OFFSET:
> +		new_sp =3D cfa + frame->sp_off;
> +		break;

[ ... ]

>  	/* Make sure that stack is not going in wrong direction */
> -	if (cfa <=3D state->sp)
> +	if (frame->ra_rule =3D=3D UNWIND_USER_REG_SAME) {
> +		if (!state->ra_valid || (!signal && new_sp < state->sp))
> +			return -EINVAL;
> +	} else if (!signal && new_sp <=3D state->sp) {
>  		return -EINVAL;
> +	}

[Severity: Low]
Can signed offset wraparound bypass the monotonic stack-progress check?

frame->cfa_off and frame->sp_off are signed 32-bit offsets decoded from
user .eh_frame tables (such as DW_CFA_def_cfa_sf or DW_CFA_val_offset_sf)
and added to unsigned long bases without overflow or underflow checks.

If state->sp or cfa is smaller than -offset, the addition wraps near
ULONG_MAX and satisfies new_sp > state->sp, storing a wrapped address in
state->sp instead of returning -EINVAL (for instance when only new_sp
wraps via UNWIND_USER_REG_VAL_OFFSET).

On 32-bit compat tasks (ws =3D=3D 4), adding a positive offset near 4 GiB
similarly crosses the 32-bit address limit without being rejected.

[ ... ]

>  	/* Get the Frame Pointer (FP) */
> -	if (frame->fp_off && get_user_word(&fp, cfa, frame->fp_off, state->ws))
> +	switch (frame->fp_rule) {
> +	case UNWIND_USER_REG_SAME:
> +		fp =3D state->fp;
> +		break;
> +	case UNWIND_USER_REG_OFFSET:
> +		if (get_user_word(&fp, cfa, frame->fp_off, state->ws))
> +			return -EINVAL;
> +		break;
> +	case UNWIND_USER_REG_FP_OFFSET:
> +		if (get_user_word(&fp, state->fp, frame->fp_off, state->ws))
> +			return -EINVAL;
> +		break;
> +	case UNWIND_USER_REG_SP_OFFSET:
> +		if (!state->sp_valid ||
> +		    get_user_word(&fp, old_sp, frame->fp_off, state->ws))
> +			return -EINVAL;
> +		break;
> +	case UNWIND_USER_REG_UNDEFINED:
> +		fp =3D 0;
> +		break;
> +	default:
>  		return -EINVAL;
> +	}

[Severity: Low]
Are UNWIND_USER_CFA_REGISTER and UNWIND_USER_REG_REGISTER meant to be
handled here?

user_cfi.c translates DWARF_CFI_CFA_REGISTER and DWARF_CFI_RULE_REGISTER
and populates cfa_reg, sp_reg, fp_reg, and ra_reg in struct
unwind_user_frame, but unwind_user_next_common() never handles those
rules or reads any of the *_reg fields.

In particular, when .eh_frame emits DW_CFA_register for the frame pointer,
CFA, caller SP, and RA have already been recovered, yet this switch
returns -EINVAL and truncates the walk instead of degrading fp to 0 as it
does for UNWIND_USER_REG_UNDEFINED.

[ ... ]

> diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
> new file mode 100644
> index 0000000000000..c470025b428f5
> --- /dev/null
> +++ b/kernel/unwind/user_cfi.c
> @@ -0,0 +1,404 @@

[ ... ]

> +static bool lookup_vma_elf_base_locked(struct mm_struct *mm, unsigned lo=
ng ip,
> +				       unsigned long *vma_start,
> +				       unsigned long *vma_end,
> +				       unsigned long *elf_base)
> +{
> +	struct vm_area_struct *vma =3D vma_lookup(mm, ip);

[ ... ]

> +	target_file =3D vma->vm_file;
> +	{
> +		VMA_ITERATOR(vmi, mm, vma->vm_start);
> +
> +		while (steps++ < USER_CFI_MAX_VMA_STEPS &&
> +		       (prev =3D vma_prev(&vmi)) !=3D NULL) {

[ ... ]

> +	/*
> +	 * Resolve the executable VMA and its base ELF mapping (pgoff =3D=3D 0)
> +	 * under mmap_read_lock, then drop mmap_read_lock BEFORE any faultable
> +	 * copy_from_user() calls.
> +	 */
> +	if (mmap_read_lock_killable(mm))
> +		return -EINTR;
> +
> +	found_base =3D lookup_vma_elf_base_locked(mm, ip, &vma_start, &vma_end,
> +						&elf_base);
> +	mmap_read_unlock(mm);
> +
> +	if (!vma_end)
> +		return -ENOENT;
> +
> +	slot =3D state->cfi_cache_next++ % ARRAY_SIZE(state->cfi_cache);

[Severity: Medium]
Won't acquiring mm->mmap_lock on every VMA miss cause contention under
deferred perf callchain sampling?

unwind_user() allocates unwind_user_state on the stack and zeroes
cfi_cache[4] on every call, so every deferred perf sample starts cold.
With UNWIND_USER_TYPE_CFI tried before FP, each sample acquires
mm->mmap_lock and re-parses ELF headers for every executable VMA.

On multi-threaded workloads, this creates cross-CPU contention on
mm->mmap_lock and stalls mmap/munmap/mprotect writers, and a 4-slot FIFO
cache thrashes within a single walk crossing more than 4 DSOs.  Per-VMA
RCU lookup or an mm->mm_lock_seq-validated cache would avoid this.

Separately, in lookup_vma_elf_base_locked(), vma_lookup() discards its
maple tree cursor, so creating a fresh VMA_ITERATOR for vma_prev() does a
second root-to-leaf walk for every -z separate-code binary.

[ ... ]

> +	err =3D find_user_eh_frame_hdr(state, lookup_ip, &hdr_uaddr, &hdr_size);
> +	if (!err)
> +		err =3D dwarf_cfi_unwind_user_eh_frame_hdr(hdr_uaddr, hdr_size,
> +							 lookup_ip, &arch, &row);
> +	if (err =3D=3D -ENOENT && lookup_ip !=3D state->ip) {
> +		/*
> +		 * A signal trampoline without a leading NOP has state->ip at
> +		 * the exact start of its FDE, where state->ip - 1 misses.
> +		 */
> +		err =3D find_user_eh_frame_hdr(state, state->ip, &hdr_uaddr,
> +					     &hdr_size);
> +		if (!err)
> +			err =3D dwarf_cfi_unwind_user_eh_frame_hdr(hdr_uaddr,
> +								 hdr_size,
> +								 state->ip,
> +								 &arch, &row);
> +		if (!err && !row.signal)
> +			err =3D -ENOENT;
> +	}

[Severity: Low]
Does this retry unconditionally double the lookup cost on every non-topmost
-ENOENT frame?

For an ELF binary with PT_GNU_EH_FRAME whose function lacks an FDE (such
as hand-written assembly or -fno-asynchronous-unwind-tables code falling
back to FP), this repeats the full O(log N) copy_from_user() binary search
and CIE/FDE decoding for state->ip before discarding non-signal rows.

When lookup_ip is not in an executable VMA, find_user_eh_frame_hdr()
returns -ENOENT without caching, so the retry also re-acquires
mmap_read_lock_killable(mm) even when state->ip - 1 and state->ip are on
the same page (or when state->nr_signals >=3D UNWIND_USER_MAX_SIGNALS).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212625.1532=
012-1-irogers@google.com?part=3D3
