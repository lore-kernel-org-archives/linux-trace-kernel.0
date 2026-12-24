Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113830;
	b=ZGh0fX53s4vXiDEmfnab+f6M3jMsHRiSB0b6Cewqt0hwSKzY5Vs1GRYEgUIkZ+2mwwN1
	 1PZ5R3eWdaSA0tc5crrkFCN+vMoGcA/DF68SONDrIlSzS8ez8QgQ2wGFrih8PWIuiCpaZ
	 CWLA7G9vgUx6K0FS0NfHPytQAIc73qLarm2eM//IIS0jN6S3TWMR9ea3MBTrgbnTg2hDq
	 bCfEyYssZ3FDNx1T/mtzWVQpUHmc9JH5qp2qcj2yeJWmMUczJCxILDLqKl07anWYF0jg/
	 Vq2O4YHW2feLxNVaseiSKRem/WuYyCH2yphEB49mT2U4iSow5vlbw8j7KqxBSYqvlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sE4qcZp8U7ut1C+2PRK8xJvWNqFf3gCaSHZ7BgFfi4Y=;
	b=Ta1yfdbDHa8AsOxqHuh9x2YWDXVPWyaDcxbu0AbNp0LWrvB08vX/st4sRNJdwg9c3b7E
	 1Ih9KWr42vJjm4ExMJCw2LIHEuGc77/WucRy0SyNhtopdNpUTA6j8YhmVuiiQs4a3I66n
	 mbNU3jIGJZV0dkINdupJafHGeoKTlOMYD0lvMV24s2n1RWPQqpsgHkFgAlhyPnEPdXF+U
	 On7i2bt3SJq3F9G7dZyGaek3st0eJOpo8/u9j92MGOAfuS/8cSPzwzBdQtQdRjVuMdluC
	 TvP0lNkg2LLNGGQEysJmH5l56kY4Gwqmqy/70Ns4n29JYjH+8E/lnSZaJl0qf+YhGpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhypdnzU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB85606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhypdnzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 383AB1F000D9;
	Thu, 24 Dec 2026 12:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113830;
	bh=sE4qcZp8U7ut1C+2PRK8xJvWNqFf3gCaSHZ7BgFfi4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DhypdnzUiVEcM+guIiVxHm2vC4eLv9G0TLFpoxmzV8xGdE4+syICOefJapjC8dLsm
	 OXmcrkFnLFpfCHVjeo69POBLQiH2L7ijSnJvB9shEW3Md/gKvIvAvoG1/IctZiWcIj
	 EwxhIVSgcOoE8ECe0T0TdTM0ygWTT5VdX/Vn40/DDCi1wT0Os4ijfowRjCZPY/OAe4
	 Fj5mNFzDA74LI13p4rUtVEFt8zA/rD/FFwegduzCzWwt8HlJch41qY9r07SzxiUPdm
	 ZO0UhTHotrtkPwzMSB6PqH4bVuQGZbFsbNHNpouRK1zuKzwSW1D8AoPaPZ2MaYN+yF
	 WPTOjlmjm/AbQ==
Message-ID: <sashiko-outbox-287269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] locking: yield optimistic spinning to sleep when local
 rq is congested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yafang Shao" <laoar.shao@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261224114744.51171-1-laoar.shao@gmail.com>
References: <20261224114744.51171-1-laoar.shao@gmail.com>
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
Date: Thu, 24 Dec 2026 12:03:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] locking: !single_task_running() causes priority inversion and
  handoff stalls
- [Medium] locking: missing single_task_running() checks in osq_lock()
  and spin gates
- [Medium] locking: single_task_running() counts delayed-dequeue
  sleeping tasks
- [Low] locking: out-of-line single_task_running() call in hot spin
  loops
--

commit 967ebcab40c49c955876bf7bb45ef3af3f2be0ef
Author: Yafang Shao <laoar.shao@gmail.com>

locking: yield optimistic spinning to sleep when local rq is congested

This commit adds !single_task_running() checks to mutex and rwsem optimistic
spinning loops so a spinning task yields to sleep when other tasks are queu=
ed
on the local runqueue.

Link: https://lore.kernel.org/all/20260311115250.78488-1-laoar.shao@gmail.c=
om/ [0]
Link: https://github.com/NVIDIA/open-gpu-kernel-modules [1]

> diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
> index 942a939cee957..22e92262dc475 100644
> --- a/kernel/locking/mutex.c
> +++ b/kernel/locking/mutex.c

[ ... ]

