Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696122;
	b=hooo0Fh16rk21Xm6j0yi7CjtCESYvyIdUpZGRNDI/LY4n9fw8omwi1BNmXf/5L1c7jZj
	 2F/PCalaXuw5X4v2MnRiLseW4xjtYb2QyEX+0rSOm9OXRiTJuTu9xw2Y/0Vp36G/P+WeG
	 PbZf/8oXcmuR45eZAyKT9J8d6K182PmxRA10LrtrEBKrJmdzJw1MUsWdD8t9K+AIPQUCZ
	 jD8OJkyZeWyfqnhwGQLjmqB902xHArHXPvn7H0R1e8CQs82ar5lizBpVg1a6Z5vzH11zc
	 Z/nDT4i8M7BIxUCgMe8uYAjx/6QfG+YxZBbL1UlfJns5w7yaPDbnoLbqqw8Fs9X4EDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DEO/sB6IoH9+lyqRZQ0f58p7Hq1r3mnclJWVupfs75M=;
	b=v+Qwb0hBFgTrs/JDeAOKcOF1vMffof6Vk7+jxPc+Ic+66yFylg20cgNmbdNlcNr3kmrP
	 s00JHMZPWXwCORfOAh1tMBQM5NXqyIAmPXQNqIXVhG6jPV22zDobwCcvFehJl3M8J0OtS
	 CNZsHjoixOhhv3yuai+zMInP7ofSd2hXfRTvgnrVRO09G1PnmCmccjWe5//O/LcwbyE7i
	 rCtqydyO8GUgWKWoZhFK9ZNV9ziIvvoFbeBPahr8dM54OMDU0iLIDc4rfGwQWuWUxr4P7
	 JGKXYKXOdnXpz4HgxDfbZXvFeYDnxPFbNE7NSFoBHF/AsRITgcHcquOM+HpiTtPF4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkZjy+wh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49A5606A31F;
	Thu, 31 Dec 2026 05:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkZjy+wh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83FE31F000DA;
	Thu, 31 Dec 2026 05:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696122;
	bh=DEO/sB6IoH9+lyqRZQ0f58p7Hq1r3mnclJWVupfs75M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HkZjy+whdPt1ScUk3vmwYfhz95tKWyQH1pXSydR5q4ADuZbbhwBSBzYdtayh/0qIq
	 pYwzup75OTf3upp2qxbCvlo4TQkIfNfoOWunoQMhaRT2t0SkekEHt3aJG2xb5jmRW4
	 3f9V7LW3VRWD5JcN2lffpqJDFz86VpAMrY6ZsZn1D0nU3oETz2t8Si5Hvr2GiyoxMA
	 X/PSJO/90mn8I7FGrOKcubQP0UEW8NwSX2H+1wV+++edBI7koQ0n4ZNv8TOjGOqJVV
	 wPPVNaspJ5tLPMobSQuzN7fcCcwNKn5m0QyIASZClKoMnjdJRqX7pI+leNP5FMNhO/
	 MS8iEQB6/YOCg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] ftrace: Remove nothing from a function probe if the hash update fails
Date: Thu, 31 Dec 2026 14:48:34 +0900
Message-ID: <undine-1798696114502167013-61eb7a869e2c10c5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229022653.1252141-4-sashal@kernel.org>
References: <20261229022653.1252141-1-sashal@kernel.org> <20261229022653.1252141-4-sashal@kernel.org>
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

On Mon, 28 Dec 2026 21:26:52 -0500, Sasha Levin <sashal@kernel.org> wrote:
> unregister_ftrace_function_probe_func() ignores a failure of
> ftrace_hash_move_and_update_ops(), which allocates memory unless all
> functions of the probe go. The functions then stay in the hash of the
> probe and are still traced, but their references on the probe are
> dropped and their data is freed. When the remaining functions are
> removed, the probe is freed while it is still registered. With failslab
> failing the allocation in __ftrace_hash_move() for the second command:
> 
>   # echo '__x64_sys_set*name:traceoff:5' >> set_ftrace_filter
>   # echo '!__x64_sys_sethostname:traceoff:5' >> set_ftrace_filter
>   # echo '!__x64_sys_setdomainname:traceoff:5' >> set_ftrace_filter
> 
>   BUG: KASAN: slab-use-after-free in is_ftrace_trampoline+0x4b/0x110
>   Read of size 8 at addr ff11000110588d68 by task python3/422
>   Call Trace:
>    is_ftrace_trampoline+0x4b/0x110
>    kernel_text_address+0xad/0x110
>    __kernel_text_address+0x12/0x40
>    unwind_get_return_address+0x52/0x90
>    arch_stack_walk+0x116/0x170
>    stack_trace_save+0x4a/0x70
>    kasan_save_track+0x3f/0x90
>    kasan_save_free_info+0x40/0x50
>    __kasan_slab_free+0x4e/0x70
>    kfree+0x195/0x500
>    release_probe+0x1bb/0x220
>    unregister_ftrace_function_probe_func+0x954/0xa20
>    ftrace_trace_onoff_callback+0xb6/0x180
> 
>   Allocated by task 395:
>    register_ftrace_function_probe+0xf8/0xdc0
>    ftrace_trace_onoff_callback+0x114/0x180
> 
> Return the error before the references are dropped and ->free() is
> called. The entries that were taken out of the copy of the hash are
> freed as before.
> 
> Found while analysing a report from slockdep, a static lock-order checker.
> 
> Fixes: eee8ded131f1 ("ftrace: Have the function probes call their own function")
> Fixes: 7b60f3d87615 ("ftrace: Dynamically create the probe ftrace_ops for the trace_array")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

This looks good to me.

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
>  kernel/trace/ftrace.c | 17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index 9655423bfa245..f2cc36186182a 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c
> @@ -5741,15 +5741,24 @@ unregister_ftrace_function_probe_func(char *glob, struct trace_array *tr,
>  
>  	mutex_lock(&ftrace_lock);
>  
> -	WARN_ON(probe->ref < count);
> -
> -	probe->ref -= count;
> -
>  	if (ftrace_hash_empty(hash))
>  		ftrace_shutdown(&probe->ops, 0);
>  
>  	ret = ftrace_hash_move_and_update_ops(&probe->ops, orig_hash,
>  					      hash, 1);
> +	if (ret < 0) {
> +		/* The functions are still traced and keep their data */
> +		hlist_for_each_entry_safe(entry, tmp, &hhd, hlist) {
> +			hlist_del(&entry->hlist);
> +			kfree(entry);
> +		}
> +		mutex_unlock(&ftrace_lock);
> +		goto out_unlock;
> +	}
> +
> +	WARN_ON(probe->ref < count);
> +
> +	probe->ref -= count;
>  
>  	/* still need to update the function call sites */
>  	if (ftrace_enabled && !ftrace_hash_empty(hash))
> -- 
> 2.53.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
