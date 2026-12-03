Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263438;
	b=dSjNkTH4iSJNPrZyizxetaOOTk3CY77beKKuq4BYJGVyeGEOW+NRU5rX44shzdYxGQXA
	 YKPRNvRog16t2bCSbMJjDcvYMGCDBUBg+npAWhTSVmrF+nOUkfklJM/vROhJg2gfr4+Pe
	 fKWX3nSRh22gS1VDjnptkZQ7aWh1kSDPX+HzMxAgJXHIF6b58zvFuQ6ItQgcJQ1PYy0BS
	 vhffBl7WAbPaw7FDnrnhcUd8zNDWelEXIrhLvhCKtnjamBfCvlf0O4qxUPWnCBwk+eElq
	 uwNlme9Ej5ctNJnycN8BsCYvfhEo615gr1po+43xCzC1Ew7WkqPm00LA8vMCpOYVClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MzhCBa/7HmWwc4zTDNg9QFqiGnEbvNs7+2uXEelS/SE=;
	b=j/ufJmyn78FUf5RNZaszI8mxBRkjj6dDYBjkOWfSwPTtVPAy9FcZCv+R9ixDK4n82o97
	 ivyKp/Pl07TbWlKbR6K5ezjEOiForvHcQNJpwyo8aia/EY0MiEL/s7wC7CSJ5QSKWeQY4
	 YyhfTctWyLeS2vOosZxXvsaaW7sRb0aLl/mYrEYKUtU/UDo2oJqvDAGI+Jz2BdbSmR4An
	 TEan4s7Z17BCsjH+CVg1vR82SBeB7JvrXuyrplegXfiE7y2H2M8wcBGfGPhEUxp5d/rqN
	 +AxI1WhZO6JCPnb6JprHGbBbETpQfOYn9ELwf7zDxD9JejHr3Vj//EK2Yg9Zm8XD9Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEbKhHiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF77606A322;
	Thu,  3 Dec 2026 02:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEbKhHiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8262F1F00893;
	Thu,  3 Dec 2026 02:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263437;
	bh=MzhCBa/7HmWwc4zTDNg9QFqiGnEbvNs7+2uXEelS/SE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CEbKhHiy/K1pgIm0y27+2Ukcwg85FFLeU8iOS71kF8qze6v852lXYgU1ID1GrF7nt
	 uPo9NeRqZ2k/B6j9F4Kl5FKb3APIf5M1SgbJz0GolOWVHrcr0CN0zRmuDVGSCDi8DT
	 3snHXdV6Bq4GUvB/lsw/srKeiEQKXcNr3mBUi0cTSdg7kjlqSx0Xj2wk5+1yGJ1DWY
	 Nr/i1H4N1+13Bpi7dUCQhTNBx/5SfUc9S7Z05jb9NSWhIYH+BVtbXmtqVClQLmwY21
	 VGi3XGBeG+fFvmqc8dJBWmrY4RCmo4VgJ1kAqzN4Hi/yjy8GPREm5xps3DQ7g2oeGT
	 HXj7S6dzoFSdg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, "Antoine Tenart" <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and event file removal
Date: Thu, 03 Dec 2026 11:03:54 +0900
Message-ID: <undine-1796263434843269538-24408f00819fcaf0@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202134534.45108fef@gandalf.local.home>
References: <20261202162333.168965-1-atenart@kernel.org> <sashiko-outbox-246248@kernel.org> <20261202134534.45108fef@gandalf.local.home>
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

