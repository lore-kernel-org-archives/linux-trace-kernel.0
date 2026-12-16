Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453944;
	b=I9ionQ3CVUQS/Zx5fmLTPWwbTHPPWaO1WGvNCJytxGoXJPGOtVPI56hwq4sPB9ZKyT5f
	 dfcqXsehB+pigzNL2QDKim6/+QT/k2Fo6y4YuC7CzI3J71Zp0xmE1O6bESs2umPilyvJl
	 VJtK8/srAECDjwxj/Nw+yo8ZEnUwkxBTkhJJaq6Otra9AOuaj5dhbt7XeMVBODuEe+y6B
	 e+Ilpai3Sz8mGGK2ajT9r/FtbpLcDPXq2yajJZ1fglbSVSbHtlPHGzCBVdjE0TkOHzbbd
	 Mq4KbrmXD1t27F6zDPyeJxfqLapdgZElgvU19GBBtVl3KoPW8Kg6Vr/GHGGaegHg4mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6nO7941seGAghuPTRZw4oU46T2h04AmOXUZuNIeh3iE=;
	b=usqmkQ0+v33It/UEE79v2GTJ17qjGp/6lpZK7THDSiZCkWNwbD1N3s7cuIdmNqNRbJqN
	 ZIcbLQh6GbaxlE/bsEpOQGDftQxHz3pMl6zjJ/Rw35G45zSR95dx8s3wmyZOHq5Y8y75q
	 UelyZ4g9qSgDLCjP5pJGB4lrceeEePPeCWCjBsV5KLvqiY96m4Nk7z/3EqDk617necX0i
	 npRPPJRZaJCHpQYzsGNrZ3Oh+twTPkVyCVzgKABWDPrMQNo/7dOvTJmbUMI39+FG0b9lw
	 aqBjz5rMmlKi0vdGaUlRhrWc7I+OI2oviAVpb0MV6Ss50L08Qt4UE33riwUgckCCSlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX0uKEbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DA4606A6A0
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX0uKEbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C701F00936;
	Wed, 16 Dec 2026 20:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453943;
	bh=6nO7941seGAghuPTRZw4oU46T2h04AmOXUZuNIeh3iE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZX0uKEbv5f0yV428sKSikG5Rgp3L+9buP4JrPRK72AbsiU7g/T58Wb+Ur8J54BphJ
	 5Zu1RI0QedqLu3j6ZxscxTxtohQY2biochTiRIKY3MEnlo5v4HB4vIMUUGhvN48hAn
	 699qS3O9GFpI4+vqrzxAXEkck+SWp16RRVzWp1tzW09Dizlm0QW9nPRSTJ2+ZQ7k8i
	 4145DQDnNCMCrRHSiB2apWptweeEoeadVc71vPQcW1wNlYIHyWRq/Es5St2vj4diG/
	 B262SFcymUtX9ErBJtn1dsN6rkQjTkb0OtL+o8aXPvetczKIsK1yAlHWXssP3x0etr
	 dcevK/CvcOEqg==
Message-ID: <sashiko-outbox-273853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 2/6] static_call: Add static_call_batch API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tracepoint-batch-v3-2-ec68132b0a41@gmail.com>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
 <20261216-tracepoint-batch-v3-2-ec68132b0a41@gmail.com>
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
Date: Wed, 16 Dec 2026 20:45:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] x86/static_call: missing prototypes when
  HAVE_STATIC_CALL_INLINE=3Dn
- [Low] static_call: missing locking and usage documentation for
  static_call_batch
- [Low] static_call: undisclosed site skip without warning in
  __static_call_init()
- [Low] static_call: contradictory comments and missing check in batch
  selftest
--

commit c414265b4ec6df3f1d028debcc4b25f0452b2287
Author: Jim Cromie <jim.cromie@gmail.com>

static_call: Add static_call_batch API

This commit adds static_call_batch_begin(), static_call_batch_end(), and a
static_call_batch lock guard to defer text-poke flushes across multiple
inline static call updates, converts static_call_init() and
static_call_module_notify() to use batching, and adds batching selftests.

> diff --git a/include/linux/static_call.h b/include/linux/static_call.h
> index 2f8a83825e621..d0a1cbe8c4d4b 100644
> --- a/include/linux/static_call.h
> +++ b/include/linux/static_call.h

[ ... ]

