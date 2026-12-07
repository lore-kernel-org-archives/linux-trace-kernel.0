Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672081;
	b=bm35IFAq+Y6yjufRMCMsn05gYJisEBagl4u0IUc1rVr8l92M1PByVmfpjmrdU3iBh3jO
	 kIB1/60BkE9p3T8FOOCdEMBmfMdjufYZXiTPaTlZpJs3SUCSEycK5nuNW4IM1xPd4Ehql
	 brsy1qOjNxclCQvV9X6KLIB/fiVhs7PjZJAx20nO/hIsmsSnv4uUXoG6r+qXUln6rNGfY
	 cxhJYkMdCRIQ2Thd2h55TRdUQNWn6wTg/qVViEOyHSZKlnnWQ00o0Rz/MpneXnOouurKL
	 Jh+D4pShl4t+53pqe0XpumlQjT62UlBTL3Ftodf5sHkgwdNF4OPSiTUzxbRvMtE5uJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672081;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=56YJ2VSfY+Gue0VkvcAb1SatdVM61N3lVQXzMzyF4Yw=;
	b=CE8LUaCKqz8Cvuvkrs8yW2nyhXd5OvNHXEeC+qbAVtYcWLeLvBTJ7Xql9YLlMLoa1R/s
	 XKCXOX2gMCCfLEy2usKc1IaFu43loxv5zqbJ/f/2sWjH1hb1M806rnKxzwqjNHHVeZle8
	 nnWTcJPJGAD6/loEz5diaopKKcCghoPxxj9DFtWCYyWgCtaSRpzEeEFrws89nSI0Ski8e
	 EVKAOEpI/uG8eKbbgS6f7dd5IvY3I9H+g5XmZdlC8SoEQ/fXFoXDGZEtmFeIaF+mTDspD
	 DduUDkVTtUO3PM+vvWFHoGaP/7L89aonlq39EAq7KvqkHIz22+Z3IAp+T1sAsk+FNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=pfUdwTIT;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E543D606A31C;
	Mon,  7 Dec 2026 19:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E543D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=pfUdwTIT
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E010740AC7;
	Mon,  7 Dec 2026 19:34:33 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 0D5498000F;
	Mon,  7 Dec 2026 19:34:31 +0000 (UTC)
Date: Mon, 7 Dec 2026 14:34:30 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 1/2] tracepoint: Always use the iterator for faultable
 tracepoints
Message-ID: <20261207143430.60c7fe10@gandalf.local.home>
In-Reply-To: <20261204153452.17096-2-parri.andrea@gmail.com>
References: <20261204153452.17096-1-parri.andrea@gmail.com>
	<20261204153452.17096-2-parri.andrea@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 0D5498000F
X-Stat-Signature: ofpgsw8ke7y49enn1st4dbm4f3mr8mw7
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/jxiGRXokc46QCsZ2HcMvFFMGE6l5bxQQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=56YJ2VSfY+Gue0VkvcAb1SatdVM61N3lVQXzMzyF4Yw=; b=pfUdwTIT+6+fzzra77HWKcnOvfGPWQByVKzh7m1Ah9lcH2smT883xJdC3Xj2rrVLBNwcu2moTq3zgPCHMmgR0UR51aHazrWxfSoHiM5K5Oi0jdsaJNoR+U1sLBAkvSLffF9CvQDOoCnXw7jpAUeuE0k8QisCUoEBu/rWshMkWZQ=
X-HE-Tag: 1796672071-368173
X-HE-Meta: U2FsdGVkX1+HiNL/QYDovS2CI5g4IvojuYifYvyRCsI+tj3tH8Huu4dnBRNyLV78CFLWWazLeFa0MlcMVnwKLkTLFA48sRJrrGi94zxoFi/QaDlFWC6hbDGkv5CUyTYi2QVekwDOVVc87jbBTRrd6JF9qSkDYNJKgFmoqGtPolpsCTXDd1ePPZ9f45kFU2szXc1KSU9W1+LCZvsyv3QYvrv/htacC1brZmRN+7CHLmRke7q1YZK6ealwCRYXMkkcc4YFtMcd150U8exyWDQPMzyADXdlGak1uYQQYv0ymWrdQr+Y3+p8fZWkVycLLT2774L4eZc3JK/4I+CC8affBgU4tEytJIT6

On Fri,  4 Dec 2026 16:34:50 +0100
Andrea Parri <parri.andrea@gmail.com> wrote:

> diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
> index dffef52a807bc..11401df67e7b2 100644
> --- a/kernel/tracepoint.c
> +++ b/kernel/tracepoint.c
> @@ -275,7 +275,14 @@ static void tracepoint_update_call(struct tracepoint *tp, struct tracepoint_func
>  	/* Synthetic events do not have static call sites */
>  	if (!tp->static_call_key)
>  		return;
> -	if (nr_func_state(tp_funcs) == TP_FUNC_1)
> +	/*
> +	 * Faultable tracepoint readers can be preempted between loading
> +	 * funcs[0].data and the static call, and tp_rcu_cond_sync() does not
> +	 * wait for them. Keep the iterator, which loads each probe together
> +	 * with its data.

Nuke the comment, it's way too much info. AI loves to do these :-p

> +	 */
> +	if (nr_func_state(tp_funcs) == TP_FUNC_1 &&
> +	    !tracepoint_is_faultable(tp))

Make the above one line. We don't do a hard 80 character limit anymore. By
making it one line, it's just 81 characters. Anything less than 100 is fine.

-- Steve


>  		func = tp_funcs[0].func;
>  	__static_call_update(tp->static_call_key, tp->static_call_tramp, func);
>  }
> @@ -319,7 +326,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
>  		 * 1->0->1 transition sequence.
>  		 */
>  		tp_rcu_cond_sync(TP_TRANSITION_SYNC_1_0_1);
> -		/* Set static call to first function */
> +		/* Set static call to first function, unless faultable */
>  		tracepoint_update_call(tp, tp_funcs);
>  		/* Both iterator and static call handle NULL tp->funcs */
>  		rcu_assign_pointer(tp->funcs, tp_funcs);
> @@ -401,7 +408,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
>  		if (tp_funcs[0].data != old[0].data)
>  			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
>  		tp_rcu_cond_sync(TP_TRANSITION_SYNC_N_2_1);
> -		/* Set static call to first function */
> +		/* Set static call to first function, unless faultable */
>  		tracepoint_update_call(tp, tp_funcs);
>  		break;
>  	case TP_FUNC_2:		/* N->N-1 (N>2) */

