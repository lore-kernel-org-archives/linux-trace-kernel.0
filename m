Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695924;
	b=K+EdkcwFzsO3QB8WnJnq5J5B0UoX3I/yEXLyd2NodDGSM8+jIQAdGZDI4zbIE3um2m6p
	 DOMwGRknam1TdVrgWGov0MMFhClbCVbTu4757+P56rI65ol5391PD+67lZFWEuxlw4gOG
	 PplRIHChf2qEFGDct+FSkpfNDZHwS9oWy6xhh39nWPj0F+ydup/rewlQyLJQZmJFMJCag
	 rOwOHekp1v4DJxFyD5apXyTFRE6HIWjpZo7r0Ec4L0McA5l33ra5olWGas+vYr0CnHFDY
	 f9U0ieTtByXktbbrbCFN4l4XN1qaIOyS2Q5v3fO06/w/srUYVVS+jupmIWUzOBeGNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pChWBgynB7Kqsq9B6v2YoE/RJKbRn4wo0qHfTC4WYPg=;
	b=CC02UUze7GjkDobrql4rBR8FXSh6xLcQbqCxvqSMhgjXA1EtBvuXNUJY7XDDe4/lrr53
	 v/5I723RTLmAc00YqHJYsimXXKML0YCWS7le47r6ibDt0h+0TpH9Mm4Qk2DH8HGGjXqQw
	 fpG2M7LJQP2hjyRH1A06CTP6pMBJogD0YE+vhT2BdkRmMeUwKDwG5dfV9zRdelq+3Q5gE
	 UnfjnR5y/MmIJGWAn0Orz5/t4zth4Ubgl8Ss3POF0NdpcUCifsT6Dsgf6D4C/G/I44Yxg
	 FDOjvdxBib7qk9PgLtnicYx4RrXIIW2o5J8jTNTKYEMd7yrUhfaqf5fNk2Or8i5AX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g6vaeb/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C795606A31F;
	Thu, 31 Dec 2026 05:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6vaeb/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 140391F000DA;
	Thu, 31 Dec 2026 05:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798695923;
	bh=pChWBgynB7Kqsq9B6v2YoE/RJKbRn4wo0qHfTC4WYPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g6vaeb/sxTJgURlR3E6iiJCsASLI9uRIaJxHYPqKcyy77nVze4FQpc+PwNIeWVK3t
	 S29wqRDvUD+OrvZOGqFeAyYiHRGGTM30H+1LFFHH///RCnAnOycMBR1lfdTKmgYJiJ
	 YEB7tJwIRq7BXNLCdE4CYDwG0rRual1j9oNa9rorET4Sl8RhdVj+yNrUbEeqGWrH8O
	 rtPL68eSU8uOsIPibPn60nT6dfKCIWbVnHoW05q9260VYtXIEqHYUp8twW5OGKreVa
	 6kS2SJl+kr68pjWMjYcrX+rbCMK+Uc3wqgW1vtybwnsPUGhsq98HWNk03QXwvwoDxm
	 tRfKJxWlOwZdQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] ftrace: Free only the new functions when ->init() of a probe fails
Date: Thu, 31 Dec 2026 14:45:17 +0900
Message-ID: <undine-1798695917271389888-b787c7919eb9105c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229022653.1252141-3-sashal@kernel.org>
References: <20261229022653.1252141-1-sashal@kernel.org> <20261229022653.1252141-3-sashal@kernel.org>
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

On Mon, 28 Dec 2026 21:26:51 -0500, Sasha Levin <sashal@kernel.org> wrote:
> When ->init() fails for a function of a new function probe,
> register_ftrace_function_probe() calls ->free() with an ip of zero,
> which frees the data of every function of that probe_ops, and clears
> probe->data. If ->init() fails for the first new function, it only
> clears probe->data, and the data leaks. The functions that earlier
> commands gave to the probe are still traced, but have lost their data.
> 
> A traceon or traceoff probe with a count then crashes the task that
> calls its function. With failslab failing the allocation in
> ftrace_func_mapper_add_ip() for a second traceoff command:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   RIP: 0010:ftrace_traceoff_count+0x2f/0x80
>   Call Trace:
>    function_trace_probe_call+0xb6/0xe0
>    __x64_sys_personality+0x9/0xb0
>    do_syscall_64+0x15d/0x480
> 
> The other probes with a count lose it. An enable_event or disable_event
> probe no longer does anything and is no longer listed, and its event
> stays in soft mode for good.
> 
> Call ->free() for the functions that were initialized instead, as is
> done when the update of the hash fails, and leave probe->data alone.
> release_probe() frees the data when the probe has no function left.
> Do it with ftrace_lock held, as reading set_ftrace_filter looks at the
> data with only that lock.
> 
> Found while analysing a report from slockdep, a static lock-order checker.
> 
> Fixes: 6e4443199e53 ("tracing/ftrace: Add a better way to pass data via the probe functions")
> Cc: stable@vger.kernel.org # 6.1.x: db29e94eb113: tracing: Fix double free of event probe data on registration failure
> Cc: stable@vger.kernel.org # 6.1.x
> Signed-off-by: Sasha Levin <sashal@kernel.org>

This looks good to me. (BTW, why it has 2 Cc: stable #6.1.x ?)

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
>  kernel/trace/ftrace.c | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index 5b161959e7019..9655423bfa245 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c
> @@ -5587,11 +5587,8 @@ register_ftrace_function_probe(char *glob, struct trace_array *tr,
>  						      entry->ip, data,
>  						      &probe->data);
>  				if (ret < 0) {
> -					if (probe_ops->free && count)
> -						probe_ops->free(probe_ops, tr,
> -								0, probe->data);
> -					probe->data = NULL;
> -					goto out;
> +					mutex_lock(&ftrace_lock);
> +					goto err_unlock;
>  				}
>  			}
>  			count++;
> @@ -5634,12 +5631,17 @@ register_ftrace_function_probe(char *glob, struct trace_array *tr,
>  	if (!probe_ops->free || !count)
>  		goto out_unlock;
>  
> -	/* Failed to do the move, need to call the free functions */
> +	/*
> +	 * Call the free functions for the @count new functions that were
> +	 * initialized. The other functions of the probe still use its data.
> +	 */
>  	for (i = 0; i < size; i++) {
>  		hlist_for_each_entry(entry, &hash->buckets[i], hlist) {
>  			if (ftrace_lookup_ip(old_hash, entry->ip))
>  				continue;
>  			probe_ops->free(probe_ops, tr, entry->ip, probe->data);
> +			if (!--count)
> +				goto out_unlock;
>  		}
>  	}
>  	goto out_unlock;
> -- 
> 2.53.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
