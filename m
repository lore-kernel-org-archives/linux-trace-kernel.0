Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361020;
	b=gNZDQTm9dkpYJ02TFr8SkRxrUT+0RVR2eGiU8kI1MXrltXiv6xJ/FMUevibCxx2O2adj
	 te+1jS9Im3MYC1XQtd2Fyg4kGpoWlMt29aPPlph7yiXNO0gdRO/1nbKP0N2snOm8u/a2i
	 G45jz3TbtWoTqzEE3ko5CF9S/eWEVQuJIhqfXamnNkh2y7wolq+btxh4VRrvBJzeznx2a
	 pjLE5nXxE5MXmqkIQdDb4elW1hJGWxlunbA9jCC//3/GZDpbWnW7oO+f4A52TK1VqziRL
	 vaWpFYOXRZGgV3du3J9tKVmnRqlhVycCTtowwN0gdYsmgvruiu1Vxli4QWz27K2tv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BjLI2kKdg1J4lrb7lWp8UBPPzNp6k4QrgGhbmexCkXE=;
	b=RSAwNKnGUF2sv96nDlFUbtOg/DWJX32wNXna/Zo3ZnMPAxnwC1nzTvbw9poPqwacuIId
	 z3ozk7b0FD6GQYnFwLS6s+mhOYxlSeDvInS0ZS3ac+zoInAhybTGpgtOZ9kZhLKNJ/9wQ
	 LBrM2asH3KSsRDCgOec7td1cwO+CmnOkY9sgItqaTcL4VFnA8bnh8HnDaG9ig8U1GDE81
	 oWVccBHZbTadAaWfEYMRl6UDAuu47Xs8mZm0qt+zhGcHR9dTZfbomMjSmArbzjNPhhLzD
	 o0oh/rNwOYo1OHpl07UwMw+uvG2ezAkvtmWLjDPaYPhwjIHiGH+Vpzt0CU1AaQwfFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgr2By+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C983D606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgr2By+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60FFE1F00936;
	Tue, 15 Dec 2026 18:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361020;
	bh=BjLI2kKdg1J4lrb7lWp8UBPPzNp6k4QrgGhbmexCkXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgr2By+jjjZhWxOdOtZkl3aY77UwL/ZsFt9OH+9I9C3M/qrHqkJ+mzuKWKJqwdRMZ
	 +sX/hlRr37EkplVXDCXO2AKdWkJKuiBX6K9TP4wFABhXBroxLQbmWbvGlXE2vEuNSv
	 zh3DnUpiRyl65yXkYYWDWoAhbewH/ul9YYhM14SE07igrKWw6Ecvp3nLtaePVSMqfv
	 NBza8kn8YJwdHLV0g6yydLhCwa7de4qp889Q5r0ZBuSrOCwi5ULkKzlrsG4oIk+TxS
	 xvQrj2K7Nzr3ysEGF4ynvh3+HDXmZQ0YUbNkVoWiKQEdyTZtLUeu+EK0zpu+UonHt5
	 TPW4EduLFlXVA==
Message-ID: <sashiko-outbox-271291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 1/6] x86/static_call: Add
 arch_static_call_transform_queue() and apply()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com>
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
Date: Tue, 15 Dec 2026 18:56:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] x86/static_call: callthunks_translate_call_dest() called
  without text_mutex
- [Medium] x86/static_call: data race on text_gen_insn() static buffer
  without text_mutex
- [Medium] x86/alternatives: smp_text_poke_array_finish() flushes global
  text_poke_array
- [Medium] x86/static_call: unconditional memcmp() bypass in
  __static_call_transform()
- [Low] x86/alternatives: stale text_poke_find_slot() kernel-doc and
  missing API docs
- [Low] x86/static_call: missing locking documentation on new batching
  APIs
--

commit ccd13c8df5863c737cba1377b87f5ef26b14ff38
Author: Jim Cromie <jim.cromie@gmail.com>

x86/static_call: Add arch_static_call_transform_queue() and apply()

This commit exposes queued x86 static_call text-patching hooks backed by a
private sc_poke_array and factors smp_text_poke_array_try_add() and
smp_text_poke_array_finish() out of text_poke_array.

> diff --git a/arch/x86/kernel/alternative.c b/arch/x86/kernel/alternative.c
> index 37bda9cadb69a..62e7c5f0ab692 100644
> --- a/arch/x86/kernel/alternative.c
> +++ b/arch/x86/kernel/alternative.c

[ ... ]

