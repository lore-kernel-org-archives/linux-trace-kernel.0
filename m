Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129220;
	b=CeEwlGDFwRhhhOgjYIlZnt8d2JG08THRusuqsXVgf4dItSayP28ClwBUohd1GBSjjuM8
	 pi6dS7nA66QV/zr/9pbTAqXdzm9moxYuXFTgURopvWH1+MD51u5UqgRU4pP0D9y0CJEm7
	 FXLxO86bA2Kf9Mnx3LgGXmISzatFHSt4pbDLyBOKR2E3z+iktJK5yJiEAkqyLAnfrYv1L
	 8X2EGhBjSGJxer7vJ2MmsrENB4BYNYetaiQ/1W7eEL3kA4rHqFnFQ7mok/Acjxxe3IKVA
	 mxbbuzKOpaBizJEJlfo8ie84Q8mw+46xAs9LCJyqUdNcxq5dXcDyr1zZAOcC7xHfIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ITjRC/1wy148r6d2x69Yb6VqNMUe4AITsZr9N/04sMU=;
	b=gX5cg1m+LJ/u5VL/JOyzjWgevKvBEMyVOxol8BG6HBc9KbcIz3dKY+CSmZZ7ZmBv3u6c
	 pFzugxKdeu5k9vWLeM7nkhQRTdP92csmKNfxVuUXr2Tzsd9hX/y10h18j7t3tKvza83FC
	 WCeED1zX4ZHwHNi3ZFWe5RDDp91WjfKEY8pv5Yb3Ch/jxapbsY1kv4hvl+J4ZQL71m940
	 GElbeo7C2KdQVIhJzhsgyHNPMcHY6Rtv4/f5M/rFC9MG2nz9iKMTpu0RTc9jQ8gxFzoXP
	 bKdjz9hYoUXBCB2aWuJIp0QPDbpU4Y82+52El6gJl8vcZ5L4oDH5rQ8NDpSinvy0pFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBJDNK7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC64606A31D;
	Sun, 13 Dec 2026 02:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBJDNK7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2331F00936;
	Sun, 13 Dec 2026 02:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129220;
	bh=ITjRC/1wy148r6d2x69Yb6VqNMUe4AITsZr9N/04sMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kBJDNK7vNzKxHDER7SjiaLA2LiqqU8B5uqomYi7pAZkqaiH9vCOLhyu50FZCQvS7Z
	 IMJrPeFr0xjfSpoHJ2ZFkKg3hHz16BMb6c5VpYwoNztyJguo4Jr9u9sUAxhZ9XCNiq
	 pTn6CrEbopwfp4O3a6cuTWaUfn+im3FgHlW7jfYsqk1fslcDKJTbqIvH1qxa29DqFh
	 zn8tsYkE301iKZfSR6oqS7AVzVHcvhvozlwTyOXO0GO/zdsjYzwdvtbkXIKfKEr23f
	 pNBlNP4nsEr9B6vE5Z42OpyW9NlyvLaoKZC+XB3Un3UVihMUKOyvT6+WcfQ5Lrg0gM
	 7XcAOUoHgIbJA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Fix double free of event probe data on registration failure
Date: Sun, 13 Dec 2026 11:33:36 +0900
Message-ID: <undine-1797129216976205008-8c2f824593bf07b5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <179703903735.1977124.4627732198425535429@skku.edu>
References: <179703903735.1977124.4627732198425535429@skku.edu>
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

On Sat, 12 Dec 2026 18:25:21 +0900, Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> event_enable_func() hands a newly allocated event_probe_data to
> register_ftrace_function_probe(), and event_enable_init() takes a
> reference on it for each function it maps. If the update of the probe's
> filter hash then fails, register_ftrace_function_probe() calls the free
> callback for those functions. Dropping the last reference in
> free_probe_data() removes the soft mode, puts the event reference and
> frees the data, and the error path of event_enable_func() then does all
> three a second time.
> 
> Let event_enable_func() hold its own reference on the data while the
> probe is registered and drop it once the registration succeeds. A failed
> registration can then no longer release the data, and the error path
> releases it once.
> 
> Fixes: 8d70725e452c ("ftrace: If the hash for a probe fails to update then free what was initialized")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Looks good to me.
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thank you,

> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> register_ftrace_function_probe() fails at that point when an allocation
> in ftrace_hash_move_and_update_ops() fails. The reproducer forces this
> with failslab fail-nth while writing
> "schedule:enable_event:sched:sched_switch" to set_ftrace_filter, which
> needs root in the initial namespace. The decoded report is:
> 
>   BUG: KASAN: double-free in event_enable_func
>   event_enable_func (kernel/trace/trace_events.c:4672)
>   ftrace_process_regex.isra.0 (kernel/trace/ftrace.c:5857)
>   ftrace_regex_write.part.0.isra.0 (kernel/trace/ftrace.c:5892)
>   vfs_write (fs/read_write.c:665)
>   ksys_write (fs/read_write.c:719)
> 
>   Freed by task 117:
>   kfree (mm/slub.c:6930)
>   free_probe_data (kernel/trace/trace_events.c:4527)
>   register_ftrace_function_probe (kernel/trace/ftrace.c:5643)
>   event_enable_func (kernel/trace/trace_events.c:4661)
>   ftrace_process_regex.isra.0 (kernel/trace/ftrace.c:5857)
> 
> The second __ftrace_event_enable_disable(file, 0, 1) on the error path
> then also hits the WARN_ON_ONCE(!trace_buffered_event_ref) in
> trace_buffered_event_disable().
> 
> Tested on trace/for-next 7765e45cb979. A reproducer is available on
> request.
> 
>  kernel/trace/trace_events.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 0d4195b43208..4e933420d426 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -4657,6 +4657,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
>  	data->enable = enable;
>  	data->count = count;
>  	data->file = file;
> +	data->ref = 1;
>  
>  	ret = register_ftrace_function_probe(glob, tr, ops, data);
>  	/*
> @@ -4666,8 +4667,10 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
>  	 */
>  
>  	/* Just return zero, not the number of enabled functions */
> -	if (ret > 0)
> +	if (ret > 0) {
> +		data->ref--;
>  		return 0;
> +	}
>  
>  	kfree(data);
>  
> -- 
> 2.43.0
> 
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
