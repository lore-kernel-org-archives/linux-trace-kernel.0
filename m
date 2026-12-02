Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232717;
	b=XcNcHmyimpAsRuOPrqOboARMP9sNpuv2DL5aJwIy6FyT/V1d4wqGChUe+e+jArjJSDZw
	 radJolSWd+AJ05/Y3QA+Emtvyu0XtTvBSZOx3DAROEpWxP5Nv38hAlXcFeTyp5wtbovgh
	 Ds0i6qJ7a28CD94cu+xbD+gg6Mh7eAu1SMazM4U0YBkTwyspoIj7YyrRXod0C5Cij02FY
	 cH+P5bv/YmAvHh5WzoGqSRtqj17p87C1aYj6qWePBogXBNRmc3PWaSIwvE8pGNJDuAusE
	 bzLbXkyW97nZsJyYYNardHLVnd5uWrsBB0b+1iAjvwt6/hgxASkBkxjuAi8jP4R0bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232717;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=UijTFoYO6WG/5odHRU6jIqBrMdbFPzeslfb1k8Bzb1M=;
	b=GmzwJGqT91T7UsTyhrO5XlOVAnrPGYTj/C3nFSN7amgyvDSYXaRHKFQLZowhqcnvI67u
	 dr+iw3KtvaofXo6sMCNigpw7r7AP9KauNVNOLHtu2jJS1lOPHRyMH5iDR3k+4gHU5gOgO
	 1id7UqyxqaiVGfWt2wce7Bt7IexYcw+E0dsxIkgPZCA8q68mNM/NntSf0RK6P4Y994/WU
	 3aeYRlHYpsFFAjxRq1ZxAiU0nHtSaFI1lEZg+L5T4Y7eN7a56nSKSX7gxt91PSk0ENKrN
	 gM3wuWRt3nS7B28yy+QnFMI7yKiod6qdLAXFSyu0Mkv8Jr/HH3zcqKaokP26Pf/qe0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WING3AmE;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6916D606A323;
	Wed,  2 Dec 2026 17:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6916D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WING3AmE
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EF4E0140430;
	Wed,  2 Dec 2026 17:31:54 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 367DA2E;
	Wed,  2 Dec 2026 17:31:53 +0000 (UTC)
Date: Wed, 2 Dec 2026 12:31:51 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] tracing: Return EOF instead of blocking on empty
 readonly instances
Message-ID: <20261202123151.3a21c561@gandalf.local.home>
In-Reply-To: <179622392524.9100.16116215155087290630.stgit@mhiramat.c.googlers.com>
References: <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com>
	<179622392524.9100.16116215155087290630.stgit@mhiramat.c.googlers.com>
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
X-Rspamd-Queue-Id: 367DA2E
X-Stat-Signature: 7p7gq8d8feiz8r3f5gzm3i7h9sqn7yk8
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+QdLeMU5YlykYtHbFmav4qOGslAyq+Z7c=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=UijTFoYO6WG/5odHRU6jIqBrMdbFPzeslfb1k8Bzb1M=; b=WING3AmErpuLXhnJkdkG394UehP23doqL3fJ/RLHVQKczk0T+HOQ3csMADIJiCXGp570bQRnLIG66kjAWzO/zW6wWckfLt9NZr2cQcOFFKSjkN6lqb1gG9itt9pWr7Byr1mTb7/BDtiuPtPAKeDTMCh/XhPz3ucMjJhheQQP0so=
X-HE-Tag: 1796232713-835297
X-HE-Meta: U2FsdGVkX1/p6syXXxIXz0Hzhq0rS97Xd2rNEaOvR5ubLYqt5pIjSYw0V54qX8nnq/EJtKFVmISI5GLMMS9AZMQtKK2wK0fnD+Hm4+kevp3IR6e+hM3NWdhGdN0MctMs0ciY8dL/+O+L/2LIQq74klyBcY7F+5Z+LcIODft9XsrSaDOdWBr5hSTiUm6HaSpTIPvdbxg85wHptUMIF/bUZGrxfxUap2hD1H/sHMIzmtUfqiEkjRY5xzEj9t8isQ6z0KnuCm5w/Gg67DadLBOvqBprxLvY67WJt2GLOEIq84Rk7fh6BheER59hF0dlM4Vc7VnYE7K1oB/IjT+w1BVjKiM4PUftSrRL

On Thu,  3 Dec 2026 00:05:25 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> ---
>  kernel/trace/trace.c |   18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index fa65ef8d7fbe..1a355f919fdb 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -5373,6 +5373,10 @@ static int tracing_wait_pipe(struct file *filp)
>  			return -EAGAIN;
>  		}
>  
> +		/* Readonly instances can never receive new events. */
> +		if (trace_array_is_readonly(iter->tr))
> +			return 0;
> +
>  		/*
>  		 * We block until we read something and tracing is disabled.
>  		 * We still block if tracing is disabled, but we have never
> @@ -7162,6 +7166,9 @@ ssize_t tracing_buffers_read(struct file *filp, char __user *ubuf,
>  			if ((filp->f_flags & O_NONBLOCK))
>  				return -EAGAIN;
>  

If the buffer is read only, even if the flag has NONBLOCK set, I think it
should still return zero. As it will not get more data, right?


> +			if (trace_array_is_readonly(iter->tr))
> +				return 0;
> +
>  			ret = wait_on_pipe(iter, 0);
>  			if (ret)
>  				return ret;
> @@ -7375,8 +7382,12 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
>  		if (woken)
>  			goto out;
>  
> -		ret = -EAGAIN;
> -		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
> +		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK)) {
> +			ret = -EAGAIN;
> +			goto out;
> +		}
> +
> +		if (trace_array_is_readonly(iter->tr))
>  			goto out;

It would make this change better, as the check could be before the ret = -EGAIN.

-- Steve

>  
>  		ret = wait_on_pipe(iter, iter->snapshot ? 0 : iter->tr->buffer_percent);
> @@ -7407,7 +7418,8 @@ static long tracing_buffers_ioctl(struct file *file, unsigned int cmd, unsigned
>  	int err;
>  
>  	if (cmd == TRACE_MMAP_IOCTL_GET_READER) {
> -		if (!(file->f_flags & O_NONBLOCK)) {
> +		if (!(file->f_flags & O_NONBLOCK) &&
> +		    !trace_array_is_readonly(iter->tr)) {
>  			err = ring_buffer_wait(iter->array_buffer->buffer,
>  					       iter->cpu_file,
>  					       iter->tr->buffer_percent,

