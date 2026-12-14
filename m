Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266828;
	b=yLLN7nRnaL2fo4dgcuFHzKrjVUnL1siEmS23tuKy+m/kEIlZA5MN5ZfDEHWG7ct9dhO2
	 IiMxc0AwG5V1jXLXhgxcCRbE0FTi0Rv6XH6NCkNKLRLQ5i+8rcfGjNWpDOxEMY+3jBNTn
	 qmlxvy5MpYOoTKS/P6lybA04g57ATmsM6NoMBaWnZdU9mrtF1WEq5DhN22GpfFUMXFzq9
	 /URLL0+vKX/oeiHbaNHPYN+JHKvQhjxUNKW1FucF7mjYfxYpRCKJZXRai8CgF4orgzYvc
	 FYv81peHvH/XCE7hKjDPHPLio833dAYt0jOCjNZZJASkQTmA1Ktp4o4Jl56ZeD4iUoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SB9vFt5G2QFLh1hoiQKKIUrYJG0VSsbCUILbaMVhKLw=;
	b=rD3Gk1W1t+th9LV1yV5AQ+BgwjT/umw0LLPI2Kcw1MR7dAwJd2o7t2ykUrE3kHLq2V/S
	 qvDwjoiykI9T8fCU0YZAljtWz9Uvkm5wU5WTVT8BreLC6LvZV+RkPBEvCR6AFpzf7rizj
	 0/SbvY0xxloIbRw84J2nOItnzHHGWIDtbqX0/Ldoju+bGZNaOSJP8kylq42pP+ty4kQ29
	 5e0UMlZkc0pT6+eiXaRgTLXeOMUweGgghcWL7FNRXtxK9ugzcMUo2wUVnRPYiRDC2xvix
	 KWqr4hF/dea44qmYVwbQ8wOeK6LGlqgnSX0X5Hn5otKmKbHsmlVP55iBU8yaDPhQKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bYzIczD/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BA2606A336
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYzIczD/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865BC1F01564;
	Mon, 14 Dec 2026 16:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266827;
	bh=SB9vFt5G2QFLh1hoiQKKIUrYJG0VSsbCUILbaMVhKLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bYzIczD/OIYXrKPZi8kkfRRxtfwT0rOIhSW1v0WBwl0UU7WAa519q4H0pUwwI+Qje
	 xO9dluDyl8OD5v1YAo7NYfHYS10P56TG+2DBBIwlDPWpg7/8mozcT8E53Eq13X4weV
	 6uSR1Yno1eo5rganOWf/pEK6eQXMiMxIJ66Hb3ixIpBwzyToxRkFwFvnx7EnwsJmzZ
	 sWAGMmf5fCCQdNJBsBVbh+n6wcBxJzbF5ub4SzuI71fvfrUqAll7gjRZSFlSCr9TxB
	 WoM6FNduePGoJrBJLT0IjHxhEDDRERBlLJGDwi74GN6JP8J0BWYu8LpJ+Osf9+zWv2
	 1hCxMWKbQ9Lwg==
Message-ID: <sashiko-outbox-269046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/15] rv: Add KUnit tests for the storage free path
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <c6b197fd83a15ea83a521639066515d14c12b479.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <c6b197fd83a15ea83a521639066515d14c12b479.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:47:07 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] rv: KUnit assertions called inside scoped_guard(rcu) in
  rv_ha_kunit.c
- [Low] rv: narrow 50ms slack and expired anchor in
  rv_test_rvtest_stale_timer()
- [Low] rv: storage free tests do not exercise ha_monitor_free_env()
  after reset
- [Low] rv: commit message omits newly added
  rv_test_rvtest_stale_timer() test
--

commit 234cc8c7cc32622d30433f23ade1207ca7d63a46
Author: Wen Yang <wen.yang@linux.dev>

> rv: Add KUnit tests for the storage free path
>
> A per-object HA monitor whose timer is armed through a pointer resolved
> before da_destroy_storage() outlives the storage unless the free path
> disarms it.
>
> rv_test_rvtest_arm_after_destroy() arms after the destroy, as a
> handler that raced the unlink would; a missing disarm only shows on
> debug kernels.
>
> rv_test_rvtest_stale_after_reset() arms after a reset, then destroys
> the storage under an RCU read section and asserts the timer is no
> longer active.  It fails with the hooks keyed on da_monitoring().
>
> Signed-off-by: Wen Yang <wen.yang@linux.dev>

[Severity: Low]
Should the commit message also describe rv_test_rvtest_stale_timer(), or
should that test be split into its own commit?  The subject and body only
cover the two storage free path tests, while rv_test_rvtest_stale_timer()
tests ha_timer_stale() after a clock anchor reset.

> diff --git a/kernel/trace/rv/rv_ha_kunit.c b/kernel/trace/rv/rv_ha_kunit.c
> index a7f9f36206fff..31e98562a2cb4 100644
> --- a/kernel/trace/rv/rv_ha_kunit.c
> +++ b/kernel/trace/rv/rv_ha_kunit.c

