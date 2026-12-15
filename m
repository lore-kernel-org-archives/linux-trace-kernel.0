Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348847;
	b=JbpLRCecXBuRAhAHYQ7MxONXjPaX+JnsOKizV2HrsxjfAjNEShVljst8ikdX/GEX0FXY
	 tL6XPzYkYbcvPMmMpto95cAqpWYMb8a92mC2ZszGqlEdpu5x9xCcZugKpjmOJpbqHRvR7
	 XTpH1Pejg9QjpbO+MI0akPHIdihZfUgU8FbedM2wMZuVzpURIKUDd/MiDtS8yRgmqooIW
	 UqH6ALc9l/nnrfk881volnswbOaA10Hu77JBx61p+8xUiEPyslTuNnNffxUWgNyhGR1MC
	 rh7pEMUKWvO2OvjxNsrWSIjUWVl+bxx41+pFwq+xfF/k1I6BD+xuRgI7IL/GHDK9s/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0l7Q08eInLJiSWkjLYqjuJEIqrVJAWwPGvfvKvHueEk=;
	b=rZ6Qgw/Uy7mFYxV3+xaFOIEdFw1oS0sMIwoaRpO3jTkrxyoyAKsn4NXqizZ2OFh4n/Gd
	 60KS95OWZiUzdfLYejBvYwPuitRlvdMi2zLXnh7N2fByffpOD2hWw/YVZpqJYPtZL4n4u
	 OwkyDVP+Rwz+MCBgL+fK8+wGE3Pzg0ELajqsouUJ85SuEpKmDxU1j/OIw5jNVu3ket0v8
	 HAwL/uR4SJfgewYWbI+UJqKkOUoGIpSctgAsE7afjqJ81n4fhaabfAREsI6UNZ2sASsh5
	 +glZBcMrr/TKVkjPlQN4TZorkdgKWDYW0KwLNZedbpWze9oq9uEg8S402CSbozkeWmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6X5VE0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E70606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6X5VE0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FD21F00936;
	Tue, 15 Dec 2026 15:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348847;
	bh=0l7Q08eInLJiSWkjLYqjuJEIqrVJAWwPGvfvKvHueEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6X5VE0rRM1Vmwbk0NEALIRj5YyMi8jw99uFHWZXuP9CfqWfjbkEOrbz1OU4IVCVg
	 NM34gqkoS3rECkDW/ptEcKshAYz0gZn4BajkfDyNSjRmL5G6gCVutQ/Q+cOB+GCr0I
	 E4p4cDmdz6vdGJm1CrsuAhDsyrUZTRdqa2K8qUigKc9UMPd9dzBsF0VCqM30gj1D/t
	 iQc0A0btUz22kLUVtc0kwQkFuIkVNHCFfQHcQ5QqP3POYt0p9vdZhrwteGm5o1jyW1
	 9z+p/6a9JiRyteThR9ZzBFnutuoRW3lB6ltjyvGPr+4NX9vq/t9l1EclcIus6M9eFB
	 OiD8zjOXfbjcA==
Message-ID: <sashiko-outbox-270973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/5] x86/static_call: Add
 arch_static_call_transform_queue() and apply()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v1-1-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
 <20261215-tracepoint-batch-v1-1-ba652060c3f6@gmail.com>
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
Date: Tue, 15 Dec 2026 15:34:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] x86/static_call: unlocked text_poke_array batch races across
  subsystems
- [High] x86/static_call: memcmp() skips batch duplicate check on
  A->B->A updates
--

commit 8c9dd71e9e38e91e8cbcdedd114e62b3479086b8
Author: Jim Cromie <jim.cromie@gmail.com>

x86/static_call: Add arch_static_call_transform_queue() and apply()

This commit adds queued x86 static_call patching hooks
(arch_static_call_transform_queue() and arch_static_call_transform_apply())
backed by smp_text_poke_batch_try_add() and smp_text_poke_batch_finish().

> diff --git a/arch/x86/kernel/static_call.c b/arch/x86/kernel/static_call.c
> index bab9406e6d6ac..fbff28f14daac 100644
> --- a/arch/x86/kernel/static_call.c
> +++ b/arch/x86/kernel/static_call.c

[ ... ]

> @@ -134,12 +134,18 @@ static void __ref __static_call_transform(void *ins=
n, enum insn_type type,
>  	}
> =20
>  	if (memcmp(insn, code, size) =3D=3D 0)
> -		return;
> +		return true;
> =20
> -	if (system_state =3D=3D SYSTEM_BOOTING || modinit)
> -		return text_poke_early(insn, code, size);
> +	if (system_state =3D=3D SYSTEM_BOOTING || modinit) {
> +		text_poke_early(insn, code, size);
> +		return true;
> +	}
> +
> +	if (batch)
> +		return smp_text_poke_batch_try_add(insn, code, size, emulate);
> =20
>  	smp_text_poke_single(insn, code, size, emulate);
> +	return true;
>  }

[Severity: High]
Can the early memcmp() check skip duplicate-address detection in batch mode?

In batch mode, live text at insn stays unchanged until
arch_static_call_transform_apply() runs.  If a site is queued as A -> B and
reverted to A before apply, memcmp(insn, code, size) =3D=3D 0 returns true =
before
smp_text_poke_batch_try_add() can report the duplicate address.

The stale (insn -> B) entry remains in text_poke_array and gets applied whi=
le
key->func holds A, desynchronizing control flow.  If B belongs to a module
that later unloads, subsequent calls jump into freed module text.

In batch mode, __static_call_transform() should not short-circuit on live
text without checking whether insn is already queued in text_poke_array.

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
> +	mutex_lock(&text_mutex);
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
> +	mutex_unlock(&text_mutex);
> +	return queued;
> +}
> +
> +void arch_static_call_transform_apply(void)
> +{
> +	mutex_lock(&text_mutex);
> +	smp_text_poke_batch_finish();
> +	mutex_unlock(&text_mutex);
> +}

[Severity: High]
Does dropping text_mutex between arch_static_call_transform_queue() and
arch_static_call_transform_apply() allow concurrent text-patching subsystems
to race on the global text_poke_array?

All live x86 text patching shares a single 256-entry text_poke_array whose
only common lock is text_mutex.  Because static_call updates serialize on
static_call_mutex while jump_label uses jump_label_mutex (both under shared
cpus_read_lock()), they can interleave on text_poke_array:

CPU0 (jump_label_mutex)           CPU1 (static_call_mutex)
__jump_label_update()             arch_static_call_transform_queue()
                                    fills text_poke_array (256)
                                    mutex_unlock(&text_mutex)
  arch_jump_label_transform_queue()
    returns false (queue full)
  __jump_label_finish()
    flushes all 256 entries
    mutex_unlock(&text_mutex)
                                  arch_static_call_transform_queue()
                                    refills text_poke_array (256)
                                    mutex_unlock(&text_mutex)
  BUG_ON(!arch_jump_label_transform_queue(...))
                                  <-- panics (queue full again)

Concurrent text_mutex callers such as __bpf_arch_text_poke() also flush
queued static_call pokes mid-batch via smp_text_poke_single(), and
arch_static_call_transform_apply() flushes pending jump_label pokes early.

In addition, kgdb_arch_set_breakpoint() checks mutex_is_locked(&text_mutex)
assuming no batch is active when unlocked, so a breakpoint on a queued site
can be overwritten at apply time.

To isolate batches across subsystems, either hold text_mutex across the who=
le
batch (as ftrace does) or pass a caller-owned batch buffer to
smp_text_poke_batch_finish().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v1-0-ba652060c3f6@gmail.com?part=3D1
