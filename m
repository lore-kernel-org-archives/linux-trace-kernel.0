Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459040;
	b=2ZpsdDwFOwBHE0vPiOSPosvRjtjXTS0Q+TVMGpWezjvFZScx+o7/Q2oFMO2/u+TYrWCN
	 aC+tJwHid9aViBxfl57fdlfsmTXP/B9PjEHn1qIpy0rppOnIr3MlGFsX0Rl3uJDTpXTHj
	 VgVt8WjqYIob489KcrEEYlpyCyk+BidnxgGeB/GoZrnmzvBgmhFIJhH36lvtqgaMW7cNj
	 aTd8qaRdyMk0gsDwI9qrGBebrXU7NVlLqYilbX8FJFusmpMm98MT+qHVTEkaitk9TmXou
	 eueX+rMh4V5fa8fZlhPEPE69aLjhYezgU36sPhLfkstCLFSINcdueL20QEpToYzCSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459040;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=I3rYI71RKrle9IMjNpznuee0pVQpXUoEg/CmceBPsV4=;
	b=U2pLZxKCRoUM314T7jRK5nndLnJJWoC6wAgr45w/S7mp1bOmPdAAoxM/ARSe4XbwqaE9
	 WusoJliksk1yshwteEDijzqmopH2kM4j9BGzglBRr+sIB4nL8tOx4xKZ4tArTKhqMQsly
	 G7cLl/xplOLgzlQHClp2TRn5QpO0aZCwOONWI7+Eu0sc29oxToXXJzYna7N/Lpzd8Ibpi
	 1kn1Lap9FUqYU/YGUWxmdxmJmQvPvj14u2p0DbtJE3waQXZXhqyrPkP0ycQoraOkQN0KF
	 Zo8WO7prEtgxZ9IyvTImsnC7vfCpqflnvwqZyF5x9rIDDJ/pfk9Y/AHGqjuK5fmOzFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Ci6ij59O;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14408606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14408606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Ci6ij59O
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A92581A0121;
	Wed, 16 Dec 2026 22:10:37 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id E91962E;
	Wed, 16 Dec 2026 22:10:35 +0000 (UTC)
Date: Wed, 16 Dec 2026 17:10:34 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Masami Hiramatsu (Google)"
 <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] tracing: Publish trace_buffered_event with
 release barrier
Message-ID: <20261216171034.6e43057a@gandalf.local.home>
In-Reply-To: <sashiko-outbox-273464@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
	<20261216144524.46878-3-mhiramat@kernel.org>
	<sashiko-outbox-273464@kernel.org>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: E91962E
X-Stat-Signature: 6cqx41q5h7xc8u3c8zefxn9zyer5b3pt
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18G1utBxOg651sbCVuXxE47hUs04RvkMbE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=I3rYI71RKrle9IMjNpznuee0pVQpXUoEg/CmceBPsV4=; b=Ci6ij59O7VUNz2zRuG9lyJu6Ixg9ulq8bCchGTk5nMDBRp/FlI3lizN3o/Z4i+k0pKBJhfSZDzXtGbKnBWw/kCiQwCd16DLmWFB119FRVcb3fPJx6b/ASwfjBf0uxIv98fb0FBobEOPFL7Jc5gL+dxYRuyDnC9oXrZ2u2pZMWE4=
X-HE-Tag: 1797459035-107024
X-HE-Meta: U2FsdGVkX18B3ho2Hc+GGK3Epj16kujSPlc/CEDg8HZGdV7DFNVyNhJYdn30IPOhxVXTZLvXvDYJ0xGBtklDcUWuowMxWPZZzgIK8belylL155Sv5kMv/SW4VKPds2u5fbWltdTbZU0a32jTjLxRNniLfItb1qHbdX8AJ17mAzA2SDwwXeglQ3HaRgT+96B10M8WZVunWxJQt8ff/mtIV0pGZN/xOgqugF1B7byxsLJ0saoMtlfXudmGXHvu1NtuxSjiUNIP5gubcWSWckhAwPsQ3vt8Prh7/r+DJDOryYr2X2rtEyltN8RsNUdlxf5Xmx29y3MfWlcce9o2afvV/cj6cva4jbsZbOrup+QDoj0BumkjO+OSEw==

On Wed, 16 Dec 2026 16:25:07 +0000
sashiko-bot@kernel.org wrote:

> [ ... ]
> 
> > @@ -6613,7 +6619,7 @@ static int tracing_time_stamp_mode_open(struct inode *inode, struct file *file)
> >  
> >  u64 tracing_event_time_stamp(struct trace_buffer *buffer, struct ring_buffer_event *rbe)
> >  {
> > -	if (rbe == this_cpu_read(trace_buffered_event))
> > +	if (rbe == READ_ONCE(*this_cpu_ptr(&trace_buffered_event)))
> >  		return ring_buffer_time_stamp(buffer);
> >  
> >  	return ring_buffer_event_time_stamp(buffer, rbe);
> > diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> > index 0211db62d6a12..f01ffe4e5fd4d 100644
> > --- a/kernel/trace/trace.h
> > +++ b/kernel/trace/trace.h
> > @@ -1693,7 +1693,7 @@ __buffer_unlock_commit(struct trace_buffer *buffer, struct ring_buffer_event *ev
> >  	__this_cpu_write(trace_taskinfo_save, true);
> >  
> >  	/* If this is the temp buffer, we need to commit fully */
> > -	if (this_cpu_read(trace_buffered_event) == event) {
> > +	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) == event) {
> >  		/* Length is in event->array[0] */
> >  		ring_buffer_write(buffer, event->array[0], &event->array[1]);
> >  		/* Release the temp buffer */
> > @@ -1708,7 +1708,7 @@ static inline void
> >  __trace_event_discard_commit(struct trace_buffer *buffer,
> >  			     struct ring_buffer_event *event)
> >  {
> > -	if (this_cpu_read(trace_buffered_event) == event) {
> > +	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) == event) {
> >  		/* Simply release the temp buffer and enable preemption */
> >  		this_cpu_dec(trace_buffered_event_cnt);
> >  		preempt_enable_notrace();  
> 
> [Severity: Medium]
> Does replacing this_cpu_read(trace_buffered_event) with
> READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) add unnecessary hot-path
> overhead on these comparison-only paths?
> 
> __buffer_unlock_commit() is inlined into trace_function() and every
> tracepoint commit, even when no filters or buffered events are active.  On
> x86_64, *this_cpu_ptr() replaces a single %gs-relative load with two
> dependent loads (this_cpu_off plus dereference).
> 
> On arm64 with CONFIG_LTO, READ_ONCE() emits an ldar/ldapr acquire load with
> a memory clobber, and on CONFIG_DEBUG_PREEMPT kernels, this_cpu_ptr() adds
> an out-of-line debug_smp_processor_id() call.
> 
> Only trace_event_buffer_lock_reserve() dereferences the loaded pointer in
> trace_event_setup(), so only that site needs an address-dependency chain
> paired with smp_store_release().  The three comparison-only sites never
> dereference the pointer, and this_cpu_read() is already single-copy-atomic.
> 
> Can these three sites keep using this_cpu_read(trace_buffered_event), and
> trace_event_buffer_lock_reserve() use raw_cpu_ptr() since preemption is
> already disabled there?

I agree with Sashiko here. These are called at every event and is a hot path.

Can we do as Sashiko suggests?

-- Steve
