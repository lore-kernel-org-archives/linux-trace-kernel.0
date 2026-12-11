Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979199;
	b=OW08n1FJCmD7UkzJyT9khhfTvrTdSxnQlySzrViGsPIVA0iNppoZSOLXBVa/OO5abKU2
	 UE0jQuMad0WsrJ6I3CdW3AxhNbFj4d3Qc97pBCmNvdGZWOJV5/dEYoarMJW5F1f0cRl/1
	 YEnLlxNPayDQPGTk0L+caqw37G5kED3wm601A7ZOXy302/ECwwnrHRskqGHg+MAgXj6iA
	 scl362rbBQ0qsEbf8XjpWTwX3Qy0IPxuDmtKKr5CcdSx5bOMJonkXW5gGsv6ic1TWCJCx
	 p5e7xmwNlbOc6KfB2b1I1ni1yamKSsge+KMMkhQuwPqAGsNpmIYnGnL9677sz608/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tmxuSIoxRzpCSoLkrVf9bR8107ddeRs7v+rLznH47ZM=;
	b=wCjL7g3s7yndvnKVXZFzzjiFY61p75Hm4nrQ06p+3fKMTsNqQammCDbE9LkH5JqTpLGd
	 bGJ7VTYEUnUMAd9FFy4ID1b76jh/JW+jFrwlUeD2PeueY+SL0TKjfz/IrnOrLJ6EgGdh+
	 LPe1FrNCKA37sNEhk3as2inBnk/g/rzfZhxAnQlwqfgvMbpbJ40V5D4JZDuf/XZ1479Oo
	 hdITI3sdaIiNRXrvmZ7CI6lhnToF73xVIjxwzRunYC61/ZErAi/elWU2ul7ccDuDOk3DA
	 P/P4cnwiIN4WPSLVofnhkV8JpbUBwKNqB8WoUuxAbfgvZUiv0d4rfycctG1aE+Xb+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgfV4I0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45383606A684
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgfV4I0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B91151F0092B;
	Fri, 11 Dec 2026 08:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979198;
	bh=tmxuSIoxRzpCSoLkrVf9bR8107ddeRs7v+rLznH47ZM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IgfV4I0RoZq2DEt5WrnOSVLf4h5JwUt/dsiKeaL+hqZNL2cSPiPXuY5trOwuqvqUO
	 gyr26ynxPSVjBVNbjmqIoh8AgRmhMlRKSm8hnxEDBGE+dHD+OOc81Q5RdZxmQ3Sc/R
	 Yrxh2KSK80baxSzvJHvv/gMR20Tg+eZp9dm22diT0rMbsYdiJQ92atxq1u9jbnbPPj
	 9ZDK/Aa//PUmJY/9SbMyjVQ1V1CyTIvrVH2D+BDF6WIRqNLbghJTSpIMd5VresSI1F
	 TuPU4ZVNw1SjENzDVOf5DduFUDI1bVr8c3lklv2k4yrrwEyAXZfIRS8v/AGW6CxJKv
	 SLVy1Lc7Ql6ew==
Message-ID: <sashiko-outbox-262927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in
 enable_kprobe() when disarmed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210225710.74479-4-mhiramat@kernel.org>
References: <20261210225710.74479-1-mhiramat@kernel.org>
 <20261210225710.74479-4-mhiramat@kernel.org>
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
Date: Fri, 11 Dec 2026 08:53:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kprobes: opt_pre_handler() can still run when disarmed for
  cooling optprobes
--

commit cd4f8ea82f1b808b5d8d85b301fe07426251cf46
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

This commit clears KPROBE_FLAG_DISABLED on the target probe in
enable_kprobe() even when kprobes_all_disarmed is set, and synchronously
flushes cur->unoptimizing_list in disarm_all_kprobes() before waiting for
the kprobe optimizer.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index 6a413a8a322c2..e3a92a87a6fc2 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c

[ ... ]

> @@ -3405,6 +3430,15 @@ static int disarm_all_kprobes(void)
>  		}
>  	}
> =20
> +	/*
> +	 * Synchronously unoptimize and disarm any disabled or unused probes
> +	 * still queued on unoptimizing_list before releasing kprobe_mutex in
> +	 * wait_for_kprobe_optimizer_locked(), so concurrent enable_kprobe()
> +	 * or register_kprobe() cannot observe a live jump or transient
> +	 * breakpoint while kprobes are globally disarmed.
> +	 */
> +	flush_unoptimizing_kprobes();

[Severity: Medium]
Can opt_pre_handler() still run while kprobes_all_disarmed is true for
optprobes draining on cooling_list?

flush_unoptimizing_kprobes() removes the jump and moves in-use probes to
cur->cooling_list without waiting for Tasks RCU.  On x86 and PowerPC,
optimized_callback() is preemptible up through the kprobe_disabled()
check (and ARM does not check kprobe_disabled() at all).

CPU0                    CPU1                    CPU2
enter op->optinsn.insn
  optimized_callback()
  <preempted>
                        disarm_all_kprobes()
                          flush_unoptimizing_kprobes()
                            do_unoptimize_kprobes()
                            (op -> cooling_list)
                          wait_for_kprobe_optimizer_locked()
                            unlock kprobe_mutex
                                                enable_kprobe(kp)
                                                  lock kprobe_mutex
                                                  clear KPROBE_FLAG_DISABLED
                                                  unlock kprobe_mutex
  kprobe_disabled()
    =3D=3D false
  opt_pre_handler()
    kp->pre_handler()  <-- runs while globally disarmed

wait_for_kprobe_optimizer_locked() drops kprobe_mutex while Tasks RCU
drains CPU0 from op->optinsn.insn, so concurrent enable_kprobe() can
clear KPROBE_FLAG_DISABLED on the aggregator p.  When CPU0 resumes,
opt_pre_handler() invokes the handler while kprobes_all_disarmed is true.

Checking kprobes_all_disarmed in opt_pre_handler() would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210225710.7447=
9-1-mhiramat@kernel.org?part=3D3
