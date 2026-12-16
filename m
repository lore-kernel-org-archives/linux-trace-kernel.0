Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439452;
	b=Dlyji0PPgcf3vUN/oGBk/b39tCVVlhDlPHDcx19vtrFd0iHNfpw3e2msihNuI56zCrOp
	 PcdDa/r7pkpjmdRSxRwJiKvhTSGjMt1OKOz9DX8lHLQSxrIwFNUKM0ZGELWNLP6AV56iG
	 4GA/2T0zIZl5c6qyAqOa3ilUWds1X03gIrJyaCTvB6l73KuXVcBls8Il+fLrJ1wj/CJ4U
	 Qkm5bo6w01H/Mz3nYwzSOpmAduz1nUKU3BTad0MrHsIp/eO3vOd1AC6OYS8BNHnpDZyPV
	 B8cys4ebekrGt+DU5v5bqePSALtWsRyfiT+X8gp/A0hNNfSA5qwpSC8Z4uEZ/6DhiSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oZLt0VbJqOkPGw+u1CmE1NOZiEzvqrtQe9Crh1tBxFY=;
	b=GDmLj7WEFO8A/bHPo0w5lOZpctPnAgeoQep3DvV5g0Nang3Tt5EUV1Bjq6CB3jqdxNC0
	 2faYPcy4bqXlD2tkfNh6Nh6qLJYUyricWfNRXM5BAIjw93u/30sZWLWXSxiwfTAxDsgvO
	 eMtEz+igbqEe54Rdi/6UrZCuynPv6o6qknTI8l5Wf2Fv1NCEthwtRs8m3EcLVZL66b6FZ
	 QL4Yx7El4fEpLUEkbnhDdi8NqDQlwGiwpLFqDEE0lV/GbYT7k0COHF1ImIER+yucpkg3w
	 EbFSgt0RdpXkyxcZhY9ZmsdJEP7N+Q4PrkYI0h2J0k+h3gzlLlaU1HWYtjuMj1fR5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAb6Q+ij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C6A606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAb6Q+ij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897161F01565;
	Wed, 16 Dec 2026 16:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439452;
	bh=oZLt0VbJqOkPGw+u1CmE1NOZiEzvqrtQe9Crh1tBxFY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DAb6Q+ij7MyOR/ycYmAImLR3kPT81ijhplRu13m4kbwOs59pF4y/pr9nT+DM7UMml
	 0PnOVEazb8951jo+KsR2ABTr0tPZY/AruVY+esW8oVzZOMH607H8nKSchcHVE2Xfnq
	 SxH+u2xitqwSx4QxDayuICtoLSthwLZqQvpOxuOCdVc/WjYyPTkAXaHkVycB4KWFzP
	 vvTITxhSZt0K2VACOlChLVkb2fTm3BWmvTyVzIHA/1CbDL5dGnMakNbQGzfqYqA0cd
	 9W+8FQ2ayq/4xDhaCj08oW7CkTlJMKcsfzI3dbisGMcI9kdIDtU+4kXgvXz6Xug+ds
	 u7bjRrB5Ap2Jg==
Message-ID: <sashiko-outbox-273510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] tracing/trigger: Roll back trigger-mode refs on
 register failure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216144524.46878-5-mhiramat@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
 <20261216144524.46878-5-mhiramat@kernel.org>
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
Date: Wed, 16 Dec 2026 16:44:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing/trigger: tm_ref/sm_ref underflow in
  hist_trigger_enable() rollback
- [Medium] tracing/trigger: tm_ref/sm_ref underflow in enable_eprobe()
  rollback
--

commit b92341e0efcc206e3289aa155f526a20fb3803ac
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing/trigger: Roll back trigger-mode refs on register failure

This commit clears EVENT_FILE_FL_TRIGGER_MODE_BIT and decrements
file->tm_ref in trace_event_trigger_enable_disable() when
trace_event_enable_disable(file, 1, 1) returns an error.

> diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_eve=
nts_trigger.c
> index 96203ba72ab97..34943c648fa88 100644
> --- a/kernel/trace/trace_events_trigger.c
> +++ b/kernel/trace/trace_events_trigger.c
> @@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_=
event_file *file,
>  			return ret;
>  		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
>  		ret =3D trace_event_enable_disable(file, 1, 1);
> +		if (ret < 0) {
> +			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
> +			atomic_dec(&file->tm_ref);
> +		}
>  	} else {
>  		if (atomic_dec_return(&file->tm_ref) > 0)
>  			return ret;

[Severity: Medium]
Does rolling back file->tm_ref here introduce a bisect and stable-backport
regression for histogram triggers?

When attaching a histogram trigger to an event whose registration fails,
hist_trigger_enable() leaves the trigger on file->triggers so
event_hist_trigger_parse() unwinds via event_trigger_unregister() ->
hist_unregister_trigger() -> trace_event_trigger_enable_disable(file, 0).

Because file->tm_ref and file->sm_ref are already 0, that disable underflows
both to -1 and calls an unmatched trace_buffered_event_disable().  Leaving
sm_ref at -1 also keeps soft_mode true in __ftrace_event_enable_disable(),
so instance removal skips TRACE_REG_UNREGISTER and can use-after-free file.

This is fixed later in the series by commit "tracing/hist: Do not call
event_trigger_unregister() on hist_trigger_enable() failure", which carries
a different Fixes: tag.  Combining the hist rollback update with this patch
would avoid breaking git bisect and standalone stable backports.

[Severity: Medium]
Can enable_eprobe() hit the same file->tm_ref and file->sm_ref underflow
until the later eprobe patch is applied?

enable_eprobe() links its trigger onto file->triggers and ignores errors
from trace_event_trigger_enable_disable(file, 1).  When target event
registration fails, tm_ref and sm_ref are rolled back to 0 while the
trigger stays linked.

Disabling the eprobe via disable_eprobe() then calls
trace_event_trigger_enable_disable(file, 0), underflowing both counters to
-1, invoking an unmatched trace_buffered_event_disable(), and leaving
soft_mode stuck true so instance removal can use-after-free trace_event_fil=
e.

This is fixed later in the series by commit "tracing/eprobe: Handle
trace_event_trigger_enable_disable() failure in enable_eprobe()", which also
uses a different Fixes: tag.  Ordering that fix ahead of this rollback patch
would avoid the bisection and stable-backport window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216144524.4687=
8-1-mhiramat@kernel.org?part=3D4