On Wed, 2 Dec 2026 13:45:34 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Wed, 02 Dec 2026 16:45:48 +0000
> sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] tracing/probes: UAF on file->filter and file->tr after
> >   free_link_rcu()
> > --
> > 
> > commit e46b0b6beaf53f9316361be522e07400739512b0
> > Author: Antoine Tenart <atenart@kernel.org>
> > 
> > tracing/probes: fix race between probe execution and event file removal
> > 
> > This commit takes an event_file_get() reference on link->file in
> > trace_probe_add_file() and releases it via call_rcu() in
> > trace_probe_remove_file() so link->file is not freed while a probe handler
> > is still running.
> > 
> > > diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
> > > index cff55dcae36f2..c249256dea80d 100644
> > > --- a/kernel/trace/trace_probe.c
> > > +++ b/kernel/trace/trace_probe.c
> > > @@ -2812,6 +2812,7 @@ int trace_probe_add_file(struct trace_probe *tp, struct trace_event_file *file)
> > >  		return -ENOMEM;
> > >  
> > >  	link->file = file;
> > > +	event_file_get(file);
> > >  	INIT_LIST_HEAD(&link->list);
> > >  	list_add_tail_rcu(&link->list, &tp->event->files);
> > >  	trace_probe_set_flag(tp, TP_FLAG_TRACE);
> > > @@ -2831,6 +2832,14 @@ struct event_file_link *trace_probe_get_file_link(struct trace_probe *tp,
> > >  	return NULL;
> > >  }
> > >  
> > > +static void free_link_rcu(struct rcu_head *rcu)
> > > +{
> > > +	struct event_file_link *link = container_of(rcu, struct event_file_link, rcu);
> > > +
> > > +	event_file_put(link->file);
> > > +	kvfree(link);
> > > +}
> > > +
> > >  int trace_probe_remove_file(struct trace_probe *tp,
> > >  			    struct trace_event_file *file)
> > >  {
> > > @@ -2841,7 +2850,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
> > >  		return -ENOENT;
> > >  
> > >  	list_del_rcu(&link->list);
> > > -	kvfree_rcu_mightsleep(link);
> > > +	call_rcu(&link->rcu, free_link_rcu);  
> > 
> > [Severity: High]
> > Can an in-flight probe handler still hit a use-after-free on file->filter
> > or file->tr even with event_file_get() holding a reference on file?
> > 
> > event_file_get() only delays freeing the struct trace_event_file slab
> > object itself; it does not delay the teardown of sub-objects hanging off
> > file when trace_probe_remove_file() returns without waiting for an RCU
> > grace period.
> > 
> > CPU0                              CPU1
> > kretprobe_trace_func()
> >   file = link->file
> >                                   disable_trace_kprobe()
> >                                     trace_probe_remove_file()
> >                                       list_del_rcu(&link->list)
> >                                       call_rcu(&link->rcu, free_link_rcu)
> >                                   unregister_trace_kprobe()
> >                                     unregister_kprobe_event()
> >                                       ...
> >                                         remove_event_file_dir()
> >                                           free_event_filter(file->filter)
> >                                           file->flags |= EVENT_FILE_FL_FREED
> >                                           event_file_put(file)
> >   __kretprobe_trace_func()
> >     trace_event_buffer_commit()
> >       __event_trigger_test_discard()
> >         filter_match_preds(file->filter, ...)
> >           <-- use-after-free on file->filter
> > 
> > remove_event_file_dir() frees file->filter synchronously before calling
> > event_file_put() and leaves EVENT_FILE_FL_FILTERED set in file->flags.
> 
> I wonder if you had put a lore link to my suggestion if Sashiko would have
> know that we cover this.
> 
> > 
> > Similarly, during trace instance removal (__remove_instance() ->
> > event_trace_del_tracer()), tracepoint_synchronize_unregister() only waits
> > on tracepoint_srcu and rcu_tasks_trace rather than standard RCU, so
> > __remove_instance() can free tr->array_buffer.buffer and tr while an
> > in-flight probe handler is still accessing link->file->tr.
> > 
> 
> Now this can be an issue where kprobes and tracing use two different
> synchronization methods. Kprobes uses RCU where as tracing uses RCU tasks.

Yes, we need to solve this. Hmm, to solve this issue we can take 
guard(srcu_fast_notrace)(&tracepoint_srcu) in all probe event handlers?

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
