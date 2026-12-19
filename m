Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641268;
	b=Vh2IFskzQy5ZFoQnKKNTdmIZk3GVXfXFy2ke3zVty0CIfxiJXkQir5tQfzIuwQMlBFTn
	 2Q9IbQMeXPE9jfjNzGlx0auWfY5wAd3OPQRI9nbQc+PXDSS/q8BEKf8KsJ/k+JooRkLGh
	 TfcvdhpxHM0WC7pP1aoK2jdRzMskOkRJTA4nEJ+e6XpB2w7VAUI/RmdgzZr6+7ML678Yh
	 DkrCcxvY5bUbm7tp72YmRuT+JHH0hvxsAsz2Oj1/xj7kq6vKXnLXvtzEnUVMuje5kdeDw
	 N+KR6qXNhhP83uLGU18cREsrRatqRDudibBkb0ytkwEFfTCyEaSpzzJ2H9GTRn95xmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
	b=DYzJHw3q0mub0fBwrwrJbdbygNmYaftexiZR+pl2UFQxLgHeH8sw7qEnuFQet+E339lG
	 puB6eGBCD7WwteWisGmnGT1zuswQGoSatLLMHwQRZjwi9mfmm7q/4p3z3H2xGFpisj9ic
	 IvPEOjBERCQvXJ+Qw4iwE2OlV7nUYvVFiXsEMCm8iVoSGTC4vTxmIAs14EXsvQRljp9ss
	 9iqLwOPUc8EEHWdQbdOK6AjRdN1PAFO0JLx55dk83jI3tByFKx5XgmsEr1OGHau/YTFcH
	 yhM0rkYU8tCXVEpJD5mQNeebBH8iEWgiu0Ly5y3+N2W5EpJDy1ziYhtKn+G2DBjAaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cScxn6YE;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E20E606A32E
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E20E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cScxn6YE
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so875767f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641267; x=1798246067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
        b=cScxn6YEjiUn48xeMaGmQ9wbxBf3MASHP3CI8XslmzTjyOnuwHrAOeSGSqh1ltZX3l
         B/z3skqupsWyn7LpVRwg/cXI+pfC2zcSv4LwwH8Wy/NZEQoKLL28H+i/kemU7E8WS3L5
         rb/+8snRWO5ZyQ09DSGxx173bD34WGxIpKyC5pgkyr9ge6VHgB6vD+IfR3RrS91GgmJF
         N79b93geAKMyuZked5Tizoc2dBK2F94i0J7Nmk/PWeqOUhvDSKe4chcKUGgZUHlt5zA0
         Jt0Etmq8oPdrCmD2H3xx8jb6KCPN9zMjcQVh0lT3XxALwFzgvRh3JtvdVWGGto1z3ldu
         IDGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641267; x=1798246067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2evDbrNCxc5EddjvS6c0I8oZEShc3V+bGo5EtliarhI=;
        b=lh27ISCC9Bs50SzzmRhiwEpNoqVHGkSluDx/U550Eev8tvT14Z+/rlJAq4G2wyfZzC
         L9KVQXTTBiS5/5sDLeXz7NsI2d4ovjJHwjU0nUE9EM34CVDcnhRjj+9U2WHVor3E6/8Q
         boQcbM8mfiV+unzIL66+PkLX3fFTCEo+FAJh0TBOHScgNzhes7moAFSeZC7DBjmv0PBe
         CCSitWHAQ1gdeKYTZ6cE4zvffe66wwNtUvDIBJcHqg4LDr0wMK5gShqt9yZx2CEFAZBl
         7wRateoO1ftNn1vA2b8TT3uRgwKDPqcy5OdUUYImpo29MNM+esufTP7eHbfkf0Cw4cou
         chsA==
X-Forwarded-Encrypted: i=1; AL+hErGzvktPSqZJhTea4Xv3tc6k7rXQGtMRw99JB/Ltp/SCYXiqGBdOKNrzNM+878ZTwoogSE3tbeWxZ/KkajGApKvhUjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhlHXxOEO2W6gBXepKp76uw9Uf2qy2ok8lqC7ThntYprbZkwkd
	ev+2j6A0ceq3PCL/kOWWileaXDwNDiSLWf3g+irbjyl4/cK04UBC45/7
