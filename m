Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197529;
	b=WP8ZFGhrarLx37AlV7I2qyJhBqN7/pPQl3iqYafusDNdzClU8KjxLBL+T4GvEPss601m
	 /t/li/zmyCAAtFj0srQpb0nq4N0Kdc82MbYfHeGS5qIOddasnvJkMp9mB5tVmo61uxZlK
	 cvhrZYgXRft/Iyy5xoQBS8X9k0BDsdB15czt4uEoavl5Cm6PDaLanU24jooJ18G82/h47
	 iNiTnXXTiYyoVWVlQqog2GkC8gtUUl845gJ3SgAubGK0TPS3B/7xfvrOPVYAT37Nky0vr
	 f9N51XhSbJr68B/Hl3H6zif7QzVLlbZp6ky8ch3OYB4gz1qUpEoiObMltqDaVOwnQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
	b=xA+xp7Xai3LSICGhw4gZQX9dKcOsYANzp3y+F+81A1B7cQhhZk7xejXNcHpO6H6LLVnA
	 6HExdrxPKu23YW2kllQW2TvREs1lJ6myM6YvbSuNp2KFLY4mECYWKppoutpW4xP41Sesl
	 k8N33awMpYsDRXYt45naWcWYIsLjbItS9qFg7B/2oAjuvm5BAix3nG0FdIoryh/3m9acM
	 2oiu1tNDXhy/v2q3HQcsCUnUDAHyeam5Fe/6MS1TvI9DudQrxeiUySmvuNHKEO2+X9a5V
	 ele/yrVpCnmBwHC1UJ9rwaX0hDP7mJlfP1ZMx7D5oraWDESsu8X+p+8WTqk+PzCrJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFQzxJsz;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B233606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B233606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFQzxJsz
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1547646f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197527; x=1797802327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
        b=tFQzxJsz3m3+CQJw6oYFOdZXs6GIw57TUuMkVerow5Vx16/e5lP2xVgvkgvGGKREhw
         HORFhWriKOFa4JewcdTCP9vLDD95uWoUTg1ZpWVmZocIdf266YQoaiL12OkkVfwPJb9P
         7Dm+zN90al450aa4Qs7gmd0ABX24V7MDVJV/BE1wf/o/c8oNLNNP795rLbAROBTjFpYD
         R5koxtxa9PfppR96nDO5re2ySZNVU1U0dokDT7oRxPreCQudJJzSpLoyuKCFd/M4lP0+
         9a5qmIiQsn+9utzzQXgvi0rkodGUBtAa+990NeGfdgXRUwJn9eMMAfFsu2H1+gQe/RIc
         XUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197527; x=1797802327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IM1ik4YvnrFBgLj/iT2FztQ6iEiWQ24joS9WWdgbij4=;
        b=ZdX7vKacRJWC/I3iWk3avJMG8ugzuDBv0rZXRu6edOqB8ic+zK3H1FtO4qrm1shtKZ
         chxi2ST3yel0qLjptc88sLMafM3GtkpYVbQ95ijhZkThB36WZEmBv31/mAvpfcpHxWHz
         U1yopIf9rbcI3wrg75Yb0UDILrl0lkhpahbrGIK15qZewCg++wkvH4Kft+5vCaaI1cHU
         +7gWVZfgldosz4X0ZsdnGzlynH44TmKO9ciEvhCemf9XUk5Wuw2P2v94TXBWfK/MmoUX
         JiOFJM1mYzUFBWduJvTuc3IxMejcMU3lDxflrErlUwO/a0PSMsCnkTyqckhPRh35fnl6
         STVQ==
X-Forwarded-Encrypted: i=1; AL+hErHuA0AkW0fR8SDPYNl/t15ZKbzGB/q+GCzVtW2jF/AwPAud6YakkpsxDf4w/GCf8xxEbG62xeYpRx2oOI5BXU4lWEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxT+3AQ9VFKiLdb72xfVSmkhUahz9IdJwQfjut6RKCPoPKxEeq
	Npee09N2fwPawB8jkVzXcLOJ+y4amfz5iwJrgVOhPrxoDlYARZAeHF8r
