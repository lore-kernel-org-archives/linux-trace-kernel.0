Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274800;
	b=yqEARiy/nl71Sc8NlquIU2d+UZtjaBDdXTxsGHQib6KiAqwTrG0b1+bq1jxDRLA2SXPZ
	 FUNvkOZTRSVLLkkAi06uOnmCuCtmINh/oAgPB3jhn32gxfQtPPX2ZSnkvEbhxnSIBxKAe
	 gxgr/mxJNIHtj0qQWZBcsAzRGAc04naQIljpXm8pUZwzrl+jodzV2ROJw5QcZEDF/7k2v
	 uDaFK4u48xg5HJjs0Gr4wWWfljsYSvkdymLA2k4v/nSYoM9HnYpupEQZhBSwPOlXF58qt
	 HWJvKmqjVCUGH7NrAt5aeK1UBeHvrGEclUfmzvMTZD5Q+BL29wJuGXHBmWWTOe8NbvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iEyfdu78Ycl/e7nLf545RDoX8/V+1iVv5YxmX6B/hUk=;
	b=R0alO2HSnGfd2IU344Z0USe0GsyGSdxSUvvOwxzv/FVTr9kiOTqDd2PlZSJwswORj5UM
	 D+tquzt6UMNw2Qf2TQFwaXqBGo/Zz6KhBqLXg2OnpnuPRagboen9DBBHtBAbfVilgxcjI
	 14+lyJ69SgB5hQtFzJH2b3qdnQaWYtzBEdCfQ+FslVjWWUjB5/6/MC62XQYUPqVcZdAzY
	 1rbYsX6aO8wPu6FqkRnDvTaiJ55othWQUS0xaGzQKcj1lN178pZ9JVFWXX6dbfCQjwyKN
	 Bw19O4aHOB0RBfwJColMWi5B4hfotHhXImXuuRHu/JFbohBjFkmbVZmJ8noM0nKleIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSpPcBXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178C7606A321
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSpPcBXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C76821F00936;
	Mon, 14 Dec 2026 18:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274799;
	bh=iEyfdu78Ycl/e7nLf545RDoX8/V+1iVv5YxmX6B/hUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSpPcBXxkI8zCcVhvoKk8ltLt4uBAYzMweGUqRjduIkmrQZaGO2oF+dxXA6ToHbdK
	 gjeEh/C0mHFUeuWIgSHrzXli2TqC+M67EUOV2HGHKYWgSCdLqpNUhmaYube7abZ9rN
	 ljiHn+zrs2rIDsjz01+GthrrJyI9IubnVn2zhtN0CGKXbzYx9VxS6pCFWOaNYAZi4b
	 l1ShW2bLSfUEBol8AYsfBwqCA+ddceHQsByNcQRRzw+o9cBjnzInnxnnSKc0wY8kfg
	 xKhu5R44fGYNCTOyvseEPgdWtUCO6zkkinFV7osP1nF1nsb+4VKA2DruzRjMI88Y1r
	 xb++3RYYQ3lcQ==
Message-ID: <sashiko-outbox-269318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE
 stale
Reply-To: sashiko-reviews@lists.linux.dev
To: "Odin Bjerke" <od.bjerke@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261214184053.7427-1-od.bjerke@gmail.com>
References: <20261214184053.7427-1-od.bjerke@gmail.com>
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
Date: Mon, 14 Dec 2026 18:59:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64/uprobes: arch_uprobe_skip_sstep() clears BTYPE before GCS
  checks
- [Low] arm64/uprobes: question on BRK vs BTI priority when clearing
  PSTATE.BTYPE
--

commit 59303fe0951baf24123442cf7bfe33e0f226ac73
Author: Odin Bjerke <od.bjerke@gmail.com>

arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale

This commit clears PSTATE.BTYPE in arch_uprobe_skip_sstep() before
invoking the instruction simulation handler, so simulated uprobes do not
leave a stale BTYPE from a prior indirect branch.

> diff --git a/arch/arm64/kernel/probes/uprobes.c b/arch/arm64/kernel/probe=
s/uprobes.c
> index 2a9b0bc083a3b..fd472eef7f96a 100644
> --- a/arch/arm64/kernel/probes/uprobes.c
> +++ b/arch/arm64/kernel/probes/uprobes.c
> @@ -117,6 +117,13 @@ bool arch_uprobe_skip_sstep(struct arch_uprobe *aupr=
obe, struct pt_regs *regs)
>  	insn =3D le32_to_cpu(auprobe->insn);
>  	addr =3D instruction_pointer(regs);
> =20
> +	/*
> +	 * The probed instruction is not executed, so PSTATE.BTYPE still holds
> +	 * the value it was reached with. Clear it, as executing the instruction
> +	 * would have done (BR and BLR would have set it, which is not emulated=
).
> +	 */
> +	regs->pstate &=3D ~PSR_BTYPE_MASK;
> +
>  	if (auprobe->api.handler)
>  		auprobe->api.handler(insn, addr, regs);

[Severity: Low]
Can clearing PSR_BTYPE_MASK here mutate regs->pstate before a simulation
handler aborts?

With EL0 GCS enabled, simulate_ret() and update_lr() can fail GCS checks
and call force_sig(SIGSEGV) without advancing regs->pc.  Since BTYPE was
already cleared, setup_sigframe() exports a zeroed BTYPE in
uc_mcontext.pstate for an instruction that never completed.

Clearing PSR_BTYPE_MASK inside the simulation handlers after GCS checks
succeed, alongside instruction_pointer_set() as simulate_nop() already
does, would avoid mutating regs->pstate on aborted paths.

[Severity: Low]
This rests on an AArch64 architecture detail not confirmed from the
kernel source: when an indirect branch targets a BRK (UPROBE_SWBP_INSN)
in a PROT_BTI page with PSTATE.BTYPE non-zero, does the CPU take a
BRK64 exception instead of a Branch Target exception?

If so, none of the instructions simulated by arch_uprobe_skip_sstep() is
a BTI or PACIxSP landing pad, and clearing PSR_BTYPE_MASK without
checking VM_ARM64_BTI lets execution proceed at the simulated target PC
with BTYPE zeroed instead of raising SIGILL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214184053.7427=
-1-od.bjerke@gmail.com?part=3D1