> @@ -403,7 +404,7 @@ bool mutex_spin_on_owner(struct mutex *lock, struct t=
ask_struct *owner,
>  		/*
>  		 * Use vcpu_is_preempted to detect lock holder preemption issue.
>  		 */
> -		if (!owner_on_cpu(owner) || need_resched()) {
> +		if (!owner_on_cpu(owner) || need_resched() || !single_task_running()) {
>  			ret =3D false;
>  			break;
>  		}

[Severity: High]
Can checking !single_task_running() here (and in rwsem_spin_on_owner() and
rwsem_optimistic_spin()) cause priority inversion and lock-wide handoff
stalls?

single_task_running() checks raw_rq()->nr_running =3D=3D 1 across all sched=
uling
classes, ignoring need_resched().  If a SCHED_FIFO, SCHED_DEADLINE, or
higher-priority task spins on a running lock owner while a SCHED_IDLE or
lower-priority task is queued on the same CPU, this aborts spinning and
yields the CPU to the lower-priority task.  In rwsem_optimistic_spin(), it
also overrides the rt_or_dl_task(current) handling.

Both mutex_spin_on_owner() (called from __mutex_lock_common() via
mutex_optimistic_spin() after setting MUTEX_FLAG_HANDOFF) and
rwsem_spin_on_owner() (called from rwsem_down_write_slowpath() with
RWSEM_FLAG_HANDOFF set) run on handoff waiter paths.  Aborting them puts the
handoff waiter to sleep with the handoff flag armed, blocking lock
acquisition on all other CPUs, including idle ones, until the waiter is wok=
en
and rescheduled on its busy CPU.

On moderately loaded systems where CPUs routinely have two or more runnable
tasks, this also disables optimistic spinning across contended mutexes and
rwsems, pushing callers onto wait_lock contention and sleep/wakeup cycles.

[Severity: Medium]
Will !single_task_running() falsely abort spinning when delayed-dequeue
sleeping tasks remain on the runqueue?

With DELAY_DEQUEUE enabled by default, a CFS task that sleeps with negative
lag stays queued via set_delayed() in __dequeue_task() and remains counted
in rq->nr_running, unlike wake_affine_idle() which subtracts
cfs_h_nr_delayed(rq).

Whenever a task on the local CPU recently slept with negative lag,
raw_rq()->nr_running stays at least 2 even though current is the sole
runnable task, forcing mutex and rwsem spinners to stop spinning and sleep.

> diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
> index 828b271f8b5d3..b61d2687bc80e 100644
> --- a/kernel/locking/rwsem.c
> +++ b/kernel/locking/rwsem.c

[ ... ]

> @@ -943,6 +944,10 @@ static bool rwsem_optimistic_spin(struct rw_semaphor=
e *sem)
>  		}
>  		prev_owner_state =3D owner_state;
> =20
> +		if (!single_task_running()) {
> +			break;
> +		}
> +
>  		/*
>  		 * The cpu_relax() call is a compiler barrier which forces
>  		 * everything in this loop to be re-loaded. We don't need

[Severity: Medium]
Should single_task_running() also be checked in mutex_can_spin_on_owner(),
rwsem_can_spin_on_owner(), and osq_lock()?

Without a pre-spin check, a task on a congested CPU still acquires and
releases osq_lock(), bouncing the shared osq.tail cacheline before
immediately breaking out of the spin loop.  On reader-owned rwsems,
rwsem_optimistic_spin() also executes rwsem_try_write_lock_unqueued() and
rwsem_rspin_threshold() (calling sched_clock()) before reaching this check.

When another spinner already holds osq, a task on a congested CPU will also
spin inside osq_lock() with preemption disabled until need_resched() fires,
hitting the same base_slice_ns latency spike this patch aims to eliminate.

[Severity: Low]
Does calling the out-of-line single_task_running() on every spin iteration
add avoidable overhead to the hot spin loops?

single_task_running() is declared extern in include/linux/sched/stat.h and
defined in kernel/sched/core.c, so without LTO it turns the bare-metal inner
loops of mutex_spin_on_owner(), rwsem_spin_on_owner(), and
rwsem_optimistic_spin() into cross-TU function calls on every iteration even
on idle CPUs.

In rwsem_optimistic_spin(), placing this check outside the
if (owner_state !=3D OWNER_WRITER) block also causes a redundant call right
after rwsem_spin_on_owner() has already checked it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224114744.5117=
1-1-laoar.shao@gmail.com?part=3D1
