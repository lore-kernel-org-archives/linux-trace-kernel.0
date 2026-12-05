Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462578;
	b=WQi+zuek5qNnyevJKhSEmV+/61ZYHCabSd13mpWu8iSDwFEBARzNY0gIgkRbpJK2cURL
	 pt3BSF4uebA5soFOx/O7Jn2IgX3rHnVecBTJxKgmxnrg5zAtcZNydjZtv02EiivaHwWpN
	 RNE1T/Hy2M6CS0c9HZE09I1DdeVVVN36DamILPA9KUvOgrMQM0jHzAvMzcUsHPMi5FfF+
	 ORSfWIQcvuhoIH+qGzULUXmO2UQ9aLs2cpqKzHLE5j9vs7J524XmDlqaTCxmZdRYLL3xx
	 JQh2dw5iCAnSXOn/IZ6KKZ46f050AAO6T9T8I5rG3wyVVR5HbmM83WKM574UCgS0Wag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dcYjU9AyCpeMExr2NXI4FPa2rnvjzY/9N+Y4K/yqVvE=;
	b=cmlPMHtboJO7OXT/SvIPYUffx/paC6kZneTfeOX+78wJa7331xrhE1rtRqom2DN230MV
	 PASOqBRVOTUtln9KLqJ3YitrPgm5qu8LbWZYCxJedIkIRKCJgcuSEAf1gLoqjzRU5YI4j
	 tRbvnbITxaM1NZiabhX1HxhJ1CRQ8GyS117XiLq9MO8BQLAvQl4vxTXbtMQhjXGiZjcaZ
	 ixoo+yB+p3x75R1xJRgegWGavbFpZTQhpZrztiRAqBTm75N/8Dh48cGcXncFrMahmG83B
	 aInbuipP1a0Iz0AbT78lWkVXOODznBw/t0zE19NnyS/L/8+2SmKwyvFCZnYEnIAp2yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADd5A8Z1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3CD606A322;
	Sat,  5 Dec 2026 09:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADd5A8Z1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8841B1F0092B;
	Sat,  5 Dec 2026 09:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462577;
	bh=dcYjU9AyCpeMExr2NXI4FPa2rnvjzY/9N+Y4K/yqVvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ADd5A8Z1cGP+VzLFNGm6m/n37khq80sd3K2P/tyKn+HvtooL3ZZUwg97pCofo/7i0
	 D/4BG5bvjx8oAxvJlGAmbmwztOtF1c9babm1Sf85NMQKQXYeiy0EUVNVzPgWKGqoV0
	 NGl2DX3ZFYDofAe3J8/ggufeNGrdAFd1fudEQLb6yfEZm/oVLPxLQUi1/0FKvTlgpc
	 D++bMcTidcm28++FTwsg217YcG87Z0NQPAyYuT7/xsffc4j/HgMFcXZbgTp07x0xC8
	 jOCi5nVzqYDpbMV+hMMdWwwBJFaUZlpZkBJlu0f48maUF1or6OPTsV1Nx961pSHY1I
	 vFUAmHRm8ehPA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, "Steven Rostedt" <steven@rostedt.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Antoine Tenart <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu
Date: Sat, 05 Dec 2026 18:22:54 +0900
Message-ID: <undine-1796462574527977604-0da2a90da49a73cd@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261204161150.21170-1-mhiramat@kernel.org>
References: <20261204161150.21170-1-mhiramat@kernel.org>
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

Hi Steve,

Since this patch depends on the fixes in tracing/fixes branch: 

>    https://lore.kernel.org/all/20261201155010.3f9d268d@gandalf.local.home/
>    https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org

I think this should also be picked with those in the same branch.

Thank you,

