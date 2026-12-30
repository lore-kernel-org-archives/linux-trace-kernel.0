Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671243;
	b=uxL1T7oMM6YPCGFEKhm6UoKVPEECPOQMntOUcvOvH/d+mvHbFrxg6Ay3kTo04UXzdSWN
	 /Ap2bbV8SMGaMLgP6nE2r/qLoTndKiwAM5FsDkWpWfhfCWD7HqypUr1FC9+ittx9TrbdO
	 BYa6oY9TD5A2PWif8HcolOstYLnI17pbBbNeHwQEbYsySRMl98pCFzLJD2SP1uRB2B8NM
	 H+ceWmKA4LhE+PmuUW5t8Tm+ONZVhx/H7GqNWiAIS5C1aZJedhDHHUdNE4sGpz+O7x/Kk
	 HQl5Bk1B83YUcIrqlfWA0rU53wgN5E+dDTqMelGzK+qe1hYhy7nNpO8xf82yKI3Hr6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3KkPX9vmAycnwV+EQR5uigVNgqVGr2JL7fi7oAwrbBI=;
	b=IgtqrZGU5FZQ2wF65tVKTB78oUVa/cB9urReFDxqNZMXU3NG4XSiH4Yo2762gvJoKtSa
	 +5faVmpqFEku6nBY6KRs6XdHgAwLNQsyXouaw3qck5XRrjjZcJWkqlfuj/hILunOunzde
	 thHAsJVgNDOD4rO2dGg7HrCyvKc33SGapq2udjUc9K+YnmwSP5U0D3EMTb666yK9Bkhpl
	 Hc6qCrL5Vs+PajTWtZiW3WhpbMF8ITEqxZhmdUnQNsp536HrXqyExS3OuUb7QwQ/kOqzx
	 Ew/ZPGIFsG6DuuUYlUg153nVSwqccSSuH9shL3iLPla5OBK1UEve1dz+DFsVMxOLHkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba3eYUhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE58A606A31F;
	Wed, 30 Dec 2026 22:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba3eYUhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05491F000DA;
	Wed, 30 Dec 2026 22:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671243;
	bh=3KkPX9vmAycnwV+EQR5uigVNgqVGr2JL7fi7oAwrbBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ba3eYUheoZmF8mALIgia7XYWnLmYYyDrZARcPw1Revbfv3qaw72zF+XIKPNfJl9oG
	 kGio5+yJ4A4V0DFzIZFgICZGvc/Izprf6vT3GRZRoPNnOaHMZgHgy2fhv7i80dwB2q
	 N0G85eow8vX3/+IkVjU96U+nF049N29NDtZnfy83N4Te4uOQMx3mu3k7S6mK9iuLYa
	 RZmBbjPVriuqQjrxLjesqOmc2j8G679Q25oRElhozHnXNa19Varrz3NMJbkB6UcZxI
	 dt3jAH8lrBV7X+fQzjBQaoktlbI8j0k9kmJHVNDkKbZURdi8QUwK6wJqL6imD+JHFg
	 YlNxuKQ3Wv6Fw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 06/26] fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
Date: Thu, 31 Dec 2026 07:54:00 +0900
Message-ID: <undine-1798671240217734238-0fdd6eaf799257a9@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-293034@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org> <20261230150245.82233-7-mhiramat@kernel.org> <sashiko-outbox-293034@kernel.org>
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

On Wed, 30 Dec 2026 15:53:35 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] fprobe: missing nokprobe_inline on
>   __fprobe_kprobe_exit_handler()
> --
> 
> commit 0784eb9d2826f4f28f6b481baa57036fce0344fe
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
> 
> This commit adds __fprobe_kprobe_exit_handler() to check kprobe_running()
> and wrap fp->exit_handler() in kprobe_busy_begin()/kprobe_busy_end(), and
> calls it from fprobe_return() when FPROBE_FL_KPROBE_SHARED is set.
> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index e60b8cbb66448..f050dbd60557a 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> > @@ -244,6 +244,24 @@ static inline int __fprobe_kprobe_handler(unsigned long ip, unsigned long parent
> >  	return ret;
> >  }
> >  
> > +static inline void __fprobe_kprobe_exit_handler(unsigned long ip, unsigned long ret_ip,
> > +						struct fprobe *fp, struct ftrace_regs *fregs,
> > +						void *data)
> > +{
> > +	/*
> > +	 * Even if the entry handler succeeded, another kprobe may be running
> > +	 * on return or nest inside this exit handler from interrupt context.
> > +	 */
> > +	if (unlikely(kprobe_running())) {
> > +		fp->nmissed++;
> > +		return;
> > +	}
> > +
> > +	kprobe_busy_begin();
> > +	fp->exit_handler(fp, ip, ret_ip, fregs, data);
> > +	kprobe_busy_end();
> > +}
> 
> [Severity: Low]
> Should __fprobe_kprobe_exit_handler() be marked nokprobe_inline instead of
> inline?

OK, let's change it to nokprobe_inline.

Thanks!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
