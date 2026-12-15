Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349020;
	b=C7cxn8yNE7LaD0Zir3J8VhXy/IXbpbNrh0kx2GicrREHJTlzKlcYzsX+0GkAdwfqyyaP
	 eLZTWjIPAu9LSwFQ+SSaC/GRfANpavyXmZRmhBEhsilhHuJqxZ4mFgblx/LlQJh1Ffiu4
	 lz3jdwrSixy6X9WI6AJicwl60DdtJ6+t4XmdWPg0xM/wGR6Tq3NljawmAN4leU4qIlpKI
	 pSV7yDlUYakhWbnefAMdwCuG/Gar9e1aFi1Hl5DHSiKmmfVcTh1VRRFWTUHrfEagn0Bqh
	 BfZwm2/OryXoZRnpA/k3TQrwiNk/Q8p74/nzMfh3grXIkd+UF9N/7D9kmpvcTOebBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=leqd7OxYmCNypfjLksJqOYtZzHHQ1liBoiAQ02aW/ts=;
	b=uu9T4IerJlosc+dgClZLqlcVThLtdlSs+umFORe01EuTWn56j/z0hcLwqGCQ6s/mlFRi
	 /nR0y8J5dyZRpMqkAur+I+PYFQjblaCL73U0qhH4YHWb5HdwId05GJgsYTnG1KP5IJNjq
	 Ka7attjSnzTLk+BhqRJJphLWLKSXKO4dkXWSSaPwAUNes11I4mrWUh2XZXsbnEvAVTsXV
	 DAp+1Rlm2ncUDJnzL2Hvyx9x3R0OXzeJWM+jP+VScTas4OzJFyQRoFBwbgcUn9oNjnTNG
	 I7+nE8XrC/EcI4/FxJdYF5qub6ZOa0XbwELJWP5ewweilnNGOQE5lIibXp+PjLwY6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMwVOkU4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1691606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMwVOkU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B8A1F00936;
	Tue, 15 Dec 2026 15:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349020;
	bh=leqd7OxYmCNypfjLksJqOYtZzHHQ1liBoiAQ02aW/ts=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bMwVOkU47uggRhRHoCN2IeA0mY+35QwPQHP3ubfsS5efqjTsXUGNUP+cvGilBCQOC
	 N9n4GKFH3CWzI5PMcqA3KfnlZ3c7Y7nDeQNjBFCHz+9CTEVse5lOwiYa8TGJrbYtre
	 I0Ze1QF45mxDWmcz8ioXzHsCHrwS1Wg67OFpzsy5mL9VYZZvoGa8H8O9cCp/Q+5Dw+
	 dBFI9axLu+LEmHhi3KUhE5k0JKmV/eQpGMdVXehEvMjD43yYTf1zzk+V5ww3pTwhwy
	 +XHC0y11q0ny5vz7iqupEO0JeiwbnzWQ77Mow01JNNAunkenJQOKHIXkcMYRivCyVG
	 by9ynFc4nRmlw==
Message-ID: <sashiko-outbox-270980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] rv: Adapt handle racing preemptions in nrp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215150829.474610-3-gmonaco@redhat.com>
References: <20261215150829.474610-1-gmonaco@redhat.com>
 <20261215150829.474610-3-gmonaco@redhat.com>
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
Date: Tue, 15 Dec 2026 15:36:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rv: nrp transitions nested_preempt to preempt_irq on plain
  irq_entry
- [Medium] rv: nrp need_resched guard false positive on
  preempt_schedule_irq() loop
--

commit d22a365219eb2a930d580abaa4059f50b4c0eaf6
Author: Gabriele Monaco <gmonaco@redhat.com>

rv: Adapt handle racing preemptions in nrp

This patch converts the nrp runtime verification monitor into a hybrid
automaton to handle races where schedule_entry_preempt is observed before
sched_need_resched, adds need_resched =3D=3D 1 guards and an irq_entry_pree=
mpt
event, and re-enables the monitor by default on arm64.

