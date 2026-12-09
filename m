Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794540;
	b=bCRARJD8g8+7DK15L6MPnkq6QXf8VUQACFDH6mHWXiZwN1AYpEbmSJGZ6mZbOgG31sBZ
	 7RIwW4GuAz3sm13Tq6htFROqKIqXGB3CDSOdXQ8f84CUoPF5Fpp01ttwpLFmsP8D0xkCQ
	 RLVhFE76FBuVFWGZVk2P40hWz82zZj2hyModkdR3vcXnYALouLe+zvdvEp6EU5hSYRBh6
	 yU5jj8Dcns/zIWItgNRlRWkNmUuDZK3c3Yupuym8scuvjdZ8X5g8xdJGXPmupE8V/X5eF
	 qEZTPS1qhLrlJxxZHTUUGAvefx1yi7Y5ieTHhVQL9LB1Vzjaj5jBQPpB7NHeoLSWLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6dqjjX49FIUi1GHVmsUsEzp01O1KXrDuttcfNDioUFs=;
	b=S/PMpyS3OyM5fY63Lg3KMVoBs/x6m7nFNC+4bdysYYcqJvWW8S61ZjXrILmvv80zllTn
	 Es2ItQw1Z35XT6dKyiu/RW/faZceBpjyCX7sxWxeHCmOP8/Um6R4ODtJD6uJLOLTmUhGo
	 0ggDGUQ+Nt39KBMU36xZiQtM9yamuNNgqeJwSTZGrmVskTA8MlJvtm+ioiG+ta1Voye4T
	 EpddfMEjbcHL2jMWvkhGwq3GAXzJBf7ZZkglbVRnfsSiTSRj5alx7YfdOAzlqhXHXqIj4
	 nbAqAM3f6iSGK4cFgCn4LR8cf3b3h5LgkfjfD0IiPt49fMUm9lxtXGhoCSOBAAsWPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bEY9ehyu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2840606A31D;
	Wed,  9 Dec 2026 05:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bEY9ehyu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01B021F0092B;
	Wed,  9 Dec 2026 05:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794539;
	bh=6dqjjX49FIUi1GHVmsUsEzp01O1KXrDuttcfNDioUFs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bEY9ehyuTsQkUmpB/eeo+VrhHwJ1GnaPOSqinwh37OntpB5RIO9J64TUuksqavpRN
	 Jfw0AhVkTJiFNr8MuvVnK27GrRhV1Ml/RBAXdUWpiiPoCo28IuAH7dcovc3tocnEKI
	 /IDTF8arS+DJAP1s1LXSDygiwXnYsgCUdqHCBYSM=
Date: Tue, 8 Dec 2026 21:35:38 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, linux-trace-kernel@vger.kernel.org, Masami
 Hiramatsu <mhiramat@kernel.org>, Matt Wu <wuqiang.matt@bytedance.com>,
 Shashank Mohan Jain <jain.sm@gmail.com>
Subject: Re: [PATCH 2/2] lib/tests: add KUnit test for nested objpool pushes
Message-Id: <20261208213538.4b14f8c011bf3043564a810f@linux-foundation.org>
In-Reply-To: <sashiko-outbox-258055@kernel.org>
References: <11c3ffcb95c54bd7a67b19d3f0ae678e.0@linux-foundation.org>
	<11c3ffcb95c54bd7a67b19d3f0ae678e.2@linux-foundation.org>
	<sashiko-outbox-258055@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 04:54:47 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] lib/tests: missing CPU hotplug lock and pcpu check in
>   op_run()
> - [Medium] lib/tests: op_fini() defeats teardown guard and risks lockup
>   or underflow
> - [Low] lib/tests: OBJPOOL_KUNIT_TEST lacks HIGH_RES_TIMERS dependency
>   or check
> - [Low] lib/tests: op_run() CPU ordering forces full-mask scan in
>   objpool_pop()
> --
> 
> commit 123b740545f7f5b5aa51b30b58d11e71cd473d8e
> Author: Shashank Mohan Jain <jain.sm@gmail.com>
> 
> lib/tests: add KUnit test for nested objpool pushes
> 
> This commit adds a KUnit test suite for objpool pushes that nest on the
> same per-CPU slot, using a pinned hard hrtimer to interrupt task-context
> pushes.
> 
> Link: https://patch.msgid.link/20260928084125.67104-3-jain.sm@gmail.com
> 
> > diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> > index 5db38ce48e83f..3382166ad6395 100644
> > --- a/lib/Kconfig.debug
> > +++ b/lib/Kconfig.debug
> > @@ -3504,6 +3504,19 @@ config TEST_OBJPOOL
> >  
> >  	  If unsure, say N.
> >  
> > +config OBJPOOL_KUNIT_TEST
> > +	tristate "KUnit test for nested objpool pushes" if !KUNIT_ALL_TESTS
> > +	depends on KUNIT
> > +	default KUNIT_ALL_TESTS
> 
> [Severity: Low]
> Should OBJPOOL_KUNIT_TEST depend on HIGH_RES_TIMERS, or skip at runtime
> when hrtimer_resolution > OP_TIMER_NS?
> 
> Default kunit.py runs enable KUNIT_ALL_TESTS without HIGH_RES_TIMERS.
> Without high-resolution timers (or with highres=off), hrtimer_forward()
> clamps OP_TIMER_NS (10 us) to one jiffy, cutting timer firings by 400x to
> 1000x and risking spurious KUNIT_EXPECT_GT(test, ctx->nested, 0UL) failures.

