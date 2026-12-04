Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399941;
	b=5V4SYKy1zgCZwciZ+4YxqiV+UPiDNzaSBqG8Is6+MMfj98CNQNvQIN88HONWif1etVuZ
	 Dx9tg5nXt4rwTcbTGMly9sxzYA7WNgL/YHY/evsoNheWU7W4WQYcCkQ3d4JvMNnXp9WHm
	 jkyvoM0ezff5Xudm4Xe/x3FQpGXp0TFlf53drD7Hki6SvLI7hvZB83fVUQ0/0CCHy+Pop
	 g26R9/L+5KPBuIrnPEpsVBoGfr6OsSa4jooauwORLzj0vebPhTMWQF5RPZ0gRjC668qvm
	 4br7+Y/FET8z1s08rnaYNe568tfdqALkMaCajqrD0W10cNbS4ktBYYp/y36iq4cVXjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kQtas36VkBbvy46chcClRAu0R9RUNy3QSoCouHwlJuc=;
	b=mt8PJjVcUhXS3xqK1dq+/oesXZQtZqZcQcq9rEgg03a1V7thzCW6FkJ6bOVI14UBkoqj
	 lUx4o92WdxIoaLBqwGewdTCMoqcpgzqill6NJE+d5fqz3eNxJc1lK3oNsY5Z2LWhXb1H8
	 bUWpMICo7f4b52F8GHN3kpzDm1IDss4UsAPIGgM1zdLGby/HW4EIeuR11537sCMToGvNU
	 jfz6pmKvLm7yevIIszgji96qeStWCWQ9oZtfs7FkMRI+nF89U1jN9TAd1sSITDVp4OrYM
	 5Oj6Ocj5+1CGWf3sNQNpuw2q5Wzd2le7BKd+GB4BKnKI8c8MZjYskEAJHYFu0SgBqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz0fTgDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098DC606A680
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz0fTgDF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E811F00936;
	Fri,  4 Dec 2026 15:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399940;
	bh=kQtas36VkBbvy46chcClRAu0R9RUNy3QSoCouHwlJuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gz0fTgDF7sr3XXV1TSpdw64HxT0l82uygD/CDEZlP+1pwaAGxwXptpM4I1CHpQI5J
	 2ngdjyHgWeljFgyiEPKc/d6aXBoxn+CteKFvQLuIjHrvz9a6dyXAPxdjtb2igjnlnE
	 mSMUsnAyM1VyujAupePfhPP4kkv6zRz1zzfiisguzHodFoB6QWvWj502Zr+on0Y/mP
	 fsIEvOcLp/BCkBU6O4Z4mZx2tKkRhmmFul5UChrCkemWBsxwcPqv93d3O/WD7orYXW
	 PzeUdFuz+TkXnuUnWjnlVn0VjhuD4BZ24ohaWB/UAoDOLAqUjxZFMiMX/t4fnSy8Om
	 OXS7J0lpVuYFg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, "Steven Rostedt" <steven@rostedt.org>, "Antoine Tenart" <atenart@kernel.org>
Subject: Re: [PATCH] tracing/probes: Guard probe dispatchers with tracepoint_srcu
Date: Sat, 05 Dec 2026 00:58:57 +0900
Message-ID: <undine-1796399937515792631-7871ce793d2bd38d@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-249074@kernel.org>
References: <20261202162333.168965-1-atenart@kernel.org> <sashiko-outbox-246248@kernel.org> <20261202134534.45108fef@gandalf.local.home> <undine-1796263434843269538-24408f00819fcaf0@undined.local> <undine-1796354989220575981-7aae146b9ada56e1@undined.local> <sashiko-outbox-249074@kernel.org>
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

