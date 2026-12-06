Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560807;
	b=veNVSCe67Gy5NHbZq5fmMc7EcZyok9de6V3sKHgCpC/vHGJotryubn2pLe+MX+fz1vgj
	 N6hCuW5Xo/FSbPQRLtLx1fnwrY0wI/aB/c1HBVQeIXTHl62T9EreaPHyYOgAS5Coi8/ru
	 CG0G1TudSZa9scV4QPRjK6gU9Bxmt+/zknpBRDmOdKhRODsy12Eb4IwJl7IcBey9TACE2
	 FFWCQdgPgBIcJKWRNTpsG+O5d+3T2EuSq3vxprn2sUiiS7ZHYk7ced0ObXExV0ekadAej
	 fKkrgjTzZjvfQ+fWQQ4cJyp6i4H2g3VnnJR04GYAFDISyh3PtAhEIubzbfU/uoCn3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IPqAV8/ueOC9P2nl3FoTrk0KVwvmcIBP+GGO7OHAVQE=;
	b=ZaoXuqQaNZmmaNfawyrOjYgxMWM1+ugv+pSRMLP5qFLjk8OYC1msyCHiEuKc2EerpP8F
	 K+daDeVWrBtnsaTrn3jdSjllP/3Z0xWxVviWl8KnZJ89gmGIAQmz2Hm6p6d+78k4h5zN8
	 l39cPz3n3RYjgmU7ftKG8gzRkJEpy+c7naN8goW+B9R68944caToG6bZtSefHn+lfw4gr
	 Ltj/r+cBKxTktf/nqN7nQouyviVvizSac/bbcldAl8BXSmXiFqN44K4kKmszchy5GiTru
	 NW2co9nhirXpsapwmwRRauKsy53mUPntpxcjsv0bjTEhOIaNNhWQwd81p1Y2SWzZCjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pj0Z/mGv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480F8606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pj0Z/mGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0601F00A07;
	Sun,  6 Dec 2026 12:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560806;
	bh=IPqAV8/ueOC9P2nl3FoTrk0KVwvmcIBP+GGO7OHAVQE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pj0Z/mGvJJ+Oww++ATAjkYHBB/FdUkUf06BPU+eR2EW7ik363aebGw2mJsMuxVl64
	 Wj7O6yoVGD+ImUez3FCm1GwC7qgpshsUMO70bpxOwKSi8SiyCezSUZM/8lDToBp89S
	 H0RSNnH7JQRIzEJbewZmyN3/N+N0IYGY6ABIrlmz+EMQOjz19r6E1qndTBDiuzvh7v
	 fwjelIXruMF44iYG0ClwH/nlT9wCCmyyJzIBWfO6pzZrj5yfdm+HgtZxMwBQ8AzGKF
	 M/lnHags27gqRlCOiWV2Wbh+L5IBYUMcRp3QBucI4Cj0oStVTYMXiZVVovIeLbulT/
	 OP+iC4zCn9SpQ==
Message-ID: <sashiko-outbox-252417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] tracing: Roll back soft-mode and trigger-mode refs
 on register failure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261206115150.61594-4-mhiramat@kernel.org>
References: <20261206115150.61594-1-mhiramat@kernel.org>
 <20261206115150.61594-4-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:40:06 +0000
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
- [Medium] tracing: trace_buffered_event_enable() before reg() causes
  IPIs on failure
--

commit 72afe8e498650764992e3b93fcd22a04cecb9540
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing: Roll back soft-mode and trigger-mode refs on register failure

This commit rolls back soft-mode and trigger-mode state when event
registration fails in __ftrace_event_enable_disable() and
trace_event_trigger_enable_disable(), and updates the histogram trigger
failure path so it cleans up without double-decrementing tm_ref.

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index f33fd00d26044..dbe10b26d5bca 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -922,6 +922,12 @@ static int __ftrace_event_enable_disable(struct trac=
e_event_file *file,
>  						  &file->flags);
>  					tracing_stop_tgid_record();
>  				}
> +				if (soft_disable) {
> +					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
> +						  &file->flags);
> +					trace_buffered_event_disable();
> +					atomic_dec(&file->sm_ref);
> +				}
>  				pr_info("event trace: Could not enable event "
>  					"%s\n", trace_event_name(call));
>  				break;

[Severity: Medium]
Can trace_buffered_event_enable() be deferred until after call->class->reg()
succeeds, instead of rolling it back here with trace_buffered_event_disable=
()?

When trace_buffered_event_ref transitions 0 -> 1 -> 0 on a failed soft-mode
registration, this allocates a page per possible CPU and immediately tears
them down with two synchronous all-CPU IPIs and two synchronize_rcu() waits
while holding event_mutex.

During bulk enablement such as __ftrace_set_clr_event_nolock() ->
enable_trace_eprobe() -> enable_eprobe(), that cycle repeats for every
failing event, interrupting online CPUs and stalling concurrent tracing
operations.

Since trace_event_buffer_lock_reserve() checks trace_buffered_event and fal=
ls
back to __trace_buffer_lock_reserve() when it is NULL, enabling the buffered
event after the registration block avoids both the per-CPU page churn and t=
he
IPI/RCU teardown on failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206115150.6159=
4-1-mhiramat@kernel.org?part=3D3
