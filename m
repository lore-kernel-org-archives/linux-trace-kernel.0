Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832427;
	b=qr1EmOqYiO5mL1zkDKEO2D1MxWMhykmk72wMLYEIwCklMvCAANzIJLyJep2P7rmfWgnE
	 PbvbPtGaZy8LRwYGqamAqR32kMez937d0uf9OZbb4kF03dEZdElymPi+zNVYNiMLpbXg1
	 3nnE76u/S6I6t6g8A8SRYa7DAUaqJ2r7S94vvuxMqVf1XCNII8lKULVYDsPP4fqwXe/F1
	 Aq4pB6Sk5/vQdH/MaiZl7ZKsob5TF+DwHuKF7jAy1kADf89qeWd2J6wgulqUhORUOhFev
	 WhEC2/UyC5fXHVIxRcifvo1GKn05B9aMOeLGK5Og6SYwBy3k6yee5z6w7pww1WSwMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W3TxMmsj9EaBq/vfxSJEBPV89XqDEk82RPk9OyG8BkI=;
	b=J1EXw3e4b9rRU9kikTsczxRBa/jbpAuGBstqy7RIu+tK9lCKj/IyIwHzOLnfpDEsMM5Y
	 ajwy8VeImWrVgDoG9Crrkn4cffFXi8aMXVR1ymk+Hh/yb9BFymA7X9PiYkEccJqGL69Ru
	 wJ4LCvBKoguhkznQjjjzKehckFcPiCcdllje8rQcXzDeSXS6tZ/uSkU/Px8GmYk7akTHm
	 8SSV54kyeEQpVEJTZTa1/AnyjiaeOK5OlZGig/7ILlOwJ4nVCZt/mN/vMX2T9pvtQXuZn
	 cz/V1fBrq855p+3tmGXY0BYvEtOeRysFkpo7fuXYhyTnzcN/jllD/GI8dVMTSP18B+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHHORNjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F89606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHHORNjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D341F0092B;
	Wed,  9 Dec 2026 16:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832426;
	bh=W3TxMmsj9EaBq/vfxSJEBPV89XqDEk82RPk9OyG8BkI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cHHORNjMW9CC6e+KMeTqMyw0FtxHszamRI42+GdTF2njZHsmuER4pWONCd7ubV+zo
	 Au9cCuf5P+rl4yk2ZkRt99+hIB+/rkDYIgUPgeo/8mV2mVCMtxPg8WYboTkwQ0H5cR
	 NtxjxjvvgryCpjAd8nQl6Tt5moOhrW1aSdO3VnfdvvBSwYaBUl/KONkiNejbghoBCk
	 U0vnmkoTAFPsTyflhTa7aqKy8cDqNG4Rr8hkBxUcT2fNs3tgGxaqVkbSzcH0F8/3Ap
	 /ZiLjcw7+UGUyXopAuUGWgXGuY2AwR6SYL8ZXOd2q1mRoHcKFrkpySrOOqm5yS3Fcy
	 3xgWmuzhd7zow==
Message-ID: <sashiko-outbox-259141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] kprobes: Clear KPROBE_FLAG_DISABLED in
 enable_kprobe() when disarmed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209133028.65491-4-mhiramat@kernel.org>
References: <20261209133028.65491-1-mhiramat@kernel.org>
 <20261209133028.65491-4-mhiramat@kernel.org>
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
Date: Wed, 09 Dec 2026 16:07:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] kprobes: opt_pre_handler() skips PowerPC trampoline causing
  infinite loop
- [Low] kprobes: missing read ordering in opt_pre_handler() for
  kprobes_all_disarmed
--

commit a307ec5f977b8431d02b582e9b37b6e47730b52f
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

This commit changes enable_kprobe() to clear KPROBE_FLAG_DISABLED even
when kprobes are globally disarmed, gating only arm_kprobe() on
!kprobes_all_disarmed.  It also adds a READ_ONCE(kprobes_all_disarmed)
guard to opt_pre_handler() paired with WRITE_ONCE() updates.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index e1d5cdee84be0..231ac792264e0 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c
> @@ -429,6 +429,9 @@ void opt_pre_handler(struct kprobe *p, struct pt_regs=
 *regs)
>  {
>  	struct kprobe *kp;
> =20
> +	if (unlikely(READ_ONCE(kprobes_all_disarmed)))
> +		return;

[Severity: High]
Does this break PowerPC's optimized rethook trampoline when kprobes are
globally disarmed?

On PowerPC, arch_rethook_trampoline is registered as a kprobe, allowed
to be jump-optimized by can_optimize(), and intentionally left armed by
disarm_all_kprobes() via arch_trampoline_kprobe(p).  If an in-flight
kretprobe or rethook returns while kprobes_all_disarmed is true,
returning early here skips trampoline_rethook_handler() and
arch_rethook_fixup_return(), leaving regs->link pointed at
arch_rethook_trampoline.  The optprobe detour then restores LR and
branches to the trampoline's blr, looping forever and locking up the
CPU.

Skipping the early return when arch_trampoline_kprobe(p) is true avoids
this, though arch/x86/kernel/kprobes/core.c would also need
NOKPROBE_SYMBOL(arch_trampoline_kprobe).

> +
>  	list_for_each_entry_rcu(kp, &p->list, list) {
>  		if (kp->pre_handler && likely(!kprobe_disabled(kp))) {
>  			set_kprobe_instance(kp);

[Severity: Low]
Is the read order between kprobes_all_disarmed and kprobe_disabled(kp)
backwards relative to disarm_all_kprobes() and enable_kprobe()?

disarm_all_kprobes() sets kprobes_all_disarmed before dropping
kprobe_mutex in wait_for_kprobe_optimizer_locked(), after which
enable_kprobe() can acquire kprobe_mutex and clear KPROBE_FLAG_DISABLED.
Because opt_pre_handler() checks kprobes_all_disarmed first without an
smp_rmb(), a probe sitting on unoptimizing_list can still run its
pre_handler() once during global disarm (for example on ARM, where
optimized_callback() does not check kprobe_disabled(&op->kp) before
calling opt_pre_handler()):

CPU0                      CPU1                         CPU2
opt_pre_handler()
  READ_ONCE(kprobes_all_disarmed) =3D=3D false
                          disarm_all_kprobes()
                            WRITE_ONCE(kprobes_all_disarmed, true)
                            ... unlock kprobe_mutex
                                                       enable_kprobe()
                                                         lock kprobe_mutex
                                                         clear DISABLED
  !kprobe_disabled(kp) =3D=3D true
  kp->pre_handler()       <-- runs during disarm

Testing !kprobe_disabled(kp) first, followed by smp_rmb() and
READ_ONCE(kprobes_all_disarmed), would pair with the writer order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209133028.6549=
1-1-mhiramat@kernel.org?part=3D3
