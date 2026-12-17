Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546096;
	b=EGAyktogY9PMw1T9+O9ZfPbhlWQJpxQN9dkqgQkIGFgyQ6oZbV0zJXkZEOC9CjqFcZry
	 DI94oPt62mYnTywRWAEipY8mXUxpyOinYyW91GENbTvRzT9NYgh26uXSf4vDYAEajq8FT
	 bq6jKlVN9E85tVeaomUAKUnyFigRo7e6eb98Wpz0eYs9XyND/hRS61pw9wHVjXLLLXqXu
	 n7nSnZ8gEw+3PnEWQwlVbkcbGC7WTohcvvEzqUmrFYR5NCVg6pbndCAl1b7KLB3FBK2xx
	 Is+1QLAm3LETS1EwDSdkyrPjn+MVVDqiLVvj1lVmQvMvwfLVHfEdFJkjTV5wadvnMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1CiTrSikXMoKa25EsDMSm3XA7R9Vh44R8Dsj+9eJaZk=;
	b=v42bsVkvOTi7mb5KX1em1s5rAw6E+VNYnFD2JjxSet7FycqygUmrnzvQhKc9AsAylBLN
	 9CjStNtTLqmNgkaGops9yWzJDWSDHaCqEcJHfWk8iNfdXHwEE3xDwJ/05i71CbZsbPo6S
	 lp/Lm/Bud35hItJisflqGWe6DS7ocNEl6OrvjOGoFhVspMuuMv5t0wylJ4e8IZdAyti2F
	 dFD+v9V5j2gNiqeF11kfQnwdAysxCmyPlTz1Tl3lAYnGJEs5CWA4L0PNBf+iBRpj3Jjld
	 T6ET5lMuoj5HYHtBVj7fXsKCvO+fEhdCP5Bae9VrQmVggOE4Dhwj9OwoTTBAXj6OyMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XceHo+Kw;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382C9606A323
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382C9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XceHo+Kw
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1016297f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546094; x=1798150894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1CiTrSikXMoKa25EsDMSm3XA7R9Vh44R8Dsj+9eJaZk=;
        b=XceHo+KwKup06NRx2S177PwNnn+13lbwtlCsASDPEA0jdD/9M+mElwcl2ALONoiehL
         bDL9AafEGD0Mlba0nuWKc7kpJB0SImdhr6UTZcbNlMKs7z0IQ5OxjGlWTxdilo1wcB+J
         ouCaEXpMVxt5Ju04moy+soFw2xJQ8HWEigFJ9WAOtL9qEV2sFkhYFDvT0cBTvspREaBg
         Xe8/cZhpa+oFeT7sdX7ojwndFsZfFa9YxRgxIYHlS8whYoa3atKqUEV+34TlCGqru4mY
         rzyFZ23/b9Fi59flUIxfSo04ejX/Tsg/4IEO3qyRpCN362GEZndprBTBr7nFTZNxt3sQ
         ZwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546094; x=1798150894;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CiTrSikXMoKa25EsDMSm3XA7R9Vh44R8Dsj+9eJaZk=;
        b=NTz6NE57SOd38DpPc8QetPEnWED50UIgn1+sGxJc/rcQ/lGkrlrjSLWJn8p5VIOpCY
         D/9B5Hn7+XSQHaRAizhBBTLK3bHezi5bg5qCEb1yoRjszpu05I1ACH24WLN7mlmKpx4e
         i6RuFMw+6vWJuXtj1+70d0zWenmSEoDc4yPEg86oz7hJJ1r8fRRYhdQ2opBNeEDZhx05
         8MBDSD7e2fLN2w1prSqDcqPwLWMh+UxaAlY4QlyCrB/hoZcF9rdLhp2xoQWViViPH/Rx
         CmYiBT7DCvq/1D9t6V0iHgePzBHEx2MQb/iTzAC8miUihJrJDUuxn48uh9zZGEWiyvlk
         AunA==
