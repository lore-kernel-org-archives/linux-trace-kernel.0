Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695078;
	b=rrdOR8oYsjQRZ0xDFP4CTF8cduaVdIfzTysHQSnbwqJHG7bEqDmq2jkN8HavErme1KMh
	 CNcq3aae4KvCmknxnEkdsupL248UThZzVOU2OakazTEAAZNFch9K8A46LjWugfCqjN47p
	 zgG1OVjKVK48W/lhVnbw1s1jkC/g+QRmVXQ1f5k79c18U3Bpp4N1U+0gyXHW0VdhGcRwg
	 idryj/CMushf9VWdRxvCnDYM5r0e9eTi+IbMkSTh/KgQH1SyJKqhrdRXVoObeeuu+58lZ
	 SMxj6kr2Ztpt5fWClZKFxQmMvYfHG6MdUVe2CMDkiEsMOhC36DzSzpPWPEuvIE6MmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JBKc4TLCyjjMKLQark+TTG8TULTRTDiVlNS8ZL3D7Vk=;
	b=jIc91niI9k3Ql40hyHauLRBQ3/DvSsbhBZY3d7s42+NNoUX7c/ASXwx5ioPAxLeg+SfP
	 8aiDDP+nmrEFRuCrlsb/P1nxwJrx7Eh4k/72lC0b1jh/RevnQo0WWzcVgmgJi7tzBitLG
	 uZ5i1R6xFtKBPJYVIRC/ANo5RtJpSJBomC5IXukPLllQlVR2NyCpp54Xg3cp0L9rMRVxE
	 FI7Y6hf0VMADbC40lVbU50ANY+QoDN2dO9NH0F/6Fc7zmn/4p6JzWQW0cBZYMcylj7xjh
	 cA7BBXHrsT34SPyy4P8jgXsmCPqhM6jyLRCP7sH2AbtLTPrhGTa4uuSnqayV4WSDPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl4RFVYx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7199C60A2615
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl4RFVYx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEAF1F00A14;
	Tue,  8 Dec 2026 01:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695078;
	bh=JBKc4TLCyjjMKLQark+TTG8TULTRTDiVlNS8ZL3D7Vk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tl4RFVYxC0HTRP5bJus1P+8y7rI2kTsPzAvKi0OsyLdeuVxVayfK4FJa+XnHFRhe8
	 xDPh5lpRfof57M4PbC3rbclgYPxrHQKOOu8OCy9eN0otn6E+0hODYGyFbVv+VVWlCo
	 N0OxDmsl8uNRXEASTR4E/A5fGG8iRykYzqnOpmkfQ8Xq+dcUcbe/8mu5sgBLO6+cvC
	 0RujH43ODALUKvCToiD3vNC2fgEKRR7PNIkpOQoP8VIKi1W9/F5GShVcbxDdE/0ij6
	 RRSyfeu7kZw+8zAIrZ/PRFrCd97vKTy2HNKVP5bx5fjExmnqUf/6pVyt8HMfVAnllj
	 aQEv4HkUJ7VPg==
Message-ID: <sashiko-outbox-255578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 36/40] timekeeping: auxclock: Implement
 clock_nanosleep()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-36-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-36-0cd360894879@linutronix.de>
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
Date: Tue, 08 Dec 2026 01:57:57 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] hrtimer: missing disabled-base check in
  hrtimer_suitable_target()
- [Medium] hrtimer: stale disabled_bases breaks aux clock_nanosleep()
  ENODEV
- [Medium] hrtimer: disabled_bases uninitialized at boot and stale on
  CPU online
- [Medium] hrtimer: do_nanosleep() returns 0 on signal plus aux clock
  disable race
- [Medium] hrtimer: hrtimer_update_softirq_timer() reprograms disabled
  aux base
- [Medium] hrtimer: active_mask mutation skips
  hrtimer_sync_wait_running() for aux
- [Medium] timekeeping: clock_was_set_seq incremented outside
  tk_core.seq for aux clocks
- [Medium] timekeeping: mult_was_set_seq incremented after
  __timekeeping_advance()
- [Medium] hrtimer: missing disabled aux clock check in
  hrtimer_suitable_target()
- [Medium] hrtimer: missing disabled aux clock check in
  hrtimer_reprogram()
- [Medium] timekeeping: timekeeping_max_deferment() ignores active
  auxiliary clocks
- [Medium] timekeeping: missing aux clock bounds in
  __timekeeping_inject_offset()
- [Low] timekeeping: aux_clock_nsleep() duplicates common_nsleep()
--

commit 0bd8a1f470d57f6f5260ee36bee32609cafa943f
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: auxclock: Implement clock_nanosleep()

