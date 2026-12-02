Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237144;
	b=IHSSAeYhOhNwu8gWIWmFGmt2WD1Wt29zyYgme7OG9kde50ctQCwycp6m6TilcgNTZ0oF
	 czzLJ5F8On5ciTHmzRFTQ7j07bQ82aSZMj6Ud0W4jzT7gxfGOzhTpVbqgaZC1/yTi194L
	 pR6kboRD3D78tQTFCDPttxYYanxKHk3kOP5d9pXLtWd/rglpr7gBd7yVsBhhHDHQRbUc4
	 uQ3EjWVC9v9jKBa4WJk5ErhdnicJSrWf2l8VxFeIm7E7copALoxG7OFwtACzGgIszl5Aw
	 ILD6A6cTvPjEnkYdbn+z3mTENXeZa9tWO7QhpgNqh8oI0eD5zZSv7iyAtUZ0b+kbuqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237144;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Dao2ji/4mCtnkxwlMZ6lHPkBFPUlTtgcJJbrJIKUMEY=;
	b=lbSBaaKJKwVyc6Kn9i+nqrgfJLdY06i/0JUl6+M7IoVadizv63IlOZZaX5NRa8QtEprH
	 Kb1ELWGs34mfhMG6mfPU7iKgr6eLnPAzyzwN2Q5w//dHcJq0Y6B5PdvAmmJwCRtXFAqnA
	 /ARuxR5IclDXSWkpXZHiOQKpeVsZ/8w4zz/HyjXv3jvSwruL/ksS8wdNQneVMMxBh4LQt
	 xIf7Le51AQv3OuCsMUHPctIdmi2fNThBmKlyjb1o61gINlnKNltm5SPe0KDLbTrG+vXPs
	 6kbG+pim5D6ptE3TdAvAXYiaHgo7IyIZhG68B45R1jgnrjy4O4dz886SmLhmZ5dlc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="hE/zmPOS";
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5EE606A6A9
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5EE606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hE/zmPOS
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3748B140465;
	Wed,  2 Dec 2026 18:45:37 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 675EF2E;
	Wed,  2 Dec 2026 18:45:35 +0000 (UTC)
Date: Wed, 2 Dec 2026 13:45:34 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Antoine Tenart" <atenart@kernel.org>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and
 event file removal
Message-ID: <20261202134534.45108fef@gandalf.local.home>
In-Reply-To: <sashiko-outbox-246248@kernel.org>
References: <20261202162333.168965-1-atenart@kernel.org>
	<sashiko-outbox-246248@kernel.org>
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
X-Rspamd-Queue-Id: 675EF2E
X-Stat-Signature: gdp7uhi4barf3fttjocnou6fio7phr7i
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+F+9Hz8TVws1l4Oa6pv09FvMHl0no9nHw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Dao2ji/4mCtnkxwlMZ6lHPkBFPUlTtgcJJbrJIKUMEY=; b=hE/zmPOS25MVncDg54UHfWi5M+x/BOJqO/gvctctJR17wRhnXi9mViCh1zeenKjwLuzw5PgtkkEkGKbKd8Cys/KqumQXuWKyszeHIGZj15pVKwXdvMwYcumamO95aLEh1EhRcxSKYRF+79CHkz1zUogPlTb6TA8mW2Db+fvegHQ=
X-HE-Tag: 1796237135-850301
X-HE-Meta: U2FsdGVkX1915tadiHKKqBnYkiVfKHx+DSPrUrI4A15RjCrHWfpEchmNfsXsY79vQ+YcLWmCrYwSMTXezFwuekeg4W6q5pnPnTviTkcUmyX2j1gfVrxrVV7xET2S8FsJh/rsfdBjC8rNcNzgsfS2ofeudMkgmOqGmeHh+kfreb2nkf3GgSd+UAq4zoPjmMC2W/s4yoOab/3P1twpWwE2TK8SWYLzO1yVJAXdwqPjKF6W4nITlkSPvQ62s7tPmlKQyQHRniLHrzkWBkcOoQmVu3bpxqmE+PZlhyW4AAqIbF6D0b96cvDDmnpA343hPiw+Dzlnnx1olAYGT7iWKOYVvpd/ANqSOg6y

