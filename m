Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141150;
	b=XmUc3yFdii8soJVH9YLejvZ8BKAmSP3PbudbRLK+UiITeEDW58BuyBM/KDckDQQZPW8l
	 D2LFS879zWDTlBpTXsXkt6kIr1doVdcRub9KubPonPamQYHFTUt29exWFExXvyYCDBIam
	 ELVzwMMOgVP8mYAWApNlsz0vtKDSq7gR+U9Icd8897hl8wwcx0Lj7NDpmsZNnGCdZxW3d
	 Y6cxQPtQgStBZ0WE9YiNg5pFlLNSu0fFxo4MUB0V1N7ybaDKtZX8dADQrWHuL98JKxKeq
	 ezp4RT8atslu+aBCPX5sb5P5OlM6XNqWhr0oBeNnPm6SuGDhgu3dyoQXb/ziVLa+BqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=INYBvB+o8F9W11JLGW+MIt+t8ZC/JAJ/mohLJLcvTvc=;
	b=NcnhGFc3W/JmVD0eop/frxyh9SNhJsepXMF1nk2YkV27E42RiOH1iHFzXq9PD/VMvBlO
	 OxzVyA/jAEE4WFsCkvmQ0QzXFc0Cchw0rT5+kgZGKbPDg4JfjlXNRuF+DqQv4jAK88DX0
	 O88bY/ymFPD7Bvv7vmhYA+sSQRCN/PwewA6G79iGyqVJXGuVbPFnRS9O8IjvSpip0lVYF
	 be0doGQ/DoNlt2mpJoAl1mUczdIbiPtuyleUoIN8RK4S9IcpAKRVSZpU+VDslcNmsoq8N
	 /kFp0i3hTOizA9uDOB64URDLvR+/ltwXPVkVUxJkBpKOqVqO58M1rd/ZhkxEEv+LT4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQauEiOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D96F606A31A;
	Tue,  1 Dec 2026 16:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQauEiOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B7761F00893;
	Tue,  1 Dec 2026 16:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141149;
	bh=INYBvB+o8F9W11JLGW+MIt+t8ZC/JAJ/mohLJLcvTvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jQauEiOD/giBhRX7nwuRGTKImYhyMtymAyi0D+vCB2Az4QAzCkAB+/CPls7f+2dMD
	 zao2iK+GKiV7RnX48D44ytdcxkOnmWLw/5El9bADoVqnVIjgIG4lcXLpiU5UZL4D1G
	 rmuySTsYla2Drn0iO5v4yZcvSoOB+JOVby/CTv6mHdZQWZWnsXaQT89ki+a1qeoysm
	 ovTndsTOSfZXBW5XUf/qhiWWfKUwFqGi1euSxZsU3DbeI63mu7mifOLF947ZZrVQyw
	 Qn+inB3Mt/xBPMt3J16ymFlql6/g7VjpP/lRav2WUuMW+viAwhwJeERrHjPEekCQ7z
	 558eJrfkjy+2w==
Message-ID: <sashiko-outbox-243640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 3/5] bpf: Check program recursion per task
 via bpf_ctx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mike Bazov" <mikeba@sentinelone.com>, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261201-bpf-preempt-v2-r2-v5-3-a6bb30daae35@sentinelone.com>
References: <20261201-bpf-preempt-v2-r2-v5-0-a6bb30daae35@sentinelone.com>
 <20261201-bpf-preempt-v2-r2-v5-3-a6bb30daae35@sentinelone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 16:05:49 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: per-CPU private stack corruption in tail-called struct_ops
  progs
--

commit 2791d0c4355e1253047a56e8095c3bf4c6c3cf5f
Author: Mike Bazov <mikeba@sentinelone.com>

bpf: Check program recursion per task via bpf_ctx

This commit replaces per-CPU, per-program recursion counters with per-task
recursion tracking through current->bpf_ctx, while disabling preemption for
non-sleepable programs with prog->percpu_state set.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index dd35abb37a236..2e3be7c112213 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -5434,7 +5434,8 @@ static enum priv_stack_mode bpf_enable_priv_stack(s=
truct bpf_prog *prog)
>  	 * program attached to both a syscall and a regular tracepoint. They al=
ways
>  	 * use the task's kernel stack. Kprobe multi, kprobe session and perf_e=
vent
>  	 * programs are serialized per CPU by bpf_prog_active, and struct_ops
> -	 * programs that request a private stack keep per-CPU recursion protect=
ion.
> +	 * programs that get a private stack run with preemption disabled, see
> +	 * bpf_prog_enter_run_ctx(). A sleepable one can't, so it gets none.
>  	 */
>  	switch (prog->type) {
>  	case BPF_PROG_TYPE_KPROBE:
> @@ -5450,7 +5451,7 @@ static enum priv_stack_mode bpf_enable_priv_stack(s=
truct bpf_prog *prog)
>  	case BPF_PROG_TYPE_PERF_EVENT:
>  		return PRIV_STACK_ADAPTIVE;
>  	case BPF_PROG_TYPE_STRUCT_OPS:
> -		if (prog->aux->priv_stack_requested)
> +		if (prog->aux->priv_stack_requested && !prog->sleepable)
>  			return PRIV_STACK_ADAPTIVE;
>  		fallthrough;
>  	default:

[Severity: High]
Can a tail-called struct_ops program run on its per-CPU private stack
without preemption disabled or recursion tracking, allowing two runs on
the same CPU to overwrite prog->aux->priv_stack_ptr?

When an entry struct_ops program calls bpf_tail_call,
check_max_stack_depth() disables its private stack (jits_use_priv_stack =3D
false) while check_helper_call() sets prog->percpu_state =3D true.  However,
bpf_trampoline_enter() checks bpf_prog_check_recur(), which for
BPF_PROG_TYPE_STRUCT_OPS only tests prog->aux->jits_use_priv_stack:

include/linux/bpf_verifier.h:bpf_prog_check_recur() {
    ...
	case BPF_PROG_TYPE_STRUCT_OPS:
		return prog->aux->jits_use_priv_stack;
    ...
}

As a result, the entry program uses __bpf_prog_enter() instead of
__bpf_prog_enter_recur(), calling bpf_set_run_ctx() rather than
bpf_prog_enter_run_ctx().  If it tail-calls a second struct_ops program
that has no tail calls of its own and was allocated a per-CPU private
stack, the target executes on prog->aux->priv_stack_ptr with preemption
enabled and with run_ctx.prog left NULL (and even under
__bpf_prog_enter_recur(), run_ctx.prog records only the entry program, not
the tail-call target).  Preemption or nested re-entry on the same CPU can
then enter the target program a second time and corrupt its active private
stack.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-bpf-preemp=
t-v2-r2-v5-0-a6bb30daae35@sentinelone.com?part=3D3
