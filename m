Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363357;
	b=uNzDYX+rw2NUPUJkEHPqGvvaws8azOfl8r7HEQ1AaLxmpLypSJ+D3LYPRS16Jw+vD2JL
	 nGss4nCUIOfR780mM9hzkWCb08za5SimOGPEfeejcex1xOjfmawt4KHwCE0OuWLolHSML
	 mjL95Mn7f+pcnbhbjvPSkm/ufzmwsUFKScgifxYUjzKZhSLZ2elACyksCKdB/1A93P5yR
	 r806Ra8EA2VNCb4Wevwa+XWmVTqVwdIvdA9wCgyC3fSXMxFDc4k/wVNOGLPZw+9PPMtfQ
	 Hail/DfoARMVdrW1PpFPTZZPcUH7g+WdlBqVxoHhM4ysTnhjnCKJVsWSYPVLqwdpa2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ioOZilEVbv7ohJ9sYru8/5Y+tQzZJFso7HSwyfoQmxc=;
	b=Nr8bAXlZsr5E1IVNuy5tFUjZSC1DrvcS+fTKTCtQFEgLmte+27neWAQCoP2u4NuWTnZ+
	 L4UzBBGHWZseEzolB1MRJWtUnXC27m0jE9vg12gJ/Y2weIL1mmCzCtt2oOvQpHq1sfAz5
	 N7Gh85yuYwX3cmt5I4/OjyLqbj9dJQj6suZwZBkdpyezJF/5d3JtAVmIm0B5GTmP22XA6
	 O2q9MWBEH8arbkFOaUi2RhrnCuxq6qOZFLNe/wJRsJ76MT9GezVsLvAe6y2gbojEGw4t8
	 gkUL6eisBUunyzTS77xIxyBSI2b9znvtVdiibK/1e/VpqM36XvpKvkDETOHWiU4Ut4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F53w7l8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75385606A330
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F53w7l8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B111F000C2;
	Fri,  4 Dec 2026 05:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796363357;
	bh=ioOZilEVbv7ohJ9sYru8/5Y+tQzZJFso7HSwyfoQmxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F53w7l8YqRhP+dyBLqUFQbn30B80/bl9MY9GEyO/fNXaMtjrNa0NxSYoW+LmzfB2T
	 rLmmlT/B9nHlL74y0uFC2I0Id66KqjZLv49b6YBWcODAICp6PD3xXlC/3hdf+LJnmg
	 OZfYTouV3IKpsWrWAZddDHEPPTmt+/og0vVQXAmGqqw+h9H3ubWZUMnkWk5XAtpPGw
	 vfqdsMTKmzbuj6otBw92ke/NV0+apmTIteQEbJr9+/jvQFP1fRAd3okSILw2CId3C5
	 zDln19mZTt7qcuipdr9FdPdoWfjiGgOU3g17z0YD8mClM8tT8EnmJn/5kQMP4qRTux
	 IkHcxkU2elZ+A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] tracing: Return EOF on empty readonly instances
Date: Fri, 04 Dec 2026 05:49:15 +0000
Message-ID: <undine-1796363355190658532-1e5de259b680e0df@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-247560@kernel.org>
References: <179629163198.2691692.6206990932650792224.stgit@mhiramat.c.googlers.com> <179629164246.2691692.4666270506346866296.stgit@mhiramat.c.googlers.com> <sashiko-outbox-247560@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 03 Dec 2026 10:17:42 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] tracing: readonly splice EOF skips
>   update_last_data_if_empty()
> --
> 
> commit 6492f59da7819633891017bc6387b13b6a84a5c4
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> tracing: Return EOF on empty readonly instances
> 
> This commit returns EOF instead of blocking or returning -EAGAIN on
> empty readonly trace instances in the pipe read, splice, and mmap reader
> ioctl paths, and reports them as readable in trace_poll().
> 
> > diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> > index fa65ef8d7fbea..b431606c6375f 100644
> > --- a/kernel/trace/trace.c
> > +++ b/kernel/trace/trace.c
> 
> [ ... ]
> 
> > @@ -5369,6 +5369,10 @@ static int tracing_wait_pipe(struct file *filp)
> >  
> >  	while (trace_empty(iter)) {
> >  
> > +		/* Readonly instances can never receive new events. */
> > +		if (trace_array_is_readonly(iter->tr))
> > +			return 0;
> > +
> >  		if ((filp->f_flags & O_NONBLOCK)) {
> >  			return -EAGAIN;
> >  		}
> 
> [ ... ]
> 
> > @@ -7375,6 +7382,9 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
> >  		if (woken)
> >  			goto out;
> >  
> > +		if (trace_array_is_readonly(iter->tr))
> > +			goto out;
> > +
> >  		ret = -EAGAIN;
> >  		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
> >  			goto out;
> 
> [Severity: Medium]
> Should these splice EOF paths also call update_last_data_if_empty(iter->tr)?

Indeed, we have to update last_data even with operated by splice.
BTW, it seems this splice does not get the file, which can cause UAF
if a page is left in pipe.

Thanks,
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
