Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328631;
	b=KeCvajcSloJ3XNdFPvDvclmiEdyIv5VXbqSygDfOtf6GAYHnMoecYRG4ZZ8pUvOUZUS2
	 DReVWPhbUYEOeqSUFGhbcs1k+ZKfBLKckcxga4pyMM8lPKoULOQeMxhJSulvNxhtYzmO6
	 ZMr0tOXaIjMSJ+BaGawWIKU89H5Hndo8aS7f5dOnsTHXc3lrt25SWJ3hNtr1ZAxjAKGJJ
	 rdPHLu/ss1zZGkgPnI33zf8p4BwFXjhfThvcPWj8DdDKDrnUxiyG7Gv7NjEe6D5m/DWJs
	 p0vR2e1o7fLEf3jr4ac3cZ+1AJk5q0jt28qsbpz6GzDDmq2kZ0yVivB/85jXQnhbz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=znf4f4yF66MWuQ2exNK5hYRLrs93mVaLmlM8vVCju+4=;
	b=kM9vtoJnSYHkRX8JtWnXZq3izWDtk4u08QWC5M1D6ds2qQoe1SV9J2DJLuXzcAXPfrJj
	 baA3fV2G1fLXtH+m2WPL4opUVKpUB/MtJya4/UATchk34QTsilxa5v1CqWl4xS3Rz7nCd
	 FcKYBRASvNMqmmfvdu+4r9yXyERrbdxwg1dObpDeCLsYW5LNtIIx2mLoCs7e8awbKHncf
	 D0Iy6V4y8OvQrpiXqi8Q8fccbKg+L+DUg+dO9qF2U8kkoE7mNqxfHBBCWtGrwoqwMLZys
	 5jfyyEDWILwcq/CJJ4da+WRXWWTG+5BSlJs/dk7nVmcQBRs/PEVos0G4s0o3aVpxexA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKvDR9Xg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0686606A339
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKvDR9Xg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EE8E1F00933;
	Thu,  3 Dec 2026 20:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328630;
	bh=znf4f4yF66MWuQ2exNK5hYRLrs93mVaLmlM8vVCju+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SKvDR9Xg0a15V2TG9C/j9/lxFKCYHsLLziHrWkTGDAUoSaNWqCpv/pCHhJl3Twykx
	 szNyGNLFooK3w9qtAx1zsqrjuf6TftLff6FXTsYxTvmaXOCLQ+SgDkc97keutJeedD
	 s6ssH2jbCrDSenLTSj8f9gi5BM84fAERqs1j1lGaNY+1sW/R29AZF4AiPk5tQeDr18
	 ubznOXDHma3cXBI6fHuYbcGnUPinRdEYPBVlZQ8oeIwwVMiMxfSfVg2ZayXIZfSzV4
	 FU5a5qf92PIkQUcZZN7m4yyeTRYKfF4bNyO9+lqjodY4+XIZ7F9DbKV/7aXCxq7+BP
	 mqbUZCmwj2N4A==
Message-ID: <sashiko-outbox-248595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] tracing: unwind trigger state when event enable
 fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <179632407670.3855722.18244996359414774386@skku.edu>
References: <179632407670.3855722.18244996359414774386@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:10:30 +0000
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
- [High] tracing: unwind soft-mode state in
  __ftrace_event_enable_disable()
--

commit a525e3a4784142c4cf32486246b9686d2dbe57ae
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

tracing: unwind trigger state when event enable fails

This commit unwinds trigger and soft-mode state in
trace_event_trigger_enable_disable() when enabling an event fails, and
updates histogram and eprobe error paths to remove failed triggers without
re-disabling the already unwound state.

> diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_eve=
nts_trigger.c
> index a2487ad7fef85..f6ad7e5caf308 100644
> --- a/kernel/trace/trace_events_trigger.c
> +++ b/kernel/trace/trace_events_trigger.c
> @@ -610,6 +610,13 @@ int trace_event_trigger_enable_disable(struct trace_=
event_file *file,
>  			return ret;
>  		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
>  		ret =3D trace_event_enable_disable(file, 1, 1);
> +		if (ret) {
> +			trace_event_enable_disable(file, 0, 1);
> +			clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
> +			clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
> +			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
> +			atomic_dec(&file->tm_ref);
> +		}
>  	} else {
>  		if (atomic_dec_return(&file->tm_ref) > 0)
>  			return ret;

[Severity: High]
Should the soft-mode and flag cleanup happen inside
__ftrace_event_enable_disable() instead of working around it here?

When call->class->reg(call, TRACE_REG_REGISTER, file) fails,
__ftrace_event_enable_disable() leaves file->sm_ref,
trace_buffered_event_ref, EVENT_FILE_FL_SOFT_DISABLED_BIT, and
EVENT_FILE_FL_RECORDED_{CMD,TGID}_BIT set.

Working around that here reaches into RECORDED_{CMD,TGID}_BIT flags
internal to trace_events.c and leaves direct callers such as
event_enable_trigger_parse() and event_enable_func() leaking file->sm_ref
and trace_buffered_event_ref on enable failure.

Once file->sm_ref is leaked, trace instance removal via
event_trace_del_tracer() skips TRACE_REG_UNREGISTER and frees file while
the callback remains registered, causing a use-after-free.

On non-soft ftrace_event_enable_disable(file, 1) failures, the stale
RECORDED_{CMD,TGID}_BIT flags can also cause an unbalanced decrement and
underflow of sched_cmdline_ref or sched_tgid_ref in
tracing_stop_sched_switch().

Unwinding sm_ref, trace_buffered_event_enable(), and those flags in the
error path of __ftrace_event_enable_disable() fixes all callers and leaves
this function to clear only EVENT_FILE_FL_TRIGGER_MODE_BIT and
file->tm_ref.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179632407670.385572=
2.18244996359414774386@skku.edu?part=3D1