X-Forwarded-Encrypted: i=1; AL+hErGAJz9/XeKdg/Jzujzpx8MIYkqza6a9CCzIxas2euzJciRp+Vh5ETS3JulWAX6hFKBN4COoMANwFNeUAacfGjpHres=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfD/iXSeGAEyR+yMVEPNBIzAIlAozRrzNDjMAytbtdM1drGtNi
	VUGYPQygbAUPLN+fbfRnEi4SPiyPj7M1u08uFNtE7xpo6Mxq8JOdGsxd
X-Gm-Gg: AZFdTZcM/u+oIBE22GrpsBwRpVkjWO55cIH10ClKJhp5laOzuJmzMXYsLDRIBGjFOmT
	LxPaPdvOjR0/y29SU5oCUPtOYZ5g07A7y4Z0hc+OjfzHraOpQCDv2/o9HUpOqbXlADI7LY+Nozl
	7vTrK4EbuFMtW2QcRmvTd+4Xlm8EXan1cmFVH0XNxvQ0+vw7MEXw6I1kVjIwfBWk/m0Leema4Nu
	yuH1GhZIclmPzl9TaiQwWeOnLTL8+dpdBgUHkyUHcJMK2CiL7twc8zl7NU3iKUBP/aGDqM4Ubih
	Mv8DEVlnURZnCnzKooLR4vgZ8rAMRcgu1FeQs/pXyMcQ4I0FZ8EjJyfEhC4fbdFvf0RHqQhceUy
	uiiy7fT5+dTXU0oFMF++/PClmWMzBCKDmkzwYA9rOjSMvPVTNd/7Y0q3kBz77FhMoYUCkkUa/pF
	rW2SEzpMbT3O28mVz7K+MHABbZI/99r8knihXPhV9OEfIDGqf6hY/dSXYno9AgUkVdx0epFIC0U
	JgEJP4IWSPqvQOPHUS8QQPNmyrOdaEiaLuN6gssd2t0lla+cwNvTP3g9YEROEVbuMFqYIkNX1r8
	ojsz7fimSItqSsHhOcbwGZigkFVOKTaM+s7LjtZAqLm8Ufs+oCwIaleUBTo5xWEbcx3xJuHkFQx
	CuAQA7bncgug=
X-Received: by 2002:a05:6000:3109:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4ec205e7a68mr5731643f8f.49.1797546094411;
        Thu, 17 Dec 2026 14:21:34 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb38a70583sm11274434f8f.15.2026.12.17.14.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:21:34 -0800 (PST)
Date: Thu, 17 Dec 2026 22:21:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Liu Zhenlong <dragonliu2018@gmail.com>, mhiramat@kernel.org,
 mathieu.desnoyers@efficios.com, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer
 string filters
Message-ID: <20261217222133.1dcd5a32@pumpkin>
In-Reply-To: <20261217091947.7e5aa026@gandalf.local.home>
References: <20261216073122.72937-1-dragonliu2018@gmail.com>
	<20261217105918.08bd82eb@pumpkin>
	<20261217091947.7e5aa026@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 09:19:47 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Thu, 17 Dec 2026 10:59:18 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > On Wed, 16 Dec 2026 15:31:22 +0800
> > Liu Zhenlong <dragonliu2018@gmail.com> wrote:
> >   
> > > Pointer string filters (char * fields and .ustring) copy the string into
> > > a per-CPU buffer with strncpy_from_kernel_nofault() or
> > > strncpy_from_user_nofault(), and then call strlen() on the copy to get
> > > the length for the regex matcher.    
> > 
> > The comment above the call to filter_pred_fn_call() says the code is
> > protected by either SRCU() or preempt_disable.
> > 
> > I don't think the former isn't enough to let you use a per-cpu buffer.  
> 
> Thanks for spotting this. I believe the comment is wrong. Trace event
> callbacks are now called with preemption enabled, but the code that does
> filtering requires preemption disabled as the event it is working on is a
> per-cpu event, and needs to stay in on the CPU while the filter logic is
> happening.
> 
> I'll go fix that comment.

It is likely that is the problem...

If the code reading the list has preemption disabled then I think the
list update only needs normal rcu.
But I'm not expert on the rcu calls.

David

> 
> -- Steve

