Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959790;
	b=ZyMtIwanrO/n23IMcxmBnu9F3fOVSjFm16QqMlZtvhFz059Xk7v9iXgIPyQ0wcYwuQDr
	 GoDE3zOo3fFIkwt5qytlYwMtLQ80eP87G3pXGEegEWUOrzUlq/IDFHSS+YACkQhZoJ3MH
	 yavIHr7wfvOaHobIIc0yLl6AbDkFiZ6vsL4QZBe1i5W0z6rf3bmdd73XYFZ8xyofc5oxu
	 vnPdo3AuNngLNwtH+tGr3v1R9kw6fHN/2umxKgVEJNOuuHif0tUDGuOU21/UnNpFJKoFK
	 Mcx8BTjmoiBIhqZQEfUxx+ugNVHfzCltUYOijERaOR9LXz+WpQ2OrSx1d5+v3bE79lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959790;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Status:
	 X-Rspamd-Server:X-Stat-Signature:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=bmYm4mGJxTZY0F00watxvRflJSh1IjMvRFutosaCfrs=;
	b=XVlO1UWrUEXqlMlQL+KP0foQn8IgvG0E/fQXDNXP97rbmfkzWwYqZRZOz6FcE6il8iyC
	 59Sc0gHPUaW99gKbnJFmWqibLMo4OnrEO5KW6NBzZRJu1F0/rJhZw0DOhGTcnrj0o2L4/
	 NIakXGzYVgej6PyezXPG+Y/R2JCClMjXt5vkDLcTnugTsD5HLXHUuUBxEkRgnD+n0YfeN
	 +hoAS1SVTHMTHvXqHjvqlfsl+1+KyGxrO4piH0N7UXIf2WRJhflaScQqyIYPunVFR7m7Q
	 i/1lziVu8DSfjA6QFSITFMweXZoq6g64EOaR1dCkQGmvqoFqLJ7gFk7WnXqPihzUB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=NVjGi+vA;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1526606A31C;
	Sun, 29 Nov 2026 13:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1526606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=NVjGi+vA
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4361DA82AD;
	Sun, 29 Nov 2026 13:43:02 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 9D21D2F;
	Sun, 29 Nov 2026 13:43:00 +0000 (UTC)
Date: Sun, 29 Nov 2026 08:42:53 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Jaewon Jung <jaewon8868@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Check for overflow in buffer_subbuf_size_kb
Message-ID: <20261129084253.479418da@robin>
In-Reply-To: <20261129132918.852689-1-jaewon8868@gmail.com>
References: <20261129132918.852689-1-jaewon8868@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Queue-Id: 9D21D2F
X-Rspamd-Server: rspamout08
X-Stat-Signature: cjmnz8xh9skd9fzb956r98ogrgiysynq
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18m10Xyru/25KGZiZkqE0EaWUaP/fIMQMM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=bmYm4mGJxTZY0F00watxvRflJSh1IjMvRFutosaCfrs=; b=NVjGi+vAU6/q3IEoF9cNgLTLIjReUjLtq3OGLXijIpWtZn2GvM/YjAi8ajS4CrtUsfCP2yMmBqWHiywMdrLHASFV+MemgZJIq5FOnr1xzQmHYGNoQ8WWJxdWyFhg16B5szuvbBS/GH2ZsDABR3Zt6TcSfBsZNE+lrITuhqf23BA=
X-HE-Tag: 1795959780-748144
X-HE-Meta: U2FsdGVkX18D2CXMsa+K4PXOmRPGtuW1Yl4H9DdSc1Xq/RFR/cz7OFHYxAVunUFbQfOSPSdsALAagKybeRseaZ/qczFK2AmeNFb85cPg28rSYb4a8ZCxRtr0pRN+4C+R9J7YBIFFmsJukIfaTopvki7NfDqrtkSZyCPCNjYRX7qGFTqy/iJexS4eBOabvdCyuuhXJMrD9ssfnZhkbjubCwsm30uXo3ZVrgf6HYbrQtTiQv9th5zZ494Vktx5KB7hNHRvqnbSC9WGC/55FPBId5iJnws49Py+WYbQcl0JKiiMCX3UnhNTUFk85FBF1RoHhKJV/iJK8ODoG6CkpurAEtZ+JCY8oKi1

On Sun, 29 Nov 2026 22:28:56 +0900
Jaewon Jung <jaewon8868@gmail.com> wrote:

> The KB-to-bytes conversion in buffer_subbuf_size_write() can overflow and
> wrap a huge request to a small value, which then passes the page-order
> limit and sets an unintended sub-buffer size.  Check for it before the
> multiplication.
> 

If someone wants to put in stupid values, let them get stupid results ;-)

> Fixes: 2f84b39f4847 ("tracing: Update subbuffer with kilobytes not page order")

It doesn't break anything if an overflow happens so this patch doesn't fix anything.

> Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
> ---
>  kernel/trace/trace.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index 65b9d67647e5..45cffadd52f6 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -8337,6 +8337,9 @@ buffer_subbuf_size_write(struct file *filp, const char __user *ubuf,
>  	if (ret)
>  		return ret;
>  
> +	/* Reject values that would overflow when converted to bytes. */
> +	if (val > ULONG_MAX / 1024)
> +		return -EINVAL;

It would be much better to just calculate the max and test against that:

	/* Max size allowed is 128 pages in kilobytes */
	if (val > ((128 * PAGE_SIZE) / 1024))
		return -EINVAL;


-- Steve


>  	val *= 1024; /* value passed in is in KB */
>  
>  	pages = DIV_ROUND_UP(val, PAGE_SIZE);

