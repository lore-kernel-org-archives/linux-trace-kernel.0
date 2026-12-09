Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832685;
	b=DEKefVV5T8yc16jIVPEaKBG5ZhdeMcxAek5vFovp08y4ohnYe6xFv99yhQeqJbmfoLGs
	 UfBdOD8ZYn6EU3fBz1DWMpdBA4BD1Glo9+T67d2V42RlNW/znIt1MMP00nZfXUWSuaO5k
	 5kXfNLbiwdhWGr5wLUKb76qZCBzt93rPyUVcnijT/7PkQQC8lDXOJtDhhbVOPFc7HEE9D
	 kWxj+J5f8YwBiwWHQ+sPMP0RFQG6jLIx2pGjw3cEyiZcH8bjMfaWk4VYLFVluiQzpLpQ+
	 cmDBEltQYX3Hb0vdckcrgRL+4snqi7ZcTjrKSJSdwLIt7kup7+Zay8q9sM4aFqpYuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ff4ZEbV58iFPpIGyvGJ96s27mboEx7u9z1BLlXT8i0k=;
	b=T5RkZqSp6n4ia+wkDyBOLqxAClj4197h9JAcmkU0ZOZUsMbn7JmFxUaxjWkPX3BjnWrp
	 S6nJ1cjKGG/gTJet3ivMRQT1lCgqhb5PxAzvEWCcF4uuVuRq8U0tWdJfdkcYl2Z1s9WXK
	 Mp1Q6OJkDskOoEoNEuGNw20CpQpQDGpmHF4gQSDJZOKR2aVsTMBjDRW3Xu/o30v8j21ej
	 SRah1mH9ib9JXht6oIElLqqbqZCq5D5acLjotCvIxJ0q8AARrQgxJXRKse3PtxsJMgjr1
	 Vn/snE7uP6YU8LONPNwwT7YwyAOi38GNvfoT/euw3zLXZNkGusvl0Xv0X3Cq1O6VKpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EL3NiI1o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E8D606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EL3NiI1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CCF71F00A11;
	Wed,  9 Dec 2026 16:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832684;
	bh=ff4ZEbV58iFPpIGyvGJ96s27mboEx7u9z1BLlXT8i0k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EL3NiI1oJyFbWmhjIe7TdpVgVTp2PoKJxw3I3QXH2GA8MQSFz92lxNJd0X2e81zva
	 qVvYPMI+ycPC83DQU6hBc2SMxqg6MKGeUAgpOx87BkvJZEe4RJ7Mt84UPaLoXWbe13
	 elQbCjs4N7GgFhHJy0holN9tNEejvCN4Wi5vzZlDKD1/VjCj5y3Pvmu88yfkjnW77D
	 TSCnzwnNp0BkfvxDpVeu+FkiufbIc0YjuET0f4zRmnl6NYXQIVmecBIoTpZQ4bupP6
	 PQAcJEjEVG8BAthXNAPJLxoE56aNyrI3bdQYHRa/hgaICQQz7rnQwdZuoHl0mI2eh7
	 dQF33AqNr+pwg==
Message-ID: <sashiko-outbox-259149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] kprobes: Fix reuse_unused_kprobe() and
 unoptimization when disarmed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209133028.65491-3-mhiramat@kernel.org>
References: <20261209133028.65491-1-mhiramat@kernel.org>
 <20261209133028.65491-3-mhiramat@kernel.org>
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
Date: Wed, 09 Dec 2026 16:11:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kprobes: unoptimize paths disarm arch_trampoline_kprobe()
  when disarmed
- [Medium] kprobes: reuse_unused_kprobe() leaves jump live for disabled
  post_handler
--

commit 6218f60451d1bebe510caf53a78c440f8440650b
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed

This commit checks kprobes_all_disarmed during unoptimization so
globally disarmed optprobes do not leave armed breakpoints, and updates
reuse_unused_kprobe() to handle globally disarmed probes, disabled new
probes, and post_handler probes.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index 722ea604165ce..e1d5cdee84be0 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c
> @@ -633,11 +633,12 @@ static void do_unoptimize_kprobes(struct list_head =
*unopt_list,
>  		/* Switching from detour code to origin */
>  		op->kp.flags &=3D ~KPROBE_FLAG_OPTIMIZED;
>  		/*
> -		 * Disarm probes if marked disabled and not gone. Unhashed probes
> -		 * were disarmed before they were unhashed.
> +		 * Disarm probes if marked disabled (or globally disarmed) and
> +		 * not gone. Unhashed probes were disarmed before they were
> +		 * unhashed.
>  		 */
> -		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
> -		    !hlist_unhashed(&op->kp.hlist))
> +		if ((kprobe_disabled(&op->kp) || kprobes_all_disarmed) &&
> +		    !kprobe_gone(&op->kp) && !hlist_unhashed(&op->kp.hlist))
>  			arch_disarm_kprobe(&op->kp);

[Severity: Medium]
Can this disarm a trampoline kprobe when kprobes_all_disarmed is set?

On PowerPC, arch_rethook_trampoline is jump-optimized (can_optimize() in
arch/powerpc/kernel/optprobes.c allows it) and disarm_all_kprobes() skips
it because arch_trampoline_kprobe() returns 1.

If unoptimize_all_kprobes() queues that probe on unoptimizing_list and
drops kprobe_mutex in wait_for_kprobe_optimizer_locked(), a concurrent
disarm_all_kprobes() sets kprobes_all_disarmed and do_unoptimize_kprobes()
then calls arch_disarm_kprobe() on arch_rethook_trampoline.

Disarming arch_rethook_trampoline restores the original nop; blr
instructions, so any in-flight kretprobe or rethook returning there
branches back to itself in an infinite loop.  unoptimize_kprobe() has the
same check on its force path.

Guarding kprobes_all_disarmed with !arch_trampoline_kprobe(&op->kp) in both
do_unoptimize_kprobes() and unoptimize_kprobe() should prevent this.

[ ... ]

> @@ -1095,13 +1110,51 @@ static int reuse_unused_kprobe(struct kprobe *ap)

[ ... ]

> +	/*
> +	 * If only the new probe is disabled, leave ap disabled on
> +	 * unoptimizing_list so a subsequent enable_kprobe() can reuse the jump
> +	 * without synchronous IPIs, while do_unoptimize_kprobes() will disarm
> +	 * it if it remains disabled.
> +	 */
> +	if (kprobe_disabled(p))
> +		return 0;

[Severity: Medium]
What happens if the disabled probe p also has a post_handler?

Returning early here leaves ap unused on unoptimizing_list with a live
relative jump.  register_aggr_kprobe() then sets ap->post_handler and calls
add_new_kprobe(ap, p), which skips unoptimize_kprobe(ap, true) because
kprobe_unused(ap) is still true.

If enable_kprobe(p) runs before the optimizer drains unoptimizing_list, it
clears KPROBE_FLAG_DISABLED on p and ap before arm_kprobe(ap) acquires
cpus_read_lock() and text_mutex to replace the jump with a breakpoint:

CPU0                                CPU1
enable_kprobe(p)
  p->flags &=3D ~KPROBE_FLAG_DISABLED
  ap->flags &=3D ~KPROBE_FLAG_DISABLED
  arm_kprobe(ap)
    cpus_read_lock()
                                    <hits ap->addr relative jump>
                                    optimized_callback()
                                      opt_pre_handler()
                                        p->pre_handler()
                                        <skips post_handler>
    text_mutex -> arch_unoptimize_kprobe()

During that window, CPUs taking the live jump run p->pre_handler() without
invoking p->post_handler().  Since a post_handler probe cannot reuse the
jump on enable_kprobe(), should this forcibly unoptimize and disarm ap and
move it to cooling_list when p->post_handler is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209133028.6549=
1-1-mhiramat@kernel.org?part=3D2