This commit adds aux_clock_nsleep() and wires it up to clock_aux.nsleep
using hrtimer_nanosleep() to support clock_nanosleep() on auxiliary clocks.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index d29768bf6d33a..e1760df5332a4 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -3795,11 +3795,23 @@ static int aux_clock_adj(const clockid_t id, stru=
ct __kernel_timex *txc)
>  	return ret;
>  }
> =20
> +static int aux_clock_nsleep(const clockid_t which_clock, int flags,
> +			    const struct timespec64 *rqtp)
> +{
> +	ktime_t texp;
> +
> +	texp =3D timespec64_to_ktime(*rqtp);
> +
> +	return hrtimer_nanosleep(texp, flags & TIMER_ABSTIME ? HRTIMER_MODE_ABS=
 : HRTIMER_MODE_REL,
> +				 which_clock);
> +}

[Severity: Low]
Can clock_aux reuse common_nsleep() from kernel/time/posix-timers.c instead
of duplicating it here?

aux_clock_nsleep() has the same signature and body as common_nsleep().
CONFIG_POSIX_AUX_CLOCKS already depends on CONFIG_POSIX_TIMERS and
kernel/time/timekeeping.c already includes posix-timers.h, so declaring
common_nsleep() there lets clock_aux set .nsleep =3D common_nsleep directly.

