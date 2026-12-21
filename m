Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884355;
	b=M9/vKdznsa5652fY3LtoF4twDkjbVJsVD3hq8OpOIZp5MhMCRWpl7UFdC1iYVlpJAccl
	 qX/PnvJxDNHJFjKWI9P9uvhhonR/blASZcKN5MhOGuZq5wOooqm/c8OLeZbG2j/8VshF7
	 C+H7t6WoF+aF66L7IAcEAZma+OHQdihpPYrMpp1u/RmCy0HT22aGKBYF7U9jdMA45l+j7
	 X9IXvzpGIH0AQcUp/rHIFOgMDi8a8V33fk6tnX2Kyzj49ys68aQPPQ1Mpd3oiTv0F6v9f
	 4C5VChc/9MWa3T7D1FwUblKWIKUNPYyHIN253IwyGiwppOlixIZlw8oBsRBWe7jM2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ze6xSeMlNhyukRnEYlzyANCZMALTYK2Jtr88BUkDaWU=;
	b=j73G7nHDK5Q2e8dxlK0kDKG5bz6EQ7rod04MfDF74GudbWVtk+IHli0Jr59XKda4DbwY
	 sjeYrZa/XkoNgNmPE7vEwiffo5AcDU5fZwYBmlJaLDQo5INrd/17x2jHU2aTrf0fGC1Tg
	 YjSnMTysRppk+XjdUHozGkoQ34uKf9RlqT5KvQ4zBysLjoCQnDh59ptviv3JImlRkHNBv
	 aW71/qzoWXJ4HQugXCFFVLLCjben1T1Poglk2ctkdfF6/tUKx8IxHz98hYM08aR3Q1AxO
	 aaiJj3JqdUA7C5+uNwqPsOMhD/7q6RZ4cqpRme963NgM0xuHk+orLzlRldDdjqiiJNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmzBtm+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55476606A33B
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmzBtm+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30221F000E7;
	Mon, 21 Dec 2026 20:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884355;
	bh=Ze6xSeMlNhyukRnEYlzyANCZMALTYK2Jtr88BUkDaWU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FmzBtm+kH2rG5yskuoko+u6nDMVKu+G+o8erdfOm4gfd1PSOdi+o7G5f9L4teXy3K
	 slO9rfh/94vtQHD90xY7K0I0yhjZkvMT9aM5/sgP75GHgNyaBJQ2rD2TfYsmNW3y7e
	 SwmiZsp3ECLPRZ5HKKqh5a0pAu4yPuG8vysXHDkLdiM/YVU0vBoAF1oV6pM35Ap1je
	 9dhKetHCRKlS9HU3cDSlRXPIZgWQtWV3ZLNQmSjcKucxipg08LUIg+1aSjsCaXxVTM
	 /mmQOZbrbOFF5jGmNuA0nQ6eAMf3ygAhudslPPZTvClyHSgbnk+lGCOtRTy/pjghdQ
	 BVOW3M3kNSvTw==
Message-ID: <sashiko-outbox-283221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kprobes: Preserve active probe state during task
 cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wentao Guan" <guanwentao@uniontech.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <19C8AD8157E02B57+20261221181648.12454-2-guanwentao@uniontech.com>
References: <19C8AD8157E02B57+20261221181648.12454-2-guanwentao@uniontech.com>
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
Date: Mon, 21 Dec 2026 20:19:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kprobes: IRQ/PREEMPT_RT races and zero status reset in
  kprobe_flush_task()
- [Low] kprobes: broken kprobe_busy pairing and state overwrite in
  kprobe_flush_task()
- [Low] kprobes: arm64 commit-message BH-enable scenario is illegal in
  el1_brk64()
--

commit 17356bd17720c0683cd2667c3697340133d60fc9
Author: Wentao Guan <guanwentao@uniontech.com>

kprobes: Preserve active probe state during task cleanup

This commit saves current_kprobe and kcb->kprobe_status before calling
kprobe_busy_begin() in kprobe_flush_task(), and restores them before
preempt_enable() instead of calling kprobe_busy_end().

> With CONFIG_KRETPROBE_ON_RETHOOK disabled, kprobe_flush_task() can run
> from delayed_put_task_struct() in an RCU callback.  A probe handler which
> enables bottom halves can thus let task cleanup interrupt an active probe.

[ ... ]

> The relevant call chain is:
>
>   _raw_spin_unlock_bh
>     do_softirq
>       rcu_core_si
>         delayed_put_task_struct
>           kprobe_flush_task
>             kprobe_busy_begin

[Severity: Low]
Is the arm64 bottom-half scenario in the commit message valid?

On arm64, both kprobe and kretprobe handlers run inside el1_brk64() ->
arm64_enter_el1_dbg(), where hardirqs are masked and ct_nmi_enter() is
active.  Calling _raw_spin_unlock_bh() there violates
lockdep_assert_irqs_enabled() in __local_bh_enable_ip(), and do_softirq()
-> handle_softirqs() unconditionally calls local_irq_enable(), unmasking
hardirqs inside arm64's debug exception context.  That handler remains
illegal even with this patch.

