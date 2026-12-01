Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161018;
	b=YDA0hF6biQ/qZ6MnPBqSheHoqrfw39Hf95JoQQqjx29OUXr859Bmi6q+fewsn5R+oUdf
	 bnaW/4jVPQEZVbYcNGxUCibKfIxDgl150Ob2LxLiaPvkExuTorbzVsWxZKR5YmMpFp7/N
	 gywQToeC/cg00+O8AaLe87S1ExH/cRBANfvCC4nCjQrxUqebn/X7CcQoT+jQ9Z2HjfsQZ
	 LCjYFqO4b62u2MUrkpjD/+aBPOr244c8G3m/pAPq1Q3yPZPtwBO6wpopSYcATg/0khKBM
	 RL5J5LgxCoSQ8PvEtIvHIqMVeD+bwhhd/G/PUOkW809nFiQnbJLFPZWWzyQP9cWEfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161018;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=SG+oC9fiVcO4z3vRojJv8dg7iEYwRBUoKWE3Lvu1lN8=;
	b=JAp6uO1RvGSQxdkQL6ma63Gsp7BWQfiNN9Fo7qb6ewsUvIB2gp2FlQTMOInt/a0xF8jf
	 yE0ZocAVl/30CJaOBvJk6O8RyO7kQRDJyW1zCRw0F86CyQcP+HoWnNGu1Hejo2kpteR3/
	 NRzfwSPSdMKwMfyb6/+sbFaqkLgKPahpwss2//KcVgVNshcc4uuFDDGA1L+j0hdjs6/IF
	 Uv3xIeSJqP1BGjZjf3x0V/BnlYrfrNvoafZZ5SuIlu+gvyYWwh+bCCqESwK50r/FhHIGg
	 u1KHylVKRPSw9liVBGABGMQge38An1pqgU5ZG2qbBrOumDwCe7xFCvqAD31l2IGKJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=d32AJovz;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B18606A327;
	Tue,  1 Dec 2026 21:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B18606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=d32AJovz
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6E520A8FC1;
	Tue,  1 Dec 2026 21:36:56 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id E76BD20012;
	Tue,  1 Dec 2026 21:36:53 +0000 (UTC)
Date: Tue, 1 Dec 2026 16:36:52 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Weiming Shi <bestswngs@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>
Subject: Re: [PATCH v3] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261201163652.61db0e63@gandalf.local.home>
In-Reply-To: <20261201042523.444837-2-bestswngs@gmail.com>
References: <20261201042523.444837-2-bestswngs@gmail.com>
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
X-Stat-Signature: yuoznond8uyxhcteizatur5odtzacu33
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: E76BD20012
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1931D7Lx80rGoRl/acaN7/27zf7rYRmJoY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=SG+oC9fiVcO4z3vRojJv8dg7iEYwRBUoKWE3Lvu1lN8=; b=d32AJovzZqq6HYGUEwSUe0Dz3iw4cCcJssSz9Ssyu2LuEzqkXRNcaslW2h2QTJa8opQohC+Pv7zy34KIoOsRibpLHPIXP3kykaBBZOqOh2ecZSMcwm+rbLsQLVA9LZn5n/gkcTgapPmUSUzyZ7wxdsSfgEfzZbGmyry/4pRRVFU=
X-HE-Tag: 1796161013-789303
X-HE-Meta: U2FsdGVkX1/Say7usL0PbCKkn26VwvaPdXEPtq9MgMWEOUMzTlyg0bjVKf6LaiVIye7R5OPO6bnA2uwD8MwLRfyfNEzkKpHem3DdHKfIdKEYys7FMaG0QV+LE/Tw4u3z9aNtJA6s2f89IRrwTJObDgJQVp2j468V+U4sKowJgv9YVmnRjWAuWnAz2N0AXize1imgzs/lnSBqGZ2S8WKsd3K7xgomdoc53t7FDBf3fLJqtfsWhW6B/DwMYkhkswRCH0I3/QUsqIszsGtT3lkpquWRrZbzRXTgSvwQLL4ggHf9mg8sxtrRjlY9MHNd4gTnPhY22lVHB7i56XF+7NwbSjfaBbz6sZpb

On Mon, 30 Nov 2026 20:25:24 -0800
Weiming Shi <bestswngs@gmail.com> wrote:

