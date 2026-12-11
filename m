Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005128;
	b=L9pR7T3OE2k85SCMYo/GlwlfiEHCpgqjmHH5pR3FsZ1A4WPniYOmFvtQPNXBq5LoqDxl
	 mZU637JtmG4sOUcgcXGg+0sd0j3Snbf2ig2QsjhGc8VT20IXU8Q8uA20BV2LvtHgNmU1W
	 MV93xF9b0k1M139cUq8FqSImZvcStt5FR/c8xjZqq+Y9bb8OBewdLSq+2oal5jS4M6y3m
	 lTRe+3NJEF8RgpXCavT25j+WFgtz4EcHw7cpPh9pC04iVGq4dzqa4C3rvSr1h5lQujJMi
	 A9senFr1NPkl+Q/MgdrcrcPxS6Ih2dEw2jglDZzEm6UIQe2HaNHmMYg+7xdjuGIQHog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qm1cem0b6dhjPwm2g94rXXHW2xuIdHfOB2GzuC1hwPY=;
	b=BSt7jI2fWFYqtG6NdggGvU3gn6PWjA1adaDdJ8Tp9z3rZBL3I1y/TFaEYOykWQv6+oUB
	 KsDDywU2BOVOoYZq4lZJyBVR2cQrybayG22/5EJhETk/Dj1KBwnE7ebHLk72QZDg7x+AI
	 0gHfcy5VPVijX5B1gCfgpazTZysnDROVy/JLk49VKKbTAa5JZ2QcjsknY5TdiOB3DCpHb
	 3UVEjOLNKml3rDUYNgDQiiH8ALWQKr+2ggpylR3MBSf6UpfrqVBhQ1ladlCVpApeGNDb6
	 QCKSyG5SX06Z81ia7YNWWcNh+HAhNYJ4kcXzTB5NB4v1qV/blWNlAGF+l+N1VC6IhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g02O2I0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743B4606A325
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g02O2I0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DDC21F01564;
	Fri, 11 Dec 2026 16:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005128;
	bh=qm1cem0b6dhjPwm2g94rXXHW2xuIdHfOB2GzuC1hwPY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=g02O2I0csUt2AVP6Aj0FNtVfegiLCcVo6EEijT9+5aMKxnFj0/BAPT614h7am/Q4j
	 Vhs0IsNgzSj/bGvfKhVJvMhvE8GsaMl1i2YcV3+FIT/gKlpjo+33Atjrfjl443y1ez
	 cW1OKGezB73Pmiwt0+NVivnoy8mLaHSYBRVDyM3Ncmq9m8FJ822Dnchg0DhMxZv5fZ
	 49NvLzknstGojNBXxSUKBtWOobcLa1S0BqWA5LYul8lqm4OiXGCu5D5ILbMc210u94
	 U9E/SPvuv/u/K28ipaIiShfZR+PGEPZPtCbgNh3IiZBQSAgv+XBprF0JQ7C6pzPHYs
	 AHZNC1AIg36Zg==
Message-ID: <sashiko-outbox-263904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] kprobes: Cool optprobe when dequeuing from
 optimizing_list
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261211154039.55657-2-mhiramat@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org>
 <20261211154039.55657-2-mhiramat@kernel.org>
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
Date: Fri, 11 Dec 2026 16:05:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kprobes: Fixes tag cites 6274de4984a6 instead of a30b85df7d59
--

commit 13d59e756f5d32313676630a9a03d5bb7894b150
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> kprobes: Cool optprobe when dequeuing from optimizing_list
>
> On x86, setup_detour_execution() redirects INT3 hits to op->optinsn.insn
> as soon as KPROBE_FLAG_OPTIMIZED is set in optimize_kprobe(), before
> arch_optimize_kprobes() patches the jump. A task can therefore be
> preempted inside op->optinsn.insn while the probe is still on
> optimizing_list.
>
> However, unoptimize_kprobe() dequeues an optprobe from optimizing_list
> directly with list_del_init(&op->list). If the last child kprobe is then
> unregistered, kprobe_disarmed() becomes true and
> __unregister_kprobe_bottom() can free op->optinsn.insn after only
> synchronize_rcu(), causing a use-after-free when the preempted task
> resumes.
>
> Move the probe to cur->cooling_list instead so it waits for a Tasks RCU
> grace period, and promote already-unused cooling_list entries to
> freeing_list in optprobe_dispatch_generation() to reclaim them in a
> single grace period.
>
> Fixes: 6274de4984a6 ("kprobes: Support delayed unoptimizing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[Severity: Low]
Should the Fixes tag cite a30b85df7d59 ("kprobes: Use synchronize_rcu_tasks=
()
for optprobe with CONFIG_PREEMPT=3Dy") instead of 6274de4984a6 ("kprobes:
Support delayed unoptimizing")?

At 6274de4984a6 ("kprobes: Support delayed unoptimizing"), CONFIG_OPTPROBES
depended on !PREEMPT, so tasks could not be preempted in op->optinsn.insn
and synchronize_sched() was sufficient.

Preemption in op->optinsn.insn and the need for a Tasks RCU grace period
before freeing optinsn slots were introduced by a30b85df7d59 ("kprobes: Use
synchronize_rcu_tasks() for optprobe with CONFIG_PREEMPT=3Dy"), which left
unoptimize_kprobe() dequeuing directly from optimizing_list.

  Fixes: a30b85df7d59 ("kprobes: Use synchronize_rcu_tasks() for optprobe w=
ith CONFIG_PREEMPT=3Dy")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154039.5565=
7-1-mhiramat@kernel.org?part=3D1
