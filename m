Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071521;
	b=nNKE0qOQcsMiBgQGJjWJhFTn+IPmUAZMQ8ZjuExPTRGxcY8lOCXCDdinIc5q5QflEA20
	 iMp2qdgrzfnEishYzYCUxUaZdLtSZ7bIh+46NYLwEYcTdZ4bg1F1HG2Q1GI141JLHqqra
	 yIdcHIeUUXVGTKDkfaBlpG0y+3UA0Xxs8UGub/lBgomZY+3j8ZDIbKpIc83+Orv3rZI8o
	 lphSBqXjRIHTwSxJbauBNtnGJ9WHMyMIuPkcQaxbIUUbRBq9lJg7fMkBnlSLRiMqWl4aa
	 NYAvpgd4atM6rFbSUf82ZI8nOpwXgZd2/MifgGRQvnBl7X/5zmE0f1riAWg5v+Iy2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SjJQSQAFaFyFU1ZTeS8h/UkhhZsPBNtV+9f1H1yOZOQ=;
	b=U6kZm6HYHXq3z4Z4MHP71Kd3y/q165MBLVWt4qOfHuJ0cWjYOxcEznX9gN7X2ZOtNrSD
	 5B0pPbPGyN6oGlSMgKcoWm1vjdmG7Gs5QlF2w1VFERx9WydgUQ2ugeqgNiKM+HCunRLi4
	 V4ORkoTP+m+P65zvP+ffFtnYhHfUYbiy2tg7927qmE4feVhS4cjqnC3tQu+v8I1rYGqSd
	 J30H5ABcEZgJBskIZCnvY5OsXfTY7oUEFTgG1tKSs6ke4skhkn+luB6RqCJ5ExgDvC2Z1
	 Dkr7PjDYwv8eaU3Q3HHmfhzbG7WRweHg29raU7VYyv1v/v58OxTfDYLX+0yam6PKVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHNOwcOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930D4606A327;
	Mon, 30 Nov 2026 20:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHNOwcOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2B61F00896;
	Mon, 30 Nov 2026 20:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071521;
	bh=SjJQSQAFaFyFU1ZTeS8h/UkhhZsPBNtV+9f1H1yOZOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EHNOwcOvX1DQe0EMKrhxTFNkZAakoblx14OllG7XzuwUdGGCDLkL+KSluOJRHcZFc
	 L6MvsTK+VtT2u09xRAR21MIwLgCKt2QL37LDKQtDn/wu9ECKDmwutATcu68g67Mkl5
	 GCuW30t353MI50J8SLn7Nkivh64cD0mV5IBPuW1W+yaweDaosG/pRPT5BaAmHyTvaZ
	 HubU2oSRxAWi0F5UKC3TXICx3uGC355eE0F6GVBMMCFC6BiFHixdvbUMA1wJb81015
	 OBeKcgwNxpG4BDUk8XCP1XHqs0q+S6Th9Cz0VbkNADZpwaIZqoAeGoNPaOv+W2lUf9
	 qT2yS3HINtlJw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: Re: [PATCH v7] tracing: Do not bother getting user space stacktraces for kernel threads
Date: Tue, 01 Dec 2026 05:45:18 +0900
Message-ID: <undine-1796071518414984404-768b099601b70498@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261130145215.347d42c0@gandalf.local.home>
References: <20261130145215.347d42c0@gandalf.local.home>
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

On Mon, 30 Nov 2026 14:52:36 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> From: Steven Rostedt <rostedt@goodmis.org>
>
> If a user space stacktrace is requested when running a kernel thread, just
> return, as there's no point trying to get the user space stacktrace as
> there is no user space.
>
> Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

Looks good to me.

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
> Changes from v6: https://patch.msgid.link/20250828180356.546256287@kernel.org
>
> - Make a separate patch from the user stack trace series. This patch stands
>   on its own.
>
> - Use the new "is_user_task()" helper function instead of open coding what
>   makes a task a kernel thread.
>
>  kernel/trace/trace.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index 926a2eb247df..181b565786a9 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -2280,6 +2280,10 @@ ftrace_trace_userstack(struct trace_array *tr,
>  	if (!(tr->trace_flags & TRACE_ITER(USERSTACKTRACE)))
>  		return;
>  
> +	/* No point doing user space stacktraces on kernel threads */
> +	if (!is_user_task(current))
> +		return;
> +
>  	/*
>  	 * NMIs can not handle page faults, even with fix ups.
>  	 * The save user stack can (and often does) fault.
> -- 
> 2.53.0
>
>
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
