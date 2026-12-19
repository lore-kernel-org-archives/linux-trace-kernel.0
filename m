Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661811;
	b=KXpjq/2R9t6tTj79/oca7ntXfZ3SHXwC3/xReUMEUmfB70ymPhcRH/8flWzZLIaWshXv
	 Cju/j80IxbGhisadfhrPbkQCXE5fVPAvkLUgJQgT2PhZA8tnbBzB5nhqe0oZ57fbhUTi3
	 BW57z17BgAD/ao0IF5OfcMqzWAkCDy/uxQ88Dv+c8f9O5yqrClEiJK+0kXO34Wti6NtkY
	 tJ9vhkylMPXFjw9KDDrx7laWVyrk2WhqA95Sr9Hwq/dw4MnFMbK2hNXT41VDFf4veodDI
	 AfAe9H7+zA/hE+oykWH5tYd5yzyeQI2gEOqIh5lfuTtKZlY4BDp/ZjJwMWVYXPNq0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6KMiC2FrQGvlgrKSxP1rBjhWN4uclC5V8fimmz7vQwM=;
	b=17nRKO1W1xT+4R9oSLrSOq2qiBGqzaj+oRjewx/vADbF8UQWZRUoFT7hMkQ/4BQGNdh8
	 nk+dWgfyBVL2p48IGrQSkZFpaq5GVzJkbCh8LzqunWvmFFL2A4zMgl+i/65ATW8OGkfCs
	 tlTUr7WiWzQLALClxZubLpShbFc9uBlRoIjRM+YFECnXtJYlAYhoZmGiH55tZtAnEfMCs
	 gBxbp931mgJw53+zrll171kcfj5M8D8EZws6FDlX/5+tNvrDuTDLtSc3XWzbkycKckh2O
	 UFvSUYbqf8Y5cvNVySr7kSixf/Hm4HiO607zQ6EbIELetQRaPULcJpHyS6Gq8P5EKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUg2gLHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FC7606A32D;
	Sat, 19 Dec 2026 06:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUg2gLHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DED31F000D9;
	Sat, 19 Dec 2026 06:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661811;
	bh=6KMiC2FrQGvlgrKSxP1rBjhWN4uclC5V8fimmz7vQwM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NUg2gLHwQw3sPIlaTTZCEUDOSlBbTkikjiPci8iuWPWOLf9JkI5shqSWYGxEqbgTx
	 Q1IffqmV87vy5BYjl7Pct8Z2MrfFrAkPfxgNFnAPLT0zVcVsTsTHWxNwseekggA9GX
	 q08CXEc84VgkVg2+gZ8tSjZmoX8xV8FLqh9Ab6j5jYqWyj6X0YJlls8J2ch78uN1o/
	 WRxiz6T1L2gEtNzPS1ua/VX/Raok60St1Zmzi/dwqTXlqkk1kjwfQPSscWuJ94xMV6
	 QO6TrOB/3M1V++VViaZ56i/loVvjkyje7Byy5By+i/XaXto8i7/GS6YDcXr0t4FrfU
	 1mHm3/76AWMLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B9C3930220;
	Sat, 19 Dec 2026 06:30:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next 0/2] bpf: Reject a negative ctx offset in
 tracepoint
 programs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179766180992.2177033.4712591799766172356.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 06:30:09 +0000
References: <20261218190737.622110-1-vineet.gupta@linux.dev>
In-Reply-To: <20261218190737.622110-1-vineet.gupta@linux.dev>
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com,
 yonghong.song@linux.dev, song@kernel.org, jolsa@kernel.org,
 ihor.solodrai@linux.dev, emil@etsalapatis.com,
 yc1795@scarletmail.rutgers.edu, santosh.nagarakatte@cs.rutgers.edu,
 jemarch@gnu.org, david.faust@oss.qualcomm.com, rostedt@goodmis.org,
 mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri, 18 Dec 2026 11:07:35 -0800 you wrote:
> In tools/testing/selftests/bpf/progs/verifier_ctx.c, the tracepoint
> program reads a u64 in front of its context and returns it as an int
> (expanded from no_rewrite_ctx_access()):
> 
> 	int no_rewrite_tp_neg(void *ctx)
> 	{
> 		char *p = ctx;
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/2] bpf: Reject a negative ctx offset in tracepoint programs
    https://git.kernel.org/bpf/bpf-next/c/9a1f5d6ed295
  - [bpf-next,2/2] selftests/bpf: Test tracepoint ctx reads at a negative insn offset
    https://git.kernel.org/bpf/bpf-next/c/b8c9ca85d13c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