X-Gm-Gg: AZFdTZd3J7/IqUFOkgdr6G+QdHSM4QkzS6+QtHE1APavtPHFYjxPvnINnS1x7NbILai
	6L6tmm2JUKx6MrfMYOYID2J4lsn5GVJP9f2v86ijmUAHNLAordX+/WABLQwa49D+zxT7jENGpwC
	nC/qY2lZ2wzhyeOXMpl68+1PcbJMudFKE3PLcCpnTrlTGZUvENguEvYtINAS05bI86mSOau8AsR
	uwNmXXH7j8IFihPKtxhrnWC8EE/UqhN/gEPJ/SslRNKn4YpG91Zb9gjR8r3cy8OJLVfw7KHVhGW
	X5F5k3HqY8PziZUc4InPD/fR6tlXHHlTMlOShjL8rtyHJjLE1ZFafeUfMnQBgCiBB+gZT0sd7u9
	KEnaOMLpUcWlBWPDcScJA9JjxVYp15kUTLWVs7wvXhWEacR3NjOVH1gYexd/X3c0zh4qp6JGRKc
	sYrGp3l7dSm1UdUZqfJ0g8ihvsIxkEezmCQ14SObXOvWhwsJTuj7yzk3h1nVKRVC1iybGebI4au
	xGCNkEpqEYQSWDs674RGFav95CSutgGYH14lP9YzLSY4HS6JVbhKgjvoTbUF+DV0XBka20j7Ti2
	nQHyT46j9n/9o43uiCe1Qcp9LseqR6/khoA8WEoEV8lwXacmcvROBCEcutfMaQpv/9DttbO2Vjh
	OszU5k7TGidZKte7Vqg82LA4KdZuR8XUPWq4bKT9FdOjYjf8vnsn5qhw09+gQFmi/ZkeicIsBO9
	q04P3wwiwBku+DbESsKfNuWyBFhCff6So/3geM55jA9N226i6/y1kw
X-Received: by 2002:a05:6000:2dc7:b0:4eb:b329:ea73 with SMTP id ffacd0b85a97d-4eee26707dcmr151747f8f.19.1797641266633;
        Fri, 18 Dec 2026 16:47:46 -0800 (PST)
Received: from MacBook-Pro-von-Karl (dynamic-2a02-3100-b03a-9601-5141-2186-82cc-84e3.310.pool.telefonica.de. [2a02:3100:b03a:9601:5141:2186:82cc:84e3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedaad6e5asm409701f8f.0.2026.12.18.16.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:47:45 -0800 (PST)
Date: Sat, 19 Dec 2026 01:47:43 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Nam Cao <namcao@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
Message-ID: <ayXSX2_rWiK_St1p@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
 <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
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
In-Reply-To: <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>

Hi Gabriele,

On Mon, Dec 14, 2026 at 10:35:28AM +0100, Gabriele Monaco wrote:
> > +	if (p == current)
> > +		da_handle_start_run_event(sched_waking_current_opid);
> > +	else
> > +		da_handle_start_run_event(sched_waking_opid);
> 
> Mmh, so essentially with threaded irqs, your new sched_waking_current event is
> the same as a regular sched_waking, but you're allowing a new state that
> shouldn't be expected (irq_off=0,preempt_off=1), right?

Right for the timer case. With threadirqs the timeout in my reproducer
runs in ktimers/0, so p != current and both checks still apply.

The state can still occur with threadirqs though, because
__local_bh_enable_ip() runs pending softirqs inline in the calling task
with IRQs enabled.

> 	if (p == current && !IS_ENABLED(CONFIG_PREEMPT_RT))
> 		da_handle_start_run_event(sched_waking_current_opid);
> 
> Or even, since that happens in softirq context, couldn't you check the softirq
> status instead? (only on that event, softirq on PREEMPT_RT is pretty much thread
> context). Something like:
> 

I tried p == current && in_serving_softirq(). It works on non-RT, but
not on PREEMPT_RT. There a task also wakes itself from plain task
context with IRQs enabled, because spinlock_t does not disable them.

A blocking SCTP connect() over loopback does it reliably:

  try_to_wake_up
  autoremove_wake_function
  __wake_up
  sctp_do_sm
  sctp_assoc_bh_rcv
  sctp_backlog_rcv
  __release_sock
  release_sock
  sctp_wait_for_connect

release_sock() processes the COOKIE-ACK from the backlog and wakes
current, which sctp_wait_for_connect() has queued on asoc->wait. With
16 connects on PREEMPT_RT, the softirq check reported all 16, and so
did the unpatched monitor. v1 reported none.

So I would keep the v1 condition. The p == current path in
try_to_wake_up() skips pi_lock on purpose since aacedf26fb76
("sched/core: Optimize try_to_wake_up() for local wakeups") and only
needs preemption disabled.

If you prefer to keep the stricter check on non-RT, p == current &&
(in_serving_softirq() || IS_ENABLED(CONFIG_PREEMPT_RT)) also works. It
passes KUnit on non-RT, threadirqs and PREEMPT_RT, the SCTP test and the
timer reproducer. It describes where such wakeups happen today rather
than what try_to_wake_up() requires, though.

Would you prefer that?

Thanks,
Karl

