Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918044;
	b=CXPoUng1V3M0cixLnwtzA4ZSG4Akb6L/1q6twIiU2mq2LC2V7gcOPbgEq1LBpOyEZEiM
	 qkymasE0epOiW+wPAkPYqIviutyCEnsVlb3zPS4Vg1ELhaEhxewRxhKavVAKr3nZwb8os
	 wqVde1XOnubCf0C7dU3vHLNFNUN4V1oFT85f0ZFnnCh7iU4icEqO6EM0HZbq2oktoQIkT
	 cjyZrAYDOq4Obpe7jXLTeH+y9TFlYGjLfn5AUEzpU3aBsNSJx2l10C4KuiUskPXTHcoph
	 QMI+lWakUvcp9Jj+DqleOmCfBl7MmQoyItAx3hhANCQOe8IkBfNZeEGeh7tKfVxCDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KMg3Ttw4gL8eg2r+IrB4FChFAI1VAMGHdmDyeiAlwWg=;
	b=d8+UdiVDdAUIemZy7dBdHAKzHARLss59L4HpaQ+6rVsZclcrxaz2LwUSmQjGxdbaJrnE
	 V+/TDZdB+pWWpgtQVJ1bKN+0mVx7av4htyEgmeyrgRJWY13XJ5lYTa++kXLQdwQKt2izP
	 GyEmR4TpXG51FwBwX+B1QD2G/wjtL7N5HrnzIfF0hXwgFnY8KXAp4hhp25jeBEv61NtVD
	 fU7qKJWkY3UniuEV8snm4T+9lUAl7a5NhLPnRCSwjfvLDAT+YNhn0Uk9ALXExSDXkBn6x
	 CTvdA/tPXHbfTxqtkPeqUGbwZOFVuff0vGqUPl6eMsdNv9XwpgT8twBSu4YOqFG8oNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1ZV4INn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F78606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1ZV4INn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD84F1F00A04;
	Thu, 10 Dec 2026 15:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918043;
	bh=KMg3Ttw4gL8eg2r+IrB4FChFAI1VAMGHdmDyeiAlwWg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W1ZV4INnTnl4icBgJameruVBF0lVes94TqVl6TMJPjaOjb2nrPzbjSEDJD2fR317t
	 KLHlb9urYD++RdQzzOeevRoOSJgLoRExxq/6VLDjRDuddv7Vd24/bMi7Km+9w23t08
	 VozPfHEN/FRwQFNqs1yaRjCyFOZH3jRk7HMFT6TmZklud/wwrpqrGi7taZEvHosQRZ
	 ZjyLnhrrtUgjmnIcgaekhAOqF2S0n2UWDmQfH8cJrGumoZUjon1OrdObpojvDm6bWI
	 7MWedNrixvlZAnmG7SAKrYcj8EhfkyADDGnsyY31YAun+dZNUBYgbTImdCfKeDw8FR
	 aqNNQcQuSNfYw==
Message-ID: <sashiko-outbox-261515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in
 enable_kprobe() when disarmed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210152924.65352-4-mhiramat@kernel.org>
References: <20261210152924.65352-1-mhiramat@kernel.org>
 <20261210152924.65352-4-mhiramat@kernel.org>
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
Date: Thu, 10 Dec 2026 15:54:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] kprobes: aggr_pre_handler() lacks kprobes_all_disarmed guard
  on unopt path
- [Medium] kprobes: per-probe smp_rmb() in opt_pre_handler() regresses
  optprobe hot path
- [Low] kprobes: unmarked kprobe flags accesses in new smp_rmb()
  ordering pair
--

commit 9fbde77026819961a5f35acfcc92153282dc7549
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

This commit clears KPROBE_FLAG_DISABLED in enable_kprobe() even when
kprobes are globally disarmed so arm_all_kprobes() will re-arm the probe
later, and adds a kprobes_all_disarmed check to opt_pre_handler() to
prevent unoptimizing probes from running handlers while disarmed.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index 6a413a8a322c2..86870abd63f14 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c

[ ... ]