> @@ -3048,33 +3034,67 @@ static void __smp_text_poke_batch_add(void *addr,=
 const void *opcode, size_t len
>   * Return: true with *@pos set if @addr is not yet queued, or false if @=
addr
>   * is already in vec[] (caller must finish() the current batch first).
>   */
> -static bool text_poke_find_slot(void *addr, int *pos)
> +static bool text_poke_find_slot(struct smp_text_poke_array *arr,
> +				void *addr, int *pos)

[Severity: Low]
The kernel-doc comment above text_poke_find_slot() is missing the new @arr
parameter (which triggers a W=3D1 scripts/kernel-doc warning) and still ref=
ers
to text_poke_array.vec[] instead of @arr.

[ ... ]

> +void smp_text_poke_array_finish(struct smp_text_poke_array *arr)
> +{
> +	lockdep_assert_held(&text_mutex);
> +
> +	if (!arr->nr_entries)
> +		return;
> +
> +	/* Flush any pending global queue entries before reusing text_poke_arra=
y. */
> +	if (text_poke_array.nr_entries)
> +		smp_text_poke_batch_finish();
> +
> +	memcpy(text_poke_array.vec, arr->vec,
> +	       arr->nr_entries * sizeof(arr->vec[0]));
> +	text_poke_array.nr_entries =3D arr->nr_entries;
> +	arr->nr_entries =3D 0;
> +
> +	smp_text_poke_batch_finish();
> +}

[Severity: Medium]
Does flushing text_poke_array here defeat the isolation from jump_label and
double the broadcast IPIs when a static_call update races with
static_key_batch?

arch_jump_label_transform_queue() drops text_mutex between sites while
jump_label_mutex stays held, leaving staged jump_label entries in
text_poke_array.  When arch_static_call_transform_apply() runs concurrently,
this flushes text_poke_array (up to 3 broadcast IPIs), copies up to 4KB into
text_poke_array.vec under text_mutex, and runs smp_text_poke_batch_finish()
a second time (up to 6 broadcast IPIs total, a 2x regression over
smp_text_poke_single() for a single site).  Draining text_poke_array early
also desynchronizes jump_label_queue from text_poke_array, undoing commit
"x86/jump_label: Sync arch_jump_label_transform_queue() with batch limit".

Parameterizing smp_text_poke_batch_finish() on struct smp_text_poke_array *
and publishing an active array pointer for smp_text_poke_int3_handler()
would patch arr directly without copying or touching text_poke_array.

Separately, moving struct smp_text_poke_loc to asm/text-patching.h left its
Jcc.d32 layout comment orphaned above static struct smp_text_poke_array
text_poke_array in this file.

> diff --git a/arch/x86/kernel/static_call.c b/arch/x86/kernel/static_call.c
> index bab9406e6d6ac..b3419ea2f3c6a 100644
> --- a/arch/x86/kernel/static_call.c
> +++ b/arch/x86/kernel/static_call.c

[ ... ]

> @@ -133,13 +135,20 @@ static void __ref __static_call_transform(void *ins=
n, enum insn_type type,
>  		break;
>  	}
> =20
> -	if (memcmp(insn, code, size) =3D=3D 0)
> -		return;
> +	if (!batch && memcmp(insn, code, size) =3D=3D 0)
> +		return true;
> +
> +	if (system_state =3D=3D SYSTEM_BOOTING || modinit) {
> +		text_poke_early(insn, code, size);
> +		return true;
> +	}
> =20
> -	if (system_state =3D=3D SYSTEM_BOOTING || modinit)
> -		return text_poke_early(insn, code, size);
> +	if (batch)
> +		return smp_text_poke_array_try_add(&sc_poke_array, insn, code,
> +						   size, emulate);
> =20
>  	smp_text_poke_single(insn, code, size, emulate);
> +	return true;
>  }

[Severity: Medium]
Should memcmp(insn, code, size) =3D=3D 0 still elide no-op patches when ins=
n is
not already staged in sc_poke_array?

On x86 systems with cpu_wants_rethunk(), apply_returns() calls
static_call_force_reinit().  After rest_init() sets system_state to
SYSTEM_SCHEDULING, early_initcall(static_call_init) re-scans all vmlinux
static-call sites through the batched path because
arch_static_call_transform_queue() only falls back while system_state =3D=3D
SYSTEM_BOOTING.  Skipping memcmp() unconditionally queues thousands of
already-matching sites into sc_poke_array and runs them through 3-phase INT3
live patching.

Checking whether insn is already present in sc_poke_array before bypassing
memcmp() would preserve same-batch A -> B -> A updates without redundant
patching.

[ ... ]

> +bool arch_static_call_transform_queue(void *site, void *tramp, void *fun=
c, bool tail)
> +{
> +	bool queued =3D true;
> +
> +	if (system_state =3D=3D SYSTEM_BOOTING) {
> +		arch_static_call_transform(site, tramp, func, tail);
> +		return true;
> +	}
> +
> +	if (tramp && !site) {
> +		__static_call_validate(tramp, true, true);
> +		queued =3D __static_call_transform(tramp, __sc_insn(!func, true),
> +						 func, false, true);
> +	}
> +
> +	if (queued && IS_ENABLED(CONFIG_HAVE_STATIC_CALL_INLINE) && site) {
> +		__static_call_validate(site, tail, false);
> +		queued =3D __static_call_transform(site, __sc_insn(!func, tail),
> +						 func, false, true);
> +	}
> +
> +	return queued;
> +}

