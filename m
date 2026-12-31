Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679522;
	b=lv9SGfcZAGjIA7dIfsMiJtts1NsHyuKd14sjHRgrx/aLtHQSqpoIqa3VWGeJbaXHH7AK
	 5PaSxST6sNs18sY1DowOIfmvJCHbAUcWDfkXKl1NFgM5kNPQTjNSWzcS0k5s0K9oQxU+4
	 wJJspi4fGizHwLxFlizbV7vwxzWymRnc403gqt5x9IjVOqVY4Jzxfu/oQ1ez0NKK6G0SW
	 KQM372tL/ExlnIimOnEEHXPbpjcNSTgBp2XCTIZKJHgczh5WSOW/uuWxGHz1KuvcJoGpY
	 gYBknE0oByk+wZfyRYuacH6ZVGqueNSPKHhoDs3P3PvnqVWRNdLJ6AOYp3rGNB4IkuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679522;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Server:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Z3wX82ScyDXINhMgidhVtRubA4p6Rm+HRpLoVMPcAq8=;
	b=I6Vj+vbX9UIsEgRB2CowG4e1KL6wAIqmNdHk0cH0jEJvTR64rvICOJhTcxgXsog4Z1BN
	 Oub1c/rv0AY4JtuV+NEzsSBDXy9MLm0bATrSAvzjLz+18HMN9+s38hBv/2CxOF0zp2/gI
	 zzXyI9NW/4dgYpBHXiJfEesxfKAbBIjl8nU3qFvSe2S655fsoCfQecQSHefIQRSCbXOLr
	 bS4PNXibjyZssyZCub2aMPNm8V9je13MFRu1oFYQJLGKp69UC0covMSa5DXhhd2YhNdvj
	 tB1yLVgzL24ixHyWg3paOWGZH3RT6v6BW5+o3HrryQbj6Z8rAnDwThcrHrR21KvkB+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Tbwcs1ZR;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE897606A31F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE897606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Tbwcs1ZR
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 56480A85DE;
	Thu, 31 Dec 2026 01:11:53 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 8B3112F;
	Thu, 31 Dec 2026 01:11:51 +0000 (UTC)
Date: Wed, 30 Dec 2026 20:11:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: sashiko-bot@kernel.org, Myeonghun Pak <mhun512@gmail.com>,
 linux-trace-kernel@vger.kernel.org, "Paul E . McKenney"
 <paulmck@kernel.org>
Subject: Re: [PATCH] ftrace: Free ftrace_func_map via RCU in
 ftrace_func_mapper_remove_ip()
Message-ID: <20261230201150.2dc02e94@fedora>
In-Reply-To: <undine-1798674699629116337-68f541fc2879e98c@undined.local>
References: <20261230200424.36481-1-mhun512@gmail.com>
	<sashiko-outbox-293285@kernel.org>
	<undine-1798674699629116337-68f541fc2879e98c@undined.local>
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
X-Rspamd-Queue-Id: 8B3112F
X-Rspamd-Server: rspamout04
X-Stat-Signature: z8t99iwjj5f8yepiy6usf6zxsyejxfcf
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18aATvTCISKXLpV7e758pd8js1pSSdvtbo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Z3wX82ScyDXINhMgidhVtRubA4p6Rm+HRpLoVMPcAq8=; b=Tbwcs1ZRhu9F7xz0iTGw9uvTc83xUBCZqWhezsUFR3Z6wW6xPB2INqlWlls3qVeI219GQhyDWnYKcYRwc1TUe6xkQxaL4iyNsQydD8TuUhj6YTXdBVMs41F5Gbmu3g0a7NVTUhsIHo1baCOjoF6I2wpqzV80si0pQ0j9MUX09cE=
X-HE-Tag: 1798679511-771748
X-HE-Meta: U2FsdGVkX1/8G1mTB0H6SOf3NoB5RBDdH2GEkCQGNxPHLxivUOL7TDa2gXiy+1FZpIR/aSBpjl6/wykYnbN1uiCJjB0JAyMuRo4oyOP2hglwFXqbUdzLrFUDrJ+JTFWZx2uS5I63fYBqPIdUC0H1m88gUSnKgNxU39ZMxr6PDad01drkRs8RHwog5IpC6NG6ABkgZnrAHk3KmgPwcxc6nJ1PPxEQ/mliYeS8u4fZUPFuPtS820XchcSHhZm1lQdLOiCwNAn3QiaVO1A2SgPTfRM1FyTodcbt2m97LZmmz0uvEJQc7etFj2lyMG+SH+r4JmzAMYJx0jg6xgvK88dUpGHjxZB47whH

On Thu, 31 Dec 2026 08:51:39 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> >   
> > > @@ -5429,7 +5430,7 @@ void *ftrace_func_mapper_remove_ip(struct ftrace_func_mapper *mapper,
> > >  	data = map->data;
> > >  
> > >  	remove_hash_entry(&mapper->hash, entry);
> > > -	kfree(entry);
> > > +	kfree_rcu(map, rcu);
> > >  
> > >  	return data;
> > >  }  
> > 
> > [Severity: Medium]
> > Can kfree_rcu() free map while a probe callback is still reading it on a
> > CPU where RCU is not watching?
> > 
> > register_ftrace_function_probe() initializes probe->ops without
> > FTRACE_OPS_FL_RCU, and function_trace_probe_call() only disables
> > preemption without checking rcu_is_watching().
> > 
> > Because FTRACE_OPS_FL_RCU is unset, ftrace can invoke the probe during an
> > RCU extended quiescent state (such as idle transitions or before
> > user_exit()), where normal RCU ignores the CPU and
> > preempt_disable_notrace() does not delay kfree_rcu():
> > 
> > CPU0                              CPU1 (RCU not watching)
> > unregister_ftrace_function_probe_func()
> >                                   function_trace_probe_call(ip2)
> >                                     preempt_disable_notrace()
> >                                     ftrace_lookup_ip(ip2)
> >                                       // on ip1's entry
> >   ftrace_func_mapper_remove_ip(ip1)
> >     remove_hash_entry()
> >     kfree_rcu(map, rcu)
> >   <normal RCU grace period passes>
> >   kfree(map)
> >                                       entry->ip  <-- use-after-free
> > 
> > That leaves the same slab use-after-free in __ftrace_lookup_ip() on
> > entry->ip or entry->hlist.next.  Setting FTRACE_OPS_FL_RCU on
> > probe->ops.flags would make normal RCU sound here; otherwise this needs
> > synchronize_rcu_tasks_rude() as in ftrace_shutdown().  
> 
> Good catch... Hmm, we should use synchronize_rcu_tasks_rude() in 
> unregister_ftrace_function_probe_func(). But this also requires 2-stages
> freeing entries. 

Honestly, I don't care about archs that call function tracing without
RCU watching. They should really be fixed. We already have code to
trigger a WARN() if function tracing is ever called with RCU not
watching.

-- Steve
