Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007350;
	b=s7Ic9mzvd5RE+xXtaHioy/HIHCEKMzg+uTp93z6tP5PH3rDZzkq3Sfpplx56h4exci2x
	 tiBcDmWz+4vbhMrP65FuOlswnLI36UPOTRzRvkYPfeNK4L255GBV/1ml2X+oTjvGGde4l
	 4bjbhpx9j8F3M0RmlWE8lYPUvVz/gL27pVZVyHrFKqIR0Nj1RPhg7uGz3DaGvl/VoWVe7
	 heInMx1M1TbfeL7MTE09KkJ3ejaxuwX/nolzZwUe5UdkhXnkF+ejNRfmehPwr5FavD3Ug
	 lUIXVepSo6oET3r7vwnQmmDmTHE/XxqMtZmC9hxejxmXOlSAwEByw6mF0RiRxlh1Txw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K37VHC4FokZzeSIAimsFxq/Uv2g8WS3JUAb0ezQboSE=;
	b=GCzkALeuJAs5asGAQEhlNw4iOCJhUYnpQ2ttG3gMrVVQ25ibZ+1IwEaWCbr1i3zhVs2k
	 UIZRCzzwAN7Fg4eWc2O8Q1CSJbRp0ZEKZxVo4JhTR+72OU8RlKkaT+qPqf3fBfucxeywf
	 4/V+yHCacmNWphucS88g1SB9h2UjdvQAzDugBdfox97MyGdY3Kju0ux3SXcf3KF1Skc8X
	 TlcxBW8GP2EQAWp6QNv+ws+oosX0jAGw5vR86yMQjnkFZgpka51TYjts9aTuSgOkMa73D
	 2aUuFDd9MmsZI/QAhQF3Fnnbi8k3anzILW2V+S7Rtc0M0LDxcnWTCCQtvdfKeiJ+Qog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiyQSsJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09298606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiyQSsJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB1C1F01562;
	Fri, 11 Dec 2026 16:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007349;
	bh=K37VHC4FokZzeSIAimsFxq/Uv2g8WS3JUAb0ezQboSE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iiyQSsJ0Ds/fFfoYI0xYaCccE2eNpv8dpxQIxixMpx+UN4aq33yBFWkJu9+q1yG3U
	 m+8XJKv3joj3k2FoxKFQPaHKFbGdeosV6etXEShzWEzWRTA/m+bsVy3rJ0FcYs6XmE
	 UNCMcK7JPnwAaL7CDbIZk9Yo8366KWNtKzT9o8h7uD6iCXf4Nzaj0EcaysKQQ0XACK
	 kVmj5AOTdpQ8ArgwGuboiDh4l53mDV8RU8KMAkAEkNryD41etCTEpcLsbs6AGg0XWm
	 ELIcZV8fD1MUvKpVTmuhh6uN4W1Qx2LVuxSwwyZ1kYuu5QTXRHfLX+BR+FoyTbeeL9
	 AFeJjjB8TYYUw==
Message-ID: <sashiko-outbox-263995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in
 enable_kprobe() when disarmed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261211154039.55657-4-mhiramat@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org>
 <20261211154039.55657-4-mhiramat@kernel.org>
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
Date: Fri, 11 Dec 2026 16:42:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kprobes: disarm_all_kprobes() holds kprobe_mutex across Tasks
  RCU wait
--

commit b952b77a308db32f25c102a36cd00de94cf85749
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

This commit clears KPROBE_FLAG_DISABLED in enable_kprobe() even when
kprobes_all_disarmed is set, gating only arm_kprobe().  To keep callbacks
from firing after the flag is cleared, disarm_all_kprobes() synchronously
flushes unoptimizing_list and calls synchronize_rcu_tasks() before
releasing kprobe_mutex.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index 6a413a8a322c2..ec975cdfc2f49 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c

[ ... ]

> @@ -3405,6 +3430,18 @@ static int disarm_all_kprobes(void)
>  		}
>  	}
> =20
> +	/*
> +	 * Synchronously unoptimize and disarm any disabled or unused probes
> +	 * still queued on unoptimizing_list, then wait for a Tasks RCU grace
> +	 * period before releasing kprobe_mutex in
> +	 * wait_for_kprobe_optimizer_locked(). This drains all in-flight
> +	 * handlers and tasks preempted inside optprobe detour buffers or
> +	 * optimized_callback() before concurrent enable_kprobe() or
> +	 * register_kprobe() can clear KPROBE_FLAG_DISABLED.
> +	 */
> +	flush_unoptimizing_kprobes();
> +	synchronize_rcu_tasks();

[Severity: Medium]
Can holding kprobe_mutex across synchronize_rcu_tasks() stall module
management and trigger hung-task warnings?

Under PREEMPT_LAZY or with long-running CPU-bound kernel tasks,
synchronize_rcu_tasks() can block for seconds to minutes, which is why
06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and
asynchronous") avoided synchronous Tasks RCU waits under locks.

While kprobe_mutex is held here, kprobes_module_callback() blocks in
TASK_UNINTERRUPTIBLE on every module load or unload, and kprobe_optimizer()
(woken by kick_kprobe_optimizer() in flush_unoptimizing_kprobes()) also
blocks on kprobe_mutex after OPTIMIZE_DELAY, risking hung-task timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154039.5565=
7-1-mhiramat@kernel.org?part=3D3
