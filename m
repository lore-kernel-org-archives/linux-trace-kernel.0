Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159414;
	b=er+t32/207FLWwZTonRq6GmFUVzg8Xm3g5q0oWkpaqtpfWJmEFH3C5wvNQwbuT2Xhl0w
	 N761RGiLLEXw4u5RD9fEF2D7zyaOW4in9hOgPG2Gb+FTbT5jAlmJvzLwRvDvMNeR0Qx5A
	 lK+RkbMW0P5+PeMx/FUOL4Tf2GLnwXqwVknpY38924WcYrft2P4w2J/9qlm8rgf8UCv5/
	 4AnQC8/gmNekegWAvKNpZupdvYPtkyen8v+IajKWKSLV+D2NIDeY6zIikNHjupH8TWz1s
	 ZkQ62daJh+W9UQqYZew/nuWKDPBFowdLrOe1eCJLleFMpVT4JF400S+8ESHEUlW04vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159414;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rGYmOGBM5S7Lvc1YUoY7Arm/VJ5dnXcDUght2y6Y4Zg=;
	b=gOZ5qqy2TFic+UIV7JMywun7aI+9buYTgMCygYbAEzxE1Gwap/hnnUvfvNy0FVjHv4nE
	 rVElZth3Niza9yB07tUiCSVo2rR3n9Da6X7k0TUFdjEINthkLhb2yA5X+r/2eGVHFyowg
	 UN9TuZPkLd5Ptt6Sa79ajd3gLRoTKwIC94ys8+pwfGIqOyVeAkb1f/Dk36y+qT5oDzlpL
	 dCiYYZv4wbQrhYN6Gidxc1gCKG2wx4pvoG6g9B2la/GDhNpxSgQaPxBEmeE4nL7RUJnKr
	 g3yi/UJ2wrFdzRwTNxwQvlGOV8RZbbTx/wb8qYpMAymN5Ozk2nfwEsnC24UhS6Iv+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFhDYkq2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6BE606A31A;
	Tue,  1 Dec 2026 21:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFhDYkq2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D0DB1F000C1;
	Tue,  1 Dec 2026 21:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159414;
	bh=rGYmOGBM5S7Lvc1YUoY7Arm/VJ5dnXcDUght2y6Y4Zg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KFhDYkq2N+35/+MXm6boi1/2GFlpShFQm6oxWfwLdN34OVPxDGMBSeVIyIPmFHNLf
	 NjxxE217zIURxEygF7eKeBMm1Gh0k6eOUwDL8VqDIH6hiRE4/6gOwigMzk9x6Y8BK5
	 nw1NHvock6LnLRtgRgP5crSzTyMa7caKCOvEGSBSBPtaq9wCEguzrtkULR4A6GuL12
	 a0b6lQRmCE8jfQOTjalhGhYQGGlQlFYTVf/Bn9gY0oJ30VM+Ta6DezFdf37hPv3Z2D
	 x6BM4WPujcdKvLtbV5I7D9z5P8s7NfS/oJ8+5ajErCeDAiE56vD1FWkldiQCwm93d1
	 mwgTwRBqbr0xw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34740380821E;
	Tue,  1 Dec 2026 21:10:14 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v5 0/5] bpf: Check recursion per task for
 preemptible programs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179615941303.1009441.12303749398402014879.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 21:10:13 +0000
References: <20261201-bpf-preempt-v2-r2-v5-0-a6bb30daae35@sentinelone.com>
In-Reply-To: <20261201-bpf-preempt-v2-r2-v5-0-a6bb30daae35@sentinelone.com>
To: Mike Bazov <mikeba@sentinelone.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 john.fastabend@gmail.com, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
 jp.kobryn@linux.dev, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 01 Dec 2026 17:32:11 +0200 you wrote:
> fentry, fexit, raw_tp and syscall tracepoint programs can be preempted
> while they run, but their recursion check is a per-CPU counter:
> 
>   task A enters prog on CPU 0       prog->active = 1
>   task A is preempted inside prog
>   task B enters prog on CPU 0       dropped, counted as recursion miss
> 
> [...]

Here is the summary with links:
  - [bpf-next,v5,1/5] bpf: Avoid per-CPU private stack in preemptible tracing progs
    https://git.kernel.org/bpf/bpf-next/c/2a16d9e22383
  - [bpf-next,v5,2/5] bpf: Mark programs that keep per-CPU state
    https://git.kernel.org/bpf/bpf-next/c/9e38f12ae067
  - [bpf-next,v5,3/5] bpf: Check program recursion per task via bpf_ctx
    https://git.kernel.org/bpf/bpf-next/c/2f381c8fd2ff
  - [bpf-next,v5,4/5] bpf: Remove the per-CPU recursion counter of programs
    https://git.kernel.org/bpf/bpf-next/c/a424697a9e2d
  - [bpf-next,v5,5/5] selftests/bpf: Add preemption recursion test for tracing programs
    https://git.kernel.org/bpf/bpf-next/c/095b368b4b47

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