[ ... ]

> @@ -132,8 +137,118 @@ static void rv_test_rvtest_underflow(struct kunit *=
test)
> +static void rv_test_rvtest_arm_after_destroy(struct kunit *test)

[ ... ]

> +	scoped_guard(rcu) {
> +		stale =3D da_get_monitor(id, NULL);
> +		KUNIT_ASSERT_NOT_NULL(test, stale);
> +
> +		da_destroy_storage(id);
> +		ha_start_timer_ns(to_ha_monitor(stale), clk_rvtest,
> +				  RVTEST_BUDGET_NS, ha_get_ns());
> +	}

[Severity: Medium]
Can calling KUNIT_ASSERT_NOT_NULL() inside scoped_guard(rcu) sleep in atomic
context and leak rcu_read_lock()?

On failure, kunit_fail() allocates a string stream with GFP_KERNEL under
rcu_read_lock().  KUNIT_ASSERT_NOT_NULL() then aborts via
kunit_try_catch_throw() -> kthread_exit(0), which is __noreturn and skips
the scoped_guard(rcu) destructor, leaving rcu_read_lock() held on exit.

KUNIT_EXPECT_FALSE() inside scoped_guard(rcu) in
rv_test_rvtest_stale_after_reset() has the same GFP_KERNEL allocation under
rcu_read_lock() on failure.  Guarding stale with an if and saving
hrtimer_active() to a local bool lets both checks run outside the RCU block.

[ ... ]

> +static void rv_test_rvtest_stale_after_reset(struct kunit *test)

[ ... ]

> +	da_monitor_reset(da_mon);
> +	ha_start_timer_ns(ha_mon, clk_rvtest, RVTEST_BUDGET_NS, ha_get_ns());
> +	KUNIT_ASSERT_TRUE(test, hrtimer_active(&ha_mon->hrtimer));
> +
> +	/* The RCU section keeps the storage alive while it is inspected. */
> +	scoped_guard(rcu) {
> +		da_destroy_storage(id);
> +		KUNIT_EXPECT_FALSE(test, hrtimer_active(&ha_mon->hrtimer));
> +		ha_cancel_timer_sync(ha_mon);
> +	}

[Severity: Low]
Does either storage free test exercise ha_monitor_free_env() with monitoring
cleared and an active timer?

Here, da_destroy_storage() cancels the timer via da_monitor_reset_hook() and
ha_cancel_timer_sync() runs before the RCU section ends, so
ha_monitor_free_env() never sees an active timer.  In
rv_test_rvtest_arm_after_destroy(), da_mon->monitoring is never cleared.

As a result, regressing ha_monitor_free_env() from da_monitor_started() back
to da_monitoring() (changed in commit "rv: Disarm HA timers on the storage
free path") would not be caught by these tests.

[ ... ]

> +static void rv_test_rvtest_stale_timer(struct kunit *test)

[ ... ]

> +	/*
> +	 * Arm a timer, then reset the clock anchor as a new session would.
> +	 * The timer fires inside the new session where no invariant is
> +	 * violated yet; it must not report.
> +	 */
> +	ha_start_timer_ns(ha_mon, clk_rvtest, RVTEST_BUDGET_NS, ha_get_ns());
> +	msleep(RVTEST_BUDGET_MS / 6);
> +	ha_reset_clk_ns(ha_mon, clk_rvtest, ha_get_ns());
> +	msleep(RVTEST_BUDGET_MS);
> +	KUNIT_EXPECT_EQ(test, atomic_read(&rvtest_expired), 0);
> +
> +	/* A timer armed for the current anchor must still expire. */
> +	ha_start_timer_ns(ha_mon, clk_rvtest, RVTEST_BUDGET_NS, ha_get_ns());
> +	msleep(2 * RVTEST_BUDGET_MS);
> +	KUNIT_EXPECT_EQ(test, atomic_read(&rvtest_expired), 1);

[Severity: Low]
Can the 50 ms slack here cause intermittent failures under scheduling jitte=
r,
and does the second ha_start_timer_ns() arm an already-expired 0 ns timer?

After arming the 300 ms timer and sleeping RVTEST_BUDGET_MS / 6 (50 ms)
before ha_reset_clk_ns(), only about 50 ms separate the stale timer firing
from the new anchor expiring.  On a VM or debug kernel, jitter past 50 ms
causes __ha_monitor_timer_callback() to increment rvtest_expired and reset
the monitor.

In the second half, msleep(RVTEST_BUDGET_MS) has already elapsed the 300 ms
budget from the reset anchor, so ha_start_timer_ns() computes passed >=3D
expire and ha_time_left() clamps to 0 instead of testing a fresh budget
timer (while still sleeping 600 ms).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D6
