Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263100;
	b=g3fiXJy3XT9tLl0vCS2KPG4KsSCiC9uHtB6NtvTCWIYqU+pYWGOVsNWym+KUYvNHBFGF
	 kt3Zqx5A2/jHNSx0jqk8j27K1yHNDIFAvGQ0rJF+GZuOPgDFksWEqGcCEufeKc1Clb8K7
	 mPuZHmtqpV/FtncsfeLHDHy3HdYwaYwsVHteNHVrShLKzsr/RfPlgPeFKd8hJXaWPp8An
	 BZkAGFvwMNGrbKlAm35GUOl2B65yjk0DwIFmCyvntEIli87eNYxiUz1wj/qNjryVBQOBc
	 9imjQqewJDvcDjeaJxG4ptw0gTotvugSGC96tq7eXLNLzsBMLI7uKc/bks1Ui/Xwd5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZLU629kvwEBugTniEMtGnrqXiZldsxtu4XZ7kjn4g2M=;
	b=TeZs7wDSL6IJC1AyqnXuBRaUUJ39VCjUNu807ACvGCbqJpwt+2mqy9DPhpWqrDb51AR8
	 71Nbx6JYMSl+BSlk1JmvTaeh2at1vVlZ+yDB+2Z3bzpN2g9SyqHLoMeO6634HgArJv3wC
	 F4AcPhvcRTbSh3jyj/VyDDiB9m1DuZM89dglaCfxWYd00cTP8L+0d8AlbXw1fP8Eavih0
	 zQn/PFTmoZYBS7tvZKDU31pREzJ2V6vzyPhuVW4sc4lyq1ClaQP6cPoiTyDcpmULGqBZR
	 U1vWAxWAJoqVUlA4zIVgxlexDoac7DFcSk1A5YuzRjlXRIKSxx66DBiwiyDvtdzd3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F1Ex5/Mb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC63A606A322;
	Thu,  3 Dec 2026 01:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1Ex5/Mb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FCB11F00893;
	Thu,  3 Dec 2026 01:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263100;
	bh=ZLU629kvwEBugTniEMtGnrqXiZldsxtu4XZ7kjn4g2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F1Ex5/Mb4ND4yQklcE5BB5PSCO8ffCd2ymuk1tAWLCwvELvpasikd9KL/ld7OP+hY
	 /zdKCs3Yut2xNu7bwVoARif6Q7sxGm199by7mq+5RTwvUMvQrYio3KBRI6iNuvcc5f
	 M98YWapzpvD6l6sDPVLUQxtmV9fNTU5B0+dPOoY6PfcoyQ2XFlHxahRM+B2A8bFnfx
	 zl9mngOWtGuIsTafm6TqUfhCs7kKYIvWphVT79PSr1qx/uRFeLIU6PCtjl/hA1wRx/
	 e1KPMMEb4xDgWiyCLlVw9gGPytdgOE8vEWJNCgwwYKrRMIefi7+hrI8YwryWOOO+Nb
	 9L4/W3A7nSYVQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] tracing: Return EOF instead of blocking on empty readonly instances
Date: Thu, 03 Dec 2026 10:58:17 +0900
Message-ID: <undine-1796263097794298509-cb8ee2d0589ec63f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202123151.3a21c561@gandalf.local.home>
References: <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com> <179622392524.9100.16116215155087290630.stgit@mhiramat.c.googlers.com> <20261202123151.3a21c561@gandalf.local.home>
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

On Wed, 2 Dec 2026 12:31:51 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Thu,  3 Dec 2026 00:05:25 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > ---
> >  kernel/trace/trace.c |   18 +++++++++++++++---
> >  1 file changed, 15 insertions(+), 3 deletions(-)
> > 
> > diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> > index fa65ef8d7fbe..1a355f919fdb 100644
> > --- a/kernel/trace/trace.c
> > +++ b/kernel/trace/trace.c
> > @@ -5373,6 +5373,10 @@ static int tracing_wait_pipe(struct file *filp)
> >  			return -EAGAIN;
> >  		}
> >  
> > +		/* Readonly instances can never receive new events. */
> > +		if (trace_array_is_readonly(iter->tr))
> > +			return 0;
> > +
> >  		/*
> >  		 * We block until we read something and tracing is disabled.
> >  		 * We still block if tracing is disabled, but we have never
> > @@ -7162,6 +7166,9 @@ ssize_t tracing_buffers_read(struct file *filp, char __user *ubuf,
> >  			if ((filp->f_flags & O_NONBLOCK))
> >  				return -EAGAIN;
> >  
> 
> If the buffer is read only, even if the flag has NONBLOCK set, I think it
> should still return zero. As it will not get more data, right?

Ah, good catch! Indeed, this should NOT return -EAGAIN, because it is
read only.

> 
> 
> > +			if (trace_array_is_readonly(iter->tr))
> > +				return 0;
> > +
> >  			ret = wait_on_pipe(iter, 0);
> >  			if (ret)
> >  				return ret;
> > @@ -7375,8 +7382,12 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
> >  		if (woken)
> >  			goto out;
> >  
> > -		ret = -EAGAIN;
> > -		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
> > +		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK)) {
> > +			ret = -EAGAIN;
> > +			goto out;
> > +		}
> > +
> > +		if (trace_array_is_readonly(iter->tr))
> >  			goto out;
> 
> It would make this change better, as the check could be before the ret = -EGAIN.

OK, let me update it not returning -EAGAIN on readonly instance.

Thanks!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
