Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747481;
	b=L1NrHOxQKzGYSBCO5++HlroVmk6QPWqAIYyn0ffBvJQgNnm+6NTS3wbzMnAwpdcJJ+S2
	 cJU6kYCLBi9RhKAw41/xBqJLMMK1OV2hfQp+6XwkSwe+IlHPoxHRUhGGvq0YI12wTXCF2
	 FwqGo12RCQJZ0oiz2/DCtOJzOifQpZUFlg/S/u9US7oP4qcrScO44BBJBDdd6tAfQee41
	 W8Ro/60WNAOhIujK8KM4ZZv/VBfqWKuI9OYHNpuyUa3SPMbQypJcThd7Pr6CG0+LrPAvF
	 29zgzGft2JC+DJjy4UgI2qiby4Qry6lXr6hWpeUzvVCCuDhGdLyxWkHSUJAxs2FigiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iFcdBIXkIgIrhWIuP58Rb3zyIZj49ripPgF/cu2mpQY=;
	b=sZZA3zEWIPmoUamql7hBNGzX+eaL1UYFr1bjDCizBHmUn5EWIApyvAEJLq6BS6AZFut4
	 +HpuUabXYacEykucNwPaq8IT3nvEwVAUWP9VyBXLZ4SUQv3Mw7yM4a7HK5+jsthPJ9F+h
	 aae6h1Wl3cgyr8pOVqByl0vzEd2Ke81SotnCoR6EOy2wS7vt7lrrpibEbwOPxPrWfZV1D
	 rLL/Ea+NPO+zInZeQaMB6Lif9y3J6kkMUYFXmeBZbeFfB9NdMeCLF8LCqn9vSdRr8OdU/
	 x9OoEBn+NiVhNYVwTB9BrmfFvfGwFXliDboENZ8ipwOfWz4L6d2AP8CMnjkYfNkyvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqzvnrft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D75606A32F
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqzvnrft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A9B1F00A11;
	Tue,  8 Dec 2026 16:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747481;
	bh=iFcdBIXkIgIrhWIuP58Rb3zyIZj49ripPgF/cu2mpQY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MqzvnrftUf0QXiYak8CE6H1SkMPE9dnkAWI3mGbiAxxwqzEYq1jCjxMaYzt+/tg1E
	 vexZ6X+S6t35FSeeOMuxuGLocijlRfISy8h8Trz1zH2wMtVpFQh87M1Odlf8q3h4hC
	 UFG4oHq2EsgoUQR6mJ3TyifgvPiuht3J2qDjTQcC+5M/j73ShyFgaFyr8IT0uUu5ZH
	 +fkKsgckGeGMEHrjYIh0z1SHkWbr3UfNMXJflSWhkZwLnDxnTAPkERirMAis73HNfV
	 okRPpGlPO8aadATFoX7vPYJPpw2UrvIb8pQi0DL5kLKf3lfV/+tVLPEsHz3iHL65q/
	 BzOwCneJ9r3sQ==
Message-ID: <sashiko-outbox-257030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] rv: Adapt handle racing preemptions in nrp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208155507.242272-3-gmonaco@redhat.com>
References: <20261208155507.242272-1-gmonaco@redhat.com>
 <20261208155507.242272-3-gmonaco@redhat.com>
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
Date: Tue, 08 Dec 2026 16:31:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rv: nrp false-positive violation on nested IRQ during racing
  need_resched
--

commit 78c3a60103f9c48ec7085f9faa909d127eebab1d
Author: Gabriele Monaco <gmonaco@redhat.com>

rv: Adapt handle racing preemptions in nrp

This commit converts the nrp runtime verification monitor into a hybrid
automaton and adds racing_preempt and racing_resched states so it can
handle schedule_entry_preempt arriving before sched_need_resched, while
guarding those transitions with need_resched =3D=3D 1.

> diff --git a/kernel/trace/rv/monitors/nrp/nrp.c b/kernel/trace/rv/monitor=
s/nrp/nrp.c
> index 4b5646a700946..9f53eae935060 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.c
> +++ b/kernel/trace/rv/monitors/nrp/nrp.c
> @@ -16,7 +16,37 @@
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
Can this guard trigger a false-positive error_env_nrp violation when an IRQ
nests during a racing TIF_NEED_RESCHED update?

Since commit 53bc5c556b82 ("sched: Set TIF_NEED_RESCHED before calling
__trace_set_need_resched()"), __resched_curr() sets TIF_NEED_RESCHED before
emitting trace_sched_set_need_resched_tp().  An IRQ arriving in that window
self-loops in any_thread_running_nrp instead of moving to preempt_irq_nrp:

CPU0 (task T)                         CPU1
preempt_schedule_common()
  preempt_enable_no_resched_notrace()
                                      __resched_curr(T)
                                        set_nr_and_not_polling()
  while (need_resched()) -> true
  <hardirq>
    irq_entry_nrp (any_thread_running)
    ...
    preempt_schedule_irq()
      __schedule(SM_PREEMPT)
        schedule_entry_preempt_nrp
          (-> racing_preempt)
        clear_tsk_need_resched(T)
                                        trace_sched_set_need_resched_tp()
                                          (-> racing_resched)
        sched_switch_preempt_nrp
          (-> any_thread_running)
  preempt_disable_notrace()
  __schedule(SM_PREEMPT)
    schedule_entry_preempt_nrp        <-- need_resched =3D=3D 0, error_env_=
nrp

The same occurs if trace_sched_set_need_resched_tp() fires between
irq_entry_nrp and schedule_entry_preempt_nrp (via rescheduling_nrp).  The
inner preempt_schedule_irq() clears TIF_NEED_RESCHED and leaves the monitor
in any_thread_running_nrp, so the outer call enters with need_resched =3D=
=3D 0.

ha_verify_guards() then rejects the transition and triggers ha_react()
(panicking the kernel if the panic reactor is enabled), and even without the
guard, entering racing_preempt_nrp with no pending sched_need_resched_nrp
would hit INVALID_STATE on sched_switch_preempt_nrp or schedule_exit_vain_n=
rp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208155507.2422=
72-1-gmonaco@redhat.com?part=3D2
