Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467135;
	b=Zc4yExuneaGAl8lkFS38XLU715Gv9A+td/FjG1ls08wUy3zsuM3PRKlrAiCfi2gNG9wj
	 pJHmyQxhbm2HgKgn2O0hTCuRXQPu/d2BdEjBsz64cbiCN8hEe6L42ZEQJYZjop0DPxH6S
	 Y6cCQu0q2r4TD6Hy+y436fszf79yDpl/jjAf1YTa5c08PyRdW1t7K63hgc8FmhitxDFAU
	 h7+yYVAGyzUexTm9XzrkyE/QPqzeuV16VlflHhZCZzHTWaqdTChmgLtQmiiA8kHMJ5/wb
	 9jNp06zK4VMM8ZjqigKuzONrFkrusETc7HWMQA5VAgD9kjOxvBEnokY5GF0tmAb6DIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ah1dLDI++NhHxvR8YoPDDA+9XAkRp8baVdUwfyrjY+8=;
	b=O1hENoldGLOiTM762hKsJSM63IiUS0mjOAFtDHiXF905KmBaQYN+vD6gCjTuX7VQ2OxO
	 KMYyahBSNKp0Xnyr85Xov9l6fHH9Gshk0EJol87JsctkOD9URIiuJQXZSMkShEq43rjD1
	 G8RwJXG0zU0A+D7wh4Em0yMfhjysGmjOGapBwm0uW0ImOxHE76gEqqlmq1j92jkhQS5xB
	 Y1AgDr3+CVB+HVsodj24Wh1WnTk7RToEqmLPU9TTJVvdbRgr0HNw/spu3CpO+TH/4cif+
	 5TMo1qcvMoaU8Sk2C9wPPA7FzIiQderecOod+e00ZZcrNLCWQXLLqKhcpxPNCzA+sHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbUXUt6E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF01606A31D;
	Thu, 17 Dec 2026 00:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbUXUt6E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD801F00936;
	Thu, 17 Dec 2026 00:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467135;
	bh=Ah1dLDI++NhHxvR8YoPDDA+9XAkRp8baVdUwfyrjY+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LbUXUt6EmlOGjoZSIJh11TUrxvJ0gcOLVGsNER1O9nFH9Ueg9xyxzwO6TfatTU/4s
	 dEw/4tWchl4zRdHhGIHh0RObLHrkUvH5R+EyoUHVE+2AWhmvT0v5S/+yBWzvDaLGZV
	 h8YM5VTubxj4gnYF+YTcdU3ctpr5C+1//ZcUJKrwmnrdt3I+EYhALJ0f7lYGP2VASm
	 bCtTlmlPeDcuUD7skQbV43i5A3Nr3LiImzNIFpAIHgTvFEwSP5RsMDZnlaHh2ZpnQP
	 52rP1cZTUGGnETpdq7gqbVRuyTN7RdMUFBjbqNm7LFUVB6fHfm9y2DxbMprwH4DT5Z
	 mAZEzCSt6n8Ag==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] tracing: Publish trace_buffered_event with release barrier
Date: Thu, 17 Dec 2026 09:25:32 +0900
Message-ID: <undine-1797467132460941557-93e39676705facdb@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261216171034.6e43057a@gandalf.local.home>
References: <20261216144524.46878-1-mhiramat@kernel.org> <20261216144524.46878-3-mhiramat@kernel.org> <sashiko-outbox-273464@kernel.org> <20261216171034.6e43057a@gandalf.local.home>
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

On Wed, 16 Dec 2026 17:10:34 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Wed, 16 Dec 2026 16:25:07 +0000
> sashiko-bot@kernel.org wrote:
> 
> > [ ... ]
> > 
> > > @@ -6613,7 +6619,7 @@ static int tracing_time_stamp_mode_open(struct inode *inode, struct file *file)
> > >  
> > >  u64 tracing_event_time_stamp(struct trace_buffer *buffer, struct ring_buffer_event *rbe)
> > >  {
> > > -	if (rbe == this_cpu_read(trace_buffered_event))
> > > +	if (rbe == READ_ONCE(*this_cpu_ptr(&trace_buffered_event)))
> > >  		return ring_buffer_time_stamp(buffer);
> > >  
> > >  	return ring_buffer_event_time_stamp(buffer, rbe);
> > > diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> > > index 0211db62d6a12..f01ffe4e5fd4d 100644
> > > --- a/kernel/trace/trace.h
> > > +++ b/kernel/trace/trace.h
> > > @@ -1693,7 +1693,7 @@ __buffer_unlock_commit(struct trace_buffer *buffer, struct ring_buffer_event *ev
> > >  	__this_cpu_write(trace_taskinfo_save, true);
> > >  
> > >  	/* If this is the temp buffer, we need to commit fully */
> > > -	if (this_cpu_read(trace_buffered_event) == event) {
> > > +	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) == event) {
> > >  		/* Length is in event->array[0] */
> > >  		ring_buffer_write(buffer, event->array[0], &event->array[1]);
> > >  		/* Release the temp buffer */
> > > @@ -1708,7 +1708,7 @@ static inline void
> > >  __trace_event_discard_commit(struct trace_buffer *buffer,
> > >  			     struct ring_buffer_event *event)
> > >  {
> > > -	if (this_cpu_read(trace_buffered_event) == event) {
> > > +	if (READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) == event) {
> > >  		/* Simply release the temp buffer and enable preemption */
> > >  		this_cpu_dec(trace_buffered_event_cnt);
> > >  		preempt_enable_notrace();  
> > 
> > [Severity: Medium]
> > Does replacing this_cpu_read(trace_buffered_event) with
> > READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) add unnecessary hot-path
> > overhead on these comparison-only paths?
> > 
> > __buffer_unlock_commit() is inlined into trace_function() and every
> > tracepoint commit, even when no filters or buffered events are active.  On
> > x86_64, *this_cpu_ptr() replaces a single %gs-relative load with two
> > dependent loads (this_cpu_off plus dereference).
> > 
> > On arm64 with CONFIG_LTO, READ_ONCE() emits an ldar/ldapr acquire load with
> > a memory clobber, and on CONFIG_DEBUG_PREEMPT kernels, this_cpu_ptr() adds
> > an out-of-line debug_smp_processor_id() call.
> > 
> > Only trace_event_buffer_lock_reserve() dereferences the loaded pointer in
> > trace_event_setup(), so only that site needs an address-dependency chain
> > paired with smp_store_release().  The three comparison-only sites never
> > dereference the pointer, and this_cpu_read() is already single-copy-atomic.
> > 
> > Can these three sites keep using this_cpu_read(trace_buffered_event), and
> > trace_event_buffer_lock_reserve() use raw_cpu_ptr() since preemption is
> > already disabled there?
> 
> I agree with Sashiko here. These are called at every event and is a hot path.
> 
> Can we do as Sashiko suggests?

Yes, agreed. Let me drop those READ_ONCE() and only update the
trace_event_buffer_lock_reserve().

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
