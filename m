Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782323;
	b=BQ3/xdSyRghBX7AbgJvoeSeKvPO6oPAm6cN6I/iXrttPZUU5ACwbuKMS3XZPMzgbYZbG
	 hHSsuoNCg9J17ZLNn+LtxjwCsFwlTzLevdrwU4qCiHv17AEm+V4STQAOCbduCHe673wkb
	 sY+oNMBh3yOqskDMI09Yk4NPdIYu5xEnqdZOQzisOCsObYHIKgawSvAFA/4omZt1onJ37
	 /dPPAVBNoowWEzCoi8DFRnw2FpYKx4Kd03+KRY3IiOSpoPnFp8Kre3ChvzzN26tcsGIVJ
	 zGbusB4YZLmNqNpG56PYZfN+/qq41HzlSn5b2NpwQOyj3Sih52Q7XVLv7VtYqgTiCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CJZIOxUknJr56pDC8yshZUnRWdTnaQB26T2fa6LwEaM=;
	b=I39HWhhqxRx/kxGH1gS0yHPOpj+4sII50AKt6aHtT5kU64nkJL13zPwCf8TMgUOU+50Z
	 VvEMAXwL+LF7IVBMF/DEsU9+KmP97ED7HKuI17aUgD24Pp2zGUQKy76SagQwlQrVMK+QC
	 TVHbGroB8dF7sEXUyKmoDCvOyx//rBflYnWbwF3t1WWzOGGQO6jJXfu9OEpWQZsMBmpr+
	 C1vLR8zGeCQlu/ELnt+jnSk0dbFzC6kPn8ZhcdnQxOpvBWXlMM3VUjRwJOdZo8YMZ6Dk0
	 sM5rTCJeoG3cvcnBZBeIwRhKWckjJhpewovEIPszNONva9WSD0jN5XAQrcV6bghoZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlCEl7UU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9417E606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlCEl7UU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251031F0092B;
	Wed,  9 Dec 2026 02:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782323;
	bh=CJZIOxUknJr56pDC8yshZUnRWdTnaQB26T2fa6LwEaM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DlCEl7UUrNI4HWc2nL6i5BoE35K+lgJoxU+H3XwHZa+KDY97glLgZzD63mYmt52qn
	 MqHHJlp0zn8PB34xmRmMzs+zZj1VR9qfbP33cEPxjwMNkdIl/CXZVjEPlZNTlqu44w
	 ZeT9t+lp7W14m5qlAR4pjkdNwYrXnDhGGDGfwYpbErjg3mdv52+3z+zbu+r8CLuiMK
	 77cJC7Ss3B1blfihozkOlirxzrxVZtAC9ii2ifnh5A0ZrT2C5wHMIZcnNK3N2IHUXi
	 wrhTiG/q6gi9/q/GgSHtFWJcETCi/XY1s4QMLMBvqacVe8QaoIGTw58s5/hN0HLkG7
	 6lS4qtSrp+Isg==
Message-ID: <sashiko-outbox-257835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] kprobes: Fix reuse_unused_kprobe() and
 unoptimization when disarmed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209014332.61784-3-mhiramat@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org>
 <20261209014332.61784-3-mhiramat@kernel.org>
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
Date: Wed, 09 Dec 2026 02:12:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kprobes: reuse_unused_kprobe() forces IPIs and demotes
  disabled probes
- [Low] kprobes: __disarm_kprobe() calls arch_disarm_kprobe() twice on
  unopt race
- [Low] kprobes: reuse_unused_kprobe() scans unoptimizing_list after
  dequeuing op
--

commit 243cbcdb180d94710678268df6239baa10c63450
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed

This commit checks kprobes_all_disarmed during unoptimization so disarmed
probes do not leave breakpoints in text, and updates reuse_unused_kprobe()
to handle disabled probes, post_handlers, and failed re-optimization.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index 9aa0635d0ec58..53bc009cd00af 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c

[ ... ]

