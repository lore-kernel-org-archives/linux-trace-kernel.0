Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896289;
	b=Jze1e1zlrVgIL7B7blCwUG5B1JGMfX/nHU+nwL43yOEwFyB8b30FdFP+0t9A6KJt6nug
	 OIF5MMmFTMoaWRHmyWCej3A7EZebKmFNMvhK1zoUAxG+kFUGJwGP1Qz+wnE79DnpS/JWh
	 MHpk/n97sp9Hyu9zXtK9Mghbe5hAJ3QzT6AVeuzNt5hdJTGiHXcZyarCPnVMredvTymKv
	 owuXykFbq6LdK7/AmQA1GZytE6uKKNklnJOQSRyNVCW+lBBzL4U1RSKa5z6Vcz5uA8/Ni
	 Qr5gCPI1Bqac4DrHUN4HnMf1YnZh+M6sLPNpaXFwEDNngXNmFQa6cRnoQ4ArFAduaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JxYyAyydZUJSC1w01lxsVoH29ukAqTu7VuqGBS8vn+M=;
	b=IJfpFW6SW3qWlK4Crd/8CIkCz2uOD3AAn57Xdt2ra0PTbzec0Y4hBStzZYMFoJLbOZ0r
	 OvfQA6o4rk6s3901vu5VrtDARwtjyjL8aawZkHYUuGmmRiIw9AyaSJlf1O1K3fy05U4ba
	 AkxopPwAB3yDSiXli1cZj8yyYVTulm+dRZgQUqXlY6R6VDKxqVM4A8JzwDIRwpq6hWdbj
	 IoDsgdvVwywPU1o9mPUNKr2OEhsbXgdMvwc82guuZJcKb54/HMHTEiofqzSmFqmKes6Ud
	 WveEipntOB2GxKWd4uITdtpQUwy0km9hlKokEmvy4LwBkJ5OZQmwUeyiIscSnlvU62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKe3ADk1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE36606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKe3ADk1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83371F0092B;
	Thu, 10 Dec 2026 09:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896288;
	bh=JxYyAyydZUJSC1w01lxsVoH29ukAqTu7VuqGBS8vn+M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QKe3ADk1N9Wtq5BqBKoglDncDq+WKqWph9/NpAPgzJQjy9Z5uGRXTI97+1IP/90D5
	 LG+gWPzrpA7QHAQSQZ1eNGmQvBMIWbaybSl+drCWz9sxCM7ztE8U3VXmhncfTJbabc
	 kB8z+cMwaBYl0QFlx1XDjAb27vCMde1Bo6zi2AVAHdI24kuly6EZLFM0HSJHrWPIom
	 bABkBbhm4cfAw8HfrOp2GOsKc8DgcRvRa2mKDnjlxwsi3Bo6gF/w8ehOQm2nlBGKle
	 Sk/pRmBwizhyosZvLl2vsJN7OOJUVynMJapxiDFYk3KGJRa5wQ1db732aKOj/odKf8
	 Y1A2SndKVLU3g==
Message-ID: <sashiko-outbox-260726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] rv: Adapt handle racing preemptions in nrp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210093243.82378-3-gmonaco@redhat.com>
References: <20261210093243.82378-1-gmonaco@redhat.com>
 <20261210093243.82378-3-gmonaco@redhat.com>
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
Date: Thu, 10 Dec 2026 09:51:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rv: nrp false-positive guard error when nested_preempt
  self-loops on irq
- [Low] rv: nrp ASCII diagram in monitor_sched.rst omits
  irq_entry_preempt self-loops
--

commit 768cbf2761807c468e11ccd44ee20beb27cd88eb
Author: Gabriele Monaco <gmonaco@redhat.com>

rv: Adapt handle racing preemptions in nrp

This commit converts the nrp runtime verification monitor into a hybrid
automaton with a need_resched guard and adds racing_preempt and
racing_resched states to handle schedule_entry events arriving before
sched_need_resched.  It also replaces irq_entry with irq_entry_preempt
and enables the monitor by default on arm64.

