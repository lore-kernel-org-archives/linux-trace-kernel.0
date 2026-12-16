Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457484;
	b=AhPOwonjuGFU7tzgCjObsnMDlKoCc53f16KzKWS3hgedogp1wYvRkcnep+0VajHQdxF3
	 ac5rLxSvONZ0WrBj/xxY9mLLIcyrE8ke+FSA/5tX3jN9FAqntOSgP0lDu+p5mL3gYRvX2
	 02/GqeB+jhio+9ytpRDk00o7lRY3iShJ7XdLk5VoiyLxFYXjY4JuSda40MPvXb+521OVM
	 l1kVC+ADwwedKmQjMOXIYv3xSuNER2zIr/aBzv9n3ZxflW3Qr0x5vg2Y4zR7ORgGNHkBY
	 xhWvRPV9SE4vyVP4/zdyTuT9xzYyGIgEO16W/g+MiWH+Ty5kegsbvbDImaHVQkGmAPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457484;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=i5HbXmXKdm7cFEMwRGpHN/9WZWM+hZGYp6eG80A8rYQ=;
	b=n9IWi9WgblxLILyckvb0XhBWBOcvzZVoOBmvwvN6mJSrDHowh7pRynXdu3T4zq3XKdFm
	 4TzaiKkDMqAfAhhRB4M9WUN8kaQLsZbg6WPZIH6kn6ibDE/x3DcNhXNPUtomBzRlEpX45
	 vNEmEx+YLkmnnX8pB35oQQvcuXtVAyXGsLH0bOv8Z1qVztwG6cy5zshkP7irxS40LHhzr
	 7Yzf8Zs+GuwGV5UE5cW+Ah1s7Vua7y1AiKGbGZTFeoFeae3nCotFVL5FIJS/uOJFZ927Z
	 IObDNjYRkj3WRfo35Tv2rnFWo38Wbe1c6MqslaeuUA4haYSXLHqMfm0ZW1piY0ZNbhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=IU1xcPRE;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B7E606A33E;
	Wed, 16 Dec 2026 21:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B7E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=IU1xcPRE
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 71C821C455B;
	Wed, 16 Dec 2026 21:44:38 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id AD94120028;
	Wed, 16 Dec 2026 21:44:36 +0000 (UTC)
Date: Wed, 16 Dec 2026 16:44:35 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Liu Zhenlong <dragonliu2018@gmail.com>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer
 string filters
Message-ID: <20261216164435.37bfaad9@gandalf.local.home>
In-Reply-To: <20261216073122.72937-1-dragonliu2018@gmail.com>
References: <20261216073122.72937-1-dragonliu2018@gmail.com>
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
X-Rspamd-Queue-Id: AD94120028
X-Stat-Signature: 8abchkkwhhk6i89p6zn8nsgezbg6emub
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+aVadyS+I0330v1OUyajepbp3t6AeIPEo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=i5HbXmXKdm7cFEMwRGpHN/9WZWM+hZGYp6eG80A8rYQ=; b=IU1xcPREMGchdnCh5nVclZLKt4AeRVd+epuAe8+C8HoQxto72McvgH5NyqJ25HvI2ZULXcDm9xmfrXNDGf1xwIZg9yz45jN7OSrM/+C/kEM/Pcl/gxoOtzIYp1XBTgc5/PYfDMCDa1sZ3kT6QJi5FNN2E86UfzDi6zt1lo6Gkuk=
X-HE-Tag: 1797457476-311026
X-HE-Meta: U2FsdGVkX19PUZhkN5gKSBcsX+tc4ywGYF8xvu3k3aLfY8MB5UCDAECQT/tmlRPRktOJkjCHvG7B4E/upzt1axjSPmpDRJTmNLjWdyq2tDALYx1NRWZXUSW1XcqunGMfX3Kfndio5+/Wy4nTzd5ne+2Jsn27xUO9tpIplfBaia3X/ZlDZScMkt8dpjwOW9rFkoTphRq7EV5kqEqhYCnTrFVsIHEHbHgJGHwufpQ+VXyz40rm33HsxXoOr3uDTsWeOMaXmeiblNzuKbzAU0plyWX52iDpvOBSfyyRIY7RZlcuOwFEysltGmnLElnbphZc7vEvHU8J5feHEu/PnEKeR5F2WbIuFY+0WUID3vEMPFLhj3mxvV2zpp94UnHSO5V7

On Wed, 16 Dec 2026 15:31:22 +0800
Liu Zhenlong <dragonliu2018@gmail.com> wrote:


