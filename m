Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360614;
	b=D6EUX09r2yvsMae1Yrq801UyvZM7clmdPtQUxduDhqI3482uMHfIL+UsF78fxHxGtwUw
	 2MFmZx7pPP8pSB56YUo1AG/n3sKjq3Kx1KBI+iIEYrXrfI2kEiyt0DSMDzjHuhPnPWk2G
	 cDAc/1s2/pksriOyZ0YQABzRy3MfVthP8syxKHSXiRFnt3UXwIgPXzDLD8VsVJqVV6QCn
	 nBVNCIH19hp3jZcWruMBzUPD6Ws0dpBjda6gKp3twiacSm0KJVsZU627fqXtpOHWpmwjq
	 Rs/W0B6x500Kai7I0fU4NWyO1PMWP7YT0hZqhb2SOUxQVk0RGkLY1ccu4GCfLUsTEKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ICxeyqhgnzgRS78bH0xBNHDHrbBlggTFqgL1XYVgRjU=;
	b=38otgynono/rgS3pE7yPlvkAbMPjU6zptkOqT9wOBtZfU+/c08cTEU7Nt3MpQqH6NtC/
	 lZOpTuZ9jZMypm5rnCE45vPjxgl6rH87E9KdxEvCWw/EtAR1MfUilvSsR8DahATv0t/bc
	 cyCP8L6Ry24fd39T8eFDCmlpefiHBwjYNJS6ytOq5kSUqsNR6akGwCtxDl8XZ++SjmAdj
	 QYuWwAOjjKRMkAHW0yRXISsHB9FY7lNDlX0xloJb+vHM1I0TtdlOj9AzkyqCggLP24kiE
	 rkdAcJo+ce/taR8V3HnDjNyEydu7sOxovxOFXZ/C21gDjnlWqzkRehZgm/rktIqyi5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqlORd5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D15606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqlORd5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634051F00936;
	Tue, 15 Dec 2026 18:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360614;
	bh=ICxeyqhgnzgRS78bH0xBNHDHrbBlggTFqgL1XYVgRjU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jqlORd5h+8LUeYraglKAOOEMwNBnzto5gEww1wfXBStMAVp83i19v4tZNy0mqe5QE
	 eJTXaxt/0T33KibP+KhVyO/HR4EWRkPsj9Q59bYTyZxfk0hJJrVaZ+B4V1FMXuVxUO
	 aRn0G4Cm2Lxf1F+oE9jQ0LjmtGwEVs1HVe9WwfoPteBz7w+pB/lIrog7DvyIVxEDxq
	 Q64cG6LXFSkWYfOwKcxBSFGea0ojP5aPF7tfatGuIGH0HP5uPUmbqevkChed2hDC7F
	 RmDqOiOamqiCTpC2+d9xypVSB0SiPNBF3UOv0LrujVaRXlKKOSMWKkHlX6sXCvpPU1
	 klVkdfvepUllw==
Message-ID: <sashiko-outbox-271275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 2/6] static_call: Add static_call_batch API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v2-2-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-2-16398b5669ca@gmail.com>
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
Date: Tue, 15 Dec 2026 18:50:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] static_call: undeclared static_call_pokes_queued on
  !HAVE_STATIC_CALL_BATCH
- [High] static_call: missing text_mutex in
  arch_static_call_transform_queue()
- [High] static_call: static_call_init() reinit live-pokes built-in
  .exit.text sites
- [Medium] static_call: live-poking unchanged sites on rethunk
  static_call_init() reinit
- [Low] static_call: stale key left in static_call_queue[0] after
  overflow flush
--

commit 8a852ff2b37734ed1ea16118d0c0d55d5a7ebd6a
Author: Jim Cromie <jim.cromie@gmail.com>

static_call: Add static_call_batch API

This commit adds static_call_batch_begin(), static_call_batch_end(), and
the static_call_batch lock guard to defer arch_static_call_transform_apply()
across multiple inline static call updates, and converts static_call_init()
and static_call_module_notify() to use it.

> diff --git a/kernel/static_call_inline.c b/kernel/static_call_inline.c
> index 2b6a0d99cdbec..c3c67cef546ca 100644
> --- a/kernel/static_call_inline.c
> +++ b/kernel/static_call_inline.c

[ ... ]

> +static void static_call_queue_key(struct static_call_key *key)
> +{
> +	if (static_call_nr_queued >=3D STATIC_CALL_BATCH_SIZE)
> +		__static_call_finish();
> +	static_call_queue[static_call_nr_queued++] =3D key;
> +}

[Severity: Low]
Does this leave an already-flushed key in static_call_queue[0]?

__static_call_update() queues all pokes for key before calling
static_call_queue_key(key).  When static_call_nr_queued reaches
STATIC_CALL_BATCH_SIZE, __static_call_finish() flushes key's pokes too,
and the next line then records key in static_call_queue[0] even though
nothing remains pending for it.  Appending key before checking
STATIC_CALL_BATCH_SIZE (as jump_label_queue_key() does) avoids an
unnecessary early flush if key is updated again later in the same batch.

