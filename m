Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072926;
	b=Y6CbA0W9iLc1JldNKqUxo+OHyyztN8+vC0haXZHXOocBxuKnM+bKfpew4j9nZW1od3WS
	 HU5Payiak7OCpTdNP1mzAGrkqI1sg9KJiQT0Vx1oGbnApISimA6fg0HAEdyMJxv7QXXPI
	 +O4zx67rUQoCTFJe3Xpysqh0k0Wu9saIXQIXjMXUyUkzaoti/pH8DlWDIvsdFGNx7P74x
	 VL/+obajvivgWn4XpgIvRaL7c+Kpifk7y1uxzAf5Bwyv3W0ACfk3EcdbNpWojWXMSwUme
	 aT0AQSC5Gw2qNjoY12v61Dx8RU0f63aPUsLE9nb3WSBFDwNNp+yI1Lf3cenqb9nM5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072926;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=iSaK6pRGQCSOG9W/qo4eQtSKm1iAoD3hxlrnHJrNiQM=;
	b=BvCB5K+pxsW0225nKVfYfUa9fwIvICzR7MtOHK5KARM2GFQAuDJSrh/Zjonfd7Vzve+T
	 WqlBsK0m7LG47+i4MJx9PYrbrduwdzjv1uD1X26DsL/sAIBuV3Ced2w6A+awOfMNRpNuQ
	 0dbVXLHj0tp/oz79bQUpZyG8yYE7zkf8EspqtyodusuxJ4nQLNg7/jlNU7lD0yJp1RcJL
	 3JQUsaRDmMAxI0/dwwtufzNLXZYogHnXf/8Kr65HhQyyPI+IH7ohZ6DVO3tmladzSVFuH
	 b5skRPm5SlJqzylCbYzPDK5fxk6Z3vKcGpBwDrju+beLA1dJ6K0QeK4h2WbwSA1vrtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=2nWQUtMZ;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BEF606A31A;
	Mon, 30 Nov 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=2nWQUtMZ
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 642351A0B50;
	Mon, 30 Nov 2026 21:08:43 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id EEAB320015;
	Mon, 30 Nov 2026 21:08:40 +0000 (UTC)
Date: Mon, 30 Nov 2026 16:08:39 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Temitope obabi <obabitemitope765@gmail.com>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, dhowells@redhat.com,
 brauner@kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH] cachefiles: Remove unused cachefiles_prep_read
 tracepoint
Message-ID: <20261130160839.7a07359f@gandalf.local.home>
In-Reply-To: <20261116154852.7765-1-obabitemitope765@gmail.com>
References: <20261116154852.7765-1-obabitemitope765@gmail.com>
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
X-Rspamd-Queue-Id: EEAB320015
X-Stat-Signature: dgttpfs851q4duppgcorz3fjdsxwagdr
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19d0CAD0TwQXKYVj4WfhhwzHI7L4go2HiY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=iSaK6pRGQCSOG9W/qo4eQtSKm1iAoD3hxlrnHJrNiQM=; b=2nWQUtMZF+9W0NwR4ZDnr3vMLbAHebbqwOabo5SAo0Pm7jrsuCoxFexg6NApkNcdDy8xYGWtUHMvm8DxQBVI9Fzk5YJ8cJkACWB9j6NegIXO98KHxr+ETeWOMo606bc7qxJlASMYwvfsK9DGN3na1tU43NlQjxfPC+nMVvv3MLo=
X-HE-Tag: 1796072920-297524
X-HE-Meta: U2FsdGVkX196IuJcP5ANqcfvl9yN1bQrY2F6KvSlhPZIW7xqncfMv55DTFRLi5QQEix5vs16jCZa5CV4GReIq7MM+6ev8GObOO443ch0YO7HA4zlbUqiFkfE9LyHXHPGaL+mmOrY4fQJPIeX3KNIK9EBRNA8P0gu+Rq/2CztG9ZaWY59Ucq3ciTY0ycdhMg1nl2x501Osh48y2gciNZlEyEMPfomADY4iQkvHTSAqReDj5NkvqoKCSBJbXzUt+W1sM6BzGWN0hpQQ33IbqjOnmr0Oc5zHR0EQ/TY3qv/Uxa6sXYERIP/mK2MxyrR7LTIvt6tp9Kf62OZi6mJzqc/PkNGulSgMscZxDGcuZDNz6m8NCwWEIX6C20MXPN6uJB51uruLyLyq7A+AxmPEhsJVg==

On Mon, 16 Nov 2026 17:48:52 +0200
Temitope obabi <obabitemitope765@gmail.com> wrote:

> Nothing calls trace_cachefiles_prep_read(), so the tracepoint is
> unused. Remove it, along with the cachefiles_prepare_read_trace enum
> and its name table, and the entry in the BPF raw tracepoint null-args
> table, which exist only for this tracepoint.
> 
> Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map for most use cases")

So the above commit removed the use cases of this code?

If it's not used then it should be removed.

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve


> Signed-off-by: Temitope obabi <obabitemitope765@gmail.com>
> ---
>  include/trace/events/cachefiles.h | 64 -------------------------------
>  kernel/bpf/btf.c                  |  1 -
>  2 files changed, 65 deletions(-)
> 
> diff --git a/include/trace/events/cachefiles.h b/include/trace/events/cachefiles.h
> index a19233e8ae78..8380a4156c4e 100644
> --- a/include/trace/events/cachefiles.h
> +++ b/include/trace/events/cachefiles.h
> @@ -72,17 +72,6 @@ enum cachefiles_trunc_trace {
>  	cachefiles_trunc_zap,
>  };
>  
> -enum cachefiles_prepare_read_trace {
> -	cachefiles_trace_read_after_eof,
> -	cachefiles_trace_read_found_hole,
> -	cachefiles_trace_read_found_part,
> -	cachefiles_trace_read_have_data,
> -	cachefiles_trace_read_no_data,
> -	cachefiles_trace_read_no_file,
> -	cachefiles_trace_read_seek_error,
> -	cachefiles_trace_read_seek_nxio,
> -};
> -
>  enum cachefiles_error_trace {
>  	cachefiles_trace_alignment_error,
>  	cachefiles_trace_create_nospace,
> @@ -163,16 +152,6 @@ enum cachefiles_error_trace {
>  	EM(cachefiles_trunc_shrink,		"SHRINK")		\
>  	E_(cachefiles_trunc_zap,		"ZAP   ")
>  
> -#define cachefiles_prepare_read_traces					\
> -	EM(cachefiles_trace_read_after_eof,	"after-eof ")		\
> -	EM(cachefiles_trace_read_found_hole,	"found-hole")		\
> -	EM(cachefiles_trace_read_found_part,	"found-part")		\
> -	EM(cachefiles_trace_read_have_data,	"have-data ")		\
> -	EM(cachefiles_trace_read_no_data,	"no-data   ")		\
> -	EM(cachefiles_trace_read_no_file,	"no-file   ")		\
> -	EM(cachefiles_trace_read_seek_error,	"seek-error")		\
> -	E_(cachefiles_trace_read_seek_nxio,	"seek-enxio")
> -
>  #define cachefiles_error_traces						\
>  	EM(cachefiles_trace_alignment_error,	"align")		\
>  	EM(cachefiles_trace_create_nospace,	"create-nospace")	\
> @@ -210,7 +189,6 @@ cachefiles_obj_kill_traces;
>  cachefiles_obj_ref_traces;
>  cachefiles_coherency_traces;
>  cachefiles_trunc_traces;
> -cachefiles_prepare_read_traces;
>  cachefiles_error_traces;
>  
>  /*
> @@ -468,48 +446,6 @@ TRACE_EVENT(cachefiles_vol_coherency,
>  		      __entry->ino)
>  	    );
>  
> -TRACE_EVENT(cachefiles_prep_read,
> -	    TP_PROTO(struct cachefiles_object *obj,
> -		     uoff_t start,
> -		     size_t len,
> -		     unsigned short flags,
> -		     enum netfs_io_source source,
> -		     enum cachefiles_prepare_read_trace why,
> -		     ino_t cache_inode, ino_t netfs_inode),
> -
> -	    TP_ARGS(obj, start, len, flags, source, why, cache_inode, netfs_inode),
> -
> -	    TP_STRUCT__entry(
> -		    __field(unsigned int,		obj)
> -		    __field(unsigned short,		flags)
> -		    __field(enum netfs_io_source,	source)
> -		    __field(enum cachefiles_prepare_read_trace,	why)
> -		    __field(size_t,			len)
> -		    __field(uoff_t,			start)
> -		    __field(unsigned int,		netfs_inode)
> -		    __field(unsigned int,		cache_inode)
> -			     ),
> -
> -	    TP_fast_assign(
> -		    __entry->obj	= obj ? obj->debug_id : 0;
> -		    __entry->flags	= flags;
> -		    __entry->source	= source;
> -		    __entry->why	= why;
> -		    __entry->len	= len;
> -		    __entry->start	= start;
> -		    __entry->netfs_inode = netfs_inode;
> -		    __entry->cache_inode = cache_inode;
> -			   ),
> -
> -	    TP_printk("o=%08x %s %s f=%02x s=%llx %zx ni=%x B=%x",
> -		      __entry->obj,
> -		      __print_symbolic(__entry->source, netfs_sreq_sources),
> -		      __print_symbolic(__entry->why, cachefiles_prepare_read_traces),
> -		      __entry->flags,
> -		      __entry->start, __entry->len,
> -		      __entry->netfs_inode, __entry->cache_inode)
> -	    );
> -
>  TRACE_EVENT(cachefiles_read,
>  	    TP_PROTO(struct cachefiles_object *obj,
>  		     struct inode *backer,
> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> index 538129ed2418..c6403edf97a4 100644
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c
> @@ -7264,7 +7264,6 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
>  	{ "cachefiles_lookup", 0x1 | 0x200 },
>  	{ "cachefiles_unlink", 0x1 },
>  	{ "cachefiles_rename", 0x1 },
> -	{ "cachefiles_prep_read", 0x1 },
>  	{ "cachefiles_mark_active", 0x1 },
>  	{ "cachefiles_mark_failed", 0x1 },
>  	{ "cachefiles_mark_inactive", 0x1 },

