Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846887;
	b=MxQCUBCDZrn9lwHZiQGoceTJrPNhhHq6WQh1XpnNmMz3Dzujctjhmlyc2Qu2P87Z5Hj8
	 3u5A65TJB0EIhqf89t3+QCR2nVy4DMx7vNKp07UQsDM5DKmeN+Kw6cdFKGBrJqUOST7zQ
	 9FI+lFIWIIjUZmlQWN8bKqeo+a9PrUDfgyp6TQIGaxmZU6/Ioz2XiF7ZfuY4uNYPdAbeW
	 5+j8Xr/+OzljxeGPWqP+MiJqHeQbgFN4V6seHAuiKzNRia8Ipp8aIwyutO6djjfURFFgp
	 3o43mMc+OXlp6/MycaNLIQ3W//XPj/LEm5CcxDQ5f9+5L6f8+3Cy/VZEDdEMkOBCL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846887;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=oGsHLZRmP13gibLXeRXRyzInhjJNYqXAHRxms3iPJhk=;
	b=nZd5RsJX/lubLDdrSNZ8y/4Y2pY09k7rmuxrla+xx6y+vlhqno9dztrLJ/sZdJrWg5M/
	 A+ScqEwqqg5UqV8Ma8KS+qJHkbMMlhaLpGqYFsy2kFIxWi5C0hyDKhn+9IqVbGZBd3F18
	 iinKMQTaqxAOIgTTmgYJsoedUeYAM3a0hy+VfiGQY6+v9GwLkTmIqrG7NIBHdhm1eovxY
	 dcreGI5gS1fzPGXC7Afq/YA/AF9fLyDHfHfFUF2Bv5tZdOIHMo+fAsgdZaVGJhGocFnbV
	 pG8JBOmf3kN60VV1K4tvbukKOoTksB1PfcSsZiPos7I8g+Yh8JYxFEaXFvog15H2wUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=UbMMb6nX;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8C8606A31A;
	Wed,  9 Dec 2026 20:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=UbMMb6nX
Received: from omf13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7572D1A03F8;
	Wed,  9 Dec 2026 20:08:04 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf13.hostedemail.com (Postfix) with ESMTPA id 60E1820013;
	Wed,  9 Dec 2026 20:08:02 +0000 (UTC)
Date: Wed, 9 Dec 2026 15:08:01 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Weiming Shi <bestswngs@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>
Subject: Re: [PATCH v5] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261209150801.7f35bedf@gandalf.local.home>
In-Reply-To: <20261206113738.2307040-5-bestswngs@gmail.com>
References: <20261206113738.2307040-5-bestswngs@gmail.com>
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
X-Stat-Signature: ftnsdafr9osojwtabhu9tbwwdiytzewr
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 60E1820013
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19FHYiUEoAhnDHHiA4dnPtAse7ocxofgQY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=oGsHLZRmP13gibLXeRXRyzInhjJNYqXAHRxms3iPJhk=; b=UbMMb6nXAJkdxTwhhzM8Um0xgteg4ZvQi5y2B5BGZ24JTOWFyurUNS1FWcaxwjqAZ8rwDTcL3+zaAinuu54u8YOcSM/7cLTjsiZNRFb0SqUkydkOeALdQNgAFEhvmN1mgLLKbtt7/8/UUBkWYS+3Dea4akdGRto7Tf3t33TRSQw=
X-HE-Tag: 1796846882-200854
X-HE-Meta: U2FsdGVkX1/zIE2QpuCRpxaDZJcVxkAIJhO7hA07VA7aw5UK3cjfgD+teryplW51wdvi3K6mN2cYkLvZ96/GkQyTbfKuRwGjQUrnLkIY6HED9hNN7G018qM0QMK46/5/M8wnc1Dzf0pXjsGC1erMEXBc7PXJiQDuRWVMjm24fyRVXsmoNpal98ldICUPFxiifi6TwfL/CF4eJHG1liq/7iRd3/5Lhbk49L+1PW7A9hwRpjAZwhn+7NsxmgY7l7ukwSLbr9eYyUqJAxzOwbbWpPMnFmb+UIGHPHeHoHCmSYhR1UBvVuze3K4bO3X+C/EzEW3HGnh07r3N2fyjs9AVPe9fr0lZ7Ah+LbQ02mgoN2A+7UaXyujfRw==