> @@ -1013,8 +1014,13 @@ static void unoptimize_kprobe(struct kprobe *p, bo=
ol force)
>  				 * for cooling down (or freeing if unused).
>  				 */
>  				force_unoptimize_kprobe(op);
> -				/* Disarm probes if marked disabled and not gone */
> -				if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
> +				/*
> +				 * Disarm probes if marked disabled (or globally
> +				 * disarmed) and not gone.
> +				 */
> +				if ((kprobe_disabled(&op->kp) ||
> +				     kprobes_all_disarmed) &&
> +				    !kprobe_gone(&op->kp))
>  					arch_disarm_kprobe(&op->kp);
>  				if (kprobe_unused(&op->kp)) {
>  					hlist_del_init_rcu(&op->kp.hlist);

[Severity: Low]
Can this cause __disarm_kprobe() to call arch_disarm_kprobe() twice on
the same probe?

If disarm_all_kprobes() runs while unoptimize_all_kprobes() is waiting
for the optimizer thread with kprobe_mutex dropped, op is on
unoptimizing_list when __disarm_kprobe() calls unoptimize_kprobe(p, true):

CPU0                              CPU1
unoptimize_all_kprobes()
  lock(kprobe_mutex)
  unoptimize_kprobe(p, false)
    list_add(..., unoptimizing_list)
  wait_for_kprobe_optimizer_locked()
    unlock(kprobe_mutex)
                                  disarm_all_kprobes()
                                    lock(kprobe_mutex)
                                    kprobes_all_disarmed =3D true
                                    __disarm_kprobe(p, false)
                                      unoptimize_kprobe(p, true)
                                        arch_disarm_kprobe(&op->kp)
                                        list_move(..., cooling_list)
                                      if (!kprobe_queued_unopt(p))
                                        arch_disarm_kprobe(p) <-- 2nd call

Because unoptimize_kprobe() moves op to cooling_list,
!kprobe_queued_unopt(p) is true on return and __disarm_kprobe() calls
arch_disarm_kprobe() again.  On x86 this emits a duplicate
PERF_RECORD_TEXT_POKE event and an extra smp_text_poke_sync_each_cpu()
IPI, and on ARM it runs a second stop_machine_cpuslocked().

[ ... ]

> @@ -1081,13 +1087,42 @@ static int reuse_unused_kprobe(struct kprobe *ap)
>  	if (optprobe_queued_cooling(op))
>  		return 0;
> =20
> -	/* Enable the probe again */
> -	ap->flags &=3D ~KPROBE_FLAG_DISABLED;
> +	/*
> +	 * If the new probe is disabled or all kprobes are disarmed, forcibly
> +	 * unoptimize and disarm it now so it does not stay on unoptimizing_list
> +	 * with a live jump or leave a dangling breakpoint.
> +	 */
> +	if (kprobe_disabled(p) || kprobes_all_disarmed) {
> +		force_unoptimize_kprobe(op);
> +		if (!kprobe_gone(ap))
> +			arch_disarm_kprobe(ap);
> +		list_move(&op->list,
> +			  &optprobe_gens[optprobe_cur_gen].cooling_list);
> +		kick_kprobe_optimizer();
> +		return 0;
> +	}

[Severity: Medium]
Does forcing synchronous unoptimization when only kprobe_disabled(p) is
set regress perf and tracefs kprobe attachment?

perf_kprobe_init() -> create_local_trace_kprobe() ->
__register_trace_kprobe() registers every new kprobe with
KPROBE_FLAG_DISABLED set and immediately enables it via
perf_trace_event_init() -> enable_kprobe().

When an unused optprobe is still on unoptimizing_list, this path now runs
three synchronous broadcast IPIs on x86 (two in force_unoptimize_kprobe()
and one in arch_disarm_kprobe()), plus a fourth when enable_kprobe()
re-arms the breakpoint, or stop_machine_cpuslocked() stalls on ARM.

Moving op to cooling_list also makes optimize_kprobe() return early,
demoting the probe from its jump fast path to an INT3 breakpoint for two
Tasks RCU grace periods.

When kprobe_disabled(p) is true and kprobes_all_disarmed is false,
returning 0 without clearing KPROBE_FLAG_DISABLED leaves op disabled on
unoptimizing_list so enable_kprobe() can reuse the jump with zero IPIs
while do_unoptimize_kprobes() still disarms it if it stays disabled.

>  	/* Optimize it again. (remove from 'op->list') */
>  	if (!kprobe_optready(ap))
>  		return -EINVAL;
> =20
> -	optimize_kprobe(ap);
> +	/* Enable the probe again */
> +	ap->flags &=3D ~KPROBE_FLAG_DISABLED;
> +	if (!p->post_handler)
> +		optimize_kprobe(ap);
> +
> +	/*
> +	 * If optimization could not be resumed (e.g. post_handler is set,
> +	 * kprobes_allow_optimization is false, or arch_check_optimized_kprobe()
> +	 * rejected it), forcibly fall back to an armed normal breakpoint and
> +	 * cool down the detour buffer.
> +	 */
> +	if (optprobe_queued_unopt(op)) {
> +		force_unoptimize_kprobe(op);
> +		list_move(&op->list,
> +			  &optprobe_gens[optprobe_cur_gen].cooling_list);
> +		kick_kprobe_optimizer();
> +	}
>  	return 0;
>  }

[Severity: Low]
Should this check !list_empty(&op->list) before calling
optprobe_queued_unopt(op)?

On the normal reuse path, optimize_kprobe(ap) dequeues op via
list_del_init(&op->list).  Since optprobe_queued_unopt() has no
list_empty() fast exit, it walks all remaining unoptimizing_list entries
under kprobe_mutex, cpus_read_lock, jump_label_lock, and text_mutex.

This degrades LIFO batch reuse from O(N) to O(N^2).  Guarding the call
with !list_empty(&op->list), or checking it in optprobe_queued_unopt(),
avoids the extra scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209014332.6178=
4-1-mhiramat@kernel.org?part=3D2
