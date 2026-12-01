Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156291;
	b=R3YM/BveViuv1OBYBqAPZfrT6xKKjBUOtBlmgUXEgSy0tWX6wIpFgac3GPsnqk7x87Ek
	 NSu3QfPzstXL/7ub+0tHe++1IVfDTH6JoNnQZONz32pskXy8vhQMiwcjhMoXGwAtMrzyJ
	 5/zKBOdj4EkOummJkrh7IpeNjiybJCwfGJ+Q4jZNa5aFSValEJPchqjP3Xg7CCjhsol4i
	 G6daDVHCa3gbC3ruHIzjRcyy7kx1aRigTzaVEk5sY9vd56eV7Pvjtm7T7bBAhOMy5m5Gq
	 gM6n5OxOOvuo4ZOLwAe00k6MNSE1DulWzQ11vSlRdD5E+NoEds+7a4NKMrkPtXg6g+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156291;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gkQOw9yiKK0FV31ussiZF5Ni+yc4JUGIWG2xHL7NbQs=;
	b=QfOWDvvpPoEG7yHWFfqBV6y9VPJi65/+YN7AoEbscRUVNtIrGYGpOCIwrKDjNpmZyRa4
	 3g7YvxqZrbyiNkllIJk0wOisR6yUVf2AbdPvKTb/7LJAMsWcaVca1awGsndS5FLkK816B
	 WQgZnNlT4c40EdsvGIyP2SoJ8YBB2TL1/nb7OVgKbsnByoDRAyj4x5y1t4pZObPdNn3gr
	 QNJmmgHSnESbNYZwzw2sdpydiL0x1bIwugK/O2iWjhnBGu+axWWm+tgBZKOTk0W1vqppW
	 ByAezuti2JPBe/RVWTOBiEBoSrh+m+ypQyujvc81+Q/Ya279vwsSj1mfzLKU8idSwiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qvu7YB98;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC497606A327;
	Tue,  1 Dec 2026 20:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qvu7YB98
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5BC91F00898;
	Tue,  1 Dec 2026 20:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156290;
	bh=gkQOw9yiKK0FV31ussiZF5Ni+yc4JUGIWG2xHL7NbQs=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=Qvu7YB98OAQB9sPgFoS+HnoatmBGTBkMFUdTtyUz0IaSOgCwoVWZb5BF1EOALWIpE
	 f8c1JHNqv/v0yV2Ti/c82kdM+tJy6JR386lv/xSV5fmP7DVv1jF4vwJgDzsGL6QVb2
	 /mMXEdNHBRRAnbqjTTmUPqPmOY2RnC83YYRgL7mWrLJyxzPJ4unS7VtQKJiOpEOdgV
	 UxTOD/TfMPZpFKObqZgJ//9Pcndtmow6UE1VgM+lJQ4h7rgdZRpgDkd3nDw6xhWiuN
	 kF+aOt8PHl0Wy6850tZlY8pZ55mZAK0l9u0h58uwdOCjDRjGVeQ81E8BW4pnhVhrw6
	 fhIQz0bQVNYCQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id A6A11CE18FD; Tue,  1 Dec 2026 12:18:10 -0800 (PST)
Date: Tue, 1 Dec 2026 12:18:10 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>,
	Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Joel Fernandes <joel@joelfernandes.org>
Subject: Re: Can rcu_tasks_trace be used for *all* tracepoints?
Message-ID: <3fbf09ed-0c96-4507-98d8-9123ef88429c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201095651.436e5a48@gandalf.local.home>
 <ee35dd62-a45c-4b48-90df-cabedd51edf3@paulmck-laptop>
 <20261201150730.44c20a59@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201150730.44c20a59@gandalf.local.home>

On Tue, Dec 01, 2026 at 03:07:30PM -0500, Steven Rostedt wrote:
> On Tue, 1 Dec 2026 11:54:08 -0800
> "Paul E. McKenney" <paulmck@kernel.org> wrote:
> 
> > In recent kernels, rcu_read_lock_trace() is a thin wrapper around SRCU,
> > specifically, __srcu_read_lock_fast(), so it is clearly possible.  ;-)
> 
> That's what I noticed. What's the difference from using
> rcu_read_lock_trace() and the current tracepoint:
> 
>   guard(srcu_fast_notrace)(&tracepoint_srcu);
> 
> ?

Aside from kernels built with CONFIG_TASKS_TRACE_RCU_NO_MB=y and some
extra lockdep state maintenance, nothing that I know of.  Also, your
statement above is a bit more typing.

> > One potential drawback is delays from other rcu_read_lock_trace() callers,
> > but they are supposed to limit themselves to page-fault-duration sleeps,
> 
> Which is basically what traecpoints do now. As to free a tracepoint, you
> need to wait for:
> 
> extern struct srcu_struct tracepoint_srcu;
> static inline void tracepoint_synchronize_unregister(void)
> {
> 	synchronize_rcu_tasks_trace();
> 	synchronize_srcu(&tracepoint_srcu);
> }
> 
> Thus tracepoints *already* have to wait for rcu_tasks_trace(). As we didn't
> want to complicate the code and differentiate generic code that uses both
> syscall tracepoints and regular tracepoints, it assumes that it could be
> either, and it waits for both. It does so serially too, so this change
> could actually speed up the wait times.

You could use synchronize_rcu_mult() to overlap the waits, but eliminating
one of the waits entirely will usually be even better.

> > so perhaps that is not a problem.  The drawback in the opposite direction
> > (tracepoints using rcu_read_lock_trace() and friends) is reader delays
> > in tracepoints affecting other callers, but your readers should be quite
> > fast, correct?
> 
> The current users of rcu_read_lock_trace() are the slow system call
> tracepoints. The other ones are even safe for preempt_disable(), so it will
> not slow things down at all.

Sounds like it is worth a try.  ;-)

							Thanx, Paul
