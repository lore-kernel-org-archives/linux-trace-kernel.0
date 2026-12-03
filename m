Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305599;
	b=yVSlVEyYNFU4uCkJjhWLlpd4DyMy/9F/3CJIzV0tNne0KzdDZAPDR5SbUUUB7VFsoA38
	 gAmCgmzPJJ+N+OW2897EMVkK2fO2PneRjRrBlUTgVda9vgObnh0XkvXibEwsFm+/updi6
	 sZ/XY1EYOBybwlZpebwDiwfrR9zXmoTSm9kJfTi7Wn6vb8sbEm6IbpyDm8HsWfZ4kwaye
	 cd3n6SiwuaFA0ujRrFe+V9Qck79h5rt6uDAC1OsC9PL2JIuwQa/U8lTI48f+k9WQvpKxC
	 1hBf/ie2djl5b7bKgQEOX9Qqm97u2vaxYwAw/lEhOCpBSolH2dz96WnSMJfY7iD9ztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305599;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=i4uBBMCzCnHJ749qR6adVXgcvOZyMTvIG+1PqCBY/XM=;
	b=P1mk+mi3sGNSnsaYz0FWQymVnkkSblKplxCuRtFjUlIRRUK/za9Qw8fQgAUyHsdC7Foj
	 or06T2BMyjjg7tZtTPS7zLuqE19AUGHy0PwBNdPu1QSO7dipVV+FFd2k1cGo/+/SsGbIb
	 VxpgNfpxN7Lvj1hPlbMJ1VRrP2fcGrVP2nIbsUQMYzBzZCWRXVbWza9ia1AYpbp1fpQHZ
	 7LYIb85LYf4jLuzPZfnGmR0k2EBhoJydaov5pBbkfZJPRP4fQVucJ5PsQJ0sFGn8nLMoa
	 lR0FlCUE4Sf0sF5MafVF1qqSElEQ1QFcRG3yZWewaHwb3UP8h4mRH0Sv5RTpWdiMe+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=UBRW4RyM;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23C5606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23C5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=UBRW4RyM
Received: from omf01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 325BC140682;
	Thu,  3 Dec 2026 13:46:36 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf01.hostedemail.com (Postfix) with ESMTPA id 7B3EF6000F;
	Thu,  3 Dec 2026 13:46:34 +0000 (UTC)
Date: Thu, 3 Dec 2026 08:46:33 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Weiming Shi" <bestswngs@gmail.com>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261203084633.6dc34150@gandalf.local.home>
In-Reply-To: <sashiko-outbox-247643@kernel.org>
References: <20261203103722.3018885-3-bestswngs@gmail.com>
	<sashiko-outbox-247643@kernel.org>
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
X-Stat-Signature: obnqwfnafoqgmiw19uaq8jjaemsraa1i
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 7B3EF6000F
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/6VjkpbXAga2vw5zg+lqhDZHZboU9JuOs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=i4uBBMCzCnHJ749qR6adVXgcvOZyMTvIG+1PqCBY/XM=; b=UBRW4RyMFrFMRpEbkbxwvr4nv7EsxO/SWKDONhmJHeZF+nNzKOmT5LEWKU+wCr81OkXXAZlG8T+HPAujgBBncrMNSIGUgczdFRCQOtDhxJ5rM+oExvsKAou5Qylt9B5u4S07Xb9cyzZP7hYK2dohdyLUZI4TKvJNs8uqtWNau8c=
X-HE-Tag: 1796305594-318870
X-HE-Meta: U2FsdGVkX1/zfGSifg15zI4TbdXfOacF/0qVci655cvxh7oL3qTX3VIaYG5dqP8v1WAxIiWjTBgCx7GhK6rw4/8tvpYwjK/kGkXW7BqF1MV3TeGnV/+YZbULwqxD8Q/k5p2oyvmlwiKtKVFdx+lLW8s9GCeojtFCqmgZEuZ4esV+4cyg2zFG/2E5c4YePk+WPiIV0pIdI4BnMSHjdIzaQOpRhsghNmfI7AVY18rlrIf0P/f0B23K254VGBkFSTkIgBgcGvO5F0d+ZHQc7+mikRBG4o+lEQluNx8RjezJBF9QD/2gtHBI8ERZEBSc4DwevUIn9CJsDe1OJXmDuIe/URVVaVyBrw7S

On Thu, 03 Dec 2026 11:04:58 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Medium]
> Is synchronize_rcu() alone sufficient to wait for in-flight graph
> callbacks before clearing gops->saved_func and freeing the filter?
> 
> On architectures without CONFIG_ARCH_WANTS_NO_INSTR (such as PowerPC),
> traceable functions like arch_cpu_idle() run after ct_cpuidle_enter()
> while !rcu_is_watching().  function_graph_enter_regs() only holds
> preempt_disable_notrace() and does not check rcu_is_watching().

It's considered a bug if ftrace is called without RCU watching on any
architecture. So we do not use the RCU rude variant anymore.