> @@ -431,6 +431,15 @@ void opt_pre_handler(struct kprobe *p, struct pt_reg=
s *regs)
> =20
>  	list_for_each_entry_rcu(kp, &p->list, list) {
>  		if (kp->pre_handler && likely(!kprobe_disabled(kp))) {
> +			/*
> +			 * Pair with disarm_all_kprobes() releasing kprobe_mutex
> +			 * after setting kprobes_all_disarmed and enable_kprobe()
> +			 * acquiring it before clearing KPROBE_FLAG_DISABLED.
> +			 */
> +			smp_rmb();
> +			if (unlikely(READ_ONCE(kprobes_all_disarmed) &&
> +				     !arch_trampoline_kprobe(p)))
> +				continue;
>  			set_kprobe_instance(kp);
>  			kp->pre_handler(kp, regs);
>  		}

[Severity: Medium]
Can an unoptimizing optprobe still invoke kp->pre_handler() via
aggr_pre_handler() while kprobes_all_disarmed is true?

If disable_kprobe() queues an optprobe on unoptimizing_list,
disarm_all_kprobes() sets kprobes_all_disarmed and drops kprobe_mutex
while waiting for the optimizer, allowing enable_kprobe() to clear
KPROBE_FLAG_DISABLED on kp and its aggregator p.

kprobe-optimizer                    CPU1
do_unoptimize_kprobes()
  arch_unoptimize_kprobes()
    arch_unoptimize_kprobe()
      text_poke(..., int3)
      smp_text_poke_sync_each_cpu()
                                    <hits breakpoint at op->kp.addr>
                                    kprobe_int3_handler()
                                      aggr_pre_handler()
                                        kp->pre_handler()  <-- runs disarmed
  arch_disarm_kprobe(&op->kp)

aggr_pre_handler() only checks !kprobe_disabled(kp), so the handler still
runs during the window between installing the breakpoint and disarming
the probe.  The same window exists in unoptimize_kprobe() between
force_unoptimize_kprobe() and arch_disarm_kprobe().

[Severity: Medium]
Does putting smp_rmb() inside the loop in opt_pre_handler() regress the
optprobe hot path on weakly ordered architectures?

On PowerPC, smp_rmb() emits lwsync (or sync on non-lwsync 32-bit
PowerPC), and on 32-bit ARM it emits dmb(ish).  Every hit on N
aggregated optprobes now executes N hardware barriers and reloads
kprobes_all_disarmed, and PowerPC's rethook trampoline pays this barrier
on every function return even though arch_trampoline_kprobe() skips the
check.

Synchronously unoptimizing and disarming unoptimizing_list probes in
enable_kprobe() when kprobes_all_disarmed is true (as in
reuse_unused_kprobe()), or gating the check with a static branch, would
keep the barrier off the hot path.

[ ... ]

> @@ -2876,13 +2885,15 @@ int enable_kprobe(struct kprobe *kp)
>  	if (p !=3D kp)
>  		kp->flags &=3D ~KPROBE_FLAG_DISABLED;
> =20
> -	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
> +	if (kprobe_disabled(p)) {
>  		p->flags &=3D ~KPROBE_FLAG_DISABLED;
> -		ret =3D arm_kprobe(p);
> -		if (ret) {
> -			p->flags |=3D KPROBE_FLAG_DISABLED;
> -			if (p !=3D kp)
> -				kp->flags |=3D KPROBE_FLAG_DISABLED;
> +		if (!kprobes_all_disarmed) {
> +			ret =3D arm_kprobe(p);
> +			if (ret) {
> +				p->flags |=3D KPROBE_FLAG_DISABLED;
> +				if (p !=3D kp)
> +					kp->flags |=3D KPROBE_FLAG_DISABLED;
> +			}
>  		}
>  	}
>  	return ret;

[Severity: Low]
Do the unmarked flag updates here create a data race with
kprobe_disabled() in opt_pre_handler()?

The new smp_rmb() ordering in opt_pre_handler() pairs
READ_ONCE(kprobes_all_disarmed) with kprobe_disabled(kp), which reads
p->flags without READ_ONCE().  Clearing KPROBE_FLAG_DISABLED on kp->flags
and p->flags via plain read-modify-writes while an unoptimizing optprobe
can run concurrently on another CPU will trigger KCSAN data-race
reports.

Using READ_ONCE() in kprobe_disabled() and WRITE_ONCE() when updating
flags would complete the lockless pairing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210152924.6535=
2-1-mhiramat@kernel.org?part=3D3