Without CONFIG_HIGH_RES_TIMERS the test'ss timer fires once per tick
instead of every 10 microseconds, so each case gets a few hundred timer
pushes instead of hundreds of thousands.  The test still passes if any
one of them nests inside objpool_push().  Sashiko's cures would stop
the test running in the default kunit.py build, so no change.

> > diff --git a/lib/tests/objpool_kunit.c b/lib/tests/objpool_kunit.c
> > new file mode 100644
> > index 0000000000000..257d3e012c3cb
> > --- /dev/null
> > +++ b/lib/tests/objpool_kunit.c
> 
> [ ... ]
> 
> > +/* Runs when the case ends, also when an assertion aborted it. */
> > +static void op_fini(void *data)
> > +{
> > +	struct op_ctx *ctx = data;
> > +	int i;
> > +
> > +	for (i = 0; i < OP_NR_OBJS; i++)
> > +		objpool_drop(ctx->objs[i], &ctx->pool);
> > +	objpool_fini(&ctx->pool);
> > +}
> 
> [Severity: Medium]
> Does objpool_fini() here defeat op_run()'s teardown guard and risk a hard
> lockup or refcount underflow?
> 
> op_run() guards its drain loop with (int)(slot->last - slot->head) >= 0
> because __objpool_try_get_slot() spins forever with local IRQs disabled
> when slot->last falls behind slot->head.  objpool_fini() unconditionally
> runs while (objpool_pop(pool)), hitting that spin on a regressed objpool.
> 
> If any poppable objects remain in the pool (for example, after a NULL
> entry stopped op_run()'s drain loop early), dropping all OP_NR_OBJS
> references leaves pool->ref at 1, so objpool_fini() underflows pool->ref
> and skips objpool_free(), leaking the pool.
> 
> Calling objpool_free(&ctx->pool) directly once the workers and timer have
> stopped avoids both problems.

An objpool which left 'last' behind 'head' for good would already spin
in the pops which the test does during the run.

> [ ... ]
> 
> > +	cpu = cpumask_first(cpu_online_mask);
> > +	pcpu = cpumask_next(cpu, cpu_online_mask);
> > +	ctx->cpu = cpu;
> > +	slot = ctx->pool.cpu_slots[cpu];
> 
> [Severity: Low]
> Does placing the remote popper after the pusher in CPU order make
> objpool_pop() scan the rest of cpu_possible_mask on every pop?
> 
> objpool_pop() scans forward with for_each_possible_cpu_wrap() from pcpu,
> so with cpu < pcpu it checks every remaining empty possible CPU slot
> before wrapping to ctx->cpu.  With many possible CPUs or slow
> instrumentation, pushing pop latency past 10 us starves OP_IRQ stock
> during OP_TASK pushes and can fail KUNIT_EXPECT_GT(test, ctx->nested, 0UL).
> 
> Swapping cpu and pcpu when remote_pop is true avoids the full-mask scan.

Correct.  A pop reads two words per empty slot, so that needs thousands
of possible CPUs.

> [ ... ]
> 
> > +	if (remote_pop) {
> > +		popper = kthread_create(op_popper_fn, ctx, "objpool_kunit_pop");
> > +		if (IS_ERR(popper))
> > +			kthread_stop(task);
> > +		KUNIT_ASSERT_FALSE(test, IS_ERR(popper));
> > +		kthread_bind(popper, pcpu);
> > +		wake_up_process(popper);
> > +	}
> 
> [Severity: Medium]
> Can concurrent CPU hot-unplug pass nr_cpu_ids to kthread_bind() or
> migrate the timer away from ctx->cpu?
> 

A failed KUNIT_ASSERT() kills the task, which cannot happen with the
hotplug lock held.



incremental fix:

From: Andrew Morton <akpm@linux-foundation.org>
Subject: lib-tests-add-kunit-test-for-nested-objpool-pushes-fix
Date: Tue, 08 Dec 2026 21:19:19 -0800

pick the CPUs before checking that there are two of them

If a CPU goes offline while objpool_test_nested_push_remote_pop starts,
the popper thread can be bound to CPU number nr_cpu_ids, which is not a
CPU.

op_run() checks num_online_cpus() first and picks the two CPUs later,
after it has allocated the pool.  With one CPU left by then,
cpumask_next() returns nr_cpu_ids and op_run() passes that to
kthread_bind().  Sashiko pointed this out [1].

Pick the CPUs first, and skip the case when there is no second one.

Link: https://lore.kernel.org/sashiko-outbox-258055@kernel.org [1]
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shashank Mohan Jain <jain.sm@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Matt Wu <wuqiang.matt@bytedance.com>

 lib/tests/objpool_kunit.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/lib/tests/objpool_kunit.c~lib-tests-add-kunit-test-for-nested-objpool-pushes-fix
+++ a/lib/tests/objpool_kunit.c
@@ -223,7 +223,9 @@ static void op_run(struct kunit *test, b
 	int i, n = 0, cpu, pcpu, in_pool = 0, lost;
 	struct op_obj *obj;
 
-	if (remote_pop && num_online_cpus() < 2)
+	cpu = cpumask_first(cpu_online_mask);
+	pcpu = cpumask_next(cpu, cpu_online_mask);
+	if (remote_pop && pcpu >= nr_cpu_ids)
 		kunit_skip(test, "needs at least 2 CPUs");
 
 	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
@@ -256,8 +258,6 @@ static void op_run(struct kunit *test, b
 		ctx->stock[obj->owner][ctx->nstock[obj->owner]++] = obj;
 	}
 
-	cpu = cpumask_first(cpu_online_mask);
-	pcpu = cpumask_next(cpu, cpu_online_mask);
 	ctx->cpu = cpu;
 	slot = ctx->pool.cpu_slots[cpu];
 
_

