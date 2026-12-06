Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585679;
	b=F2xiJsiYrxaU+snb+YP41aqTw3OUrDMXQmS3FCxS+0ftTC1f/Pn+nh4Sd6deTLWnmB4r
	 N2cJkXCg1qYuBuiaFBBSxjm7Bmfb0K5t1jBu+gXpy3sEc72xKg48hsX97cKCOI9mme3XH
	 nR47oMBiOwz7HkW27OJwgeZXaUXTh4uNBjnG/2Dh+TxyRslrcYrC+OvP7E8wExeZVqaeO
	 kIkU/lGe07tdeN7wxQBAyXk2Otv2boYKhnfhB3MUHOnBT0WkQ6VSh9Gpww8R58nyPiFcT
	 6I1MDKofqWrmBa893hGq+kbBlWAfBPHyIik8DwT0LsBSis7SqZrwVjCx7yPs3Wtgx9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585679;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=kxJQmHFIeRLd9Lm1713zz4AQQyQ/zAoyy7n5BZiVTf0=;
	b=bnPcTwET8omGU8RWF67Pnl7wpa19u8V4RfeW/Wx8gl8IAEa09H0lcSnEJx78mzJbLa4b
	 cTUMxMk1yzmSTwIy6gnMXpuQmv7oIKXZuylhApSsh2TOIO4YpaO1Clhr8tLegrYPGtlSL
	 lfNeJR4wiVfZ+mkvA5rFnnk8Fd1EUX2yk5xmHEtKH0FGEsx+ySsSJZXZ3blqXJdkTdivY
	 WiJy5covh/N85DLIQhLAWTHQFS8x6U37tkWuOEl3XP+tfMZ7MlUQMGWaoO92qltKYHGI7
	 tfLRGoY5eafsdGX39TjHJKK15YwBxEuUAjezpJYXK1+YDFXNHtULJ+EYnWt99PO4v4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=siFgdyX5;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E472A606A688;
	Sun,  6 Dec 2026 19:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E472A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=siFgdyX5
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6F2421C4244;
	Sun,  6 Dec 2026 19:34:30 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id 7C97520028;
	Sun,  6 Dec 2026 19:34:27 +0000 (UTC)
Date: Sun, 6 Dec 2026 14:34:26 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Chris Mason" <mason@kernel.org>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, jolsa@kernel.org, petr.pavlu@suse.com,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>, Daniel
 Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>
Subject: Re: [PATCH] tracing: Reject event references on coming modules
Message-ID: <20261206143426.6f1d5b35@gandalf.local.home>
In-Reply-To: <20261204130200.15208-1-mason@kernel.org>
References: <20261204130200.15208-1-mason@kernel.org>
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
X-Rspamd-Queue-Id: 7C97520028
X-Stat-Signature: c59fzh4w4ryn9n8hmqe8jxsckp9crfum
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+5sgZpuLVckOMfCS3SdGtI2HDnh+hIPbI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=kxJQmHFIeRLd9Lm1713zz4AQQyQ/zAoyy7n5BZiVTf0=; b=siFgdyX5ktAc6YE1yGNW+LQ7pmNmVSOTjs6ebE8y9jV0x0VlaZlLcI4cHzpIi2GF4bdvKXKkRvAhRNPLsYonNM0FTWVy9A2qk3nEvOMPGn1+i+zitPN97mg3xGn/SH5adi7xMRUYUwCXI1hHbnpSlKNMJ0xSfxTptQ1hXYhiJQ0=
X-HE-Tag: 1796585667-97381
X-HE-Meta: U2FsdGVkX18Q/VnSDskiIrXe+PrnZKJdjGGgmEt4G+Md56UQ3oBGfGevW+0xhMXqPtF7mobrH1GSe2uwi7twMLIoahJlWdXPa/4TJ5ZPXRmbEcVJG0s8G2IX19Y/TVYBwJTVTrclI81DKiVZV1J3OCgKE8DUSU4R5yir2RG6dcfYPQ3/DuITNyTpsXa+o8/j6384ijkRpM7s7zGFnFi8/s6WBgf5w8UQALIDSBxPD5vWIPcBGdWRtIUCYyzqYKStQ3dSYajJA4YWzSZtDvgmqFqslN9Qesp84D5YChcabjtefjU4AL4PUmYBR/tpfV0nBcsPOEO08SsPtzSHjddwWLTBjn2GuLO4

On Fri, 04 Dec 2026 10:03:49 -0500
"Chris Mason" <mason@kernel.org> wrote:

> perf_trace_destroy() hits a use-after-free on p_event->tp_event if the
> trace event's module fails to load after the perf event was opened.
> 
> tp_event points into the module's data, and the perf event holds a
> module reference to keep it valid. But a failed load frees the module
> without checking refcnt, and try_module_get() in
> trace_event_try_get_ref() succeeds for a module in MODULE_STATE_COMING:
> 
>     module load                       perf event
>     ===========                       ==========
>     prepare_coming_module()
>       trace_module_notify()
>         trace_module_add_events()
>                                       perf_trace_init()
>                                         trace_event_try_get_ref()
>                                         p_event->tp_event = tp_event
>     do_init_module()
>       mod->init() fails
>       free_module()
>                                       perf_trace_destroy()
>                                         tp_event->class
>                                           /* use after free */
> 
> The fix used here is to take the module reference only once the module
> is live.
> 
> Fixes: 1c024eca51fd ("perf, trace: Optimize tracepoints by using per-tracepoint-per-cpu hlist to track events")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix, on top of v7.4-rc5.  Jiri flagged this
> as a potential bug in a different thread:
> 
>   https://lore.kernel.org/all/axKQe6swZjR5d65A@krava/
> 
> AI generated tests reproduce it with KASAN, and it's gone with this patch.  The
> ftrace selftests give the same results as before.
> 
> While a module is loading, perf_event_open() on its trace events now fails with
> EINVAL.
> 
>  include/linux/trace_events.h | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
> index 7a0aa23825de4..93fe5ffc43e3f 100644
> --- a/include/linux/trace_events.h
> +++ b/include/linux/trace_events.h
> @@ -428,10 +428,16 @@ static inline bool trace_event_dyn_busy(struct trace_event_call *call)
>  
>  static inline bool trace_event_try_get_ref(struct trace_event_call *call)
>  {
> +	struct module *mod;
> +
>  	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
>  		return trace_event_dyn_try_get_ref(call);
> -	else
> -		return try_module_get(call->module);

Hmm, isn't this a bug in the module code?

I mean really? It's not up to the callers to know the module state to know
that it got a reference or not. If it returns true, the caller should
assume that the module WILL NOT GO AWAY!

-- Steve


> +
> +	mod = call->module;
> +	/* A failed load frees the module despite references */
> +	if (mod && mod->state != MODULE_STATE_LIVE)
> +		return false;
> +	return try_module_get(mod);
>  }
>  
>  static inline void trace_event_put_ref(struct trace_event_call *call)
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

