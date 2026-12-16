Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439983;
	b=DygXcRmbcqRFEWe8wqiCi7r0A1bCAWeDswZpWDmPcoOfxRhPAJOoSAx5uSHybDPqMOgJ
	 eqdMX7bUdOd0+UZoBDCDcw+JOMVDfXD2LQYrv9lvm0kjjijP+Cj1OCLhc6ZxQtdjxtRyV
	 eQ6GPjxydlt9yffZlXQQPmnZVjC0DN9cE5mLXmXTPla7raKVfCuaovLBBt+EHbToC+AWR
	 F6sWup60/p4TX7TNMAucuxHcmkWYIKpEVxt+mXWLR74Raqx9VzdF+n5GJRqal7loGChX2
	 LV/0HjVvveJkAQR7pLPXQcK7OcbYbHetw7OgZ9cPGNqUt7eZ89DOnh6smJ6AAZG1AFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I6UdA7DjJgV4R838FSZouf9ECmkv5JsxGxICBwjR14k=;
	b=euUYCqem6YEwcn8v6eaiSVxfoUk5G4JtT1RS+BF+CU2O9fsFV4QsqDJiASNXfD62blMg
	 Q1UM0s1xWJ3t12X85aOiJloOjEP3Ni3+jrcjM+7ynRWYJ2pJNdFLrNcDCmP4d2ou7FqiO
	 nfjdmlntC/MK21BEGh6vWUpHFWzAg9h143gz/1F93TO2OZOq3EaTZTAY8Dhx7Abk8L3oC
	 hoEmsgCG9F4fOvfk8PtO8Y7bTxsHJp03PjZ3Fr27xzJspw0DVQ6RCciwLikwA9sUzOL0b
	 Nk2JM/+U9UhvMXnjIzjhjiGwUOO4WSA7mVASPiQrMP+XN/tW9i5OP1mduxvIUfQ66WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdPE+ISy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AFA606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdPE+ISy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4011F00936;
	Wed, 16 Dec 2026 16:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439982;
	bh=I6UdA7DjJgV4R838FSZouf9ECmkv5JsxGxICBwjR14k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cdPE+ISy7RIen1XWCoDqFidimjfgf7ZjZhUFuIMhjJrd5b/BNJk3OJoVQvh6DHPn1
	 HGm/97kT7peR3+S7CClu8GB/hGQehK51a6FIPfQU3jCF4H07j97KJmV59CBS30FP/z
	 Njw6WoB0W0WAYizZpkvKr5b6c/VeVyDU8uf0zlOIkwTp4gTSCTHq/mE28rwTDZgIQr
	 /vTePZGcy71tJD72xY3EcwzM6LTA8qdVR8IAWB2pAM9IfPJh6McA2kAYCgC0hcSbn2
	 pmA2QFmLKDByzHZKysf7bksr4ETjwqxSyvami9LTVPzU7/MiiVs6gltp9EqSy+UUnw
	 bKLFkDXJjkW5Q==
Message-ID: <sashiko-outbox-273538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/6] tracing/hist: Do not call
 event_trigger_unregister() on hist_trigger_enable() failure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216144524.46878-6-mhiramat@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
 <20261216144524.46878-6-mhiramat@kernel.org>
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
Date: Wed, 16 Dec 2026 16:53:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing/hist: split out_unreg patch breaks bisectability and
  stable backports
- [Low] tracing/hist: inaccurate Fixes trailer citing 92383cef6679
--

commit 1b115bf973f3956a3abc88004fb037cf3d75585a
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> tracing/hist: Do not call event_trigger_unregister() on hist_trigger_enab=
le() failure
>
> Commit 92383cef6679 ("tracing: Undo the registration when enabling the
> histogram trigger fails") made event_hist_trigger_parse() call
> event_trigger_unregister() when hist_trigger_enable() fails, which in
> turn calls trace_event_trigger_enable_disable(file, 0) to compensate for
> the tm_ref and sm_ref leaks on registration failure.
>
> Now that trace_event_trigger_enable_disable() rolls back file->tm_ref
> and file->sm_ref itself on failure, calling event_trigger_unregister()
> from event_hist_trigger_parse() double-decrements and underflows both
> refcounts and can trigger an unmatched trace_buffered_event_disable().
> In addition, hist_trigger_enable() currently masks the real registration
> error with -1 (-EPERM).
>
> Unlink the trigger and update the cond flag directly in
> hist_trigger_enable() on failure, propagate the real error code, and
> release filter buffering and trigger_data at out_unreg instead of calling
> event_trigger_unregister().
>
> Fixes: 92383cef6679 ("tracing: Undo the registration when enabling the hi=
stogram trigger fails")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[Severity: Low]
Is the Fixes tag accurate here?

Commit 92383cef6679 ("tracing: Undo the registration when enabling the
histogram trigger fails") did not introduce the refcount underflow; it
called event_trigger_unregister() to pair leaks that existed before the
earlier rollback patches in this series.

The -1 (-EPERM) error masking in hist_trigger_enable() came from
067fe038e70f ("tracing: Add variable reference handling to hist
triggers").  For the error-code propagation fix, should this cite:

  Fixes: 067fe038e70f ("tracing: Add variable reference handling to hist tr=
iggers")

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index 7f5ec9ff19e56..3c018d4cdcfc5 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c

[ ... ]

> @@ -7004,8 +7003,11 @@ static int event_hist_trigger_parse(struct event_c=
ommand *cmd_ops,
> =20
>  	return ret;
>   out_unreg:
> -	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
> -	/* The unregister frees trigger_data, skip out_free */
> +	hist_data =3D trigger_data->private_data;
> +	if (hist_data->enable_timestamps)
> +		tracing_set_filter_buffering(file->tr, false);
> +	if (trigger_data->cmd_ops->free)
> +		trigger_data->cmd_ops->free(trigger_data);
>  	goto out;
>   out_free:
>  	remove_hist_vars(hist_data);

[Severity: Medium]
Does splitting this out_unreg change out of the earlier rollback commits
break bisectability and stable backports?

At commit "tracing: Roll back soft-mode refs on register failure" and
commit "tracing/trigger: Roll back trigger-mode refs on register
failure", event_hist_trigger_parse() still calls
event_trigger_unregister() on hist_trigger_enable() failure.

A failed histogram trigger enable in that window double-decrements and
underflows file->sm_ref and file->tm_ref, and calls
trace_buffered_event_disable() without a matching enable.

Because this patch carries Cc: stable@vger.kernel.org and a Fixes tag,
backporting it without those rollback commits would also reintroduce the
tm_ref, sm_ref, and trace_buffered_event_ref leaks.  Should this change
be folded into the rollback commits instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216144524.4687=
8-1-mhiramat@kernel.org?part=3D5
