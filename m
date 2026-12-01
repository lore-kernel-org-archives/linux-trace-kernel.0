Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090710;
	b=CoGZ8FNk5u4QAP+74F7jaKY79OJ+qRdyhYis2HDbhxSWckqTi8FWbZNh9GfOMu1Leqd7
	 TiFi3SidvqXm1yWuszueV12Gn2Ge7Pn7sTZ5YgcfIdyrc++9Tga03B2N3cBsiNmcPOFi9
	 2e5RlnbjS2l57i2FWwBP+lG35kmmkATnVazTJLgM6a7HmMsIkP/eWx3CjwnfaOAN9Z5Cl
	 y2pZarAQT4fuAWHyHlkbLtAz9zUX9jm3zGcJ8deufcs9LHUOx9s5Szbjkudosap5C/zzQ
	 /acc2z9+bp/1e47/vbgsHOnWD3fCbtsSSCROHaCQFoLzukLuFGBmNKpf4B5RetrYvJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2X/XZcV9/gAJd43hhwgoQCZBB03QKQ2FJpwuiE9hpnA=;
	b=RzuNEgJxruw6234AjqahW7PifR8+jG/Zgnaky2FO8AdIMCLMRflYrrhOP2mT8XC4S6kv
	 vFEJzMrnlbqriLOby4iUrX9tgCIXwDvBj/JsxJ1meIbuertBoUWbfuugHwCr8bLHCRow2
	 NQfNI6c/aQYRb2RC9vzvdxJmu+JvD4H+FJ5+zJIh5RWLWa+AkgUKYDlyjE75lxsHy8hMT
	 cr1cg3FbRQgSzM5XEZ9S5eXuJxEEx3WW+9VNTfGDyXKyoHfa7Ki0onfpLBZc+0Nx2iMfp
	 Q2sPQ50E9n/pcZSOqSZYkwapy5Cjyj94xkL8Cz8sBewU4sArzM/LbHFaZIaZ1tNqnow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDJMC78G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE153606A320;
	Tue,  1 Dec 2026 02:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDJMC78G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58A51F000C1;
	Tue,  1 Dec 2026 02:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796090709;
	bh=2X/XZcV9/gAJd43hhwgoQCZBB03QKQ2FJpwuiE9hpnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDJMC78GZGQNY8SyY+2JRHVaqDJL3x+dXn628i/eDd2fpj5b5qO9fpCB4gMOO/wmY
	 hRt/0Va+cMWxXZt2Emw7YZXobz5LtjG/p605MqKpK9IA8XwwnT+UBcEoGHZDegRKcK
	 l6YANxuNgzG+QRa2y9D/6/FxNbEVoDNlR2dau9sp8IThJu6GUsabBr0io3S92XhdLF
	 KGxPhNaMfQz+seAVGvX4aH3pNoS8dX1PzMiCqdBQ65fo3TM26mgHWBGK2Gd9MUCvMX
	 C2apjtKQG/paLrWTdpOPsczRZnJSNcqxZj4EenfqyzGqeQzRa89e1uff5A6dh1uBe3
	 fNavRRyzVRGPA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v20 08/11] tracing/wprobe: Add set_wprobe and clear_wprobe event triggers
Date: Tue, 01 Dec 2026 11:05:06 +0900
Message-ID: <undine-1796090706632803241-75fdf202e07fa99b@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-216266@kernel.org>
References: <179480675130.38065.3086970856119381693.stgit@devnote2> <179480684514.38065.14028970872476288842.stgit@devnote2> <sashiko-outbox-216266@kernel.org>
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

Hi,

> [Severity: Medium]
> Does cancelling tw->work in __unregister_trace_wprobe() leave
> tw->work_pending stuck at 1?

Yes. I'll make __unregister_trace_wprobe() resetting
atomic_set(&tw->work_pending, 0) immediately after
cancel_work_sync(&tw->work).

> [Severity: Low]
> Can trace_wprobe_show() print the raw address of
> wprobe_trigger_clear_target instead of -1?
>
> [Severity: Medium]
> Does overwriting tw->addr without restoring it on trigger teardown break
> trace_wprobe_show() and dynamic_events deletion?

OK, let trace_wprobe has an immutable tw->orig_addr. Both
trace_wprobe_show() and trace_wprobe_match_command_head() always read
tw->orig_addr (fixing the unlocked double-read race and keeping
dynamic_events display and '!' removal consistent with the original
definition), and __unregister_trace_wprobe() restores tw->addr to
tw->orig_addr when the wprobe is disabled.

> [Severity: Medium]
> Can trace_wprobe_is_valid_addr() allow a set_wprobe trigger to install a
> user-space watchpoint address when a 32-bit compat task is running?

This will be fixed in [04/11] by checking TASK_SIZE_MAX instead of
TASK_SIZE in trace_wprobe_is_valid_addr().

> [Severity: Medium]
> Can wprobe_trigger() self-deadlock on tw->lock if a nested event fires
> while tw->lock is held?

Oops, thanks. Let me update wprobe_trigger() and wprobe_count_func() to
use a per-CPU wprobe_trigger_busy reentrancy guard under local_irq_save()
(counting nested invocations in tw->missed and returning immediately), and
irq_work_queue(&tw->irq_work) is moved outside tw->lock (at this point
tw->work_pending is already 1 and wprobe_trigger_busy remains set).

> [Severity: Medium]
> Can a stale breakpoint hit on a remote CPU fire unconditional triggers
> attached to the wprobe event after clear_wprobe or set_wprobe updates
> tw->addr?

Yeah, this will be fixed in [04/11]) so that the READ_ONCE(tw->addr) != addr
check is moved to the top of wprobe_perf_handler() before calling
wprobe_trace_handler() and trace_trigger_soft_disabled().

> [Severity: Medium]
> Can wprobe_trigger_free() unregister and free tw->bp_event while an
> in-flight wprobe_trigger() is still using it?
...
> Conversely, when a user removes a trigger via wprobe_unregister_trigger(),
> tracepoint_synchronize_unregister() has already completed, but deferring
> trace_event_put_ref() to release_private_wprobe_trigger_data() on
> trigger_kthread means an immediate dynamic_events removal of the wprobe can
> race with the kthread and fail with -EBUSY.

Good catch! OK I will track attached triggers per wprobe via
tw->trigger_ref and hold a single dynamic event reference while triggers
are attached:
- Intermediate trigger removals (--tw->trigger_ref > 0) keep
  tw->bp_event alive and batch-free only trigger_data/wprobe_data via
  trigger_data_free() (without touching tw or file, avoiding per-trigger
  synchronization overhead).
- The final trigger removal (--tw->trigger_ref == 0) runs
  tracepoint_synchronize_unregister() once (reusing set_filter()'s sync
  if a filter was attached) before calling trace_event_enable_disable()
  and releasing the dynamic event reference synchronously.

> [Severity: Low]
> Does mutating param_and_filter in place truncate the command string logged
> by wprobe_trigger_log_err()?

OK, let me save the original command string for wprobe_trigger_log_err().

> [Severity: Medium]
> Does checking trace_probe_is_enabled(&tw->tp) here conflate manual enabling
> with trigger soft-enabling?

Yeah, good catch. Let's track per-wprobe trigger ownership via
tw->trigger_ref and tw->trigger_file:

Thank you,


