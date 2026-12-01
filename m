Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154848;
	b=VAJlM1pkiZ/J3yEZdKhpMPlhsFbAaxc8EDxDZCXGuiHGtXDdlcdRWkWX7AlQcLhLMHF2
	 Q2hPrAtLMhyynLx033oK1QfC1+PwZM5MaWjy3k2m5u869A1nSscFkZG+SqAzNRoV4Hvuq
	 iF9PGwJX0795ryWrGU2Dvwqz7IetJhTUYlmKJJTNn8Wgd3gd8HTmlMt8yzLM1C1tZIsyZ
	 xOC4MEzAZD4PBnrVcMrL7pFtDkg5XdefPD6i0bl8XHzke38slOaObGmdlUoZeKE4mJfYR
	 nygxshM9lmgE6lbgoLsWlHMMkP43NFRkdrkzFYqE/fFHGCdzS+bQCo0xZEBycVRWk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154848;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=WNEP7T2HCCvlhGuimBRxA/NnK61tuWBCG/pLWhpx1A0=;
	b=4CeVaryf4kZgEN0sgdhz3quX9ycwWIO6ginugv+dRH7XEmBeRGkezzTQ3Uf/UPLflFFY
	 Ve9aVfEHZ6JfUOEx4HHchfP1tNMD5MnE/alDNJY6zeWygFbu/6VMn5g15sL53grUMmDIj
	 YKUZH8/ySCkwoWP58ppKXoK/4Gy60/wDSovpYlpgoS860iZCnXARyuY5MBPdJOYBYnL+o
	 ICl0bWcIU3r3Z6FhUleFkrzywtw0Jer0n9Nic77hyj6vUjgZ309b/Qh5+anLqbud4b3/t
	 EjUu+hR7mFBI+QONRD5s2cdR0vgiPgJHNHaV8vVFJS18sZI9io+P3a9C7fMvLS9legw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpOrTlkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B981A606A32F;
	Tue,  1 Dec 2026 19:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpOrTlkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3BA1F000C1;
	Tue,  1 Dec 2026 19:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154848;
	bh=WNEP7T2HCCvlhGuimBRxA/NnK61tuWBCG/pLWhpx1A0=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=kpOrTlkPKfXzH79CVIKL/XSQObZ9ZbcObk4hZnpOWsDcXXzlQuASpkC3hG5vxjCfL
	 Rk4CJC0c4PSrXyxAWyn4g1hOWv5B3HAtlYlsVY3VafL5bHLrLmq/O/oHTIgqFeyuLA
	 NKSULZ/DJerfWZ8d6mfLNHEBqlQeRLWynEvw8CxNDgkwf+h5k3+92P9c7eD4eqi5T4
	 JI+eYOSM5EEikj7jCTicrxf2W6hbeclSLTpFrjs9faYkmA/U2moAn79ioJzp4YcO0U
	 mq3mIBcC6ya/tWbeLJHfcZwHaVcVUo3iMQQ0trXGAGpFQb1vZKCd1DvjAz6Ao7af/k
	 GXWwJnV+zwd7g==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 0C55CCE18FD; Tue,  1 Dec 2026 11:54:08 -0800 (PST)
Date: Tue, 1 Dec 2026 11:54:08 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>,
	Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Joel Fernandes <joel@joelfernandes.org>
Subject: Re: Can rcu_tasks_trace be used for *all* tracepoints?
Message-ID: <ee35dd62-a45c-4b48-90df-cabedd51edf3@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201095651.436e5a48@gandalf.local.home>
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
In-Reply-To: <20261201095651.436e5a48@gandalf.local.home>

On Tue, Dec 01, 2026 at 09:56:51AM -0500, Steven Rostedt wrote:
> Paul,
> 
> We currently use two different RCU flavors to synchronize tracepoints. One
> for normal tracepoints and one for "system call" tracepoints (AKA,
> tracepoints that can 'fault').
> 
> When we added the system call tracepoints, normal tracpoints used
> preempt_disable to synchronize them, but we needed the system call
> tracepoints to be able to fault to read user space and could not use
> preempt_disable().
> 
> For system call tracepoints we used rcu_read_lock_trace() and
> synchronize_rcu_tasks_trace() for synchronization. But to handle all
> tracepoints (normal and system call ones), when unregistering a tracepoint,
> we had to call both synchronize_rcu() and synchronize_rcu_task_trace().
> 
> Shortly after, we updated normal tracepoints to use SRCU fast. Today normal
> tracepoints synchronize after waiting for the tracepoint_src grace periods
> to end.
> 
> My question is, what is preventing us from using rcu_read_lock_trace() for
> all tracepoints and remove the SRCU tracepoint_srcu implementation?
> 
> This would simplify things tremendously if we can do that.

In recent kernels, rcu_read_lock_trace() is a thin wrapper around SRCU,
specifically, __srcu_read_lock_fast(), so it is clearly possible.  ;-)

One potential drawback is delays from other rcu_read_lock_trace() callers,
but they are supposed to limit themselves to page-fault-duration sleeps,
so perhaps that is not a problem.  The drawback in the opposite direction
(tracepoints using rcu_read_lock_trace() and friends) is reader delays
in tracepoints affecting other callers, but your readers should be quite
fast, correct?

							Thanx, Paul