> +
> +static void static_call_transform_queue(void *site, void *tramp, void *f=
unc, bool tail)
> +{
> +	if (!arch_static_call_transform_queue(site, tramp, func, tail)) {
> +		/*
> +		 * Queue is full: Apply the current queue and try again.
> +		 */
> +		static_call_pokes_queued =3D true;
> +		__static_call_finish();
> +		WARN_ON_ONCE(!arch_static_call_transform_queue(site, tramp, func, tail=
));
> +	}
> +	static_call_pokes_queued =3D true;
> +}

[Severity: High]
Can calling arch_static_call_transform_queue() without text_mutex violate
x86 text-patching serialization and race on text_gen_insn()'s static
buffer?

On x86, arch_static_call_transform_queue() calls __static_call_transform()
without text_mutex whenever system_state !=3D SYSTEM_BOOTING.  For non-tail
calls, __static_call_transform() calls callthunks_translate_call_dest(),
which asserts lockdep_assert_held(&text_mutex) and can patch kernel text
via patch_dest() -> text_poke_copy_locked() without text_mutex, racing
with concurrent text_mutex holders on the shared text_poke_mm mapping.

In addition, __static_call_transform() uses text_gen_insn(), which writes
into a function-local static union text_poke_insn buffer per callsite.
__static_call_fixup() during module load calls __static_call_transform()
holding only text_mutex (not static_call_mutex):

CPU0                              CPU1
__static_call_update(..., NULL)
  static_call_lock()
  arch_static_call_transform_queue()
    __static_call_transform()
      text_gen_insn()
                                  apply_returns() -> __static_call_fixup()
                                    mutex_lock(&text_mutex)
                                    __static_call_transform()
                                      text_gen_insn()  <-- data race

This data race can corrupt the instruction bytes queued for live kernel
text patching.

[ ... ]

> @@ -206,14 +318,14 @@ void __static_call_update(struct static_call_key *k=
ey, void *tramp, void *func)
>  				continue;
>  			}
> =20
> -			arch_static_call_transform(site_addr, tramp, func,
> -						   static_call_is_tail(site));
> +			static_call_transform_queue(site_addr, tramp, func,
> +						    static_call_is_tail(site));
>  		}
>  	}
> =20
> -done:
> -	static_call_unlock();
> -	cpus_read_unlock();
> +queue_key:
> +	if (static_call_pokes_queued)
> +		static_call_queue_key(key);
>  }

[Severity: High]
Does this break compilation when HAVE_STATIC_CALL_BATCH is not defined?

static_call_pokes_queued is only declared inside the #else branch of
#ifndef HAVE_STATIC_CALL_BATCH, so architectures that select
HAVE_STATIC_CALL_INLINE without HAVE_STATIC_CALL_BATCH (such as PPC32)
fail to build kernel/static_call_inline.c with an undeclared identifier.
Moving the static_call_pokes_queued check into static_call_queue_key()
fixes the build.

[ ... ]

> @@ -283,8 +395,8 @@ static int __static_call_init(struct module *mod,
>  		}
> =20
>  do_transform:
> -		arch_static_call_transform(site_addr, NULL, key->func,
> -				static_call_is_tail(site));
> +		static_call_transform_queue(site_addr, NULL, key->func,
> +					    static_call_is_tail(site));
>  	}
> =20
>  	return 0;

[Severity: High]
Can __static_call_init() now panic during boot on x86_64 with
CONFIG_DEBUG_VIRTUAL when built-in .exit.text contains a static call site?

When cpu_wants_rethunk() is true, apply_returns() calls
static_call_force_reinit() so early_initcall(static_call_init) re-runs
__static_call_init() after rest_init() has moved system_state to
SYSTEM_SCHEDULING.  Unlike __static_call_update(), __static_call_init()
does not filter out built-in .exit.text sites with kernel_text_address(),
and batch mode in __static_call_transform() skips the memcmp() check that
previously avoided touching unchanged .exit.text sites.

Those .exit.text sites are then flushed via __text_poke(), where
core_kernel_text() returns 0 and sends the address to
poke_vmalloc_pages() -> vmalloc_to_page(), hitting
VIRTUAL_BUG_ON(!is_vmalloc_or_module_addr(vmalloc_addr)).

[ ... ]

> @@ -500,12 +608,10 @@ int __init static_call_init(void)
>  	if (static_call_initialized =3D=3D 1)
>  		return 0;
> =20
> -	cpus_read_lock();
> -	static_call_lock();
> -	ret =3D __static_call_init(NULL, __start_static_call_sites,
> -				 __stop_static_call_sites);
> -	static_call_unlock();
> -	cpus_read_unlock();
> +	scoped_guard(static_call_batch) {
> +		ret =3D __static_call_init(NULL, __start_static_call_sites,
> +					 __stop_static_call_sites);
> +	}

[Severity: Medium]
Does converting static_call_init() to static_call_batch cause a boot-time
performance regression on x86 CPUs where cpu_wants_rethunk() is true?

When early_initcall(static_call_init) re-runs under SYSTEM_SCHEDULING,
arch_static_call_transform_queue() no longer falls back to
text_poke_early() and enters __static_call_transform() with batch =3D true,
which bypasses the memcmp(insn, code, size) =3D=3D 0 short-circuit.  Instead
of patching only the small subset of changed tail-call sites, every
unchanged vmlinux static call site is queued and live-poked through
smp_text_poke_array_finish() every 256 sites.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v2-0-16398b5669ca@gmail.com?part=3D2