[ Masami, you may want to look at this too. ]

On Sun,  6 Dec 2026 03:37:42 -0800
Weiming Shi <bestswngs@gmail.com> wrote:


> An allocation failure during graph unregistration can leave a removed
> subop marked FTRACE_OPS_FL_ENABLED. For fprobe, this blocks filter
> cleanup and can crash a later registration.
> 
> When another graph user remains, unregister_ftrace_graph() removes the
> subop from fgraph_array[] and calls ftrace_shutdown_subops() to rebuild
> the manager hashes. If rebuild_hashes() fails, the subop stays off the
> manager list. If ftrace_update_ops() fails, it is added back. Either way,
> FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed pointer stay
> set.
> 
> ftrace_free_filter() then warns and keeps the filter allocated. After the
> last graph user is removed, enabling the fprobe again follows the stale
> FTRACE_OPS_FL_SUBOP state and rebuilds the manager hashes for an empty
> list. rebuild_hashes() leaves both output pointers uninitialized for an
> empty list, so ops_equal() dereferences one of them and crashes.
> 
> Using failslab to fail an allocation in ftrace_shutdown_subops():
> 
>   cd /sys/kernel/tracing
>   echo tcp_v4_connect > set_ftrace_filter
>   echo function_graph > current_tracer
>   echo 'f:poc udp_sendmsg%return' >> dynamic_events
>   echo 1 > events/fprobes/poc/enable
> 
>   echo 0 > events/fprobes/poc/enable   # failslab injects -ENOMEM
> 
>   echo udp_sendmsg > set_ftrace_filter
>   echo 1 > events/fprobes/poc/enable   # fails with -EBUSY
>   echo nop > current_tracer
>   echo 1 > events/fprobes/poc/enable   # crashes in ops_equal()
> 
> Oops: general protection fault, probably for non-canonical address 0xdffffc0000000802: 0000 [#1] SMP KASAN NOPTI
> KASAN: probably user-memory-access in range [0x0000000000004010-0x0000000000004017]
> RIP: 0010:ops_equal (kernel/trace/trace.h:1011 kernel/trace/ftrace.c:3416)
> Call Trace:
>  ftrace_update_ops (kernel/trace/ftrace.c:3464)
>  ftrace_hash_move_and_update_subops.isra.0 (kernel/trace/ftrace.c:3795)
>  ftrace_hash_move_and_update_ops (kernel/trace/ftrace.c:5096)
>  ftrace_set_hash (kernel/trace/ftrace.c:6007)
>  ftrace_set_filter_ips (kernel/trace/ftrace.c:6021 kernel/trace/ftrace.c:6770)
>  register_fprobe_ips (kernel/trace/fprobe.c:290 kernel/trace/fprobe.c:1020)
>  register_fprobe (kernel/trace/fprobe.c:979)
>  ...
> Kernel panic - not syncing: Fatal exception
> 
> ftrace_shutdown_subops() now detaches the subop on both failures and
> clears FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed
> pointer. rebuild_hashes() initializes both output pointers to EMPTY_HASH,
> so an empty list is safe. A failed manager update may leave old or
> partially updated hashes, but they still cover the remaining subops.
> Direct graph calls stay disabled until a removal succeeds and leaves one
> user or a new first user registers.
> 
> Clearing FTRACE_OPS_FL_ENABLED lets callers free the filter. Graph
> callbacks access the operation and filter with preemption disabled, so
> callers must wait with synchronize_rcu() before clearing saved_func or
> freeing the filter.
> 
> unregister_ftrace_graph() is split into start and finish helpers and
> still calls both synchronously. unregister_fprobe_async() cannot wait for
> the grace period, so fprobe detaches under fprobe_mutex and queues the
> finish step and filter cleanup on system_dfl_wq. Graph-backed
> registration flushes that work outside fprobe_mutex before reusing the
> shared operation.
> 
> Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
> Reported-by: <co+bba0c6b49150bef3@bugs.sh>
> Assisted-by: LLM
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> Changes in v5:
> - Flush fprobe_graph_cleanup_work outside fprobe_mutex in
>   register_fprobe_ips() and queue it on system_dfl_wq instead of
>   system_percpu_wq.
> - v4: https://lore.kernel.org/r/20261203103722.3018885-3-bestswngs@gmail.com
> 
> Changes in v4:
> - Rewrite the commit message for clarity and show the reproducer
>   commands directly.
> - Rebase onto 0df89587a56e.
> - v3: https://lore.kernel.org/r/20261201042523.444837-2-bestswngs@gmail.com
> 
> Changes in v3:
> - Replace the Tasks RCU waits and "RCU not watching" comment in
>   unregister_ftrace_graph_finish() with synchronize_rcu().
> - Drop the fprobe_graph_registered check in fprobe_return() and the
>   WRITE_ONCE()/READ_ONCE() wrappers on fprobe_graph_registered.
> - State in the changelog that the hash update failure only occurs on
>   -ENOMEM (triggered with failslab) and drop Cc: stable.
> - Rebase onto 4dce97c6c265 and refresh the decoded trace.
> - v2: https://lore.kernel.org/r/20261122155620.319722-1-bestswngs@gmail.com
> - v2 reproducer: https://lore.kernel.org/r/20261122155620.319722-2-bestswngs@gmail.com
> 
> Changes in v2:
> - Merge the dependent teardown and graph-reader fixes.
> - Defer the fprobe callback wait and filter release to a worker.
> - v1: https://lore.kernel.org/r/20261103175832.3374540-2-bestswngs@gmail.com
> 
>  kernel/trace/fgraph.c          | 51 +++++++++++++++++++++++++++++-----
>  kernel/trace/fprobe.c          | 42 +++++++++++++++++++++++-----
>  kernel/trace/ftrace.c          | 22 +++++++++------
>  kernel/trace/ftrace_internal.h |  2 ++
>  4 files changed, 95 insertions(+), 22 deletions(-)
> 
> diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
> index d1f79a85ed2e..8dea86a62ff4 100644
> --- a/kernel/trace/fgraph.c
> +++ b/kernel/trace/fgraph.c
> @@ -1407,8 +1407,11 @@ int register_ftrace_graph(struct fgraph_ops *gops)
>  	gops->ops.flags |= FTRACE_OPS_FL_GRAPH;
>  
>  	ret = ftrace_startup_subops(&graph_ops, &gops->ops, command);
> -	if (!ret)
> +	if (!ret) {
>  		fgraph_array[i] = gops;
> +		if (ftrace_graph_active == 1)
> +			ftrace_graph_enable_direct(true, gops);
> +	}
>  
>  error:
>  	if (ret) {
> @@ -1421,13 +1424,27 @@ int register_ftrace_graph(struct fgraph_ops *gops)
>  	return ret;
>  }
>  
> -void unregister_ftrace_graph(struct fgraph_ops *gops)
> +/**
> + * unregister_ftrace_graph_start - remove a function graph operation
> + * @gops: graph operation to remove
> + *
> + * Remove @gops from graph dispatch, release its array slot, and update the
> + * graph and subop state. Existing graph callbacks may still be using @gops
> + * after this returns.
> + *
> + * Return: true if @gops was removed. The caller must then invoke
> + * unregister_ftrace_graph_finish() exactly once before releasing @gops or its
> + * filter, even if the subop hash update failed.
> + */
> +bool unregister_ftrace_graph_start(struct fgraph_ops *gops)
>  {
>  	int command = 0;
> +	int ret = -EINVAL;
> +	bool removed = false;
>  
>  	if (WARN_ONCE(!(gops->ops.flags & FTRACE_OPS_FL_GRAPH),
>  		      "function graph ops unregistered without registering"))
> -		return;
> +		return false;
>  
>  	guard(mutex)(&ftrace_lock);
>  
> @@ -1441,16 +1458,17 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
>  	if (fgraph_lru_release_index(gops->idx) < 0)
>  		goto out;
>  
> -	fgraph_array[gops->idx] = &fgraph_stub;
> +	WRITE_ONCE(fgraph_array[gops->idx], &fgraph_stub);
> +	removed = true;
>  
>  	ftrace_graph_active--;
>  
>  	if (!ftrace_graph_active)
>  		command = FTRACE_STOP_FUNC_RET;
>  
> -	ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
> +	ret = ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
>  
> -	if (ftrace_graph_active == 1)
> +	if (ftrace_graph_active == 1 && !ret)
>  		ftrace_graph_enable_direct(true, NULL);
>  	else if (!ftrace_graph_active)
>  		ftrace_graph_disable_direct(false);
> @@ -1461,7 +1479,26 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
>  		unregister_pm_notifier(&ftrace_suspend_notifier);
>  		unregister_trace_sched_switch(ftrace_graph_probe_sched_switch, NULL);
>  	}
> -	gops->saved_func = NULL;
>   out:
>  	gops->ops.flags &= ~FTRACE_OPS_FL_GRAPH;
> +	return removed;
> +}
> +
> +/**
> + * unregister_ftrace_graph_finish - wait for callbacks using a removed operation
> + * @gops: graph operation previously removed by unregister_ftrace_graph_start()
> + *
> + * Wait for existing graph readers, then clear the saved callback. This may
> + * sleep. The caller may release @gops and its filter after this returns.
> + */
> +void unregister_ftrace_graph_finish(struct fgraph_ops *gops)
> +{
> +	synchronize_rcu();
> +	gops->saved_func = NULL;
> +}
> +
> +void unregister_ftrace_graph(struct fgraph_ops *gops)
> +{
> +	if (unregister_ftrace_graph_start(gops))
> +		unregister_ftrace_graph_finish(gops);
>  }
> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 47d565a1e2c5..9437dcd61b98 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -14,9 +14,11 @@
>  #include <linux/rhashtable.h>
>  #include <linux/slab.h>
>  #include <linux/sort.h>
> +#include <linux/workqueue.h>
>  
>  #include <asm/fprobe.h>
>  
> +#include "ftrace_internal.h"
>  #include "trace.h"
>  
>  #define FPROBE_IP_HASH_BITS 8
> @@ -279,6 +281,25 @@ static struct fgraph_ops fprobe_graph_ops = {
>  static int nr_fgraph_fprobes;
>  /* Is fprobe_graph_ops registered? */
>  static bool fprobe_graph_registered;
> +static void fprobe_graph_cleanup_workfn(struct work_struct *work);
> +static DECLARE_WORK(fprobe_graph_cleanup_work, fprobe_graph_cleanup_workfn);
> +
> +static void fprobe_graph_cleanup_workfn(struct work_struct *work)
> +{
> +	unregister_ftrace_graph_finish(&fprobe_graph_ops);
> +	ftrace_free_filter(&fprobe_graph_ops.ops);
> +}
> +

Should be a comment that this releases the mutex.

> +static void fprobe_graph_wait_cleanup(void)
> +{
> +	lockdep_assert_held(&fprobe_mutex);
> +
> +	while (work_busy(&fprobe_graph_cleanup_work)) {
> +		mutex_unlock(&fprobe_mutex);
> +		flush_work(&fprobe_graph_cleanup_work);
> +		mutex_lock(&fprobe_mutex);
> +	}
> +}
>  
>  /* Add @addrs to the ftrace filter and register fgraph if needed. */
>  static int fprobe_graph_add_ips(unsigned long *addrs, int num)
> @@ -305,8 +326,8 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
>  static void __fprobe_graph_unregister(void)
>  {
>  	if (fprobe_graph_registered) {
> -		unregister_ftrace_graph(&fprobe_graph_ops);
> -		ftrace_free_filter(&fprobe_graph_ops.ops);
> +		if (unregister_ftrace_graph_start(&fprobe_graph_ops))
> +			queue_work(system_dfl_wq, &fprobe_graph_cleanup_work);
>  		fprobe_graph_registered = false;
>  	}
>  }
> @@ -1006,13 +1027,18 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
>  	struct fprobe_hlist *hlist_array;
>  	int ret, i;
>  
> -	guard(mutex)(&fprobe_mutex);
> -	if (fprobe_registered(fp))
> -		return -EEXIST;
> +	mutex_lock(&fprobe_mutex);

Why did you remove the guard() and add back the mutex_lock()? The guard is
perfectly fine to keep, even if the mutex gets released and taken again.

Should add a comment here that the mutex does get released.

> +	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))
> +		fprobe_graph_wait_cleanup();
> +
> +	if (fprobe_registered(fp)) {
> +		ret = -EEXIST;
> +		goto out_unlock;

And replace all the return ret; with goto unlock!

> +	}
>  
>  	ret = fprobe_init(fp, addrs, num);
>  	if (ret)
> -		return ret;
> +		goto out_unlock;
>  
>  	if (fprobe_is_ftrace(fp))
>  		ret = fprobe_ftrace_add_ips(addrs, num);
> @@ -1020,7 +1046,7 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
>  		ret = fprobe_graph_add_ips(addrs, num);
>  	if (ret) {
>  		fprobe_fail_cleanup(fp);
> -		return ret;
> +		goto out_unlock;
>  	}
>  
>  	hlist_array = fp->hlist_array;
> @@ -1034,6 +1060,8 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
>  		synchronize_rcu();
>  	}
>  
> +out_unlock:
> +	mutex_unlock(&fprobe_mutex);