On Fri, 04 Dec 2026 03:57:45 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> > diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
> > index f65393fb1c102..9e9b2e53b42d2 100644
> > --- a/kernel/trace/trace_eprobe.c
> > +++ b/kernel/trace/trace_eprobe.c
> > @@ -711,7 +711,10 @@ static int disable_trace_eprobe(struct trace_event_call *call,
> >  	for_each_trace_eprobe_tp(ep, tp)
> >  		disable_eprobe(ep, file->tr);
> >  
> > -	/* Synchronization is done in below function. */
> > +	/*
> > +	 * disable_eprobe() synchronizes via tracepoint_synchronize_unregister(),
> > +	 * and trace_probe_remove_file() defers freeing link and file via call_rcu().
> > +	 */
> >  	trace_probe_remove_file(tp, file);
> 
> [Severity: Low]
> Does trace_probe_remove_file() actually defer freeing file via call_rcu()?

Ah, sorry. This requires Steve's event filter RCU patch [1] and Antoine's
v2 patch [2], so this is not a problem. 

[1] https://lore.kernel.org/all/20261201155010.3f9d268d@gandalf.local.home/
[2] https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org

> 
> [ ... ]
> 
> > diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
> > index 1dd6a6942eb7d..474c7fd8da614 100644
> > --- a/kernel/trace/trace_kprobe.c
> > +++ b/kernel/trace/trace_kprobe.c
> 
> [ ... ]
> 
> > @@ -1834,11 +1834,13 @@ static int kprobe_register(struct trace_event_call *event,
> >  static int kprobe_dispatcher(struct kprobe *kp, struct pt_regs *regs)
> >  {
> >  	struct trace_kprobe *tk = container_of(kp, struct trace_kprobe, rp.kp);
> > -	unsigned int flags = trace_probe_load_flag(&tk->tp);
> > +	unsigned int flags;
> >  	int ret = 0;
> >  
> >  	raw_cpu_inc(*tk->nhit);
> >  
> > +	guard(srcu_fast_notrace)(&tracepoint_srcu);
> > +	flags = trace_probe_load_flag(&tk->tp);
> >  	if (flags & TP_FLAG_TRACE)
> >  		kprobe_trace_func(tk, regs);
> >  #ifdef CONFIG_PERF_EVENTS
> > @@ -1867,6 +1869,7 @@ kretprobe_dispatcher(struct kretprobe_instance *ri, struct pt_regs *regs)
> >  	tk = container_of(rp, struct trace_kprobe, rp);
> >  	raw_cpu_inc(*tk->nhit);
> >  
> > +	guard(srcu_fast_notrace)(&tracepoint_srcu);
> >  	flags = trace_probe_load_flag(&tk->tp);
> >  	if (flags & TP_FLAG_TRACE)
> >  		kretprobe_trace_func(tk, ri, regs);
> 
> [Severity: Medium]
> Can kprobe_dispatcher() or kretprobe_dispatcher() enter
> guard(srcu_fast_notrace)(&tracepoint_srcu) while RCU is not watching?

Actually, kprobes core itself (e.g. get_kprobe() and synchronize_rcu() in
unregister_kprobes()) already assumes the probed function runs while RCU is
watching on an online CPU, so the functions run in such context should be
marked as NOKPROBE_SYMBOL (e.g. snooze_loop() as you mentioned).

That said, checking rcu_is_watching() && cpu_online(raw_smp_processor_id())
before entering guard(srcu_fast_notrace)(&tracepoint_srcu) in the
kprobe and fprobe dispatchers is cheap and protects against missing
annotations or CONFIG_KPROBE_EVENTS_ON_NOTRACE=y, so I will add that
guard in v2.

> [Severity: High]
> Will holding tracepoint_srcu across uprobe_dispatcher() and
> uretprobe_dispatcher() stall non-faultable tracepoint grace periods
> system-wide?

Good catch. All callers in kernel/events/uprobes.c (handle_swbp(),
handle_syscall_uprobe(), and handle_uretprobe_chain()) already hold
rcu_read_lock_trace(), which tracepoint_synchronize_unregister() waits
on via synchronize_rcu_tasks_trace().

Holding tracepoint_srcu across uprobe/uretprobe dispatchers is unnecessary
and could stall non-faultable tracepoint grace periods on user page faults
or ucb->mutex. I will drop the trace_uprobe.c changes in v2.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
