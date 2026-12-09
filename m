Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792088;
	b=RTgrhuFtaK7UwplNce3oYkeiHwmDPD9VtgRzWM/arj8WM5rw2JjB7TOfkdyueBtXbL7S
	 mOTjCCJIELygMIa0MIaWVdXrOULOak768ZjMfIVV9vbMYFP6pMVw0cT+Yp1kTXRdFo6zc
	 KcPNo21HLR6QKsFmuTEEIrmbAwxE3pgEk3FAd3aUpa1kvjob7MpjKnORNThpByC6nvpwS
	 s9pN+08lmi6HYwb3CcKHLD4SG5+6+DJtdnOVGKQLwBnpINzZZEnRro0L7zdvg+rEcLukx
	 qbEOBqT/p0t/CNwvmb5mZ6dVcw+3RHICApV5xvsCMR/6qyJHIfjQnk8Po06NOZXy2xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sewSJoQ/f3VIqWIBD/m5PWABD34ZIb8TMW2sGZF3Vxc=;
	b=aXAKN46c9F0ZVTVCidBxMgV3kSvIK00zVF7YOyk3MzrGpftg3O/weTnpbw1RenkZVQo6
	 5KxnF7aM1EZl9D69CNv0XSC9hf9AN44keSC+96hK9mas4Hfy3RW7maFBBi4sPdoU/Rjjd
	 gCDwmiT5FygdAAu24syVmUv2nT8QaLWSfw3JZwJfoBKETz3oFkrGDpTvO9IBsyZ93pXQT
	 O1p/0GdQzPxMjXaS0gs8QOfkb+hhXTEKZz+bNR0e0iFrSaDTkLsqmIQxA7eq/wSk7nSjj
	 DOxzFigM0yhyK0nC+WUIQ4lfCAMDFIUUM0aa4T8AIWH+rekvaqmbwwAu/WCbfA50dNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb7cq563;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C3E606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb7cq563
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9935E1F0092B;
	Wed,  9 Dec 2026 04:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796792087;
	bh=sewSJoQ/f3VIqWIBD/m5PWABD34ZIb8TMW2sGZF3Vxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qb7cq563QhVphC5Q24/I8Xk57u5uyElA8sDjSc38AOIhV7Hgvv92Lo4RD+2/jedhi
	 kjeaLuGVRSNXciPmCpsFSQpnKUKnubP4PILr+LOmCKdb4v2q3TlqePjjXUX907juKo
	 X/cfQzyDxWCgKNx4nkwCOSIFWMwzP6vaPpLIQFX5UaNQ85LumKrtxA2w8PYuqDYWgz
	 029u/5JyvAqMG39jNfSWiUmbfcRPf4l083wFNWjkCTk7H/j9dR/6Cha5ztVjkB75KN
	 gzeQfwey2BvCxd83VW9n1opgRB3gLVi6Bkc4uEE8aq8BHQG/Vbs7jFI2E3KCqrbET2
	 OyF+gtPSOX/wQ==
Message-ID: <sashiko-outbox-258055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] lib/tests: add KUnit test for nested objpool pushes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <11c3ffcb95c54bd7a67b19d3f0ae678e.2@linux-foundation.org>
References: <11c3ffcb95c54bd7a67b19d3f0ae678e.0@linux-foundation.org>
 <11c3ffcb95c54bd7a67b19d3f0ae678e.2@linux-foundation.org>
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
Date: Wed, 09 Dec 2026 04:54:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] lib/tests: missing CPU hotplug lock and pcpu check in
  op_run()
- [Medium] lib/tests: op_fini() defeats teardown guard and risks lockup
  or underflow
- [Low] lib/tests: OBJPOOL_KUNIT_TEST lacks HIGH_RES_TIMERS dependency
  or check
- [Low] lib/tests: op_run() CPU ordering forces full-mask scan in
  objpool_pop()
--

commit 123b740545f7f5b5aa51b30b58d11e71cd473d8e
Author: Shashank Mohan Jain <jain.sm@gmail.com>

lib/tests: add KUnit test for nested objpool pushes

This commit adds a KUnit test suite for objpool pushes that nest on the
same per-CPU slot, using a pinned hard hrtimer to interrupt task-context
pushes.

Link: https://patch.msgid.link/20260928084125.67104-3-jain.sm@gmail.com

> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 5db38ce48e83f..3382166ad6395 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -3504,6 +3504,19 @@ config TEST_OBJPOOL
> =20
>  	  If unsure, say N.
> =20
> +config OBJPOOL_KUNIT_TEST
> +	tristate "KUnit test for nested objpool pushes" if !KUNIT_ALL_TESTS
> +	depends on KUNIT
> +	default KUNIT_ALL_TESTS