>  const struct k_clock clock_aux =3D {
>  	.clock_getres		=3D aux_get_res,
>  	.clock_get_timespec	=3D aux_get_timespec,
>  	.clock_set		=3D aux_clock_set,
>  	.clock_adj		=3D aux_clock_adj,
> +	.nsleep			=3D aux_clock_nsleep,

[Severity: High]
Can unprivileged callers trigger WARN_ON_ONCE(hrtimer_base_is_disabled(base=
))
in hrtimer_expires_to_monotonic() by calling clock_nanosleep() on a disabled
auxiliary clock?

aux_clock_nsleep() passes unpinned modes to hrtimer_nanosleep(), so when a
task runs on a nohz_full CPU or migrates CPUs, __hrtimer_start_range_ns()
calls switch_hrtimer_base() -> hrtimer_suitable_target(). That function
calls hrtimer_expires_to_monotonic(new_base, ...) without checking
hrtimer_base_is_disabled(new_base).

Any unprivileged user calling clock_nanosleep() on a default-disabled
auxiliary clock can hit the WARN_ON_ONCE (panicking panic_on_warn=3D1 syste=
ms)
and evaluate ktime_aux_to_mono() on zeroed or stale conversion parameters.
Checking hrtimer_base_is_disabled(new_base) in hrtimer_suitable_target() and
returning false would keep the timer local for immediate abort.

[Severity: Medium]
Can clock_nanosleep() on a disabled auxiliary clock return 0 instead of
-ENODEV when cpu_base->disabled_bases is stale?

aux_clock_disable() clears clock_valid before clock_was_set() updates
per-CPU disabled_bases, and on periodic low-res systems
(!hrtimer_highres_enabled() && !tick_nohz_is_active()), clock_was_set()
jumps to out_timerfd without updating disabled_bases until the next tick.
An SMP window also exists before clock_was_set() updates other CPUs.

In hrtimer_check_user_timer(), is_aborted reads the stale
hrtimer_base_is_disabled(base) (false), while hrtimer_cb_get_time(timer)
reads the live clock_valid and returns KTIME_MAX. Because
expires > KTIME_MAX is false, the timer is removed with is_aborted =3D false
and do_nanosleep() returns 0 instead of -ENODEV. Similarly, right after
aux_clock_enable() on periodic low-res systems, a stale disabled_bases bit
causes clock_nanosleep() to return -ENODEV for up to one jiffy.

[Severity: Medium]
Is hrtimer_bases.disabled_bases left zero-initialized at boot and stale when
a CPU comes online?

DEFINE_PER_CPU(struct hrtimer_cpu_base, hrtimer_bases) leaves disabled_bases
as 0 (treating all auxiliary clocks as enabled instead of
HRTIMER_ACTIVE_AUX), and neither hrtimers_prepare_cpu() nor
hrtimers_cpu_starting() initializes it or calls hrtimer_update_base().
Because clock_was_set() only iterates online CPUs, a newly booted or
hot-plugged CPU keeps stale disabled_bases and conversion parameters until
its first tick.

A clock_nanosleep() running on that CPU before its first tick can return 0
instead of -ENODEV on disabled auxiliary clocks, or spuriously fail with
-ENODEV on an auxiliary clock enabled while the CPU was offline.

[Severity: Medium]
Can a signal-interrupted relative clock_nanosleep() return 0 instead of
-ENODEV or restarting when the auxiliary clock is disabled concurrently?

CPU0 (do_nanosleep)               CPU1 (aux_clock_disable)
<signal wakes task>
hrtimer_cancel(&t->timer)
                                  clock_valid =3D false
hrtimer_expires_remaining()
  __hrtimer_cb_get_time()
    returns KTIME_MAX
rem <=3D 0 -> return 0              <-- false sleep completion

Because hrtimer_cancel() dequeues the timer before any abort callback runs,
hrtimer_is_aborted() is false. Once clock_valid is cleared,
__hrtimer_cb_get_time() returns KTIME_MAX, making
hrtimer_expires_remaining() <=3D 0 so do_nanosleep() returns 0 without
updating rmtp.

[Severity: Medium]
Can hrtimer_update_softirq_timer() pass a timer from a disabled auxiliary
base into hrtimer_reprogram() on CONFIG_PREEMPT_RT?

In hrtimer_run_softirq(), __hrtimer_run_queues() snapshots disabled bases
once before __run_hrtimer() drops cpu_base->lock during callbacks. If
another auxiliary clock with an active soft timer on that CPU is disabled
while the lock is dropped, that disabled base still has an active timer when
hrtimer_update_softirq_timer() runs.

hrtimer_update_softirq_timer() calls __hrtimer_get_next_event(), which
returns expires =3D 0 and sets cpu_base->softirq_next_timer to the disabled
base's timer, but discards expires and passes softirq_next_timer to
hrtimer_reprogram(). hrtimer_reprogram() then calls
hrtimer_expires_to_monotonic() without checking hrtimer_base_is_disabled(),
firing WARN_ON_ONCE and programming a stale future expiry instead of 0.

[Severity: Medium]
Does mutating active_mask in __hrtimer_run_queues() prevent
hrtimer_sync_wait_running() from running for auxiliary softirq timers on
CONFIG_PREEMPT_RT?

__hrtimer_run_queues() masks active_mask &=3D HRTIMER_ACTIVE_AUX in place
before calling hrtimer_run_base(). Because the system soft base bits are
cleared, the active_mask =3D=3D HRTIMER_ACTIVE_SOFT check in hrtimer_run_ba=
se()
is always false for auxiliary timers.

Tasks blocked in hrtimer_cancel_wait_running() then cannot acquire
softirq_expiry_lock between auxiliary callbacks, causing RT cancellation
latency spikes until every expiring or aborting auxiliary timer on that
base finishes.

[Severity: Medium]
Is tk_offsets.clock_was_set_seq incremented outside tk_core.seq when
timekeeping_update_from_shadow() updates an auxiliary timekeeper?

For auxiliary timekeepers, timekeeping_update_from_shadow() only holds
aux_tkd->seq, and tk_aux_update_core_mono_conv() releases tk_core.seq before
tk_offsets.clock_was_set_seq++ executes. Concurrent lockless readers in
ktime_get_update_offsets_now() and get_device_system_crosststamp() rely on
tk_core.seq to read tk_offsets.clock_seq and copy tk_offsets, so this is a
data race and can cause a torn 64-bit read of clock_seq on 32-bit platforms.

In addition, ktime_get_snapshot_id() reads tk_offsets.clock_was_set_seq
under aux_tkd->seq for auxiliary clocks while core updates modify it under
tk_core.seq.

[Severity: Medium]
Does __do_adjtimex() increment tks->mult_was_set_seq too late for
__timekeeping_advance() to see it?

__do_adjtimex() calls __timekeeping_advance(tkd, TK_ADV_FREQ) before
incrementing tks->mult_was_set_seq. Inside __timekeeping_advance(),
tk_aux_update_core_mono_conv() still sees
aux_tk->mult_was_set_seq =3D=3D core_tk->mult_was_set_seq and skips refresh=
ing
tk_offsets.conv_aux.

If the core clock frequency is also adjusted before the next tick, both
sequence numbers advance to the same value and the next tick misses both
multiplier updates until deviation exceeds 25 ns or 90 seconds elapse.
Incrementing tks->mult_was_set_seq before __timekeeping_advance() ensures
the conversion update runs immediately.

[Severity: Medium]
When an auxiliary clock was previously enabled and later disabled, can
hrtimer_suitable_target() migrate a disabled-clock clock_nanosleep() timer
onto a remote housekeeping CPU?

On CONFIG_NO_HZ_FULL, aux_clock_nsleep() starts an unpinned timer, so
hrtimer_prefer_local() returns false and switch_hrtimer_base() calls
hrtimer_suitable_target() on a remote housekeeping CPU without checking
hrtimer_base_is_disabled(new_base). That fires WARN_ON_ONCE in
hrtimer_expires_to_monotonic() and feeds stale aux_mono_conv parameters
(which remain populated on disable even after commit "timekeeping: Copy only
valid auxiliary clock conversion parameters") into ktime_aux_to_mono(),
yielding mono_base + 180s and falsely migrating the timer onto the remote
CPU.

[Severity: Medium]
Can the missing hrtimer_base_is_disabled() check in hrtimer_reprogram()
stall softirq clock_nanosleep() sleepers for up to 180 seconds on
CONFIG_PREEMPT_RT?

CPU0 (hrtimer_run_softirq)        CPU1 (aux_clock_disable)
__hrtimer_run_queues()
  snapshot disabled: AUX1_SOFT
  __run_hrtimer(T_aux1)
    unlock(cpu0->lock)
                                  clock_was_set(AUX0)
                                    update_needs_ipi()
                                      disable AUX0_SOFT on CPU0
                                    IPI -> retrigger_next_event()
                                      (skips SOFT: softirq_activated)
  exit disabled-base loop
softirq_activated =3D false
hrtimer_update_softirq_timer()
  __hrtimer_get_next_event() -> 0
  hrtimer_reprogram(T_aux0)       <-- WARN_ON_ONCE + stale +180s expiry

Because hrtimer_reprogram() does not check hrtimer_base_is_disabled(base),
it computes a stale mono_base + 180s expiry instead of 0 for
softirq_expires_next. In low-res mode or NOHZ idle, affected sleepers can
stall for up to 180 seconds instead of aborting immediately with -ENODEV.

[Severity: Medium]
Can unbounded NOHZ idle deferment in timekeeping_max_deferment() trigger
lockdep_assert() warnings in ktime_mono_to_aux() and false hang_detected
backoffs in hrtimer_interrupt()?

timekeeping_max_deferment() returns tk->tkr_mono.clock->max_idle_ns (440s to
881s on x86 TSC) without capping deferment when auxiliary clocks are active.
When tasks on CPU0 and CPU1 both sleep longer than 180 seconds via
clock_nanosleep() on an auxiliary clock, ktime_aux_to_mono() clamps both
deadlines to the same monotonic timestamp (>=3D mono_base + 180s), waking b=
oth
CPUs simultaneously after mono_base has aged past 180 seconds.

CPU0 (<hardirq>)                  CPU1 (<hardirq>)
tick_do_update_jiffies64()
  tick_next_period =3D nextp
  unlock(&jiffies_lock)
                                  tick_do_update_jiffies64()
                                    now < tick_next_period -> return
                                  hrtimer_interrupt()
                                    ktime_mono_to_aux(stale mono_base)
                                      <-- lockdep_assert (> 180s)
                                    hrtimer_update_next_event()
                                      expires_next < now (3 retries)
                                      <-- hang_detected =3D true
  update_wall_time()
    tk_aux_update_core_mono_conv()

While CPU0 is still accumulating 180 seconds in update_wall_time(), CPU1
reads the stale mono_base, trips
lockdep_assert(mono_delta <=3D TK_AUX_MONO_CONV_MAX_DELTA_NS) on
CONFIG_LOCKDEP=3Dy kernels, and exhausts its 3 retries in hrtimer_interrupt=
(),
falsely setting cpu_base->hang_detected =3D true. Capping
timekeeping_max_deferment() when auxiliary clocks are active would refresh
mono_base before it ages to 180 seconds.

[Severity: Medium]
Can missing bounds checks in the auxiliary clock branch of
__timekeeping_inject_offset() allow an auxiliary clock to wrap negative and
cause persistent hrtimer_interrupt() hang-detection storms?

Unlike the core branch and aux_clock_set(), the auxiliary branch of
__timekeeping_inject_offset() does not enforce timespec64_valid_settod().
Injecting an offset via ADJ_SETOFFSET that places now + offs just below
KTIME_MAX succeeds, and normal clock progression wraps the auxiliary clock
negative to KTIME_MIN, storing a negative c->aux_base in tk_offsets.

Once c->aux_base is negative, clock_nanosleep() on that clock overflows
ktime_sub(aux, c->aux_base) in ktime_aux_to_mono() to a negative delta,
returning a monotonic expiry in the past. hrtimer_run_base() then sees
negative basenow below the positive timer expiry and refuses to expire it,
while hrtimer_update_next_event() keeps returning expires_next < now,
setting cpu_base->hang_detected =3D true on every interrupt and delaying all
hrtimers on that CPU.

In the same branch, passing ts->tv_sec < KTIME_SEC_MIN overflows signed
multiplication in ktime_set() to a positive value, and unchecked
ktime_add(tks->offs_aux, ...) can wrap negative without returning -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D36