[ ... ]

> diff --git a/kernel/trace/rv/monitors/nrp/nrp.c b/kernel/trace/rv/monitor=
s/nrp/nrp.c
> index 4b5646a700946..073d1c5060b43 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.c
> +++ b/kernel/trace/rv/monitors/nrp/nrp.c
> @@ -16,14 +16,47 @@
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
cause a false-positive violation when preempt_schedule_irq() loops?

If an interrupt preempts preempt_schedule_common() before
preempt_disable_notrace() and a remote __resched_curr() races with the
while (need_resched()) loop in preempt_schedule_irq(), the second iteration
consumes nested_preempt_nrp without another irq_entry event:

CPU0                                  CPU1
preempt_schedule_common()
  <hardirq> (TIF_NEED_RESCHED =3D=3D 1)
    irq_entry_preempt -> preempt_irq
    preempt_schedule_irq() [iter 1]
      __schedule(SM_PREEMPT)
        schedule_entry_preempt
          -> nested_preempt
        clear_tsk_need_resched()
                                      __resched_curr(rq0, TIF_NEED_RESCHED)
                                        set_nr_and_not_polling() [flag =3D =
1]
    while (need_resched()) [true]
    preempt_schedule_irq() [iter 2]
      __schedule(SM_PREEMPT)
        schedule_entry_preempt
          -> any_thread_running
        (spins on rq0->lock)
                                        trace_sched_set_need_resched_tp()
                                          -> rescheduling
                                        rq_unlock(rq0)
        clear_tsk_need_resched()
    <iret>
  __schedule(SM_PREEMPT)
    schedule_entry_preempt
      need_resched =3D=3D 0  <-- error_env_nrp in rescheduling

When the interrupt returns, the outer preempt_schedule_common() enters
__schedule(SM_PREEMPT) with TIF_NEED_RESCHED cleared while the monitor is in
rescheduling_nrp, triggering a spurious error_env_nrp and ha_react() (which
resets the monitor or panics with the panic reactor).

[ ... ]

> diff --git a/tools/verification/models/sched/nrp.dot b/tools/verification=
/models/sched/nrp.dot
> index 77bb64669416e..7b02404ed30c7 100644
> --- a/tools/verification/models/sched/nrp.dot
> +++ b/tools/verification/models/sched/nrp.dot
> @@ -6,22 +6,33 @@ digraph state_automaton {
[ ... ]
>  	"nested_preempt" [label =3D "nested_preempt"];
>  	"nested_preempt" -> "any_thread_running" [ label =3D "schedule_entry_pr=
eempt\nschedule_entry" ];
> -	"nested_preempt" -> "nested_preempt" [ label =3D "irq_entry" ];
> -	"nested_preempt" -> "preempt_irq" [ label =3D "sched_need_resched" ];
> +	"nested_preempt" -> "nested_preempt" [ label =3D "sched_switch_preempt\=
nschedule_exit_vain" ];
> +	"nested_preempt" -> "preempt_irq" [ label =3D "sched_need_resched\nirq_=
entry_preempt\nirq_entry" ];

[Severity: Medium]
Should plain irq_entry stay on the nested_preempt self-loop rather than
transitioning to preempt_irq (and likewise in automaton_nrp in
kernel/trace/rv/monitors/nrp/nrp.h)?

Documentation/trace/rv/monitor_sched.rst states that later nested
preemptions require irq_entry_preempt, and its state diagram omits
irq_entry from the nested_preempt -> preempt_irq edge.

With plain irq_entry returning to preempt_irq, a task receiving any
non-rescheduling interrupt between schedules can bounce indefinitely
between preempt_irq and nested_preempt, bypassing the need_resched =3D=3D 1
guard and missing violations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215150829.4746=
10-1-gmonaco@redhat.com?part=3D2
