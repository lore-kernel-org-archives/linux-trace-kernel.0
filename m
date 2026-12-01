Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155662;
	b=JMSMMkabOAcxndD4RWS2ipLDskyYgfHsPpQYosCLHmkID+mHVkBfSee3Qhtf5A0fKcK+
	 iSrxcZXz6DoMWCEBPeuzc8F17dWquT9YApe1uviqWxCtmgieN5O0cN8ijV5pXU9Uh86y3
	 bhyxBO5gyzGT+3iG2yW/0qygjRZeO8piTBpXNJawZWx+B5cqG/mT/UDpc3GxfFRy/p59c
	 GIW4uagsbHLNhf4/z5mlkn5otchisLgdJhfuoZG9WUUxrMJFsNn7RxHBqIoDADJ7nr/Ir
	 uDpXBt7kDgpTmoazmGPwmHQoXR+s6GhbA3NYWKjA4B/+UMyNzyVdJI9tYBU3xRE5HJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155662;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=2F47dU68GTAcMd1zcojJqnl8eXyHu/gLlq/l8K/R1Cg=;
	b=ia4VYwjBkbqUSkNnKMiTRy7twgykMcRooxWUuK1H6i4Vjduk86r3nCdbwpXUtwXipWnU
	 LebpsDivHhj0ibTFK320+mH/Npbcyj/rpbLsqb6BaaeEfSzOdupLD1QM2v4sCXZzlG9gm
	 MCzAkItMDmHhz4gz7oJWYFlPGEMymb8EuNjlZ794GoKy1ofbIYZ6daB08E2DZeyj+jhlt
	 Jwg5xz4zaSFQjMLeKNI/99Lww8zqHYjWaMsGAFP1qTCeSV1VbcI9xY4qM5zGYcyAA0FMJ
	 Qr47p9w0Sv8+xRDgvIAUQxSKVMRhdIgn53l5kX26EHb7P7exgre/AuHvPDE1rDciC0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="YWU1Bj/M";
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CBC606A31A;
	Tue,  1 Dec 2026 20:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=YWU1Bj/M
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EBF28A6370;
	Tue,  1 Dec 2026 20:07:33 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id F2CD22000E;
	Tue,  1 Dec 2026 20:07:31 +0000 (UTC)
Date: Tue, 1 Dec 2026 15:07:30 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 Frederic Weisbecker <fweisbec@gmail.com>, Joel Fernandes
 <joel@joelfernandes.org>
Subject: Re: Can rcu_tasks_trace be used for *all* tracepoints?
Message-ID: <20261201150730.44c20a59@gandalf.local.home>
In-Reply-To: <ee35dd62-a45c-4b48-90df-cabedd51edf3@paulmck-laptop>
References: <20261201095651.436e5a48@gandalf.local.home>
	<ee35dd62-a45c-4b48-90df-cabedd51edf3@paulmck-laptop>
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
X-Rspamd-Queue-Id: F2CD22000E
X-Stat-Signature: ms5796is53t8faa683waw1ehjc3cgayd
X-Rspamd-Server: rspamout02
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+XXl80ZSh+6dz5mmWoyiQa28mZeIubR7Y=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=2F47dU68GTAcMd1zcojJqnl8eXyHu/gLlq/l8K/R1Cg=; b=YWU1Bj/MeSu4d987dlEpBLBrDglQ41OjUzbgrg8HsCfz00jI4/ptprzxHtiaMs5PvmmXVwVx6dju5/LWTFP4mX+Mi4oaZxIuFPdh1fEEyPeTYYju7XwbLuWZWiKlDiq0Uto/xBz7IlHNykBSWR8HoyEeTg9WZzg4D2jYWGXfWsI=
X-HE-Tag: 1796155651-259255
X-HE-Meta: U2FsdGVkX18hV2D+tvS5lMHDLbY87aEDpMEI1bdUcFI8HLYNrvO+h9CsMuL81Cf51WXq7VsuG1YzBHAqmejDvee17PE4WgPu07mermozCb6jJQaAzUdpUPZh0KN0ND2SjO8Bf2AKg8hXKg1ZeFJ5PbF4jLXbENaKWOFEiLNjKYHgxz2IsK3h/NE3ZyE35VldV8t1J5kvkZ2oC3znyNwLBX67YxzeR382cSxjwYT38dH9E7HM4Yc3lRXBL3eLicm1Zw2AnglDLVu9D4IwNnnt/1iJz73dUIGsWOrh1WEbgdamWMe6ioP8+oi/30KiekDumd5DtcehaAQBsSsICJ7dVqx9YzJI/Y/L

On Tue, 1 Dec 2026 11:54:08 -0800
"Paul E. McKenney" <paulmck@kernel.org> wrote:

> In recent kernels, rcu_read_lock_trace() is a thin wrapper around SRCU,
> specifically, __srcu_read_lock_fast(), so it is clearly possible.  ;-)

That's what I noticed. What's the difference from using
rcu_read_lock_trace() and the current tracepoint:

  guard(srcu_fast_notrace)(&tracepoint_srcu);

?

> 
> One potential drawback is delays from other rcu_read_lock_trace() callers,
> but they are supposed to limit themselves to page-fault-duration sleeps,

Which is basically what traecpoints do now. As to free a tracepoint, you
need to wait for:

extern struct srcu_struct tracepoint_srcu;
static inline void tracepoint_synchronize_unregister(void)
{
	synchronize_rcu_tasks_trace();
	synchronize_srcu(&tracepoint_srcu);
}

Thus tracepoints *already* have to wait for rcu_tasks_trace(). As we didn't
want to complicate the code and differentiate generic code that uses both
syscall tracepoints and regular tracepoints, it assumes that it could be
either, and it waits for both. It does so serially too, so this change
could actually speed up the wait times.

> so perhaps that is not a problem.  The drawback in the opposite direction
> (tracepoints using rcu_read_lock_trace() and friends) is reader delays
> in tracepoints affecting other callers, but your readers should be quite
> fast, correct?

The current users of rcu_read_lock_trace() are the slow system call
tracepoints. The other ones are even safe for preempt_disable(), so it will
not slow things down at all.

-- Steve
