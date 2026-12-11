Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007590;
	b=LD6qi6o4L9eJ3jr2WOfW+JlBehxFUxASoevzV8wrwRQ7s6w7/zre5eoj7Hel4Z7bcJ3/
	 NXVEutQwWhve8E3HQyJpNxYSCwkmOyEiLOh4ho3gUn6N991IT0quOcti5G+e+ORdplvVH
	 0fTHhy7m0103QIwlSHRX0eCrgLKp+BDubk19jI7tNdw+BaprMb3L09ViOqOKaU32w72av
	 1tcQS2Areh//qKeB8i4GWaxFdQA23m6kEu6A7EiQH7PjdmG0BxL+g1q2YbBUplab7c2eZ
	 /6Ta6ix3FUXAm+wmt8idCTtJn+fPLg7ohlIbzec99QPVSN+pbaw+bpxhl+jij+Dx7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kAkI229TGqflW+qD6J9S4oECAQWoLk4V1Mlx+IDk3CU=;
	b=nMfjfrCEEIwcY6icddeGL1k8fZjy/Pn4lyYByd511HYASSzKRUXg2W2Vf9gmK+UfWqoj
	 XQ3gyJIyZziwmk6rT/HGjCHeolYMNqLTkw9mHs/xNErHhYuw6CgZcuecMZE5zHjYPSHPF
	 B/srSLNH8ibYo+a5ZwKZ/+qzoP4RsITgrMj6p9ZHEZrlS2kHtpbNN0nEfRddINMBgfcMu
	 8YZKcZGYNKUTfF2jnzl9OHt/q0CvOBiSUyE8MB8KgvtrcSisGoNisbhaXzyS3szIGuvT9
	 LF5vnIl3sM828jYl8vd7Rp68ZwEiuKeY+bAST6PRUO4F1tn7odccspn0KSv0y723tGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV5CrhWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA22606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV5CrhWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3831B1F01562;
	Fri, 11 Dec 2026 16:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007590;
	bh=kAkI229TGqflW+qD6J9S4oECAQWoLk4V1Mlx+IDk3CU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BV5CrhWrwjbsEO11lgKolv6sgaUl23+haxMIxeEDm5u8JqJr87fwQU8nqNLvdVQOw
	 m/xHkmLgXW9XgjyUaZhRsTjWhweeF82cxvW/8TtxpyF2fL9MI42zF37bm+BXqlWMaU
	 m8493bVDoCnjpX4GBHXdVFAf4lkd9WGGbXO/Kn/aRhUuitJT6q5tNL+EsIBrpTbgrr
	 NG/si8TyW6+a+VPO2tBCK3Rpt8D//N66WB1oHkk1bbqxCnN0+rvf9iVVEcXTFGpNiT
	 G6vgK7l6axCQffwahRmjpfxD+wNWce5tUMX2jeZfk8QxXllF+d9yzL2H3/N6S3B24C
	 N+zTI8OQQ+BmA==
Message-ID: <sashiko-outbox-264002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] rv: Adapt handle racing preemptions in nrp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261211162941.288415-3-gmonaco@redhat.com>
References: <20261211162941.288415-1-gmonaco@redhat.com>
 <20261211162941.288415-3-gmonaco@redhat.com>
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
Date: Fri, 11 Dec 2026 16:46:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rv: stale nested_preempt self-loop for irq_entry_preempt in
  nrp.h
- [Medium] rv: false-positive need_resched guard failure on nested IRQ
  race in nrp
--

commit d605c2005d6a1ae78f635156fdf2bd53e6f83c5d
Author: Gabriele Monaco <gmonaco@redhat.com>

rv: Adapt handle racing preemptions in nrp

This commit converts the nrp RV monitor into a hybrid automaton that allows
schedule_entry_preempt before sched_need_resched when TIF_NEED_RESCHED is
set, switches interrupt tracking to irq_entry_preempt, and enables the
monitor by default on arm64.

[ ... ]

