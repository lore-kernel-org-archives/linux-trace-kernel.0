Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266895;
	b=DeLyijtcebq77i9RloTOUhHoNdpAFCw3O352VWA2H33+pA0vkE2WQNVeIi4C4E00EL4l
	 rXAuQHF2MiaQODpW4V7GrWHU5k78kOyi9hq/e6NSYZi2vlzDGi6y1POCFu4ik91+AdZcv
	 LD80tO7O5ODGqbzeZaVblKkrYE413RboYS1TcZaGwH1tLC2pbQ071H7YWPvO302i6PJ/X
	 MKeyXL8EfXsICc0cuOD8TpClrmVG8LtS20jUvLcWcV3sh6T1PwF2zew/7IBDto8JxtpBp
	 HNWZlOg6Hgj+QBwYMh0CirudLNS8teelvx+tApy4+dEfGdl1eYhwQvTNzk9XoB0O/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p4xwwAdUOHx1L8v0aNJZQ4rUnCtuGw0dLyMHxRJ34s0=;
	b=bv1DvcBr6El0yDYnzVQwfEQPRGk7nnbpYEkte6F6VpDY+5hdDOWcqZSbY3GjZwZlcPi8
	 xL9klUKQbOlECSIjYeykU9FAm7ucjO2T6Fco/ANQyK8e0paGQKtFP82VOdcsElc1591ci
	 5T+zH540FpFR/infmz4+EpZVqD/YuHDTYiIBqxtgczfCPGcJHJ8UweKqR6wEkD33sgmPG
	 uH4TaZL852p3wovf+HETkhiucT/QrbGG55TJtuZpMgZi5jDqsnLPOZ7GhHjjTIqntYtG3
	 8WG/GtjhDFAMXt/kU14JFY9FS3PJIjqDmtiYsXt+R9s1MgWMWRfVel3mTwHcWIeK/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OacDvm8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C97606A686
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OacDvm8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FB3A1F00936;
	Mon, 14 Dec 2026 16:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266895;
	bh=p4xwwAdUOHx1L8v0aNJZQ4rUnCtuGw0dLyMHxRJ34s0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OacDvm8mu9TZqNOSG00wpABPT1oxhiFvevRVpY1Dae6zEj8jhGT6GvoGDnh2SXG6t
	 nCsgwBTAVNwYvxmrGQIzQLCGC2jh35iqNJR5HH2o7EhEKtkLjzWGY90m3ei8G8A3b4
	 FzDvYy9nsICWNVnQq1/VQA6XZTWbd0H0G5nhlP66BRjqK3YIn4bQHDVSMFrJ0IqxV4
	 TAQWw+fs62QMWJ/n7CinPI6ou8J86uqOjqPy6fsnwyyigzqQDcnut3GLMk+JIvQyk7
	 lGW7VTbpoad3LLlBVWF/6njfDlbLbaxQEQsOZy9Mg4uQyrsiJnCtHFJxOtsdOQTogO
	 zROS0Jx+lK8ig==
Message-ID: <sashiko-outbox-269049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/15] rv: Add a KUnit test for the HA timer
 underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <21f446f67db770d6016addf14f729c50f549c7f9.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <21f446f67db770d6016addf14f729c50f549c7f9.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:48:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rv: rv_ha_kunit bypasses ha_monitor_init/destroy and clears
  enabled late
--

commit 615124f8e2804a02be87ba68d7869f46660c711d
Author: Wen Yang <wen.yang@linux.dev>

rv: Add a KUnit test for the HA timer underflow

This commit adds a standalone KUnit test suite in rv_ha_kunit.c with a
minimal per-object HA monitor to test the HA invariant and timer underflow
fixes, and wires it into Kconfig and the RV Makefile.

> diff --git a/kernel/trace/rv/rv_ha_kunit.c b/kernel/trace/rv/rv_ha_kunit.c
> new file mode 100644
> index 0000000000000..a7f9f36206fff
> --- /dev/null
> +++ b/kernel/trace/rv/rv_ha_kunit.c
> @@ -0,0 +1,148 @@

[ ... ]

> +static const struct rv_kunit_mon rvtest_mon __maybe_unused =3D RV_MON_OP=
S_INIT();
> +
> +static void rvtest_kunit_teardown(void *arg)
> +{
> +	da_monitor_destroy();
> +	rv_this.enabled =3D 0;
> +}
> +
> +static void rv_test_rvtest_underflow(struct kunit *test)
> +{
> +	struct ha_monitor *ha_mon;
> +	struct da_monitor *da_mon;
> +	const int id =3D 4242;
> +
> +	da_monitor_init();
> +	rv_this.enabled =3D 1;
> +	KUNIT_ASSERT_EQ(test, 0,
> +			kunit_add_action_or_reset(test, rvtest_kunit_teardown, NULL));
> +
> +	da_handle_start_run_event(id, NULL, start_rvtest);
> +
> +	scoped_guard(rcu)
> +		da_mon =3D da_get_monitor(id, NULL);
> +	KUNIT_ASSERT_NOT_NULL(test, da_mon);
> +	ha_mon =3D to_ha_monitor(da_mon);
> +
> +	ha_reset_clk_ns(ha_mon, clk_rvtest, 0);
> +	KUNIT_EXPECT_TRUE(test, ha_check_invariant_ns(ha_mon, clk_rvtest, 0,
> +						      RVTEST_BUDGET_NS));
> +
> +	ha_reset_clk_ns(ha_mon, clk_rvtest, 0);
> +	ha_start_timer_ns(ha_mon, clk_rvtest, RVTEST_BUDGET_NS,
> +			  RVTEST_BUDGET_NS + 1);
> +	KUNIT_EXPECT_TRUE(test,
> +			  ktime_before(hrtimer_get_expires(&ha_mon->hrtimer),
> +				       ktime_get() + NSEC_PER_SEC));
> +}

[Severity: Low]
Should this test use ha_monitor_init() and ha_monitor_destroy(), and clear
rv_this.enabled before teardown instead of calling da_monitor_init() and
da_monitor_destroy() directly?

ha_start_timer_ns() arms a 0 ns hardirq hrtimer with rv_this.enabled set
and ha_mon_destroying false.  If it fires while da_monitor_destroy() waits
in tracepoint_synchronize_unregister(), __ha_monitor_timer_callback() runs
ha_react(), ha_trace_error_env(), and da_monitor_reset() during teardown:

rvtest_kunit_teardown()             <hardirq>
  da_monitor_destroy()
    tracepoint_synchronize_unregister()
                                    __ha_monitor_timer_callback()
                                      READ_ONCE(ha_mon_destroying) -> false
                                      da_monitor_handling_event()  -> true
                                      ha_react() / da_monitor_reset()
    da_monitor_reset_all()
  rv_this.enabled =3D 0

Bypassing ha_monitor_init() and ha_monitor_destroy() also forces the dead
rvtest_mon variable solely to silence unused-function warnings.  Calling
ha_monitor_init() in setup, clearing rv_this.enabled before
ha_monitor_destroy() in teardown, and dropping rvtest_mon fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D4