> 
> CPU0 (!rcu_is_watching())         CPU1
> arch_cpu_idle()
>   function_graph_enter_regs()
>     ftrace_test_recursion_trylock()
>     gops = READ_ONCE(...)
>                                   unregister_ftrace_graph_start(gops)
>                                   unregister_ftrace_graph_finish(gops)
>                                     synchronize_rcu()
>                                     gops->saved_func = NULL
>                                   ftrace_free_filter(&gops->ops)
>     ftrace_ops_test(...)  <-- use-after-free
> 
> Because CPU0 is in an RCU extended quiescent state, synchronize_rcu()
> returns without waiting for it.  CPU0 can then dereference a freed
> filter hash in ftrace_ops_test() or a NULL gops->saved_func in
> fgraph_pid_func().
> 
> Calling synchronize_rcu_tasks_rude() alongside synchronize_rcu(), as
> ftrace_shutdown() and ftrace_graph_release() do, waits for these readers
> on non-noinstr architectures while remaining a no-op when
> CONFIG_ARCH_WANTS_NO_INSTR is enabled.

Those archs need to add notrace to anything that is called outside RCU now.

> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 47d565a1e2c56..5bd14c2e738f6 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c  
> 
> [ ... ]
> 
> > @@ -279,6 +281,14 @@ static struct fgraph_ops fprobe_graph_ops = {
> >  static int nr_fgraph_fprobes;
> >  /* Is fprobe_graph_ops registered? */
> >  static bool fprobe_graph_registered;
> > +static void fprobe_graph_cleanup_workfn(struct work_struct *work);
> > +static DECLARE_WORK(fprobe_graph_cleanup_work, fprobe_graph_cleanup_workfn);
> > +
> > +static void fprobe_graph_cleanup_workfn(struct work_struct *work)
> > +{
> > +	unregister_ftrace_graph_finish(&fprobe_graph_ops);
> > +	ftrace_free_filter(&fprobe_graph_ops.ops);
> > +}
> >  
> >  /* Add @addrs to the ftrace filter and register fgraph if needed. */
> >  static int fprobe_graph_add_ips(unsigned long *addrs, int num)
> > @@ -286,6 +296,7 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
> >  	int ret;
> >  
> >  	lockdep_assert_held(&fprobe_mutex);
> > +	flush_work(&fprobe_graph_cleanup_work);  
> 
> [Severity: Medium]
> Does flushing fprobe_graph_cleanup_work here hold fprobe_mutex across a
> full RCU grace period?
> 
> When the last graph-backed fprobe unregisters via
> unregister_fprobe_async() and a new one registers before
> fprobe_graph_cleanup_workfn() finishes synchronize_rcu(),
> register_fprobe_ips() sleeps in flush_work() while holding fprobe_mutex.
> 
> This stalls concurrent unregister_fprobe_async() calls (such as
> bpf_kprobe_multi_link_release(), which avoids waiting on an RCU grace
> period), unrelated fprobe registrations, and module unloads in
> fprobe_module_callback() for the entire grace period.
> 
> Since fprobe_graph_cleanup_workfn() does not acquire fprobe_mutex,
> flushing pending cleanup outside fprobe_mutex (or dropping and
> re-acquiring it when cleanup is pending) would avoid the stall.

Hmm, this looks like it needs to be addressed. Doing the flush while
holding the fprobe_mutex is not a good idea.

> 
> [ ... ]
> 
> > @@ -305,8 +316,8 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
> >  static void __fprobe_graph_unregister(void)
> >  {
> >  	if (fprobe_graph_registered) {
> > -		unregister_ftrace_graph(&fprobe_graph_ops);
> > -		ftrace_free_filter(&fprobe_graph_ops.ops);
> > +		if (unregister_ftrace_graph_start(&fprobe_graph_ops))
> > +			schedule_work(&fprobe_graph_cleanup_work);
> >  		fprobe_graph_registered = false;
> >  	}
> >  }  
> 
> [Severity: Medium]
> Can scheduling fprobe_graph_cleanup_work on system_percpu_wq deadlock
> with fprobe_graph_add_ips() calling flush_work() under fprobe_mutex?
> 
> bpf_link_put() also queues bpf_link_put_deferred() on system_percpu_wq,
> and for kprobe_multi links that worker acquires fprobe_mutex via
> unregister_fprobe_async().  If 1024 such works fill a CPU's
> percpu_max_active limit, fprobe_graph_cleanup_work stays inactive:
> 
> CPU1                              CPU0 (system_percpu_wq)
> ----                              ----
>                                   1024x bpf_link_put_deferred() active
>                                   fprobe_graph_cleanup_work inactive
> register_fprobe_ips()
>   mutex_lock(&fprobe_mutex)
>   fprobe_graph_add_ips()
>     flush_work(...)  /* waits for inactive work */
>                                   bpf_link_put_deferred()
>                                     bpf_kprobe_multi_link_release()
>                                       unregister_fprobe_async()
>                                         mutex_lock(&fprobe_mutex)
>                                           <-- deadlock
> 
> None of the active bpf_link_put_deferred() workers can finish until
> fprobe_mutex is released, so fprobe_graph_cleanup_work is never
> activated and fprobe_mutex deadlocks permanently.
> 
> Using a dedicated workqueue for fprobe_graph_cleanup_work (or flushing
> outside fprobe_mutex) would break the shared-workqueue dependency.
> 

Looks like another reason not to call the flush under the fprobe_mutex.

-- Steve