> diff --git a/kernel/trace/rv/monitors/nrp/nrp.c b/kernel/trace/rv/monitor=
s/nrp/nrp.c
> index 4b5646a700946..3f2fbd481d39c 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.c
> +++ b/kernel/trace/rv/monitors/nrp/nrp.c
> @@ -16,14 +16,45 @@
> =20
>  #define RV_MON_TYPE RV_MON_PER_TASK
>  #include "nrp.h"
> -#include <rv/da_monitor.h>
> +#include <rv/ha_monitor.h>
> +
> +static u64 ha_get_env(struct ha_monitor *ha_mon, enum envs_nrp env, u64 =
time_ns)
> +{
> +	if (env =3D=3D need_resched_nrp)
> +		return test_tsk_need_resched(ha_get_target(ha_mon));
> +	return ENV_INVALID_VALUE;
> +}
> +
> +static inline bool ha_verify_guards(struct ha_monitor *ha_mon,
> +				    enum states curr_state, enum events event,
> +				    enum states next_state, u64 time_ns)
> +{
> +	bool res =3D true;
> +
> +	if (curr_state =3D=3D any_thread_running_nrp && event =3D=3D schedule_e=
ntry_preempt_nrp)
> +		res =3D ha_get_env(ha_mon, need_resched_nrp, time_ns) =3D=3D 1ull;
> +	else if (curr_state =3D=3D rescheduling_nrp && event =3D=3D schedule_en=
try_preempt_nrp)
> +		res =3D ha_get_env(ha_mon, need_resched_nrp, time_ns) =3D=3D 1ull;
> +	return res;
> +}

[Severity: Medium]
Can the need_resched =3D=3D 1 guard on rescheduling_nrp -> any_thread_runni=
ng_nrp
trigger a false-positive error_env_nrp violation on a valid nested
preemption?

If a task is in preempt_schedule_common() before preempt_disable_notrace()
after an earlier IRQ preemption left it in nested_preempt_nrp with
TIF_NEED_RESCHED cleared, a second interrupt racing with __resched_curr() on
another CPU can leave the monitor in rescheduling_nrp with TIF_NEED_RESCHED
cleared:

CPU0                                  CPU1
preempt_schedule_common()
  /* nested_preempt, TIF =3D=3D 0 */
  <hardirq>
    handle_irq_entry()
      /* TIF =3D=3D 0: no event */
                                      __resched_curr()
                                        set_nr_and_not_polling() /* TIF=3D1=
 */
    irqentry_exit_cond_resched()
      preempt_schedule_irq()
        __schedule(SM_PREEMPT)
          trace_sched_entry_tp(true)
            /* -> any_thread_running */
          rq_lock() /* blocks */
                                        trace_sched_set_need_resched_tp()
                                          /* -> rescheduling */
                                        rq_unlock()
          clear_tsk_need_resched()
            /* TIF =3D 0 */
          sched_switch / sched_exit
            /* stays rescheduling */
  </hardirq>
  preempt_disable_notrace()
  __schedule(SM_PREEMPT)
    trace_sched_entry_tp(true)        <-- error_env_nrp (TIF =3D=3D 0)

Because handle_irq_entry() only emits irq_entry_preempt_nrp when
TIF_NEED_RESCHED is set at IRQ entry, the second interrupt is not tracked.
When the outer preempt_schedule_common() resumes and enters
__schedule(SM_PREEMPT), ha_verify_guards() fails the guard and invokes
ha_react(), resetting the monitor or panicking if the panic reactor is
configured.  This is a regression from the previous model, where
rescheduling -> any_thread_running had no need_resched =3D=3D 1 guard.

[ ... ]

> diff --git a/kernel/trace/rv/monitors/nrp/nrp.h b/kernel/trace/rv/monitor=
s/nrp/nrp.h
> index 3270d4c0139fd..f24a54a80af40 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.h
> +++ b/kernel/trace/rv/monitors/nrp/nrp.h

[ ... ]

> @@ -38,40 +51,71 @@ static const struct automaton_nrp automaton_nrp =3D {

[ ... ]

>  		{
>  			nested_preempt_nrp,
>  			preempt_irq_nrp,
> +			nested_preempt_nrp,
> +			any_thread_running_nrp,
> +			any_thread_running_nrp,
> +			nested_preempt_nrp,
> +		},

[Severity: Medium]
Should the first entry in the nested_preempt_nrp row (for
irq_entry_preempt_nrp) be preempt_irq_nrp rather than nested_preempt_nrp?

Both tools/verification/models/sched/nrp.dot and
Documentation/trace/rv/monitor_sched.rst specify nested_preempt x
irq_entry_preempt -> preempt_irq, so this table appears stale.  With the
self-loop in place, an interrupt arriving in nested_preempt_nrp while
TIF_NEED_RESCHED is set lets the inner preempt_schedule_irq() transition the
monitor to any_thread_running_nrp (or rescheduling_nrp) and clear
TIF_NEED_RESCHED, causing the resumed outer preempt_schedule_common() to hit
a false-positive error_env_nrp violation in ha_verify_guards().  Regenerati=
ng
nrp.h from nrp.dot fixes this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162941.2884=
15-1-gmonaco@redhat.com?part=3D2