[Severity: Low]
Should OBJPOOL_KUNIT_TEST depend on HIGH_RES_TIMERS, or skip at runtime
when hrtimer_resolution > OP_TIMER_NS?

Default kunit.py runs enable KUNIT_ALL_TESTS without HIGH_RES_TIMERS.
Without high-resolution timers (or with highres=3Doff), hrtimer_forward()
clamps OP_TIMER_NS (10 us) to one jiffy, cutting timer firings by 400x to
1000x and risking spurious KUNIT_EXPECT_GT(test, ctx->nested, 0UL) failures.

> diff --git a/lib/tests/objpool_kunit.c b/lib/tests/objpool_kunit.c
> new file mode 100644
> index 0000000000000..257d3e012c3cb
> --- /dev/null
> +++ b/lib/tests/objpool_kunit.c

[ ... ]

> +/* Runs when the case ends, also when an assertion aborted it. */
> +static void op_fini(void *data)
> +{
> +	struct op_ctx *ctx =3D data;
> +	int i;
> +
> +	for (i =3D 0; i < OP_NR_OBJS; i++)
> +		objpool_drop(ctx->objs[i], &ctx->pool);
> +	objpool_fini(&ctx->pool);
> +}

[Severity: Medium]
Does objpool_fini() here defeat op_run()'s teardown guard and risk a hard
lockup or refcount underflow?

op_run() guards its drain loop with (int)(slot->last - slot->head) >=3D 0
because __objpool_try_get_slot() spins forever with local IRQs disabled
when slot->last falls behind slot->head.  objpool_fini() unconditionally
runs while (objpool_pop(pool)), hitting that spin on a regressed objpool.

If any poppable objects remain in the pool (for example, after a NULL
entry stopped op_run()'s drain loop early), dropping all OP_NR_OBJS
references leaves pool->ref at 1, so objpool_fini() underflows pool->ref
and skips objpool_free(), leaking the pool.

Calling objpool_free(&ctx->pool) directly once the workers and timer have
stopped avoids both problems.

[ ... ]

> +	cpu =3D cpumask_first(cpu_online_mask);
> +	pcpu =3D cpumask_next(cpu, cpu_online_mask);
> +	ctx->cpu =3D cpu;
> +	slot =3D ctx->pool.cpu_slots[cpu];

[Severity: Low]
Does placing the remote popper after the pusher in CPU order make
objpool_pop() scan the rest of cpu_possible_mask on every pop?

objpool_pop() scans forward with for_each_possible_cpu_wrap() from pcpu,
so with cpu < pcpu it checks every remaining empty possible CPU slot
before wrapping to ctx->cpu.  With many possible CPUs or slow
instrumentation, pushing pop latency past 10 us starves OP_IRQ stock
during OP_TASK pushes and can fail KUNIT_EXPECT_GT(test, ctx->nested, 0UL).

Swapping cpu and pcpu when remote_pop is true avoids the full-mask scan.

[ ... ]

> +	if (remote_pop) {
> +		popper =3D kthread_create(op_popper_fn, ctx, "objpool_kunit_pop");
> +		if (IS_ERR(popper))
> +			kthread_stop(task);
> +		KUNIT_ASSERT_FALSE(test, IS_ERR(popper));
> +		kthread_bind(popper, pcpu);
> +		wake_up_process(popper);
> +	}

[Severity: Medium]
Can concurrent CPU hot-unplug pass nr_cpu_ids to kthread_bind() or
migrate the timer away from ctx->cpu?

op_run() checks num_online_cpus() < 2 without cpus_read_lock(), performs
sleeping allocations, and calls cpumask_next() without checking
pcpu < nr_cpu_ids.  If the second CPU goes offline in that window, pcpu is
nr_cpu_ids and kthread_bind() passes an invalid mask from get_cpu_mask().

Separately, if ctx->cpu goes offline during the 5-second run,
hrtimers_cpu_dying() migrates ctx->timer to another CPU so op_timer_fn()
pushes to that CPU's slot via objpool_push() while op_task_push() still
targets ctx->cpu.

That breaks same-slot nesting and causes op_run(), which only inspects
ctx->pool.cpu_slots[cpu], to falsely report the migrated objects as lost.
Holding cpus_read_lock() across CPU selection and test execution prevents
both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/11c3ffcb95c54bd7a67=
b19d3f0ae678e.0@linux-foundation.org?part=3D2
