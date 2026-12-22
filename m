Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908134;
	b=MKMjoVI6DAV9yYbMK3Hb8QBQvCI60zgzUUg1RkQa+HJgxxr6HZta4eD3RPtDDfFnhest
	 CxORR4K7ERSkhCfYw5m21l9Zd39ewzOS6xzaBt2A4gA3LDWe3tTxGOGiyMPaFsdYo2Md1
	 RFQfB1gWrTxyLyvH51tj1and3CTyWZTdH/pfxNoFS9UdMofJpK98ZJlSjF6A3qoAhHEUn
	 fM8PdMBR3NMPSPYjKEqxzWldzbZHcXFan+XTACbPbMlRhCZlq6QIDFhm56xLeMqAEgrcq
	 YMpBvMYK3wK6KTpl1LCHRhvm2W6S80Z975ykIdYHsSvyK5GFQdv4D1RrA/3gDnyupbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8cvb1q1p33V4qwIVmFMGjAkswZ7k0IMf7s+AszrDbC8=;
	b=AanZR6NobMBZCwPUTx8OA8Bhug9fVErzz78mFCepnwVNZflbtiEJRP1TrynzeslfMqw1
	 XpqEoiJMpr65ZfhwGk5OBYNhh88NGvI7PGuqoQGTzaz1YTbJ77bLY2Wv442SwN12F6U0h
	 2b8N6S71fPtUIr2u9h1YxPntWiQRPwrgPdfrUXzleLPf4Xuepbkq8fOqWBGMoALCizn0a
	 OYkdEVvz4ZjgE8a4DSNDl7mqS5Rjmg2jKhHK/TCHrdYM/5DNE5XY7idwFYMfq3rQwijCL
	 iqK2AeVYjvFS32MkzXF5iKM98GvtPO5CTm6H7WYYQOZ+lmpTRWDpAN+RNms9nTY0etg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0iBn5VO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E857F606A685
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0iBn5VO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33791F000DA;
	Tue, 22 Dec 2026 02:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908133;
	bh=8cvb1q1p33V4qwIVmFMGjAkswZ7k0IMf7s+AszrDbC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0iBn5VOWJrYgizx5EnFHfzozSMr4ewll8brC+LTNmqblkhTUSvHrpZdtlDinQRT5
	 G6p1EBwh9LqmITb3sfEb+R7K0cpklUkEG68c1DmLOtvY2pWSNPA7uvhaQ55GQqPotz
	 Zdrx9KFPweeIyrbUhQBpML1sRtNx+ePPcaNCZCfXT/m9IMNHvITy6iTk07t3cffjSm
	 0oyO80b645YGlHov9+5EgtNsNM2EYkkjgYl45CsTUO2gpfIC0y6nBuqo0mMIt29Bu5
	 R8aNxiJrbsnmlgEHpVWEgatRpVCzQPyo3PW6BqGBfbPsWWIdprMVWd7OCdt8SdpgwQ
	 70t9bDAIXk8DA==
Message-ID: <sashiko-outbox-283650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] kprobes: Preserve active probe state during task
 cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wentao Guan" <guanwentao@uniontech.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <81BA6D33A2450B58+20261222023839.105074-1-guanwentao@uniontech.com>
References: <19C8AD8157E02B57+20261221181648.12454-2-guanwentao@uniontech.com>
 <81BA6D33A2450B58+20261222023839.105074-1-guanwentao@uniontech.com>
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
Date: Tue, 22 Dec 2026 02:55:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kprobes: commit message arm64 BH-enable scenario is illegal in
  el1_brk64()
--

commit fa69478283e31869850a63d56fd92c7c6d643d30
Author: Wentao Guan <guanwentao@uniontech.com>

kprobes: Preserve active probe state during task cleanup

This commit skips kprobe_busy_begin() and kprobe_busy_end() in
kprobe_flush_task() when kprobe_running() is already non-NULL, preserving
the active probe state during task cleanup.

> kprobe_busy_begin() replaces current_kprobe with kprobe_busy and changes
> kprobe_status, and kprobe_busy_end() clears current_kprobe.  Destroying
> the interrupted state can prevent the probe from finishing correctly.
> On arm64, the single-step completion breakpoint loses its context and
> falls into DBG_HOOK_ERROR, resulting in:
>
>   Unexpected kernel BRK exception at EL1
>   Internal error: BRK handler: 00000000f2000006
>
> The relevant call chain is:
>
>   _raw_spin_unlock_bh
>     do_softirq
>       rcu_core_si
>         delayed_put_task_struct
>           kprobe_flush_task
>             kprobe_busy_begin

[ ... ]

> Tested on arm64 KVM using minimal out-of-tree kprobe, kretprobe, and
> shared-fprobe reproducers which enable bottom halves in handlers while
> short-lived tasks generate task cleanup RCU callbacks.  The kprobe and
> kretprobe tests each run for 60 seconds with over 1.5 million handler
> hits and no BRK errors.

[Severity: Low]
Is the arm64 kprobe and kretprobe bottom-half enabling scenario valid as
motivation and test coverage here?

On arm64, kprobe_brk_handler() and kretprobe_brk_handler() run inside
el1_brk64() -> arm64_enter_el1_dbg(), where hardware IRQs remain masked
and both lockdep_hardirqs_off() and ct_nmi_enter() are active.

Calling _raw_spin_unlock_bh() -> __local_bh_enable_ip() from that context
trips lockdep_assert_irqs_enabled(), and when softirqs are pending
do_softirq() -> handle_softirqs() calls local_irq_enable(), unmasking
hardware IRQs inside el1_brk64() and ct_nmi_enter().  Even with this
patch, enabling bottom halves from arm64 kprobe or kretprobe handlers
violates lockdep and context-tracking rules.

The commit message could instead motivate the change with probes that
legitimately run with hardware IRQs enabled when
CONFIG_KRETPROBE_ON_RETHOOK is disabled, such as FPROBE_FL_KPROBE_SHARED
handlers via __fprobe_kprobe_handler() on arm64.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/81BA6D33A2450B58+20=
261222023839.105074-1-guanwentao@uniontech.com?part=3D1