Note the tracing subsystem uses capital letters in the subject:

  [PATCH] tracing/filter: Avoid redundant strlen() in pointer string filters

> Pointer string filters (char * fields and .ustring) copy the string into
> a per-CPU buffer with strncpy_from_kernel_nofault() or
> strncpy_from_user_nofault(), and then call strlen() on the copy to get
> the length for the regex matcher.
> 
> Both helpers already return the number of bytes copied, including the
> trailing NUL, so it is exactly the length filter_pchar() needs.
> Propagate that value to the matcher and drop the strlen(). This saves one
> linear scan of up to USTRING_BUF_SIZE bytes per predicate evaluation.
> 


> Compile-tested with gcc 14.2.0 (x86_64 defconfig, W=1). Not runtime-tested,
> as my build environment cannot boot the kernel.

The above comment can go below the "---".

> 
> Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
> ---
>  kernel/trace/trace_events_filter.c | 29 ++++++++++++++++++-----------
>  1 file changed, 18 insertions(+), 11 deletions(-)
> 
> diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
> index 2b040131fd90..096b50056be0 100644
> --- a/kernel/trace/trace_events_filter.c
> +++ b/kernel/trace/trace_events_filter.c
> @@ -803,10 +803,11 @@ struct ustring_buffer {
>  
>  static __percpu struct ustring_buffer *ustring_per_cpu;
>  
> -static __always_inline char *test_string(char *str)
> +static __always_inline char *test_string(char *str, int *len)
>  {
>  	struct ustring_buffer *ubuf;
>  	char *kstr;
> +	long copied;
>  
>  	if (!ustring_per_cpu)
>  		return NULL;
> @@ -815,16 +816,19 @@ static __always_inline char *test_string(char *str)
>  	kstr = ubuf->buffer;
>  
>  	/* For safety, do not trust the string pointer */
> -	if (strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE) < 0)
> +	copied = strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE);
> +	if (copied < 0)
>  		return NULL;
> +	*len = copied;

No need for the extra variable. Make len long and:

	*len = strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE);
	if (*len < 0)
		return NULL;

>  	return kstr;
>  }
>  
> -static __always_inline char *test_ustring(char *str)
> +static __always_inline char *test_ustring(char *str, int *len)
>  {
>  	struct ustring_buffer *ubuf;
>  	char __user *ustr;
>  	char *kstr;
> +	long copied;
>  
>  	if (!ustring_per_cpu)
>  		return NULL;
> @@ -834,8 +838,10 @@ static __always_inline char *test_ustring(char *str)
>  
>  	/* user space address? */
>  	ustr = (char __user *)str;
> -	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
> +	copied = strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE);
> +	if (copied < 0)
>  		return NULL;
> +	*len = copied;

Same here.

>  
>  	return kstr;
>  }
> @@ -853,12 +859,11 @@ static int filter_pred_string(struct filter_pred *pred, void *event)
>  	return match;
>  }
>  
> -static __always_inline int filter_pchar(struct filter_pred *pred, char *str)
> +static __always_inline int filter_pchar(struct filter_pred *pred, char *str,
> +					int len)
>  {
>  	int cmp, match;
> -	int len;
>  
> -	len = strlen(str) + 1;	/* including tailing '\0' */
>  	cmp = pred->regex->match(str, pred->regex, len);
>  
>  	match = cmp ^ pred->not;
> @@ -870,12 +875,13 @@ static int filter_pred_pchar(struct filter_pred *pred, void *event)
>  {
>  	char **addr = (char **)(event + pred->offset);
>  	char *str;
> +	int len;

	long len;

Works too.

>  
> -	str = test_string(*addr);
> +	str = test_string(*addr, &len);
>  	if (!str)
>  		return 0;
>  
> -	return filter_pchar(pred, str);
> +	return filter_pchar(pred, str, len);
>  }
>  
>  /* Filter predicate for char * pointers in user space*/
> @@ -883,12 +889,13 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
>  {
>  	char **addr = (char **)(event + pred->offset);
>  	char *str;
> +	int len;
>  
> -	str = test_ustring(*addr);
> +	str = test_ustring(*addr, &len);
>  	if (!str)
>  		return 0;
>  
> -	return filter_pchar(pred, str);
> +	return filter_pchar(pred, str, len);

As this would be no different than:

	*len = copy;

which both do a conversion from long to int.

>  }
>  
>  static __always_inline int filter_dyn_string(struct filter_pred *pred,
> 
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a

-- Steve
