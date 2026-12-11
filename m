Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008126;
	b=XihN4iovPH+jnxnVG1qtEzIKO+fhwGYV4P0eyaP3Wolctpp+rL+QUx4anu9lvTVo7Uw+
	 xxDsMec9rqT/gq4qLGvPr7xDcSqIDwY6g/svLVKu7fU+i6b/QpIL8p5rGRt4dlL3+V6OJ
	 yR5mZ7O3WNmzIkGI6Of9n+QTPzJ542o32ZA6kQyEBfu2bGgELwkROmIOy81DqfNue3WAO
	 Ku0wn47ZV4GYmbVZiDpa1QMKjVQGCcTgsvQphK1fklGg1FPKOIPELpJ0tVOCEfNRujXcE
	 aWU4tcp8DKyDsu75knPPikt//4P8XOh9xtlYZoFybyUGTGSnrqeQtOrDpu3kXd+cjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bu3ioZPUjdAzqShVQFo9yuSxiqjWx/ky2tZ/InbhcOw=;
	b=C3M+FvxF+rK2535h0JLPD63aFOu5ewxzkra75U1s1ruhT4c6X5+4QhYQ/ltyEAdcOYss
	 l1J0BliIAhSvxWacqcaAUJVR5FCIq/ANxdoa+/EOKID674mBrbxaPxPkQyOykdFszI0Fx
	 jzswZtvCxfn5nWoSISixC/a1KEI03MwKLT0ofR+EasMY7/xQ8zVpftg5pnA8JYg7bDn5B
	 24l1R/ltH08WtDAAR4awuQ5CdIZ+SK3Wxlk/Tos4JMfrW7IC6RPB65nwCbogyh4lHK3uL
	 SrgvbeuxrIgt6ZIAATMXKAL4Qn+1KzuI/Hf5/BuSWhqP54TWQkgWseT3YaRZMO48SLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHBzLQWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3F1606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHBzLQWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE8E1F01563;
	Fri, 11 Dec 2026 16:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008125;
	bh=Bu3ioZPUjdAzqShVQFo9yuSxiqjWx/ky2tZ/InbhcOw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PHBzLQWxT+i6fzX/4E/F+WG7mYCkI4KE4wO49yP5awbgQR9cfa19KFanfnHVSt5FI
	 NyDDfEt7RZGpDn2scLm34drMo8YGZdK6SOZiZkxvji6/Ju+mbPm5/5j29Ew4m6ZLgx
	 cI8gkAjbYwY4HjVtHerqePhGUzEdOQizwBkDQXXvu+3DxGUK5LZWlx9gNMryU1Y9BA
	 qdnObxjG7GsPt7lTGX0PGFPj53FXzJMc2/BYBfM0YBlMlNSc8rKWbyVDAU/9lTjgfo
	 NRWf4MOqcevbtTqIAMhZnyEL1pr7iwT2UwYr6oSwRj2mFZaCsfjK4zgv1WPBgFSU4w
	 RRqXEUwHOeWAA==
Message-ID: <sashiko-outbox-264022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] kprobes: Track optprobe queue state in struct
 optimized_kprobe
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261211154039.55657-5-mhiramat@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org>
 <20261211154039.55657-5-mhiramat@kernel.org>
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
Date: Fri, 11 Dec 2026 16:55:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kprobes: arch_optimize_kprobes() leaves op->queue_state stale on
  dequeue
--

commit 0143d0502ecfc3e87712fa1039db5e9a39e028d3
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Track optprobe queue state in struct optimized_kprobe

This commit adds an optprobe_queue_state field to struct optimized_kprobe a=
nd
updates it via queue helpers so optprobe_queued_*() checks run in O(1) inst=
ead
of scanning every generation's lists.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index ec975cdfc2f49..1da68784f99a1 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c

[ ... ]

> @@ -1014,7 +1012,8 @@ static void optimize_kprobe(struct kprobe *p)
>  	if (WARN_ON_ONCE(!list_empty(&op->list)))
>  		return;
> =20
> -	list_add(&op->list, &optprobe_gens[optprobe_cur_gen].optimizing_list);
> +	optprobe_queue_add(op, &optprobe_gens[optprobe_cur_gen].optimizing_list,
> +			   OPTPROBE_QUEUE_OPT);
>  	kick_kprobe_optimizer();
>  }

[Severity: Low]
Does arch_optimize_kprobes() leave op->queue_state stuck at OPTPROBE_QUEUE_=
OPT
after draining gen->optimizing_list?

When optprobe_finalize_generation() calls arch_optimize_kprobes(), the x86,
arm, and powerpc implementations dequeue probes with list_del_init(&op->lis=
t)
without resetting op->queue_state to OPTPROBE_QUEUE_NONE.  Every active
jump-optimized kprobe then stays in OPTPROBE_QUEUE_OPT while off all lists.

This does not break current callers because optprobe_queued_*() checks
!list_empty(&op->list) and never tests OPTPROBE_QUEUE_OPT, but it violates
the queue_state invariant and creates a trap for future callers or crash-du=
mp
inspection.

Exposing optprobe_queue_del() in include/linux/kprobes.h for
arch_optimize_kprobes() (or resetting op->queue_state in
optprobe_finalize_generation()) would keep op->queue_state in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211154039.5565=
7-1-mhiramat@kernel.org?part=3D4
