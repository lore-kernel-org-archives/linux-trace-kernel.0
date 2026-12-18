Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561509;
	b=NZW/ggEx71Vc4B7GhSkcNZENO8u2ZdwTRBnSS+aB5bW8wu3Vw8hirKuZV1jcB3lG/I70
	 g/FOJfa7nhL1xQXjsZhu/tiQkJGMN83DuUorELDawLsuabhdGQXJc01jBBZp+c3T1TaFr
	 2XBAYJb9bbednvHWRycJz0JzUHtgh3e2CY9uzdIT2yvBuQOUDweHuKUnagm5A5TpPlNMe
	 xLlhhAKnnF5VJUvtU5/c0/Osqy5Q8wg5vDadhYmscnYbUJOGwBLpnwC7RjmV0pgZKAz7F
	 xMYZ01DE87yIFof/pt5EGheD0BPw6LYIpgDjMX/VQohLWMN1W9iAYAHPkzmhPFXIWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HdI/g/A+bpelbZE6BWXhFTKYbAAzaM82KZ181f7b1c0=;
	b=xpX6tNsWj6WDgmzc5AWT2Zxw3DOWIPu/eQhbrpqZvogbFf4mynKIRT/T7zWgIWQVIivo
	 zH9mFuO1CYfhO6zYuSov/E8OwJ/bWD7TZ+gDfLMOXcs/dp/GqCeQsszfo1TI3sgsH4Bky
	 e8ShTFXif0jdGlaub5WG1DKY6qeshG2yxmiV+w51VqqSel33eu+F6aOVuUmaNtNUYUvAI
	 KWINIOr1X8Hp7wKTDfukpuVSnYcpRWqP+pgsNImNrzQVMR+2+TOF4M8zA2VfmJJMFms/e
	 Zh2r8PtzzDLyBSdNWOQf8ROvPGvBIFmPMHMJnQfwoP+/i1DLYBW8l9ZsY0DlaB0DikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh7pgnVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB30606A684;
	Fri, 18 Dec 2026 02:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh7pgnVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1091F00AE7;
	Fri, 18 Dec 2026 02:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561509;
	bh=HdI/g/A+bpelbZE6BWXhFTKYbAAzaM82KZ181f7b1c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vh7pgnVw2/r9bAlqXsAl/bP9OVP0konDUcvcVMQL6xfQSSxpUjlFxI1hDm7HOMPch
	 tCN2F0YubHhJ7GJEdnppxcC3aS1pJ1F3/3sYogxnr5/l2Jvl153xoZ0G70/OxpQ4zd
	 1mdy/iUdvw1AtMUdBAkQN6MkBdyxzZAonRI770FSXyxjJR5Lh5gg5Hw/vz6DlOZ2eG
	 sFes5ZLDjwXfgqG+W9AIL7xixncWhLwKdpnFKuXFc4pjNdZpLoNUC7Yo+51UC3PmJD
	 Ob/IWeQkedFr+KRBph2X/BaABawroHeb9KzmGyDOTMk7pp9RRsFc/y5icUqkgkdJkb
	 BUUvN4lu2Nj5A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale
Date: Fri, 18 Dec 2026 11:38:25 +0900
Message-ID: <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261214184053.7427-1-od.bjerke@gmail.com>
References: <20261214184053.7427-1-od.bjerke@gmail.com>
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

Hi Odin,

On Mon, 14 Dec 2026 19:40:47 +0100, Odin Bjerke <od.bjerke@gmail.com> wrote:
> Hi,
> 
> On arm64 with BTI, a uprobe on an instruction that the kernel
> simulates, rather than steps out of line, can make the probed task die
> with SIGILL. The simulation updates the PC, but leaves PSTATE.BTYPE as
> it was when the probed instruction was reached. If that was by an
> indirect branch, and the simulated instruction passes control into a
> guarded page at an instruction that isn't a valid landing pad for that
> BTYPE, the task takes a Branch Target exception.
> 
> A probed empty callback is enough: an atexit() handler in a program
> built without BTI, on a distribution whose libc is built with BTI, such
> as Debian 13, gets SIGILL in exit(). It was first noticed with BPF
> programs attached to uprobes, and reproduces with a trace event alone.
> This has been possible since BTI support for userspace, in v5.8, and
> reproduces on v7.4-rc7.
> 
> For uprobes, arch_uprobe_skip_sstep() simulates NOP, B, BL, B.cond,
> CBZ, CBNZ, TBZ, TBNZ, ADR, ADRP, BR, BLR and RET. Executing any of these
> but BR and BLR would have set BTYPE to 0, as stepping them out of line
> in an unguarded slot does. Commit 0537c4cd71e3 ("arm64: BTI: Reset
> BTYPE when skipping emulated instructions") fixed the same omission for
> instructions emulated on a trap, in arm64_skip_faulting_instruction(),
> which simulate_nop() uses. The other simulate_*() handlers weren't
> changed.

Thank you for reporting! I would like to leave this to arm64 maintainers.

Nit: maybe the flag should be cleaned in simulate-insn.c instead of uprobe
handler. (Then it can fix kprobes too)

Note that we recently discussed similer x86 ENDBR [1] and eventually it
requires to make user space smarter. However, the BTI is completely
different from ENDBR, it is not easy to reject the branch targets in the
kernel side.

[1] https://lore.kernel.org/all/20261214090340.10fe8f2a@gandalf.local.home/

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
