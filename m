Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617433;
	b=FBD9LI7caEOqdZ/CTYLvr7fZk97iRezNS6w1fxFMNRqQbBuoMWb3lkxOj+ROsLP5M4Uu
	 J42iEp7LYLzfy/y13zfXoBC11l/w6JxJbu8LgcdfCB6viqmT3U1nLHf2H2CcIejnGsT1F
	 xgYhUjBnn43FvDYXeBgkoebvJAClkJopYZWKo3eZLlXx9xHbEeVjjDG8U3jtMQJoJWAF8
	 wzLZ8bjyleDJEQwZ+gu/Bi5ebXNZF1cKvFaXd3kjvd9j3U4lvBrMvneEkSNIPB07+RlFq
	 tx6NL5MJlxn5ixllTK65kxwHb2IzNi3SKPf/3EmyDcc/VKUdWz+jvi46WGt4WWJ20Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617433;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=mJo/pfvdU+ELic1/RGbUVD114d83mYMcxCjnM9R9aL0=;
	b=HuDzh9bVydVf7I7sXLCfGbyaCR30Qp9GGqCrQy//KYUzJQ4ktVxmKTKgdRPvp9dUu0Kp
	 XxynrNjN5oPYQffW14y8M9HyP0/aDciPOY3aZBMHqysvneqz7xNVpuJnal+Ps1WAsk6TJ
	 1xHsQYEw/T8kuoPdV0ecRqYpdIso6iaCTKcp3BobqHWOAH5isc6qVAeu909ueTyIP+54d
	 hIP9mK9MgIYJxYDAXoB2nWdQo5pBKO8S7vX9PMrWaBEXdoOFEx5TcI95iHLBLlblWa7q7
	 6E9v8qYnnusKAgE07ohBqZ/Hbghxw2EvpWj2LMn06nQ4fd6lJdeGAWq7f8D2XIYQh9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Yu2ovfhJ;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD297606A685;
	Fri, 18 Dec 2026 18:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD297606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Yu2ovfhJ
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1E08D408C5;
	Fri, 18 Dec 2026 18:10:31 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id 246562002C;
	Fri, 18 Dec 2026 18:10:29 +0000 (UTC)
Date: Fri, 18 Dec 2026 13:10:28 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Jinwoo Park <jinwoopark2202@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/syscalls: Zero the padding of perf syscall
 event records
Message-ID: <20261218131028.3fd14001@gandalf.local.home>
In-Reply-To: <undine-1797563222458515422-9a64cbcf4973c2a7@undined.local>
References: <20261216033348.1971-1-jinwoopark2202@gmail.com>
	<undine-1797563222458515422-9a64cbcf4973c2a7@undined.local>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 246562002C
X-Stat-Signature: apegcyuozrchig5x7qr1oqwu9f6rjb5z
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19iNAtmgq3Ps6eTeTSP8PDk2q9f++uqqUo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=mJo/pfvdU+ELic1/RGbUVD114d83mYMcxCjnM9R9aL0=; b=Yu2ovfhJZuvs2gJZJHFLg9qo4mrbJvfJ+lAuxBxhjmH1H869I/+i11ZCQJPycnLLMsVAXXBIR3X9ctM4l4//z4nMXuHTPMAvFhFOf5J6A739F+biLctgx8q82LCpi7dc67HCTGXHpp6sZQIba1p5ocJQYFM2x1nKdzsmUMxqcsk=
X-HE-Tag: 1797617429-248754
X-HE-Meta: U2FsdGVkX193+xZLOAOa8Zy0POhtETlDXiHOtRuo2RLW6V6ueXDe9tXMNZpsXtZkXyPBi736+1eHYuCYeDi3JsQ+fVIKKkoWnDwUbKI/qIk2t2d/3gDuGPxwjuZrf+NPNR2K21P/qspGxrGRhngWlxXO8MJKqMAcFTbAq12N3WLs9rOo/KCm92fegTGUrJfuKT5RRU9gLV80A/20qwoJ6j3xuZdm31/9Byh/FxbtKehWEsV1EtW2kvXRz2CmoIC7J8+ELoof5+Geo6h67diRrJtkx/TX4KMSJnoGmqwdgewXqw4Hoazqo0MUNwOfxdYfGLoA5uJY3QNSh9HjhwmtzlQkHmFm6Pa+yxjE/B/Ubi8rET468G0vhg==

On Fri, 18 Dec 2026 12:07:02 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> On Wed, 16 Dec 2026 12:33:48 +0900, Jinwoo Park <jinwoopark2202@gmail.com> wrote:
> > perf_syscall_enter() and perf_syscall_exit() build their record in the
> > per-CPU buffer returned by perf_trace_buf_alloc(). That buffer is shared
> > by the perf handlers of all tracepoints and is not cleared between uses:
> > perf_trace_buf_alloc() only zeroes the trailing u64.
> > 
> > On 64-bit, struct syscall_trace_enter and struct syscall_trace_exit have
> > a 4 byte hole between 'nr' and the first 8 byte member. Neither handler
> > writes it, so the record keeps whatever an earlier tracepoint record left
> > at that offset, for example the upper half of a kernel pointer.
> > 
> > Syscall events are TRACE_EVENT_FL_CAP_ANY, which lets an unprivileged,
> > task bound event use PERF_SAMPLE_RAW on them, and the raw record is
> > copied to the ring buffer as is. The stale bytes therefore reach user
> > space.  
> 
> Thanks for reporting! I confirmed this can be reproduced on the latest
> x86 kernel.
> 
> > 
> > Clear the fixed part of the record before filling it in.  
> 
> OK, this can introduce a bit overhead but more robust and safer.
> 
> Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> ( from the performance optimization view, we can introduce an explicit
> padding field in the struct syscall_trace_enter/exit only for 64bit but
> that is not good for stable backporting nor robust for future compiler
> behavior.)
> 
> > 
> > The problem was found with the help of an AI coding assistant during a
> > review of the perf tracepoint code and confirmed with a reproducer.
> > 
> > Fixes: 53cf810b1934 ("tracing: Allow syscall trace events for non privileged users")
> > Cc: stable@vger.kernel.org
> > Assisted-by: ClaudeCode:claude-mythos-5-2  
> 
> nit: Assisted-by tag is obsoleted.

Yes, but I prefer them. I'll add it back.

Or better yet, since v2 has no code change, I'll just take this one.

-- Steve
