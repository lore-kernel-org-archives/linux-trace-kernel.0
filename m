Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332445;
	b=07t3pGGwH45y3gp13BRTJzd1oAR++Ta/sYhX2o05V/EJvxbrSAIBZaYojqeeUQJqIuZW
	 tdiJ79Ghj0ZQUZ57dftmW/82QPdFEVCMVktOw5H//etcUhtbsl9U7zRWTErRqmcj1emJM
	 LOwCkO0UHwfSC6DRFd/V5cqmlzGQytNiIXfjoamPOCBLmh3L8h0sn9BUoa7V+FeTy3OCd
	 pAirNoLqCA+DhuNS8Y2h3ii2G8h6V/zeq427Nxa5uvbSbpmj8Er0h2tZyIHpBAi6k1BDZ
	 TgOLzUfnQIE5+540BG9lpFWyYpgpjAHMwQaTJtKTHfNn5O9LMVdAh5ICpAtbDj9IHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332445;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wY3Ak3uF3HoyCTBxgeHwSJAu01k1RNJAvH/TOVCuXwM=;
	b=GcTgMrwm5oCP6AZUb5MLrLRCRjCkIt1dsR8Y3Kqyv3c9/k7oBdDPXCjaCEqMMvfyziNP
	 7lVqRSKt2+xr3Pe5u7615mqfQrFZ6qIWhBKeoR9Pf5G0HXMM0VJk0UjRYEGvmgaPRQTSn
	 AUobbVpDBuLPTTkBtnhQw6nncPkpB+kzZeamnqlRRvpNFb578/f5m5vRzZmQUX4qrzFAm
	 CyUsxKA7xLtQgXnQ7YXHUCtORcB05l2UHy/vUjEV8WRiI+L7tCHZuwK7p7dEwBkXvddPY
	 hQ3yg5yf51yHJ89ZERiFX/rKJMntgZfgjdTWF4hmcvGCEDJ8Xey3M43cbIFQnv69xtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1t+l7EZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BE0606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1t+l7EZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16611F00936;
	Tue, 15 Dec 2026 11:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332444;
	bh=wY3Ak3uF3HoyCTBxgeHwSJAu01k1RNJAvH/TOVCuXwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i1t+l7EZvZsa1o+u8ZmxtDneE84oINTDkIN5cpPyJKpcv0F8jIC4THrj/gFJBaR+g
	 +QICB8oQ4H7kba7RPufN8445SiEKglWoCoAPC6zW7naLhHLJEzu75XWW1R3xiFiWgz
	 Kr9NwcIE93Mfg5zY1mJ7O51WuYp44mqcb3McuGDGpdGu2GMPGqfTIM10S1LQlFf360
	 f4R9Iwjz9icWEyHiLMUTJ9H8BiCba9taEpqTmgiO5+WdmKPfRuNckZH2niB3INgHFq
	 OYsqUXhtsKP/lU/dmckdFkD9T8fjxOG8MUYASo4rFJDoMuc01hXIaEZLBWT/uXvH8g
	 2OBUVMz/Tv7Lw==
Message-ID: <sashiko-outbox-270444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: probes: Reset BTYPE when simulating an
 instruction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Odin Bjerke" <od.bjerke@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215104727.74721-1-od.bjerke@gmail.com>
References: <20261215104727.74721-1-od.bjerke@gmail.com>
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
Date: Tue, 15 Dec 2026 11:00:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: probes: update_pc() lacks __kprobes or __always_inline
- [Low] arm64: probes: simulate_br_blr() clears BTYPE instead of setting
  it
- [Low] arm64: probes: update_pc() may turn probed guarded insns into
  BTI pads
--

commit c1226b8f55b232e800c88c02c0ae93f0079c9690
Author: Odin Bjerke <od.bjerke@gmail.com>

arm64: probes: Reset BTYPE when simulating an instruction

This commit adds an update_pc() helper that sets regs->pc and clears
PSR_BTYPE_MASK in regs->pstate, and converts the simulate_*() instruction
handlers in simulate-insn.c to use it.

Link: https://lore.kernel.org/all/20261214184053.7427-1-od.bjerke@gmail.com/

> diff --git a/arch/arm64/kernel/probes/simulate-insn.c b/arch/arm64/kernel=
/probes/simulate-insn.c
> index 89fbeb32107e3..8375c04d36e97 100644
> --- a/arch/arm64/kernel/probes/simulate-insn.c
> +++ b/arch/arm64/kernel/probes/simulate-insn.c
> @@ -65,6 +65,17 @@ static inline int update_lr(struct pt_regs *regs, long=
 addr)
>  	return err;
>  }
> =20
> +/*
> + * Set the PC once the simulated instruction has completed, and reset
> + * PSTATE.BTYPE as executing it would have (BR and BLR would set it, whi=
ch
> + * is not emulated).
> + */
> +static inline void update_pc(struct pt_regs *regs, unsigned long pc)

[Severity: Medium]
Should update_pc() be marked __always_inline or __kprobes?

Plain inline does not force inlining, so under -Os or instrumentation the
compiler can emit an out-of-line copy into probeable .text.  If a kprobe is
placed on the ret instruction of an outlined update_pc(), hitting any
simulated kprobe reenters kprobe handling and triggers BUG():

arch_simulate_insn()  (KPROBE_HIT_SS)
  simulate_*()
    update_pc()
      <brk on outlined update_pc() ret>
        reenter_kprobe()  (KPROBE_REENTER)
        simulate_ret()
          update_pc()
            <brk on outlined update_pc() ret>
              reenter_kprobe()  <-- BUG()

Declaring update_pc() as static __always_inline or static inline void
__kprobes avoids placing an out-of-line copy in probeable .text.

> +{
> +	instruction_pointer_set(regs, pc);
> +	regs->pstate &=3D ~PSR_BTYPE_MASK;
> +}

[Severity: Low]
Can unconditionally clearing PSR_BTYPE_MASK here turn a probed simulated
instruction on a guarded page into a synthetic BTI landing pad?

This rests on an ARM64 architectural detail that could not be confirmed from
the kernel source: when an indirect branch with non-zero PSTATE.BTYPE targe=
ts
a BRK instruction on a BTI-guarded page (PTE_GP set), does hardware exempt
BRK from BTI checks and take the BRK64 exception instead of a BTI exception?

If so, because arm_probe_decode_insn() steps BTI and PACIxSP landing pads
out-of-line, every instruction reaching simulate-insn.c is a non-landing-pad
instruction.  Clearing PSR_BTYPE_MASK without checking whether the probed
page is guarded would suppress the BTI fault on an illegal indirect branch.

[ ... ]

> @@ -151,7 +162,7 @@ simulate_br_blr(u32 opcode, long addr, struct pt_regs=
 *regs)
>  		if (update_lr(regs, addr + 4))
>  			return;
> =20
> -	instruction_pointer_set(regs, b_target);
> +	update_pc(regs, b_target);
>  }

[Severity: Low]
Should simulate_br_blr() set PSTATE.BTYPE instead of clearing it when
system_supports_bti() is true?

Calling update_pc() clears PSR_BTYPE_MASK to PSR_BTYPE_NONE, so placing a
uprobe or kprobe on a BR or BLR instruction disables hardware BTI landing-p=
ad
validation at b_target on guarded pages.

Because simulate_br_blr() already decodes xn and distinguishes BLR from BR,
it could set PSR_BTYPE_C for BLR (matching setup_return() in signal.c),
PSR_BTYPE_JC for BR x16/x17, and PSR_BTYPE_J for other BR registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104727.7472=
1-1-od.bjerke@gmail.com?part=3D1
