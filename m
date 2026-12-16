Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453228;
	b=ttRosbTFOqAP+St3VVckeXYUoE5XSKoHiNNOJQo738RJzjp7IAqjTPferrrIwGRy1zT7
	 V69QOd0DpeCe3OpKGTyw9qz0JIRjCAw1UqLLxY7vGZisckCxxb8AiLcOgGYqGv4iVzKid
	 +nVoXr8h1aM67cvGnZeqHMsz/hIcy9CkYX0duMCWHaXl0VP8u6ao3YPv5nA8cUka2xZ7O
	 ieWPx3cpoSbaSIxT7MRa5mW6qB7ZpJE6s3QpVFKvuhQbdAIuPDlARLacDv2QhD8nAKV8c
	 UqxsnFx7deKh97UFFJDswJ98a9RAdRohDvlgR1eUWO0s/D7+mVSTnpwpwdfL6NSgZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KetU8O0nT7DNiy3aKNE2mMcduecmwTQHbU3XK2RjAwI=;
	b=cyZQ8RSCJSf31RxaSZGFLOK7VUmVxPGgk1Wu2TAOw8H/dejP+oW0gf8ijHadtIjVt+KJ
	 0lqm5xSZlvTz18AKuf+sbHbXtgpoTtO+u09bNxYvfzrGMlcUFTE8ehKPJI3GTt10AgtKS
	 vQVonYASICWD+pRFR0ThROfMFzT6m6wz9VXd4deNcqvT6aIa6Fm3cyvBfBdOHvCj8cwP9
	 u5kqtoZf04Fj0oHb142KTesbkkPEyJej6AQRwN4GloBF8xpCDuToTDpuGjXJcn/CmXmc+
	 ghAGUyDuVcqKdkJqwtXBiAL7ZiYGi1h8haO1IDYjlxt5VIRWcnmR9xvHb3CbQVzrgOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpwrFxlh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9241A606A688
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpwrFxlh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB821F00936;
	Wed, 16 Dec 2026 20:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453228;
	bh=KetU8O0nT7DNiy3aKNE2mMcduecmwTQHbU3XK2RjAwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hpwrFxlhe9B6OORxrY4LWo6qO4FojOf1yM3cwSLdb4KzXb6u+K1oYStFBUjKy0dpk
	 BmFJScY4p1b1OCl2pv3KZHO75Exp6c9dpoctFyEATIMpLsSzMhMJc5mjnVzkrWIDFy
	 46skF2/oG4kiT1XC63Lc7lE9N8zyRAAFxyBKih7cmUAbgPQhGAbB91fjwtGtSIFKMW
	 iRnIYeu4zfX3sFZN0XSvCt39j3SQZSSjc0umQ78R9+ISNH+6nKENRc/Cj2+biWgUXe
	 PqvVDHxb0BCynRO+dT78pVBMqkdVRCkpvgAECc4KLq2NC7oJskmnmfPWC4G3WlxICZ
	 t6j+Z+jVz5wYQ==
Message-ID: <sashiko-outbox-273836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 1/6] x86/static_call: Add
 arch_static_call_transform_queue() and apply()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tracepoint-batch-v3-1-ec68132b0a41@gmail.com>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
 <20261216-tracepoint-batch-v3-1-ec68132b0a41@gmail.com>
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
Date: Wed, 16 Dec 2026 20:33:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/static_call: missing HAVE_STATIC_CALL_BATCH guard breaks
  x86_32 builds
- [Low] x86/alternatives: orphaned smp_text_poke_batch_finish()
  kernel-doc block
--

commit c644ba422f9fca890dff24191cbf2845a84a275a
Author: Jim Cromie <jim.cromie@gmail.com>

x86/static_call: Add arch_static_call_transform_queue() and apply()

This commit factors smp_text_poke_array_try_add() and
smp_text_poke_array_finish() out of text_poke_array and adds
arch_static_call_transform_queue() and arch_static_call_transform_apply()
to batch x86 static_call updates in a separate poke array.

> diff --git a/arch/x86/kernel/alternative.c b/arch/x86/kernel/alternative.c
> index 37bda9cadb69a..62c679f686026 100644
> --- a/arch/x86/kernel/alternative.c
> +++ b/arch/x86/kernel/alternative.c

[ ... ]

> @@ -2807,17 +2789,27 @@ noinstr int smp_text_poke_int3_handler(struct pt_=
regs *regs)
>   *		  replacing opcode
>   *	- SMP sync all CPUs
>   */
> -void smp_text_poke_batch_finish(void)
> +/**
> + * smp_text_poke_array_finish() -- apply a caller-owned text-poke array
> + * @arr:	caller-owned poke array to patch and reset
> + *
> + * Executes the 3-phase INT3 live-patching sequence directly on @arr wit=
hout
> + * touching the global @text_poke_array. The caller must hold @text_mute=
x and
> + * externally serialize access to @arr.
> + */
> +void smp_text_poke_array_finish(struct smp_text_poke_array *arr)

[Severity: Low]
Does this leave the existing kernel-doc block for
smp_text_poke_batch_finish() orphaned directly above the new
smp_text_poke_array_finish() kernel-doc block?

scripts/kernel-doc swallows the second block while parsing the prototype
for the first, triggering W=3D1 warnings and dropping the documentation for
smp_text_poke_array_finish().  Moving the old block down to
smp_text_poke_batch_finish() (or merging it here) would fix this.

[ ... ]

> diff --git a/arch/x86/kernel/static_call.c b/arch/x86/kernel/static_call.c
> index bab9406e6d6ac..dfc3f0dc0fd0b 100644
> --- a/arch/x86/kernel/static_call.c
> +++ b/arch/x86/kernel/static_call.c
> @@ -72,8 +72,10 @@ asm (".global __static_call_return\n\t"
>       "ret; int3\n\t"
>       ".size __static_call_return, . - __static_call_return \n\t");
> =20
> -static void __ref __static_call_transform(void *insn, enum insn_type typ=
e,
> -					  void *func, bool modinit)
> +static struct smp_text_poke_array sc_poke_array;
> +
> +static bool __ref __static_call_transform(void *insn, enum insn_type typ=
e,
> +					  void *func, bool modinit, bool batch)

[ ... ]

> +bool arch_static_call_transform_queue(void *site, void *tramp, void *fun=
c, bool tail)
> +{

[ ... ]

> +void arch_static_call_transform_apply(void)
> +{
> +	mutex_lock(&text_mutex);
> +	smp_text_poke_array_finish(&sc_poke_array);
> +	mutex_unlock(&text_mutex);
> +}

[Severity: Medium]
Should sc_poke_array, arch_static_call_transform_queue(), and
arch_static_call_transform_apply() be guarded by #ifdef
HAVE_STATIC_CALL_BATCH?

HAVE_STATIC_CALL_BATCH is only defined under CONFIG_HAVE_STATIC_CALL_INLINE
(not selected on CONFIG_X86_32), and include/linux/static_call.h only
declares these prototypes when it is set.  arch/x86/kernel/static_call.c
is compiled unconditionally.

On 32-bit x86 builds, this triggers -Wmissing-declarations and
-Wmissing-prototypes warnings (breaking CONFIG_WERROR=3Dy builds) and leaves
an unused 4KB sc_poke_array buffer in .bss.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tracepoint=
-batch-v3-0-ec68132b0a41@gmail.com?part=3D1
