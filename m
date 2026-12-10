Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915066;
	b=ttjVOuEbtL7u9QmGeVH+3UwQcRy5aHJJpMPEQjPhkLOHPitc9USYIgZ68jBR+U8L7sbE
	 eqb/2YQUl39os8KiYV3OhBqamNS4NX6Zo4ZUaZFdZSUmsqkyy0QlTSRpvQExrtpgxpHFW
	 ZrSsMSsr09aQKPGKEgKj/3d8fXHC4n9fg1UJX/xUGPymDbQtUVAdNFuOxm1tjlXpt6+tg
	 XP0mht77wBXV0ajfkQE3Jfk9FEhjBYyjcXWedT2TggyigWg/9LvOVjggh2LxxA0Fkw/Sg
	 FCFYLQDLBYOHB8PJIwNVNADNUHLlKtiyhBkTnkTDW9Z+xB/RbY+8uGr7EKEBD1FgvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KpdF5fZ8UB3WknuRe7HuEElFn2LNJl/wMmaTri4Y8I4=;
	b=U7vg2LIBn19aHl3cA9Lor5SdRhALtxmq/HN5S0VKm3tjfyI5iqEsvYRHoWkaUzddwUNz
	 RzHtZ+NIek3Trbh4athafhDTwdOdX3uE7dF8YGTMs34OCH/PYAUQ8OERY0FyjpcYHEqbw
	 mpfIdKNiRJG5NnyGZ9683jU0ECGQ49fbSZGuBea94tjhkkwIRTLWBcG0p4v500WJ03aqN
	 557HOWHtusnPKMaVAg7qVZR38X7B9TnPYVHUfx8XYIqBFqVQyDHu0aQ/UkDfPn2A32boa
	 4QAWDzPOq4CQq24XikvHjQB4V/zcnPAgWVaqNwlsf9VFszRKTDpgUQB5tF0Ro6zkGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvUe6jhJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC2F606A327
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvUe6jhJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6741F00A11;
	Thu, 10 Dec 2026 15:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915066;
	bh=KpdF5fZ8UB3WknuRe7HuEElFn2LNJl/wMmaTri4Y8I4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jvUe6jhJi5MIwhdXd9eV/ERsIZDkzg3aqJ2Dyl95EGl4YpWzgMJSAOM3Zd7FjDdQL
	 q09jzCdvfzZE73pEsVQlnMmDvxv/jLntFEdymU2rtK1pQZK6/cm/ENHTdR+hjsIFcv
	 +vATl38AZH5Tp1xgTpYDtsR3O347E4CqcQo50AhMZmq/EpfLiyBaK/EpeztAhbtcFA
	 TKPZRjIoav81kHkj9BoK8isalpsrcHoHESMOF7dlw61OwLiYY1ABH+EHIxuXuHVqUM
	 CKbTndDChq0T1MJ9nB6d8eyKtTIKl1J0hO1lI8kYj+khl62/ZpW+WwDP33LlkvzgRb
	 vnQ9A+/Q9B9Ow==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 00:04:24 +0900
Message-ID: <undine-1796915064327587459-a91f064ff842b539@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-259141@kernel.org>
References: <20261209133028.65491-1-mhiramat@kernel.org> <20261209133028.65491-4-mhiramat@kernel.org> <sashiko-outbox-259141@kernel.org>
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

On Wed, 09 Dec 2026 16:07:06 +0000
sashiko-bot@kernel.org wrote:

> [Severity: High]
> Does this break PowerPC's optimized rethook trampoline when kprobes are
> globally disarmed?
>
> On PowerPC, arch_rethook_trampoline is registered as a kprobe, allowed
> to be jump-optimized by can_optimize(), and intentionally left armed by
> disarm_all_kprobes() via arch_trampoline_kprobe(p).  If an in-flight
> kretprobe or rethook returns while kprobes_all_disarmed is true,
> returning early here skips trampoline_rethook_handler() and
> arch_rethook_fixup_return(), leaving regs->link pointed at
> arch_rethook_trampoline.  The optprobe detour then restores LR and
> branches to the trampoline's blr, looping forever and locking up the
> CPU.
>
> Skipping the early return when arch_trampoline_kprobe(p) is true avoids
> this, though arch/x86/kernel/kprobes/core.c would also need
> NOKPROBE_SYMBOL(arch_trampoline_kprobe).

Good catch! PowerPC registers arch_rethook_trampoline as an optimizable
kprobe that must stay active even when kprobes_all_disarmed is true.
I will guard the early return with !arch_trampoline_kprobe(p) and add
NOKPROBE_SYMBOL(arch_trampoline_kprobe) to x86 kprobe as same as other
architecture.

> [Severity: Low]
> Is the read order between kprobes_all_disarmed and kprobe_disabled(kp)
> backwards relative to disarm_all_kprobes() and enable_kprobe()?
>
> Testing !kprobe_disabled(kp) first, followed by smp_rmb() and
> READ_ONCE(kprobes_all_disarmed), would pair with the writer order.

Good point as well, especially for ARM where optimized_callback() does
not pre-check kprobe_disabled(&op->kp). I will reorder the check so
!kprobe_disabled(kp) is checked before smp_rmb() and
READ_ONCE(kprobes_all_disarmed) (with matching write-side ordering).

Thanks!

