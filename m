Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687241;
	b=sQ60yOWpksqFw5Y8K/+THPrhq6Xv2scbH5yRZYj88wfbjim4pmHE+HiTEVFufKj9Lmi5
	 CpVjV6m/F8QVjZcfXA3cuCdFrxr2FLmg4K4iXXc+ihsPl7HBjjbnIrkb3syNe9P3fRcQb
	 FAFN4D81YFUQJsbsbOdPYzliQGY+Wbcr7Grxb/H/V2btp40RG6UKFFl4lTa7Y/xUW2EEJ
	 ltWKWLWxt0mPPMf8iKGa2Yy+jwR3iZwitlYkv6iKbQtgj6Hr2PPE0OGScZ7lHQCUbWBpI
	 KT7tPompGCskMopz5IkfXP9DQr9VbL39eml6xnknOdBgwvFnK5IG0MBQRYsRqHg6YaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iyoRQtV63f25vHv05UL8RbjN5pi8eZQFc0p15pYR3u0=;
	b=IYm6cuT03h4N0PL0x4JVwUVaBKS5fd2oH11PWKJ+WqrhuWu542V5vq9WYBh3o5r0S/fm
	 hu2wB7EvzmUq3TllNO+YU8tK+ji+f68ImT2hBFlXDnKIJpCet3jHCeuxM4DTKfQqKWbSl
	 MQTsW2pFx1YGdAIcslJaJMfjn+5IHvGbczn/jdatc09K8ii3PAxZayPJvvRKFew4Sdy23
	 SY/B7YOdtpVRw0F13Cvqm6DixbjI7/thT+woEST3/tn9fYeLpFxgKC7mCuW4JyRNEyibj
	 s0JyeW7OoaMtMn8t2sEUBYzOoPHapDOAXJ1qCpFRRSOshKv5xEDyMJMHzWvRJO7Nggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6CnQAxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B90606A31F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6CnQAxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4601F000DA;
	Thu, 31 Dec 2026 03:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687241;
	bh=iyoRQtV63f25vHv05UL8RbjN5pi8eZQFc0p15pYR3u0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6CnQAxnA6d5qxI+m3jrXxLvt8FGWr46bynlvCvMtPklzPqKL6EAmoH7rp44Kg+yn
	 eoDsEEzFrKC+RqE9g9dSlJSFXfCfGJsx3hxB4DDETwvDUyV3stZEBw6+/6UKcpMeSg
	 qvLgo9fyMbSWzacyPLDrzCQGFdPfnIgvvozGGlGrdDI6pAJ1YtvCsY3dD5Ntzp90rL
	 uzzHsUT0MrM3mFczcSw2yxmoQq9p95NkrmmDk1vba7BmFdaxlbJHVRMobpr51QE5GY
	 Y5yWK18y6tdH7pkXHx6eTxhqT344GH+dZPFBlA8VTOvcigSGLvN40TqDifRx6GlfVZ
	 Iob4EMd2ZdlCA==
Message-ID: <sashiko-outbox-293526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Fix tracer selection for boot-time instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261231031102.515804-1-xqjun0315@gmail.com>
References: <20261231031102.515804-1-xqjun0315@gmail.com>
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
Date: Thu, 31 Dec 2026 03:20:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: dangling tr->dir on trace_array_create_dir() error
  causes UAF
- [Low] tracing: trace_array_create_systems() unwind hits lockdep assert
  at boot
--

commit 4142a42ffafc934612e0afc4a4cf8c9c501f7aaf
Author: Qijun Xie <xqjun0315@gmail.com>

tracing: Fix tracer selection for boot-time instances

This commit populates tr->tracers when creating early boot instances,
defers only tracer option file creation until tracefs is ready, and walks
ftrace_trace_arrays in reverse during register_tracer() so instances
inherit global flags.

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index f7c08effc6685..3244ea7665952 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c

[ ... ]

> @@ -8095,6 +8096,8 @@ static int add_tracer_options(struct trace_array *t=
r, struct tracers *t)
>  	/* Only add tracer options after update_tracer_options finish */
>  	if (!tracer_options_updated)
>  		return 0;
> +	if (!tr->dir && !(tr->flags & TRACE_ARRAY_FL_GLOBAL))
> +		return 0;
> =20
>  	return create_trace_option_files(tr, tracer, flags);
>  }

[Severity: Medium]
Can this !tr->dir guard be bypassed with a dangling tr->dir?

If event_trace_add_tracer() fails for a boot-time instance,
trace_array_create_dir() calls tracefs_remove(tr->dir) without clearing
tr->dir to NULL.  create_trace_instances() then returns early, leaving the
instance on ftrace_trace_arrays with tr->tracers already populated.

tracer_init_tracefs_work_func() immediately calls update_tracer_options(),
which reaches add_tracer_options() -> create_trace_option_files() ->
trace_options_init_dentry() and passes the removed tr->dir to
tracefs_create_dir(), causing a use-after-free.

Clearing tr->dir =3D NULL after tracefs_remove(tr->dir) on the error paths
in trace_array_create_dir() would prevent this.

[ ... ]

> @@ -8767,8 +8770,13 @@ trace_array_create_systems(const char *name, const=
 char *systems,
>  		ret =3D trace_array_create_dir(tr);
>  		if (ret)
>  			goto out_free_tracers;
> -	} else
> +	} else {
> +		/* Bootconfig can select a tracer before tracefs is ready. */
> +		ret =3D __update_tracer(tr);
> +		if (ret)
> +			goto out_free_tracers;
>  		__trace_early_add_events(tr);
> +	}
> =20
>  	list_add(&tr->list, &ftrace_trace_arrays);

[Severity: Low]
Does this error path hit lockdep_assert_held(&trace_types_lock) in
free_tracers()?

During early boot, trace_init() -> enable_instances() calls
trace_array_create_systems() without holding trace_types_lock.  If
__update_tracer() fails (for example with -ENOMEM), jumping to
out_free_tracers calls free_tracers(tr) and triggers a lockdep warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031102.5158=
04-1-xqjun0315@gmail.com?part=3D1
