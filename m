Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617249;
	b=XG4mCHABhMaOZ8fzb8bsEHKOfX4vQC1oOWqmVJync1QQPtyYF9cH8RH+lB4fdKqsgFoS
	 2daZoQib3ov5LO+AHTjr60JEGcsFtQbf+M0AZRWRdlDlCH9yMngQCLNAULvdy8s6Zeqin
	 aSHbto5fi9fyk3ce278FpQ8xsCCeGQ3xNSuaXbjIGDBHezCp6WHIdxdE2Xcwb5IjSXUPp
	 YNdk8m2x9AtOQKsYG0LXNxvHEl+lgvjPEK/34teI5IkjjbrtHFRQzia3Car2KxMbuTnIr
	 s9k5ugeZ5HnsNW33LohZzDl+mAM77+6dHnhrJ/nJmolucskNeP0NT9+ayjwsdzvdepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617249;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=ul5pF8mTjAY9xAgnhnOb12ttrdWH/lLS+XC1I9Ph9CY=;
	b=iL7R4/eqFWlbe5D3A8tv+QprTgbN7Zl9YsQ2CviCiqiFUaYd6IBbpsF2yUdf9NuSwk/m
	 mcV5tvfu2dLN3W4Ml8vLCL87tWwERjKkT1mAC1LjiKwI1Amp1Qm2TwKntGSP9O5drJHih
	 PEZzTSwwLS+by9oI2e9AgI7OyXzr/iqY6Km9CKB+FCX0vPKDi7c1MW30zQIsNtNsxh20D
	 VTKwgLiWy6UemQqJprC/FRKLfMlVJLrpKVNEItg4IRw00b2vGG5fDFFcCxo0x6QsubtYW
	 5pRP4HwZcURko3IWaRZcDelQEj4D+TK7oR7p14r18Pr4z0dJXgxwRnxhH0Tvpaj2oZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nV99MxXD;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80344606A32D;
	Fri, 18 Dec 2026 18:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80344606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nV99MxXD
Received: from omf01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B3C5980908;
	Fri, 18 Dec 2026 18:07:20 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf01.hostedemail.com (Postfix) with ESMTPA id E46166000F;
	Fri, 18 Dec 2026 18:07:18 +0000 (UTC)
Date: Fri, 18 Dec 2026 13:07:17 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Carlier <devnexen@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tracing: kdb: Do not truncate trace_flags in
 ftrace_dump_buf()
Message-ID: <20261218130717.20893014@gandalf.local.home>
In-Reply-To: <20261218054058.11514-1-devnexen@gmail.com>
References: <20261218054058.11514-1-devnexen@gmail.com>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: E46166000F
X-Stat-Signature: cykzp51air8eb9xc1fa9pka5krmin6uk
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19wwcAgDGiSHdjn3a9Xc0A8BQVex8EmRcQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ul5pF8mTjAY9xAgnhnOb12ttrdWH/lLS+XC1I9Ph9CY=; b=nV99MxXDbtVGKuLMNNvqHkLAafE4oo+Ecfp99W+G59eYV/NZMAyZgKHf+pWnJCNzxoouebDzproABDeZk7J59FRUypZSi9zZ35Uj0FNaTrZDi1UxCuqyelTbBn3jr2sfFQZA9SeTcSx6Ny4fsLbbkT1tFKEXM6ulGYzXcNBXIro=
X-HE-Tag: 1797617238-120703
X-HE-Meta: U2FsdGVkX1+haBdG0gbpUSOo3u5zqQPDVg/VA+0iAsQCYzbdAS6E+TYfeKmn1V1O4mqNghFgrx7QHPKU4YKzJhjUrP1+S30QJgU26NmAJ3GzXEhqc1Aq/Hi6S1bcF35rAX9SGW3ME8k6htWGm7oeEFggEhyMPzZzh0vlPmZYXQkKsianhlUuHr8RFfjoMTSoiLS4uhUg97ObmEg61N0lKKQu5/pVC3a2UnwBn3SbINrIeWswAvMLB/tbu/MflqtgqlpbNRxK2j/d+3uKM+p09yAS0MgV8b1jkdVmQzjJWbA8zCp7RWGFnC27CkzFUtzEQ3VppYqO2X1vefADiYf2SJYwrYu5z2nd9TWTAS06r/gIext7QBR5JQ==

On Fri, 18 Dec 2026 05:40:58 +0000
David Carlier <devnexen@gmail.com> wrote:

> ftrace_dump_buf() saves tr->trace_flags in an unsigned int and writes
> it back after the dump, clearing every option above bit 31 now that
> trace_flags is 64 bits wide.
> 
> Save and restore only SYM_USEROBJ, as ftrace_dump_one() does.

The way kdb does it is fine. There's no reason to update it, especially for
a stable backport.


> 
> Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
> Cc: stable@vger.kernel.org # 6.19+
> Signed-off-by: David Carlier <devnexen@gmail.com>
> ---
>  kernel/trace/trace_kdb.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
> index b30795f34079..0795e6da7c81 100644
> --- a/kernel/trace/trace_kdb.c
> +++ b/kernel/trace/trace_kdb.c
> @@ -23,12 +23,12 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
>  static void ftrace_dump_buf(int skip_entries, long cpu_file)
>  {
>  	struct trace_array *tr;
> -	unsigned int old_userobj;
> +	u64 old_userobj;

This is the only change needed.

-- Steve

>  	int cnt = 0, cpu;
>  
>  	tr = iter.tr;
>  
> -	old_userobj = tr->trace_flags;
> +	old_userobj = tr->trace_flags & TRACE_ITER(SYM_USEROBJ);
>  
>  	/* don't look at user memory in panic mode */
>  	tr->trace_flags &= ~TRACE_ITER(SYM_USEROBJ);
> @@ -77,7 +77,7 @@ static void ftrace_dump_buf(int skip_entries, long cpu_file)
>  		kdb_printf("---------------------------------\n");
>  
>  out:
> -	tr->trace_flags = old_userobj;
> +	tr->trace_flags |= old_userobj;
>  
>  	for_each_tracing_cpu(cpu) {
>  		if (iter.buffer_iter[cpu]) {