The legitimate case where kprobe_flush_task() interrupts an active probe
with CONFIG_KRETPROBE_ON_RETHOOK disabled is on architectures that run
probe handlers with hardirqs enabled, such as csky or parisc
kprobe_ftrace_handler(), or arm32 __kretprobe_trampoline.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index 0b59334ec908a..9a9cda611e3ad 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c
> @@ -2419,13 +2419,21 @@ NOKPROBE_SYMBOL(recycle_rp_inst);
>   */
>  void kprobe_flush_task(struct task_struct *tk)
>  {
> +	struct kprobe_ctlblk *kcb;
>  	struct kretprobe_instance *ri;
> +	struct kprobe *saved_kp;
>  	struct llist_node *node;
> +	unsigned int saved_status;
> =20
>  	/* Early boot, not yet initialized. */
>  	if (unlikely(!kprobes_initialized))
>  		return;
> =20
> +	/* RCU callbacks can interrupt an active probe. */
> +	saved_kp =3D kprobe_running();
> +	kcb =3D get_kprobe_ctlblk();
> +	saved_status =3D kcb->kprobe_status;
> +
>  	kprobe_busy_begin();
> =20
>  	node =3D __llist_del_all(&tk->kretprobe_instances);
> @@ -2436,7 +2444,9 @@ void kprobe_flush_task(struct task_struct *tk)
>  		recycle_rp_inst(ri);
>  	}
> =20
> -	kprobe_busy_end();
> +	__this_cpu_write(current_kprobe, saved_kp);
> +	kcb->kprobe_status =3D saved_status;
> +	preempt_enable();
>  }
>  NOKPROBE_SYMBOL(kprobe_flush_task);

[Severity: Medium]
Can unconditionally saving and restoring kcb->kprobe_status with IRQs
enabled panic when an IRQ or NMI kprobe hits?

Per-CPU kprobe_ctlblk is zero-initialized, so kcb->kprobe_status starts at
0 until a real kprobe runs on that CPU.  Previously kprobe_busy_end()
cleared current_kprobe while leaving kcb->kprobe_status at
KPROBE_HIT_ACTIVE.  Now kprobe_flush_task() writes saved_status back even
when saved_kp is NULL and saved_status is 0.

On arm64, arm, mips, sparc, csky and parisc, __this_cpu_write() uses a
plain non-volatile store in raw_cpu_generic_to_op(), so with no compiler
barrier the store to kcb->kprobe_status can be reordered ahead of
current_kprobe:

kprobe_flush_task()
  saved_status =3D kcb->kprobe_status  /* 0 before any kprobe ran */
  ...
  kcb->kprobe_status =3D 0             /* reordered ahead of current_kprobe=
 */
  <hardirq>
    kprobe_brk_handler()
      reenter_kprobe()               <-- current_kprobe !=3D NULL, status =
=3D=3D 0
  __this_cpu_write(current_kprobe, NULL)

When an IRQ or NMI kprobe observes current_kprobe !=3D NULL with
kcb->kprobe_status =3D=3D 0, arm64's reenter_kprobe() hits WARN_ON(1) and
returns 0, causing kprobe_brk_handler() to return DBG_HOOK_ERROR and
panic; arm32 hits BUG() directly in kprobe_handler().  Even without
reordering, resetting kcb->kprobe_status to 0 repeatedly re-arms the
IRQ-enabled window inside kprobe_busy_begin(), which sets current_kprobe
before kcb->kprobe_status.

Reading per-CPU kprobe state before preempt_disable() also races with
preemption under local_bh_disable() on CONFIG_PREEMPT_RT.  In addition,
when interrupting an active probe whose saved_status is KPROBE_HIT_SSDONE,
writing current_kprobe before kcb->kprobe_status with IRQs enabled exposes
a torn (saved_kp, KPROBE_HIT_ACTIVE) state.

Disabling preemption before checking kprobe_running(), skipping
kprobe_busy_begin()/kprobe_busy_end() when a probe is already active, and
ensuring kprobe_busy_begin() never exposes a non-NULL current_kprobe with
kprobe_status =3D=3D 0 would close these windows.

[Severity: Low]
Why does kprobe_flush_task() call kprobe_busy_begin() unconditionally and
open-code its teardown instead of keeping kprobe_busy_begin() and
kprobe_busy_end() paired?

When kprobe_running() is already non-NULL, recursion protection is already
active, so overwriting current_kprobe and kcb->kprobe_status during the
flush loop is unnecessary.  Reaching into kprobe_busy_begin()'s internals
to restore per-CPU state and call preempt_enable() means any future state
or invariant added to kprobe_busy_begin()/kprobe_busy_end() will silently
become unbalanced here.

Disabling preemption first and calling kprobe_busy_begin() and
kprobe_busy_end() only when !kprobe_running(), as in
__fprobe_kprobe_handler(), keeps the API paired.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/19C8AD8157E02B57+20=
261221181648.12454-2-guanwentao@uniontech.com?part=3D1