[Severity: High]
Can this call callthunks_translate_call_dest() without holding text_mutex?

For every non-tail, non-NULL inline callsite (type =3D=3D CALL),
__static_call_transform() calls callthunks_translate_call_dest(), which
asserts lockdep_assert_held(&text_mutex) and modifies live kernel text via
patch_dest(dest, false) -> text_poke_copy_locked().  When
arch_static_call_transform_queue() is called post-boot (for example from
setsockopt(SOL_UDP, UDP_GRO) -> udp_tunnel_update_gro_rcv() ->
static_call_update(udp_tunnel_gro_rcv, ...)), only cpus_read_lock() and
static_call_mutex are held.

With CONFIG_CALL_THUNKS and CONFIG_PROVE_LOCKING enabled, this triggers a
lockdep warning on every non-tail inline static_call update and races with
module loading on the pre-function NOP padding:

CPU0                              CPU1
static_call_update()              module_finalize()
  lock(&static_call_mutex)          callthunks_patch_module_calls()
  arch_static_call_transform_queue()  lock(&text_mutex)
    __static_call_transform()         patch_dest(dest, false)
      callthunks_translate_call_dest()
        patch_dest(dest, false)         bcmp(pad, nops, tsize)
          text_poke_copy_locked()  <-- unlocked live text poke / TOCTOU

If patch_dest() sees partially patched padding, it logs "Invalid padding
area" and falls back to the untranslated destination, bypassing call-depth
tracking.  Entering __text_poke() without text_mutex also breaks
kgdb_arch_set_breakpoint(), which checks mutex_is_locked(&text_mutex) to
avoid deadlocking on ptl.

[ ... ]

> @@ -250,7 +290,7 @@ bool __static_call_fixup(void *tramp, u8 op, void *de=
st)
> =20
>  	mutex_lock(&text_mutex);
>  	if (op =3D=3D RET_INSN_OPCODE || dest =3D=3D &__x86_return_thunk)
> -		__static_call_transform(tramp, RET, NULL, true);
> +		__static_call_transform(tramp, RET, NULL, true, false);
>  	mutex_unlock(&text_mutex);
> =20
>  	return true;

[Severity: Medium]
Can calling __static_call_transform() without text_mutex race on the static
buffer inside text_gen_insn()?

text_gen_insn() returns a pointer to a function-local static union
text_poke_insn buffer.  __static_call_fixup() holds only text_mutex (not
static_call_mutex), while arch_static_call_transform_queue() holds only
static_call_mutex.  On x86_64 with CONFIG_MITIGATION_RETHUNK, loading a
module with DEFINE_STATIC_CALL_NULL can race with a concurrent
static_call_update(key, NULL):

CPU0                              CPU1
module_finalize()                 static_call_update(key, NULL)
  apply_returns()                   lock(&static_call_mutex)
    __static_call_fixup()           arch_static_call_transform_queue()
      lock(&text_mutex)               __static_call_transform(..., RET)
      __static_call_transform(..., RET)
        text_gen_insn(...)              text_gen_insn(...)  <-- data race
      text_poke_early()                 smp_text_poke_array_try_add()

Both CPUs overwrite the same static buffer before copying the 5-byte JMP32
instruction, which can write a corrupted jump displacement into executable
text.

> diff --git a/include/linux/static_call.h b/include/linux/static_call.h
> index 78a77a4ae0ea8..fc140a71c7af1 100644
> --- a/include/linux/static_call.h
> +++ b/include/linux/static_call.h
> @@ -143,6 +143,11 @@
>   */
>  extern void arch_static_call_transform(void *site, void *tramp, void *fu=
nc, bool tail);
> =20
> +#ifdef HAVE_STATIC_CALL_BATCH
> +bool arch_static_call_transform_queue(void *site, void *tramp, void *fun=
c, bool tail);
> +void arch_static_call_transform_apply(void);
> +#endif
> +
>  #define STATIC_CALL_TRAMP_ADDR(name) &STATIC_CALL_TRAMP(name)

[Severity: Low]
None of the four new batching APIs (smp_text_poke_array_try_add(),
smp_text_poke_array_finish(), arch_static_call_transform_queue(), and
arch_static_call_transform_apply()) document their locking contracts, unlike
smp_text_poke_batch_try_add().  In particular, callers must externally
serialize access to arr or sc_poke_array across queue and finish/apply, and
smp_text_poke_array_finish() also requires text_mutex.

Also, HAVE_STATIC_CALL_BATCH is defined unconditionally and these hooks are
declared under CONFIG_HAVE_STATIC_CALL, even though non-inline
CONFIG_HAVE_STATIC_CALL has no static_call_mutex and never uses them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v2-0-16398b5669ca@gmail.com?part=3D1
