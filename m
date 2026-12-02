Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241607;
	b=cRAJew5Tbtk/CTJ+CZOhI0/gEsYIIffaKrBrTXz93vEf5YAnAALhtWMUh6m5OpVZTq7Q
	 5p24Gug/Ump0xj3lJSNGdxCADG4MazcY3/TdpQYDd4CQfPMV9ctoqiXuD52qbPZoKcP91
	 Ksranv336ExlK1QP1V1zpwkaWyhwdNqRPLg9RTmBr2RBsdbG46xf+88EA2Va/Un7NyQ+S
	 39R85DfXh0roHcE6u7oB4AN+nTrWO2Mq5fVx8SBnFwTPUecuusK0HvCduloAah4GkQ+88
	 smCkM9TTklEqhLO6xCcLJoQ1JVIwSeCgPhYQLRW/b27TSyclpk+NvTAWsEl3qaI1DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HvNtBqDCnQ6kg7CVVaqgLmMZXgsaEhFDvywdzCNvBMI=;
	b=fbFuQmv/OM7diybdq0huUedsmjhqDNsMi4dP/iWtvsIukKVKNH/x6iF+UQIAKAqFIE44
	 O3Ft3V3ipSYsUaHh+JZsYtPaA3bqA8N6Gs7ssM69ri35u1aqR18K0x4QXCdOC3ahh/E6A
	 S8D5wmdLKWBbcDaKq3ribqSonogX0MF5QmW6X0Zxv5FE3JOpSyWhgUpGnSe7EmeNUiVwO
	 r3WJj7VLpqkw9j5SZBQ/yNVHPUI0MQkD2G6Eaxuj3+Db1QDzTssERHIzHKU0k7LxF7/3w
	 an2X+SEq3v+9FgoQkw2ePAZovA75BTtRD8Lapjk3QbrrFci9yeOXq/203B/Eo2Pie0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA9gNwUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04C4606A32D;
	Wed,  2 Dec 2026 20:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA9gNwUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448BE1F000C1;
	Wed,  2 Dec 2026 20:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241607;
	bh=HvNtBqDCnQ6kg7CVVaqgLmMZXgsaEhFDvywdzCNvBMI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gA9gNwUYiylJ7Gg62skDEmzwuotkUyQDyMDd2ANniSv8XwP6ipEscbKUCm1fs/zrZ
	 kPmI7rbdiIf8dumCxfI2DD7gDRhEzX8v2XPjUp5+lTQ0b76Hv+kwSjtGMIBMKWbZBs
	 ngqHa8bBK1h8E2qCCC9cQUbqSoRf4TT65eS3kBdwi+0DKmbXj5can4sVkjokXb3ID1
	 GG4R6cfEG2xqY4ncdGorBJHzAHoE5KMWM1f94l+cu7PunYc6LpovpcEe/KnoThBqaP
	 ts3K8v3C44LQT8PVVc8EKKyhdsU/bOLgBa6bPDeoManLrWqE6i/+798LC/XgXuVRzG
	 UgbIcbwMoVfjQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347243808236;
	Wed,  2 Dec 2026 20:00:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/4] bpf: Per-task recursion follow-ups for
 struct_ops and PREEMPT_RT
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179624160599.2156459.12272954690216623834.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 20:00:05 +0000
References: <20261202-followup-rt-stops-v1-0-22562be9ddb0@gmail.com>
In-Reply-To: <20261202-followup-rt-stops-v1-0-22562be9ddb0@gmail.com>
To: Mike Bazov <mike.bazov@gmail.com>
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

On Wed, 02 Dec 2026 15:15:12 +0200 you wrote:
> Two follow-ups to "bpf: Check recursion per task for preemptible
> programs", per Alexei's review [1].
> 
> Patch 1 fixes an existing hole: a struct_ops program with a private
> stack can be the target of a tail call, which enters it past the
> trampoline and its recursion check. The caller is a struct_ops program
> of the same op without a private stack, so it has no recursion check,
> and two tasks on one CPU can run the target on the same private stack.
> Such a program is now refused as a prog array element.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/4] bpf: Refuse struct_ops programs with a private stack in prog arrays
    https://git.kernel.org/bpf/bpf-next/c/75f2b26fb752
  - [bpf-next,2/4] bpf: Keep a per-CPU counter for marked programs on PREEMPT_RT
    https://git.kernel.org/bpf/bpf-next/c/f496dc0c687c
  - [bpf-next,3/4] selftests/bpf: Test private-stack struct_ops progs in prog arrays
    https://git.kernel.org/bpf/bpf-next/c/17ab7b5f7cd1
  - [bpf-next,4/4] selftests/bpf: Expect marked programs to drop B on PREEMPT_RT
    https://git.kernel.org/bpf/bpf-next/c/d682d1b10033

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