> When other graph operations remain, ftrace_shutdown_subops() removes a
> subop from the manager list before rebuilding the manager hashes. This
> non-final hash update only fails on an allocation failure (-ENOMEM) in
> rebuild_hashes() or ftrace_update_ops(). If rebuild_hashes() fails, the
> subop remains off the list with FTRACE_OPS_FL_ENABLED and
> FTRACE_OPS_FL_SUBOP still set. If ftrace_update_ops() fails, it adds
> the subop back to the list without clearing those flags.
> 
> unregister_ftrace_graph() has already removed the operation from
> fgraph_array[] in both cases. In the fprobe path, ftrace_free_filter()
> then warns and returns because FTRACE_OPS_FL_ENABLED is still set, while
> __fprobe_graph_unregister() clears fprobe_graph_registered. A later
> registration follows the stale FTRACE_OPS_FL_SUBOP state into an empty
> manager list. rebuild_hashes() leaves its output pointers uninitialized
> for an empty list, so ops_equal() dereferences one of them and crashes.

I'm assuming the above is directly from AI output. AI sucks at making
readable change logs. Can you please reword this to be readable by humans?
Feel free to write it somewhere in your native language and have AI
translate that. I'm sure that would be much easier to read than the above
text.

> 
> The reproducer hits this by enabling function_graph with a filter on
> tcp_v4_connect and a return fprobe on udp_sendmsg, then using failslab
> fault injection to force -ENOMEM in ftrace_shutdown_subops() while
> disabling the fprobe. Updating the remaining tracer filter to
> udp_sendmsg, trying to re-enable the fprobe (failing with -EBUSY),
> disabling function_graph, and enabling the fprobe again crashes in
> ops_equal().

The above should show the actual commands used. Not a run-on sentence of a
description. Again, that's very hard to read.
> 
> Finish non-final subop removal on both -ENOMEM paths by clearing the
> ENABLED and SUBOP flags and managed pointer, and initialize the
> rebuild_hashes() outputs to EMPTY_HASH so an empty list is safe. Since
> the old manager hashes may still include functions needed only by the
> removed subop, keep direct graph calls disabled on an update failure so
> each remaining subop filter is checked; restore direct calls after a
> successful reduction to one graph operation or on a new first
> registration.
> 
> Completing removal also lets callers free the subop filter even after a
> hash update failure, while graph callbacks that entered before removal
> may still use the operation or its filter with preemption disabled. Split
> unregister_ftrace_graph() into removal and synchronize_rcu() wait
> helpers, and clear saved_func only after that grace period. Keep the
> public API synchronous, and in fprobe remove the graph operation
> synchronously while deferring the wait and filter free to a worker that
> is flushed before reuse.

The above also needs to be reworked to something that humans can read and
not directly from an AI (unless its a translation of something you wrote).

Thanks,

-- Steve

> 
> Oops: general protection fault, probably for non-canonical address
> 0xdffffc0000000802: 0000 [#1] SMP KASAN NOPTI KASAN: probably
> user-memory-access in range [0x0000000000004010-0x0000000000004017] RIP:
> 0010:ops_equal (kernel/trace/trace.h:1011 kernel/trace/ftrace.c:3416)
> Call Trace: ftrace_update_ops (kernel/trace/ftrace.c:3464)
>  ftrace_hash_move_and_update_subops.isra.0 (kernel/trace/ftrace.c:3795)
>  ftrace_hash_move_and_update_ops (kernel/trace/ftrace.c:5096)
>  ftrace_set_hash (kernel/trace/ftrace.c:6007)
>  ftrace_set_filter_ips (kernel/trace/ftrace.c:6021
> kernel/trace/ftrace.c:6770) register_fprobe_ips
> (kernel/trace/fprobe.c:290 kernel/trace/fprobe.c:1020) register_fprobe
> (kernel/trace/fprobe.c:979) __register_trace_fprobe.part.0
> (kernel/trace/trace_fprobe.c:838) enable_trace_fprobe
> (kernel/trace/trace_fprobe.c:823 kernel/trace/trace_fprobe.c:1483)
> fprobe_register (kernel/trace/trace_fprobe.c:1553)
> __ftrace_event_enable_disable (kernel/trace/trace_events.c:913)
> event_enable_write (kernel/trace/trace_events.c:943
> kernel/trace/trace_events.c:1995) vfs_write (fs/read_write.c:665)
> ksys_write (fs/read_write.c:719) do_syscall_64
> (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
> entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121) Kernel
> panic - not syncing: Fatal exception
> 
> Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
> Reported-by: <co+bba0c6b49150bef3@bugs.sh>
> Assisted-by: LLM
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