On Sat, 05 Dec 2026 01:22:10 +0900, Masami Hiramatsu (Google) <mhiramat@kernel.org> wrote:
> Since commit a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of
> __DO_TRACE_CALL() with SRCU-fast"), tracepoint_synchronize_unregister()
> waits only on rcu_tasks_trace and tracepoint_srcu, and no longer waits
> for a standard RCU grace period.
> 
> However, kprobe, kretprobe, fentry, and fexit event dispatchers still
> execute only under standard RCU protection. Building on top of the
> trace_probe_remove_file() call_rcu() reference-counting fix and
> RCU-deferred event filter freeing, teardown paths that synchronize via
> tracepoint_synchronize_unregister() -- such as event_trace_del_tracer(),
> __ftrace_clear_event_pids(), trigger_data_free(), and
> perf_trace_event_unreg() -- can still free trace_array (file->tr), ring
> buffers, PID filter lists, trigger data, or perf state while a kprobe or
> fprobe handler is running.
> 
> Guard the kprobe, kretprobe, fentry, and fexit dispatchers with
> guard(srcu_fast_notrace)(&tracepoint_srcu) so that probe execution is
> synchronized with tracepoint_synchronize_unregister() while keeping
> standard RCU protection for call_rcu()-freed objects and avoiding an
> inline synchronize_rcu() in trace_probe_remove_file().
> 
> Before entering tracepoint_srcu (which uses SRCU-fast and relies on
> synchronize_rcu() instead of a read-side smp_mb()), verify that
> rcu_is_watching() and cpu_online(raw_smp_processor_id()) are true so
> probes hitting functions in RCU-idle regions or after
> rcutree_report_cpu_dead() do not race with synchronize_srcu().
> 
> NOTE: Uprobe and uretprobe dispatchers are intentionally not guarded
> with tracepoint_srcu: all callers in kernel/events/uprobes.c already
> hold rcu_read_lock_trace(), which tracepoint_synchronize_unregister()
> waits on via synchronize_rcu_tasks_trace(), and uprobe handlers perform
> faultable user-memory accesses and sleepable BPF execution that must
> not stall non-faultable tracepoint_srcu grace periods.
> 
> Also update the stale synchronization comments in disable_trace_kprobe(),
> disable_trace_fprobe(), and disable_trace_eprobe().
> 
> Fixes: a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of __DO_TRACE_CALL() with SRCU-fast")
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> ---
> Changes in v2:
>  - Drop tracepoint_srcu from uprobe/uretprobe dispatchers since
>    uprobes already hold rcu_read_lock_trace().
>  - Add trace_probe_can_trace() checking rcu_is_watching() and
>    cpu_online() before acquiring tracepoint_srcu.
>  - Clarify disable_trace_*() comments and note prerequisite patches:
>    https://lore.kernel.org/all/20261201155010.3f9d268d@gandalf.local.home/
>    https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org
> 
>  kernel/trace/trace_eprobe.c |  6 +++++-
>  kernel/trace/trace_fprobe.c | 24 ++++++++++++++++++------
>  kernel/trace/trace_kprobe.c | 21 ++++++++++++++++-----
>  kernel/trace/trace_probe.h  | 11 +++++++++++
>  4 files changed, 50 insertions(+), 12 deletions(-)
> 
> diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
> index f65393fb1c10..0479f0c9b3b3 100644
> --- a/kernel/trace/trace_eprobe.c
> +++ b/kernel/trace/trace_eprobe.c
> @@ -711,7 +711,11 @@ static int disable_trace_eprobe(struct trace_event_call *call,
>  	for_each_trace_eprobe_tp(ep, tp)
>  		disable_eprobe(ep, file->tr);
>  
> -	/* Synchronization is done in below function. */
> +	/*
> +	 * disable_eprobe() synchronizes via tracepoint_synchronize_unregister(),
> +	 * and trace_probe_remove_file() defers dropping its reference to file
> +	 * and freeing link via call_rcu().
> +	 */
>  	trace_probe_remove_file(tp, file);
>  
>  	return 0;
> diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
> index 9ab0871a6461..9f30e2c280ed 100644
> --- a/kernel/trace/trace_fprobe.c
> +++ b/kernel/trace/trace_fprobe.c
> @@ -519,9 +519,14 @@ static int fentry_dispatcher(struct fprobe *fp, unsigned long entry_ip,
>  			     void *entry_data)
>  {
>  	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
> -	unsigned int flags = trace_probe_load_flag(&tf->tp);
> +	unsigned int flags;
>  	int ret = 0;
>  
> +	if (!trace_probe_can_trace())
> +		return 0;
> +
> +	guard(srcu_fast_notrace)(&tracepoint_srcu);
> +	flags = trace_probe_load_flag(&tf->tp);
>  	if (flags & TP_FLAG_TRACE)
>  		fentry_trace_func(tf, entry_ip, fregs);
>  
> @@ -538,8 +543,13 @@ static void fexit_dispatcher(struct fprobe *fp, unsigned long entry_ip,
>  			     void *entry_data)
>  {
>  	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
> -	unsigned int flags = trace_probe_load_flag(&tf->tp);
> +	unsigned int flags;
> +
> +	if (!trace_probe_can_trace())
> +		return;
>  
> +	guard(srcu_fast_notrace)(&tracepoint_srcu);
> +	flags = trace_probe_load_flag(&tf->tp);
>  	if (flags & TP_FLAG_TRACE)
>  		fexit_trace_func(tf, entry_ip, ret_ip, fregs, entry_data);
>  #ifdef CONFIG_PERF_EVENTS
> @@ -1530,10 +1540,12 @@ static int disable_trace_fprobe(struct trace_event_call *call,
>   out:
>  	if (file)
>  		/*
> -		 * Synchronization is done in below function. For perf event,
> -		 * file == NULL and perf_trace_event_unreg() calls
> -		 * tracepoint_synchronize_unregister() to ensure synchronize
> -		 * event. We don't need to care about it.
> +		 * trace_probe_remove_file() unlinks the link and defers
> +		 * dropping its reference to file and freeing link via
> +		 * call_rcu(). Teardown of trace_array, triggers, PID
> +		 * filters, and perf events (e.g. event_trace_del_tracer(),
> +		 * perf_trace_event_unreg()) synchronizes with in-flight
> +		 * dispatchers via tracepoint_synchronize_unregister().
>  		 */
>  		trace_probe_remove_file(tp, file);
>  
> diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
> index 1dd6a6942eb7..5ee9fcb84ad3 100644
> --- a/kernel/trace/trace_kprobe.c
> +++ b/kernel/trace/trace_kprobe.c
> @@ -437,10 +437,12 @@ static int disable_trace_kprobe(struct trace_event_call *call,
>   out:
>  	if (file)
>  		/*
> -		 * Synchronization is done in below function. For perf event,
> -		 * file == NULL and perf_trace_event_unreg() calls
> -		 * tracepoint_synchronize_unregister() to ensure synchronize
> -		 * event. We don't need to care about it.
> +		 * trace_probe_remove_file() unlinks the link and defers
> +		 * dropping its reference to file and freeing link via
> +		 * call_rcu(). Teardown of trace_array, triggers, PID
> +		 * filters, and perf events (e.g. event_trace_del_tracer(),
> +		 * perf_trace_event_unreg()) synchronizes with in-flight
> +		 * dispatchers via tracepoint_synchronize_unregister().
>  		 */
>  		trace_probe_remove_file(tp, file);
>  
> @@ -1834,11 +1836,16 @@ static int kprobe_register(struct trace_event_call *event,
>  static int kprobe_dispatcher(struct kprobe *kp, struct pt_regs *regs)
>  {
>  	struct trace_kprobe *tk = container_of(kp, struct trace_kprobe, rp.kp);
> -	unsigned int flags = trace_probe_load_flag(&tk->tp);
> +	unsigned int flags;
>  	int ret = 0;
>  
>  	raw_cpu_inc(*tk->nhit);
>  
> +	if (!trace_probe_can_trace())
> +		return 0;
> +
> +	guard(srcu_fast_notrace)(&tracepoint_srcu);
> +	flags = trace_probe_load_flag(&tk->tp);
>  	if (flags & TP_FLAG_TRACE)
>  		kprobe_trace_func(tk, regs);
>  #ifdef CONFIG_PERF_EVENTS
> @@ -1867,6 +1874,10 @@ kretprobe_dispatcher(struct kretprobe_instance *ri, struct pt_regs *regs)
>  	tk = container_of(rp, struct trace_kprobe, rp);
>  	raw_cpu_inc(*tk->nhit);
>  
> +	if (!trace_probe_can_trace())
> +		return 0;
> +
> +	guard(srcu_fast_notrace)(&tracepoint_srcu);
>  	flags = trace_probe_load_flag(&tk->tp);
>  	if (flags & TP_FLAG_TRACE)
>  		kretprobe_trace_func(tk, ri, regs);
> diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
> index aecc9f24951d..1d34df1ca10d 100644
> --- a/kernel/trace/trace_probe.h
> +++ b/kernel/trace/trace_probe.h
> @@ -284,6 +284,17 @@ struct event_file_link {
>  	struct rcu_head			rcu;
>  };
>  
> +/*
> + * Check that this CPU is tracked by RCU before entering SRCU-fast
> + * (tracepoint_srcu) or RCU read-side critical sections. Checking
> + * cpu_online() is also required because rcutree_report_cpu_dead()
> + * leaves CT_RCU_WATCHING set after removing the CPU from RCU masks.
> + */
> +static nokprobe_inline bool trace_probe_can_trace(void)
> +{
> +	return likely(rcu_is_watching() && cpu_online(raw_smp_processor_id()));
> +}
> +
>  static inline unsigned int trace_probe_load_flag(struct trace_probe *tp)
>  {
>  	return smp_load_acquire(&tp->event->flags);
> -- 
> Masami Hiramatsu (Google) <mhiramat@kernel.org>
> base-commit: 76a0a6d58318fff8b14530ed9b99c7065995db29
> prerequisite-patch-id: d1ada55f79bf2b6f064df7d3291428c6938878d9
> prerequisite-patch-id: 86b4e93aa82c742f87657404f8af3d199b0b8fec
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
