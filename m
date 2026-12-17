Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478808;
	b=pCkk1YVnWilAKPuy4u1kFyxf8qzHxcvtCFjlXQVMLHMrxSCSFSjaGLs1A3HZN3XlRNLa
	 RYJ4BRcw6fC1Aaz4g764NsYqlZK0BPGidKuYDbgbKU/H/Vma/fBhSkCn59CjWZMeJbufs
	 vHcAwRM9BLh1FM5h3QAjrO0Be8Z9N1HB5KkLwVLWLMxCMAqrDU0yOZeBRSS7NLdOOCjit
	 hLwlSHmWFVJ2IZB2Vc47DBEd8H955NWAlRr/fSwe3K/kaq+qrpDPsQdoMAzYgl0iiL0k0
	 1YIxJd+JfdBjg82SEE6kT/8JpNmN7WWMJ26u/s0q1JR3drZBoCEp7QVcnskJFUCFeoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Nn2libGjEEjyHVDf8f1CW9nZ+ENVur2UIjAxV+BrkWE=;
	b=oGHJvFVYJDO/bNOaFo5FtV7OxxnLX9a+SFd1aA6OejG8CX3KqWxbxJCUOQD7CDyrVmQW
	 hbdkHeR1UI+l7UDgryKwEahPrR+3hQSU1a6cQV2y1WTQd9XZixh7CaRW8XMy3dYmalTOE
	 i5xALytX17HloeQAV3huKM4919MnpyoZ3y9UHkfaY8WcgAQ2udTunDT6Va8QnHx/Dq4et
	 hwckMDXqzYCalCh3n2OL9UhG0hHqTRhqnxDcDM/NmK7OowJs0ye6jNtqK7Fiy3XPIkKoe
	 J6IQxNs2QQa5IjXJ2230xCJ3bkEJtbc+GwIp3LxBzhgKc7g8i8OHap0pQEarRPvexQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIhzP7HF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FF8606A31D;
	Thu, 17 Dec 2026 03:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIhzP7HF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C931F00936;
	Thu, 17 Dec 2026 03:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478807;
	bh=Nn2libGjEEjyHVDf8f1CW9nZ+ENVur2UIjAxV+BrkWE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dIhzP7HFL23A6YOUmFo9DRNhzv2kuJAv2WQEnhV0YnZwjTV3VVBYOKAyOa7f3ouZG
	 1+ZCECKwmOtISS0qad0pZucTFmQX6Q/bkzgkg2MLy+G8IfNonAZIPtffZlPel3JJ4B
	 PZEovx9RHUO1IzvCf/IOZViCWl8kAzGgNyLIUqb48i6codsoOHbV9jkKPXQ/SfxU6M
	 eGSUy8S/B+Zs9aHDRaezMR+X7c84mCd9mRb3Rn4zLVLD0gWZrpn3VJhKNVniRLUKeR
	 GiK1jSBcX7hWNAR4Kjew3FXcO/10lOS2Xl5UMbXCMWhBimyk2YHLaNFXWMhb7Zj2/R
	 5k7O/K7noVwnw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A173808236;
	Thu, 17 Dec 2026 03:40:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2 0/4] bpf: Add log support for perf link_create
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747880615.2097651.11653216828302414064.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:40:06 +0000
References: <20261207143634.40150-1-leon.hwang@linux.dev>
In-Reply-To: <20261207143634.40150-1-leon.hwang@linux.dev>
To: Leon Hwang <leon.hwang@linux.dev>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 john.fastabend@gmail.com, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, kpsingh@kernel.org, matt@bobrowski.net,
 rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
 shuah@kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon,  7 Dec 2026 22:36:30 +0800 you wrote:
> I'm planning to add syscall common attrs support for BPF_LINK_CREATE cmd.
> 
> This is the third series for the plan, that adds syscall common attrs
> support for BPF_LINK_CREATE of perf_event, tracepoint, and kprobe progs.
> 
> Changes:
> v1 -> v2:
> * Update the selftest of perf_event link_create in patch 4.
> * Drop the change in kernel/events/core.c in patch 1. (Alexei)
> * v1: https://lore.kernel.org/bpf/20261202153739.57959-1-leon.hwang@linux.dev/
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2,1/4] bpf: Log invalid flags and target fds for perf link_create
    https://git.kernel.org/bpf/bpf-next/c/63ce7689df07
  - [bpf-next,v2,2/4] bpf: Add log support for kprobe_multi link_create
    https://git.kernel.org/bpf/bpf-next/c/9913acf9b188
  - [bpf-next,v2,3/4] bpf: Add log support for uprobe_multi link_create
    https://git.kernel.org/bpf/bpf-next/c/1b61ad7cbfba
  - [bpf-next,v2,4/4] selftests/bpf: Test perf event and multi-probe link creation logs
    https://git.kernel.org/bpf/bpf-next/c/dcce5f4c89bb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


