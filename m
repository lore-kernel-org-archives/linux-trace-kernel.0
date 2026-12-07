Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681759;
	b=bHA/jNTj6KzLq7z9+bmZaLyrdXfXux1epcR00hV0oY1CRJuAnN2D73ipsvX6cF1DF+Fl
	 NoXbuK8lauAFZm1DwbUYSwCHnN3toj+usAuTGqmdOKN53uwfoGMgzR8CAi666fsTvrANy
	 AqPkOswz6KbaR9OPu2xwJRj1LaUml/Y1NJ/+XpW3D2O3hruNr3Z4Vnm1uvq/rHy7xHvZ/
	 TUN4WVpSvu0qItgXWZxWg16wdZvSOScZJjaafeTyL2l2RDI2bLpLi/P7kAQZ8aI/aMK/t
	 Oms5UWfVsoPIEXSZ93eURxCi22S9iwzWuRw0zY6OWMKpa0mYTwfdkhzaoahrOYf1+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2vfsM0pW4HeP3KAYpjOh9QwF3SKumX+fYolO8ebW2zk=;
	b=K6L7xO37t6KgCnmXqSHs8vpV0gKuPiSjrlc4sSwVh920GMlUUJM9SWak9megtpTL2n25
	 iLnR66/0dUwqwBFNZGRckBjYLXevIpxnsFT6fh7dheHoZyDkStPJVxhh6LYwVHTGOAOX2
	 xL2P2hVdVvlu8FAdDQhuIVbM9UlDpHXjBXRZ/Bb4Qr37awQohBfJN/BWos2mH99jkLqjd
	 GrKzSSHU/J3Ardg4srYH89ltWC6yHkjiYEnm4PLHDSkNcoT3US0oy5hHg50SsTY6iRwg+
	 xxpX7QhcaCfG/RZjwmUKBaJDAw/7Ben1kcvQa9v23A8i+OulpQO3+vGh+wiPnWCZXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H8N1B/D+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04227606A33A;
	Mon,  7 Dec 2026 22:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8N1B/D+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6471F00A04;
	Mon,  7 Dec 2026 22:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681758;
	bh=2vfsM0pW4HeP3KAYpjOh9QwF3SKumX+fYolO8ebW2zk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H8N1B/D+cGXXvC5Avdnl4kGQ3XLMPKMW52TV/b2iCO5Urj+GIAb+EqpXko41c3iXW
	 0nphidJlcrnVsMSBNfC8J524ASEhBrCHId8c7GyDpXuc2X1RcATAv1xHU5NpNMvywr
	 p8z+Aj0Y5VPV5G2o/La+s5dSyKsuVhOoCOwtW2pfcbrOq2MolvuG9TbBCDZdjb9tBF
	 MQikYMGDWHz+VMPl8+NvoJp51rxSs6sbKYbX6qd0hcWzsc2jY1YhtYfS7bw3XwjIPP
	 4W7i+HR9FD53p9peYeNtTF2RRxIPThsZjmTLHYe2HqTTk0VByTlmSnGfYCuw7dMTkZ
	 IiT6sAfwE17ug==
Message-ID: <sashiko-outbox-255260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 5/8] arm64: unwind_user: Support Minimal DWARF
 CFI and FP user unwinding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207212625.1532012-6-irogers@google.com>
References: <20261207212625.1532012-1-irogers@google.com>
 <20261207212625.1532012-6-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:15:58 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: unwind_user_sigreturn() misses sigtramp + 4 on nested
  signals
- [Low] arm64: unlocked plain reads of mm->context.vdso in
  unwind_user_sigreturn()
--

commit 3970ee676874ef248aea1a5fbf2328e7384a65ed
Author: Ian Rogers <irogers@google.com>

arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding

This commit enables DWARF CFI and frame-pointer user stack unwinding on
arm64 by adding arch/arm64/include/asm/unwind_user.h and implementing
unwind_user_sigreturn() for AArch64 rt_sigreturn frames.

> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 80398ac83c3b1..1cc4f3992e1a6 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c

[ ... ]

> +bool unwind_user_sigreturn(struct unwind_user_state *state)
> +{
> +	struct mm_struct *mm =3D current->mm;
> +	struct rt_sigframe __user *sf;
> +	unsigned long sigtramp;
> +	u64 fp_lr[2], sp_pc[2];
> +
> +	if (!mm || state->ws !=3D 8 || !state->sp_valid || !mm->context.vdso)
> +		return false;
> +
> +	sigtramp =3D (unsigned long)VDSO_SYMBOL(mm->context.vdso, sigtramp);

[Severity: Low]
Can the plain reads of mm->context.vdso race with a concurrent mremap()
of the vDSO?

unwind_user_sigreturn() runs without mmap_read_lock(mm) and reads
mm->context.vdso twice.  When CONFIG_MSEAL_SYSTEM_MAPPINGS is disabled, a
sibling thread can call mremap() on the vDSO and update mm->context.vdso
in vdso_mremap():

CPU0                                CPU1
unwind_deferred_task_work()
  ...
  unwind_user_sigreturn()
    if (!mm->context.vdso)
                                    mremap() on [vdso]
                                      mmap_write_lock(mm)
                                      vdso_mremap()
                                        mm->context.vdso =3D new_addr
    VDSO_SYMBOL(mm->context.vdso, ...)  <-- data race

This triggers a KCSAN data race report and allows a compiler reload or
torn read to miss the sigreturn trampoline match.  Reading
mm->context.vdso once with READ_ONCE() (paired with WRITE_ONCE() in
vdso_mremap()) or taking mmap_read_lock(mm) would avoid the race.

> +	if (state->ip !=3D sigtramp &&
> +	    !(state->topmost && state->ip =3D=3D sigtramp + 4))
> +		return false;

[Severity: Low]
Does this miss sigtramp + 4 when unwinding out of a nested signal frame?

When a nested signal interrupts an outer __kernel_rt_sigreturn at
sigtramp + 4 (svc #0), unwinding the inner signal frame restores
state->ip =3D sigtramp + 4, sets state->signal =3D true, and clears
state->topmost =3D false.

On the next iteration, this check rejects sigtramp + 4 and falls back to
frame pointers, dropping the outer interrupted PC for leaf functions or
SA_ONSTACK stacks.  Checking (state->topmost || state->signal), as
unwind_user_next_cfi() does, would handle nested signals as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212625.1532=
012-1-irogers@google.com?part=3D5