> diff --git a/Documentation/trace/rv/monitor_sched.rst b/Documentation/tra=
ce/rv/monitor_sched.rst
> index d3ba7edc202f6..e6f5f478bd9b0 100644
> --- a/Documentation/trace/rv/monitor_sched.rst
> +++ b/Documentation/trace/rv/monitor_sched.rst
> @@ -213,47 +213,66 @@ flag. This condition relaxes the monitor constraint=
s and may catch false

[ ... ]

> + |        +-----------------------+         |            |              =
  |
> + |        |     racing_preempt    |         |            |              =
  |
> + |        +-----------------------+         |            |              =
  |
> + |                |                         |            |              =
  |
> + |         sched_need_resched       sched_need_resched   |              =
  |
> + |                v                         |            |              =
  |
> + |        +-----------------------+         |            |              =
  |
> + +------- |     racing_resched    |         |            |              =
  |
> +          +-----------------------+         |            |              =
  |

[Severity: Low]
Should this diagram include the irq_entry_preempt self-loops on
racing_preempt and racing_resched?  Both nrp.dot and automaton_nrp in
kernel/trace/rv/monitors/nrp/nrp.h define irq_entry_preempt self-loops on
those two states, while the diagram omits them here.

[ ... ]

> diff --git a/tools/verification/models/sched/nrp.dot b/tools/verification=
/models/sched/nrp.dot
> index 77bb64669416e..ad6a86b4d7475 100644
> --- a/tools/verification/models/sched/nrp.dot
> +++ b/tools/verification/models/sched/nrp.dot
> @@ -6,22 +6,33 @@ digraph state_automaton {

[ ... ]

>  	"nested_preempt" [label =3D "nested_preempt"];
>  	"nested_preempt" -> "any_thread_running" [ label =3D "schedule_entry_pr=
eempt\nschedule_entry" ];
> -	"nested_preempt" -> "nested_preempt" [ label =3D "irq_entry" ];
> +	"nested_preempt" -> "nested_preempt" [ label =3D "irq_entry_preempt\nsc=
hed_switch_preempt\nschedule_exit_vain" ];

[Severity: Medium]
Can keeping irq_entry_preempt as a self-loop on nested_preempt cause a
false-positive guard violation in ha_verify_guards()?

A task can run in nested_preempt with preempt_count() =3D=3D 0 and IRQs
enabled (for example after a prior IRQ preemption).  If a remote CPU
sets TIF_NEED_RESCHED and a local IRQ arrives before
trace_sched_set_need_resched_tp() runs, the self-loop misses the nesting:

CPU0 (task T in nested_preempt)     CPU1
                                    __resched_curr(T) [holds rq->lock]
                                      set_nr_and_not_polling()
preempt_schedule_common()
  while (need_resched()) -> true
  <hardirq before preempt_disable>
    handle_irq_entry()
      irq_entry_preempt
      [stays nested_preempt]
    irqentry_exit_cond_resched()
      preempt_schedule_irq()
        __schedule(SM_PREEMPT)
          schedule_entry_preempt
          [-> any_thread_running]
          rq_lock() [waits]
                                      trace_sched_set_need_resched_tp()
                                        sched_need_resched
                                        [-> rescheduling]
                                      raw_spin_rq_unlock()
          rq_lock() [acquired]
          clear_tsk_need_resched()
          sched_switch_preempt
          [stays rescheduling]
  <returns from irq>
  preempt_disable_notrace()
  __schedule(SM_PREEMPT)
    schedule_entry_preempt          <-- guard fails (need_resched =3D=3D 0)

When the outer preempt_schedule_common() resumes, ha_verify_guards() in
nrp.c requires need_resched =3D=3D 1 for schedule_entry_preempt in
rescheduling.  This triggers a spurious error_env_nrp violation and
ha_react(), resetting the monitor or panicking under the panic reactor.

Transitioning nested_preempt to preempt_irq on irq_entry_preempt (and
updating automaton_nrp in nrp.h to match), as any_thread_running and
rescheduling already do, avoids this false positive.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210093243.8237=
8-1-gmonaco@redhat.com?part=3D2