> @@ -183,6 +184,8 @@ extern void __static_call_update(struct static_call_k=
ey *key, void *tramp, void
>  bool arch_static_call_transform_queue(void *site, void *tramp, void *fun=
c, bool tail);
>  void arch_static_call_transform_apply(void);
>  #endif

[Severity: Medium]
Does this break CONFIG_X86_32 builds under CONFIG_WERROR=3Dy?

On CONFIG_X86_32, CONFIG_HAVE_STATIC_CALL_INLINE is not selected (it depends
on HAVE_OBJTOOL, which is only selected on X86_64), so HAVE_STATIC_CALL_BAT=
CH
is undefined and these prototypes are omitted.  However,
arch/x86/kernel/static_call.c is compiled unconditionally and commit
"x86/static_call: Add arch_static_call_transform_queue() and apply()" defin=
es
arch_static_call_transform_queue(), arch_static_call_transform_apply(), and
the 4 KiB sc_poke_array without an #ifdef HAVE_STATIC_CALL_BATCH guard.

With -Wmissing-prototypes and -Wmissing-declarations enabled globally, this
fails the build on CONFIG_X86_32 and leaves an unused 4 KiB buffer in bss.
Guarding sc_poke_array and the batch functions in
arch/x86/kernel/static_call.c with #ifdef HAVE_STATIC_CALL_BATCH would fix
both.

> +void static_call_batch_begin(void);
> +void static_call_batch_end(void);
>  extern int static_call_mod_init(struct module *mod);
>  extern int static_call_text_reserved(void *start, void *end);

[Severity: Low]
Should the new static_call_batch API document its locking and usage rules?

Neither include/linux/static_call.h nor kernel/static_call_inline.c describ=
es
the contract for static_call_batch_begin(), static_call_batch_end(), or
guard(static_call_batch) (unlike static_key_batch in kernel/jump_label.c).
In particular, callers need to know that batches acquire cpus_read_lock() a=
nd
static_call_mutex (so they require sleepable context and must not already
hold cpus_read_lock()), batches do not nest, static_call_update() updates
key->func immediately while deferring callsite patching until batch end or a
queue flush, and the symbols are not exported for modules.

[ ... ]

> diff --git a/kernel/static_call_inline.c b/kernel/static_call_inline.c
> index 2b6a0d99cdbec..28a2d9c36bf0a 100644
> --- a/kernel/static_call_inline.c
> +++ b/kernel/static_call_inline.c

[ ... ]

> @@ -283,8 +396,12 @@ static int __static_call_init(struct module *mod,
>  		}
> =20
>  do_transform:
> -		arch_static_call_transform(site_addr, NULL, key->func,
> -				static_call_is_tail(site));
> +		if (!mod && system_state > SYSTEM_BOOTING &&
> +		    !kernel_text_address((unsigned long)site_addr))
> +			continue;
> +
> +		static_call_transform_queue(site_addr, NULL, key->func,
> +					    static_call_is_tail(site));
>  	}

[Severity: Low]
Why is this kernel_text_address() skip added here without a comment or
mention in the commit message, and should it warn on non-init sites?

During static_call_force_reinit() after SYSTEM_BOOTING, skipping built-in
.exit.text sites avoids crashing __text_poke(), but unlike
__static_call_update() this skips any non-kernel-text address silently rath=
er
than emitting WARN_ONCE(!static_call_is_init(site), "can't patch static call
site at %pS", site_addr) to catch unexpected non-init addresses.

[ ... ]

> +static noinline int test_sc_fill_sum(void)
> +{
> +	int sum =3D 0;
> +
> +	/* 232 sites to pre-fill text_poke_array near TEXT_POKE_ARRAY_MAX (256)=
 */

[ ... ]

> +static noinline int test_sc_overflow_sum(void)
> +{
> +	int sum =3D 0;
> +
> +	/* 40 sites straddling the 204-entry flush boundary without re-overflow=
ing on revert */

[ ... ]

> +static int __init test_static_call_batch_late(void)
> +{
> +	/*
> +	 * Run after system_state !=3D SYSTEM_BOOTING so batching exercises
> +	 * live smp_text_poke_batch_try_add() rather than text_poke_early().
> +	 */

[ ... ]

> +	scoped_guard(static_call_batch) {
> +		static_call_update(sc_selftest_fill, func_b);
> +		static_call_update(sc_selftest_overflow, func_b);
> +		static_call_update(sc_selftest_overflow, func_a);
> +	}
> +	WARN_ON(test_sc_overflow_sum() !=3D 40 * 3);

[Severity: Low]
Should test_static_call_batch_late() also check test_sc_fill_sum() after the
batch, and update the stale comments above?

The overflow test switches sc_selftest_fill to func_b inside the batch, but
never calls test_sc_fill_sum() afterward to verify that all 232 sites now
return 232 * 4.

The comments also have a few inaccuracies: test_sc_overflow_sum() mentions a
204-entry flush boundary instead of TEXT_POKE_ARRAY_MAX (256), the helper
and array names refer to text_poke_array and smp_text_poke_batch_try_add()
instead of sc_poke_array and smp_text_poke_array_try_add(), and
system_state is already SYSTEM_SCHEDULING at early_initcall (the difference
at late_initcall is that secondary CPUs are online).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tracepoint=
-batch-v3-0-ec68132b0a41@gmail.com?part=3D2