On Wed, 02 Dec 2026 16:45:48 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] tracing/probes: UAF on file->filter and file->tr after
>   free_link_rcu()
> --
> 
> commit e46b0b6beaf53f9316361be522e07400739512b0
> Author: Antoine Tenart <atenart@kernel.org>
> 
> tracing/probes: fix race between probe execution and event file removal
> 
> This commit takes an event_file_get() reference on link->file in
> trace_probe_add_file() and releases it via call_rcu() in
> trace_probe_remove_file() so link->file is not freed while a probe handler
> is still running.
> 
> > diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
> > index cff55dcae36f2..c249256dea80d 100644
> > --- a/kernel/trace/trace_probe.c
> > +++ b/kernel/trace/trace_probe.c
> > @@ -2812,6 +2812,7 @@ int trace_probe_add_file(struct trace_probe *tp, struct trace_event_file *file)
> >  		return -ENOMEM;
> >  
> >  	link->file = file;
> > +	event_file_get(file);
> >  	INIT_LIST_HEAD(&link->list);
> >  	list_add_tail_rcu(&link->list, &tp->event->files);
> >  	trace_probe_set_flag(tp, TP_FLAG_TRACE);
> > @@ -2831,6 +2832,14 @@ struct event_file_link *trace_probe_get_file_link(struct trace_probe *tp,
> >  	return NULL;
> >  }
> >  
> > +static void free_link_rcu(struct rcu_head *rcu)
> > +{
> > +	struct event_file_link *link = container_of(rcu, struct event_file_link, rcu);
> > +
> > +	event_file_put(link->file);
> > +	kvfree(link);
> > +}
> > +
> >  int trace_probe_remove_file(struct trace_probe *tp,
> >  			    struct trace_event_file *file)
> >  {
> > @@ -2841,7 +2850,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
> >  		return -ENOENT;
> >  
> >  	list_del_rcu(&link->list);
> > -	kvfree_rcu_mightsleep(link);
> > +	call_rcu(&link->rcu, free_link_rcu);  
> 
> [Severity: High]
> Can an in-flight probe handler still hit a use-after-free on file->filter
> or file->tr even with event_file_get() holding a reference on file?
> 
> event_file_get() only delays freeing the struct trace_event_file slab
> object itself; it does not delay the teardown of sub-objects hanging off
> file when trace_probe_remove_file() returns without waiting for an RCU
> grace period.
> 
> CPU0                              CPU1
> kretprobe_trace_func()
>   file = link->file
>                                   disable_trace_kprobe()
>                                     trace_probe_remove_file()
>                                       list_del_rcu(&link->list)
>                                       call_rcu(&link->rcu, free_link_rcu)
>                                   unregister_trace_kprobe()
>                                     unregister_kprobe_event()
>                                       ...
>                                         remove_event_file_dir()
>                                           free_event_filter(file->filter)
>                                           file->flags |= EVENT_FILE_FL_FREED
>                                           event_file_put(file)
>   __kretprobe_trace_func()
>     trace_event_buffer_commit()
>       __event_trigger_test_discard()
>         filter_match_preds(file->filter, ...)
>           <-- use-after-free on file->filter
> 
> remove_event_file_dir() frees file->filter synchronously before calling
> event_file_put() and leaves EVENT_FILE_FL_FILTERED set in file->flags.

I wonder if you had put a lore link to my suggestion if Sashiko would have
know that we cover this.

> 
> Similarly, during trace instance removal (__remove_instance() ->
> event_trace_del_tracer()), tracepoint_synchronize_unregister() only waits
> on tracepoint_srcu and rcu_tasks_trace rather than standard RCU, so
> __remove_instance() can free tr->array_buffer.buffer and tr while an
> in-flight probe handler is still accessing link->file->tr.
> 

Now this can be an issue where kprobes and tracing use two different
synchronization methods. Kprobes uses RCU where as tracing uses RCU tasks.

-- Steve