Ug, no, we removed this for a reason!

>  	return ret;
>  }
>  EXPORT_SYMBOL_GPL(register_fprobe_ips);
> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index 5b161959e701..0fda24844d01 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c
> @@ -3672,6 +3672,8 @@ static int rebuild_hashes(struct ftrace_hash **filter_hash, struct ftrace_hash *
>  	bool first = true;
>  	int ret;
>  
> +	*filter_hash = EMPTY_HASH;
> +	*notrace_hash = EMPTY_HASH;
>  	temp_hash.filter_hash = EMPTY_HASH;
>  	temp_hash.notrace_hash = EMPTY_HASH;
>  
> @@ -3713,7 +3715,13 @@ static int rebuild_hashes(struct ftrace_hash **filter_hash, struct ftrace_hash *
>   * will not affect functions that are being traced by other subops that
>   * still exist in @ops.
>   *
> - * If the last subops is removed from @ops, then @ops is shutdown normally.
> + * If @subops is the last subop, @ops is shut down normally. Otherwise,
> + * @subops is detached even if the manager hash update fails. The manager
> + * hashes may be partially updated, but still cover all functions required by
> + * the remaining subops.

The above is a useless comment because if the hash fails, what does that
mean to the caller?

> + *
> + * Return: 0 on success, or a negative error code on shutdown or hash update
> + * failure.
>   */
>  int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_ops *subops, int command)
>  {
> @@ -3753,15 +3761,13 @@ int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_ops *subops, in
>  	/* Rebuild the hashes without subops */
>  	ret = rebuild_hashes(&filter_hash, &notrace_hash, ops);
>  	if (ret < 0)
> -		return ret;
> +		goto out;
>  
>  	ret = ftrace_update_ops(ops, filter_hash, notrace_hash);
> -	if (ret < 0) {
> -		list_add(&subops->list, &ops->subop_list);
> -	} else {
> -		subops->flags &= ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP);
> -		subops->managed = NULL;
> -	}
> +
> +out:

Really? You think that's better than:


	/* Rebuild the hashes without subops */
	ret = rebuild_hashes(&filter_hash, &notrace_hash, ops);
	if (!ret)
		ret = ftrace_update_ops(ops, filter_hash, notrace_hash);

?

> +	subops->flags &= ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP);
> +	subops->managed = NULL;

AI is horrible at creating maintainable code :-(

-- Stevwe


>  	free_ftrace_hash(filter_hash);
>  	free_ftrace_hash(notrace_hash);
>  	return ret;
> diff --git a/kernel/trace/ftrace_internal.h b/kernel/trace/ftrace_internal.h
> index 3235470e61b3..abb7776a247f 100644
> --- a/kernel/trace/ftrace_internal.h
> +++ b/kernel/trace/ftrace_internal.h
> @@ -52,6 +52,8 @@ static inline int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_o
>  
>  #ifdef CONFIG_FUNCTION_GRAPH_TRACER
>  extern int ftrace_graph_active;
> +bool unregister_ftrace_graph_start(struct fgraph_ops *gops);
> +void unregister_ftrace_graph_finish(struct fgraph_ops *gops);
>  # ifdef CONFIG_DYNAMIC_FTRACE
>  extern void fgraph_update_pid_func(void);
>  # else

