Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131285;
	b=Qs0fZPrfNn5WiQmzITmW8jX4zdFy9qLb7+q0nvhtqoJDnd388o3wMGId6oG/LUjL8idz
	 ESRoc4D9AGtOiErgGJQbS7WrmZiQnTayO5CgvhnV4BLjAHBq05x1PJJe+fYJOuUzreJw8
	 J7rQLv+rhhSaYV/Vl11MMvWFYGqFFeeFiaIGpZeme5g7FCQ4mj98ouRzubGoVoBbWhf43
	 1H66emvvaYBf+IVUWKYcmre67eaQluSfFxImrRlmNPZKsTtkK8MvPOpK8sfttbbAt6EJd
	 fFJxZ+SNSC4ULmXFVp58hq3EsExO0YilD2g8ZHi3LHKVgbLHyQfhF4wix5eBjqycO1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VWVjtTLagAV0LgUXa/2ztJ8JIR7xj3daYINyjCeB0wQ=;
	b=FOQ+VdWy6PT+/Pjaqu8KEUTw2FGohgtATM1/wUfe89Wed2gFSLuhybK6gRSTWwxP+/yu
	 9k682VOy0WOfTPuZpSdQ2l8swLGbUKWZqCX/7pY5sDyf8T2w5eOBLaEWCL8x/TA/Qi4N8
	 bHi3cY7YDYTwvzRSREpSL/vwgg64MPU1FjrFWeDg2uXl4vVS9QpN1BzxhYZP5ZDUwpvV1
	 +1BEsSJ0LZBCjFJrD8j9TaOyz8sdph3BMkkMRO8LIqSzt+6kSQ1SzRcFNupKPhmJTLiqX
	 ubWtMGNDu5sZ54PxSdghwLeRdz5z2cjCfXdmHnrNCYUBIZIYE9Ko3qDGE2SMLh363ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnI2qH2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA54F606A33F;
	Tue,  1 Dec 2026 13:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnI2qH2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4947C1F008A0;
	Tue,  1 Dec 2026 13:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131284;
	bh=VWVjtTLagAV0LgUXa/2ztJ8JIR7xj3daYINyjCeB0wQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GnI2qH2K6CHXZZl0pUFFWcZZGfv29UjOvAxTI0FioGu2gPhuzbKSD3B/PyTX5VPPk
	 fk1oyU9LuoIUwkilkscopJAL+Z+sToFrzAE9cd0/E/NRwylhME44zbVWcwHIyZSAAl
	 YKjkjMmBKOgXWbaH7xyxD9i80Gnql8M9dIK+JbaieHv8ujpBlunPKCPP8IqWAzwgfs
	 wodqcboStAa6mPO5ic6CxAP+Fo7b1NfpcGPjZgIaHVilntH4uGOzu4tE2HUS54rS/v
	 Jk15rIX2XsGElmZucVwEjxNNOCVge2RG8xvN4B1kP3x98yWGzMLb7Xiy5Gojp4zGlQ
	 i7tbVrGzfS5bQ==
Date: Tue, 1 Dec 2026 14:21:21 +0100
From: Antoine Tenart <atenart@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, vmalik@redhat.com, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: Re: [PATCH] tracing/probes: fix race between probe execution and
 event unregistering
Message-ID: <aw6PuVUNR81ggXMP@toolbx>
References: <20261126132830.14992-1-atenart@kernel.org>
 <20261127140616.20616c68@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127140616.20616c68@gandalf.local.home>

On Fri, Nov 27, 2026 at 02:06:16PM -0500, Steven Rostedt wrote:
> 
> Would something like this work? I haven't fully tested it though:
> 
> diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
> index cff55dcae36f..c249256dea80 100644
> --- a/kernel/trace/trace_probe.c
> +++ b/kernel/trace/trace_probe.c
> @@ -2812,6 +2812,7 @@ int trace_probe_add_file(struct trace_probe *tp, struct trace_event_file *file)
>  		return -ENOMEM;
>  
>  	link->file = file;
> +	event_file_get(file);
>  	INIT_LIST_HEAD(&link->list);
>  	list_add_tail_rcu(&link->list, &tp->event->files);
>  	trace_probe_set_flag(tp, TP_FLAG_TRACE);
> @@ -2831,6 +2832,14 @@ struct event_file_link *trace_probe_get_file_link(struct trace_probe *tp,
>  	return NULL;
>  }
>  
> +static void free_link_rcu(struct rcu_head *rcu)
> +{
> +	struct event_file_link *link = container_of(rcu, struct event_file_link, rcu);
> +
> +	event_file_put(link->file);
> +	kvfree(link);
> +}
> +
>  int trace_probe_remove_file(struct trace_probe *tp,
>  			    struct trace_event_file *file)
>  {
> @@ -2841,7 +2850,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
>  		return -ENOENT;
>  
>  	list_del_rcu(&link->list);
> -	kvfree_rcu_mightsleep(link);
> +	call_rcu(&link->rcu, free_link_rcu);

While this defers freeing file, this unfortunately won't work because
this is not only about struct trace_event_file but also the pointers it
contains and the lifetime of those objects. E.g. accessing file->filter
will also cause UaF in trace_event_buffer_commit ->
__event_trigger_test_discard. (I haven't looked at the other pointers,
they might be problematic too).

Thanks!
Antoine
