Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781251;
	b=qdtHuN8uEzuXLdsDMK1EUouMNqOB1WfaoMNnqLQ5Orc/CHLBz+pRGesR16OCiPPwPVVH
	 Xkop1ALY263S/kiL/slD+NoFDsDjgxmflp656LpbJjnQsW6DSdTaiREnk/CS+4HlJE3Uu
	 Sow/Z9mQRLMTOOEhH1eBDUyVRayqKoUMMNwf2ysuujx4eL31K05tT+3GYtUtVzu73V4yF
	 MNrWZH/FFGl0O9a4SPC2bitvx22Qs1gbxsvUtDbYDDUXR0taOWmxRFpPy/6WedgFOHB4n
	 rxRVI8euWxAanCl1Bo9PX1jotuqyqtNKt9soyHvHGnq1mijIxwwOadLT5zSVkvQ4xGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Sd6EfWqjQf1KaqQ17Yi0vwAEJRAsMgjq8Isjo1y9WZI=;
	b=xYKLQCCCjD+lVgJ40AP0i4pWWU2Fmcxt0coXvy+Wee/i3oXVSxpaoek1OqjNc3wucpKb
	 y93YZInGP1v2TeCeRfCEDek11I9ouw0C9IMkIP1SliTSwvk8AjHp3cldAfM9AFDHBRba5
	 bLXOi+gWRa5IbwDw3788g51hai02ykgbRfLgnJP8EcNSfSj4DLN7JXGTpzkJZKDaRf3y1
	 RuixmL58QoUEkMiATegTMMZGavz4UViexxVbjMTIeSYCQCko0D0eYkwcXE1fGA1lkaFQs
	 rg0p1bJYHbwlrbfux+9NwjSVycXQU78FT67if9XA2fTySDLpdVFl+2U0nIwxBSmlwww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=carYqPKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB3B606A31D;
	Wed,  9 Dec 2026 01:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=carYqPKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1A91F00A06;
	Wed,  9 Dec 2026 01:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781251;
	bh=Sd6EfWqjQf1KaqQ17Yi0vwAEJRAsMgjq8Isjo1y9WZI=;
	h=From:To:Cc:Subject:Date;
	b=carYqPKFs31xMog5bA/EdPduOFIvxexcP442F0emB3CcVTM5ME43+yic7dVPQCMgR
	 ay+uxIL1S0fwnADN2u1TERQg5epNGu4AkBYHsqs6p4gJQoGVilP9e/J/Mj5KAS9Epc
	 qICOdzR9fZuZ1l1wfrreakwUe5bxhD2N/440Oq99OwE0Y42YgFG6ujpdtEdC4wudu+
	 9uIKHM+fkBFkt4UMzoS8s1M9ljy6fQD2QESAsmG6tcgCtfiD+5kedrDULsODaOyWYz
	 4f6s+HBS46OLVr72qxuqBusGflzKTPzprjeAxNRg8HG5/uWPDrG0M+vOIJyHP/JC8w
	 9+jOG9zpEvtAg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Masami Hiramatsu" <mhiramat@kernel.org>
Subject: [PATCH 0/3] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Wed, 09 Dec 2026 10:54:08 +0900
Message-ID: <20261209014332.61784-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi,

This series fixes three corner-case state-transition bugs in kprobes and
optprobe (`kernel/kprobes.c`). These issues were found while formally
modeling and verifying the kprobes/optprobe state machine in Lean 4.

Summary of changes:

1. Cool optprobes when dequeuing from `optimizing_list` in
   `unoptimize_kprobe()`. Because `optimize_kprobe()` sets
   `KPROBE_FLAG_OPTIMIZED` before waiting for a Tasks RCU grace period,
   x86 `setup_detour_execution()` can already redirect INT3 hits into
   `op->optinsn.insn`. Moving the optprobe to `cur->cooling_list` and
   kicking the optimizer prevents `unregister_kprobe()` from freeing
   `op->optinsn.insn` before in-flight tasks drain.

2. Fix `reuse_unused_kprobe()`, `do_unoptimize_kprobes()`, and
   `unoptimize_kprobe()` when kprobes are globally disarmed or when the
   reused probe cannot stay optimized. Check
   `kprobe_disabled(&op->kp) || kprobes_all_disarmed` when disarming
   unoptimized probes so no dangling INT3 is left in kernel text while
   `kprobes_all_disarmed` is true. Pass the newly registered probe `p`
   to `reuse_unused_kprobe(ap, p)` so it forcibly unoptimizes and
   disarms onto `cooling_list` when `kprobe_disabled(p) ||
   kprobes_all_disarmed`, checks `kprobe_optready(ap)` before clearing
   `KPROBE_FLAG_DISABLED`, and falls back to an armed normal breakpoint
   on `cooling_list` if `p->post_handler` is set or `optimize_kprobe()`
   cannot resume optimization.

3. Clear `KPROBE_FLAG_DISABLED` on the target probe (or aggregator) in
   `enable_kprobe()` even when `kprobes_all_disarmed` is true, gating
   only `arm_kprobe(p)` on `!kprobes_all_disarmed`. Previously,
   `enable_kprobe()` returned 0 while leaving `p` marked disabled,
   causing a subsequent `arm_all_kprobes()` to skip it and leave the
   enabled kprobe permanently unarmed.

Thank you,

Masami Hiramatsu (3):
  kprobes: Cool optprobe when dequeuing from optimizing_list
  kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
  kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

 kernel/kprobes.c | 89 ++++++++++++++++++++++++++++++++++++------------
 1 file changed, 67 insertions(+), 22 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