X-Gm-Gg: AZFdTZeqCTU/dimb6H749uWP3kUhMOei8leJn6Hxw377ur/1uniy4jYilFRS36qpvvL
	RUUURt/HtIi/sW5o8RfLu+prGDu8PYbQARm3XORQYKbmek1eMK+YTx2TOdDQKDQf6IV9rTMHAhr
	J4vmkXAH2jntMw9eeCaGPCNKXnNGBwdFR5fDfNQwPqhCUWNewbHrLxhS/yhEcWs6VYrcNe5091+
	P71I5nDKu8lYxMSfTLnGZWnNprLnFM7qwLloB3UMv57N4fyg/drbVxl8CT7kgkTYGAFX02WNZ2X
	zxUe04a6vAwbNdrt7++XAtN76dJ0NgBtAiiZszAuxqDVXZzrNMskjOhkwLQZg/putyP3wB1rs5Q
	exqzLFpHZwdrX3LeDqRPsTN9y0xT0rgLkEbfpp4FRpqfXA/lTslcjgA6rUgOj6zTka3vH+gVhhC
	MGDQvAnvtXFJvcD5kavHh0xbPJah4DlvIx4gBQiD6vwvaDwsR1eSZB0LyVHvhQuF4e0GwADgAC9
	Q5jR6WUR1cAYCUkvJWi3B+/ZJ8SXTdN8clieknfItPNQO9qldotZeE2tongoS4W8VYFVVtAlKRw
	eTAB90Yuyt9vAas9
X-Received: by 2002:a05:6000:4201:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4e55b358fa4mr6746375f8f.35.1797197527280;
        Sun, 13 Dec 2026 13:32:07 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm5817886f8f.9.2026.12.13.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:32:06 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sun, 13 Dec 2026 22:32:05 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 01/31] x86/ptrace: Add
 regs_get_dwarf_register function
Message-ID: <ax8O1R-bW-xNvlo6@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-2-jolsa@kernel.org>
 <a68a2407-ad3d-4be9-9b64-1cf47a19c99b@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a68a2407-ad3d-4be9-9b64-1cf47a19c99b@kernel.org>

On Sun, Dec 06, 2026 at 06:25:09PM +0000, Alan Maguire wrote:

SNIP

> > +/**
> > + * regs_get_dwarf_register() - get register value from its DWARF number
> > + * @regs:	pt_regs from which register value is gotten.
> > + * @regno:	DWARF register number.
> > + * @value:	the register value is stored here.
> > + *
> > + * regs_get_dwarf_register() stores value of the register specified by its
> > + * DWARF register number @regno in @value and returns 0. If there's no
> > + * value for the register in @regs, this returns -EOPNOTSUPP;
> > + */
> > +int regs_get_dwarf_register(struct pt_regs *regs, unsigned int regno,
> > +			    unsigned long *value)
> > +{
> > +	if (regno >= ARRAY_SIZE(dwarf_regs))
> 
> Do we need to handle BTF_LOC_PARAM_FBREG (0xffffffff) here too?
> (we use a clearly out of range register number for it to ensure
> it doesn't clash with other register numbers)

sorry, I missed this email earlier, also we will not need this commit
in new version.. but anyway I think the condition covers the 0xffffffff
value and returns -EOPNOTSUPP

jirka

> 
> 
> > +		return -EOPNOTSUPP;
> > +	*value = regs_get_register(regs, dwarf_regs[regno]);
> > +	return 0;
> > +}
> > +#endif
> > +
> >  /*
> >   * does not yet catch signals sent when the child dies.
> >   * in exit.c or in signal.c.
> > diff --git a/include/linux/ptrace.h b/include/linux/ptrace.h
> > index 2839d5c8eaa0..04f6e0fa7447 100644
> > --- a/include/linux/ptrace.h
> > +++ b/include/linux/ptrace.h
> > @@ -398,6 +398,16 @@ static inline void user_single_step_report(struct pt_regs *regs)
> >  #define exception_ip(x) instruction_pointer(x)
> >  #endif
> >  
> > +#ifndef regs_get_dwarf_register
> > +/* Get value of the register specified by DWARF register number. */
> > +static inline int regs_get_dwarf_register(struct pt_regs *regs,
> > +					  unsigned int regno,
> > +					  unsigned long *value)
> > +{
> > +	return -EOPNOTSUPP;
> > +}
> > +#endif
> > +
> >  extern int task_current_syscall(struct task_struct *target, struct syscall_info *info);
> >  
> >  extern void sigaction_compat_abi(struct k_sigaction *act, struct k_sigaction *oact);
> 
