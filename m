Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228855;
	b=K/NRMqelj1JSVyNaWK+amlU1O6VSIjmT5oHXD0d2kA1KY6AeN6nzmakXDCFb6eh1u01j
	 PqTSK1CGuD7mGWL581kc0D+Y6dNucXEnLlsVCEpX97ED03ArDNJyYiFchtzM24T8xCqRv
	 NZLBZd6kdZ3Y/JmeKa3eVvY8iJBPe4iREe7+V+MMjJuagYY293FS8Q3DWFb4NL5nDKSVg
	 YFoI3KMfT9KwA3wFrbWdNdzmTnTdTllMnMCnwcjIw+x/yEoj3+kUisTbrB6HQVkAUhAlP
	 LR+z8Z23gTz+oVNPQF4TbVZ1P+HT2scmuX6KG4BVbvw5QOZYHAwkoobt1iXwdUuyC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228855;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f59geWIj6R1jsLSwTmEgqyjs2Gt67ndT3i9QlHCAPW4=;
	b=vjEuOU/h1ZPZ8HEf6Bb6VgClYwzVxkimHSw+6UJ6cL6EShzLwlAmbhsBjjdZO/6XEPeN
	 jWBqwTqcXEz2HJnDq/2sMokY5S3WTm7Nwh/R2ddA7uTxBleC1y+m6YkMvnWu17JFa9Ta6
	 /GO/iuvL3RmXgQdKu3rYgw9kcaTWIypLyEnm/U/kRfZ7DvXPKxb1EyI7H1OQnGgw6Ud5A
	 AK0knRQPimmu0Vf+xy05UT55HwpdpekyvHVIXp3BOUVq+2lgeORa6js7bHO8RkfZ0h04t
	 5FbgYIv8kxpmaNEmfoC/PychadCxghRSfrGBKjev1QDVqJS13StOegQeUTwzsYRjmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYUqj0y2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19389606A31A;
	Wed,  2 Dec 2026 16:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYUqj0y2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295341F000C1;
	Wed,  2 Dec 2026 16:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228854;
	bh=f59geWIj6R1jsLSwTmEgqyjs2Gt67ndT3i9QlHCAPW4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CYUqj0y2Qi3oBiNs1Mwn5Bu62fodFXzcdejZaI/DTiZ33w6nW+fVJL2zlG73lXP/h
	 CCZ3RCmyzCfVtYnFhW/D7wXm7K8E6D8ChDTVXlF+8uufg55UdazbOs1E0q4KwxNkOy
	 9QMFnp+33MsN/JhTvG6K5G/CdoQxXgiKNOqw5vFcpElWFph+bM7oaMWUCBGG6Sk2yB
	 nxTyrgk0xUsWLlOGlIK4bJBRqBA01XsGh16epc60ZC30zuNbKKy9Nj9QAUI3eifzKn
	 hkzDqDRc5b2741OXxMtC4Yubg02MD3Y5ttQtcW6RKfrKnH0r2jAgbTMmN5Fv1JAvFQ
	 xUm5jSdrx7kcA==
Date: Wed, 2 Dec 2026 17:27:32 +0100
From: Antoine Tenart <atenart@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: LKML <linux-kernel@vger.kernel.org>, 
	Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>
Subject: Re: [PATCH v2] tracing: Free all event filters after RCU
 synchronization
Message-ID: <axBGi_HcpTHAUknd@toolbx>
References: <20261201155010.3f9d268d@gandalf.local.home>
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
In-Reply-To: <20261201155010.3f9d268d@gandalf.local.home>

On Tue, Dec 01, 2026 at 03:50:10PM -0500, Steven Rostedt wrote:
> From: Steven Rostedt <rostedt@goodmis.org>
> 
> The global functions free_event_filter() and ftrace_profile_free_filter()
> do not wait the full tracepoint synchronization needed before freeing a
> filter. That is, if a tracepoint was activated and disabled, there could
> still be an in-flight reading of the tracepoint that accesses the filter.
> If the filter is freed before that RCU synchronization, it could cause a
> use-after-free bug.
> 
> Most of the filter freeing code uses a delay_free_filter() call or uses a
> try_delay_free_filter() to wait for the synchronization period to finish
> before freeing the filters.
> 
> The try_delay_free_filter() allocates a temporary list object to use to
> hold the filters to attach to the RCU and work queue callbacks. If the
> allocation fails, it simply calls the trace RCU synchronization needed in
> the function (causing the caller to wait).
> 
> Since filters are only created when used there's no reason to create a
> separate descriptor to hold the RCU and work queue fields. Just add them
> to the struct event_filter structure and then use the filter itself to
> add it to the RCU lists for freeing. This means that the
> try_delay_free_filter() call will always succeed.
> 
> Instead of having a separate item and list head descriptor for the freeing
> of the filters, the event_filter itself is used. For freeing a list of
> filters, use the first one as the list_head and attach the rest to that
> filter and send that first one to the RCU function callbacks.
> 
> The try_delay_free_filter() is replaced with a free_filter_init() that
> will initialize the filter->list to be an empty list and send it through
> the delay logic.
> 
> Now update the free_event_filter() and the ftrace_profile_free_filter()
> functions to use the new free_filter_init() so that their filters wait the
> necessary duration before being freed. This also removes a lot of code and
> makes it simpler.
> 
> Cc: stable@vger.kernel.org
> Fixes: a9d0aab5eb33 ("tracing: Fix regression of filter waiting a long time on RCU synchronization")
> Reported-by: Antoine Tenart <atenart@kernel.org>
> Link: https://lore.kernel.org/linux-trace-kernel/20261126132830.14992-1-atenart@kernel.org/
> Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

With both this and
https://lore.kernel.org/linux-trace-kernel/20261202162333.168965-1-atenart@kernel.org/T/
I could not reproduce the race anymore.

Tested-by: Antoine Tenart <atenart@kernel.org>

Thanks!

> ---
> Changes since v1: https://patch.msgid.link/20261201151540.797d15a0@gandalf.local.home
> 
> - Remove newly unused function __free_subsystem_filter() (Sashiko)
> 
> - Initialize the temporary filter_list variable with kzalloc_obj() (Sashiko)
> 
>  kernel/trace/trace.h               |   5 +
>  kernel/trace/trace_events_filter.c | 153 +++++++++--------------------
>  2 files changed, 54 insertions(+), 104 deletions(-)
> 
> diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> index ff08474d6e79..0e63332a664c 100644
> --- a/kernel/trace/trace.h
> +++ b/kernel/trace/trace.h
> @@ -1589,6 +1589,11 @@ struct prog_entry;
>  struct event_filter {
>  	struct prog_entry __rcu	*prog;
>  	char			*filter_string;
> +	struct list_head	list;
> +	union {
> +		struct rcu_head		rcu;
> +		struct rcu_work		rwork;
> +	};
>  };
>  
>  struct event_subsystem {
> diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
> index 588215f7252f..9f3040f9a62a 100644
> --- a/kernel/trace/trace_events_filter.c
> +++ b/kernel/trace/trace_events_filter.c
> @@ -1370,11 +1370,6 @@ static void __free_filter(struct event_filter *filter)
>  	kfree(filter);
>  }
>  
> -void free_event_filter(struct event_filter *filter)
> -{
> -	__free_filter(filter);
> -}
> -
>  static inline void __remove_filter(struct trace_event_file *file)
>  {
>  	filter_disable(file);
> @@ -1393,45 +1388,31 @@ static void filter_free_subsystem_preds(struct trace_subsystem_dir *dir,
>  	}
>  }
>  
> -struct filter_list {
> -	struct list_head	list;
> -	struct event_filter	*filter;
> -};
> -
> -struct filter_head {
> -	struct list_head	list;
> -	union {
> -		struct rcu_head		rcu;
> -		struct rcu_work		rwork;
> -	};
> -};
> -
> -static void free_filter_list(struct filter_head *filter_list)
> +static void free_filter_list(struct event_filter *filter_list)
>  {
> -	struct filter_list *filter_item, *tmp;
> +	struct event_filter *filter_item, *tmp;
>  
>  	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
> -		__free_filter(filter_item->filter);
>  		list_del(&filter_item->list);
> -		kfree(filter_item);
> +		__free_filter(filter_item);
>  	}
> -	kfree(filter_list);
> +	__free_filter(filter_list);
>  }
>  
>  static void free_filter_list_work(struct work_struct *work)
>  {
> -	struct filter_head *filter_list;
> +	struct event_filter *filter_list;
>  
> -	filter_list = container_of(to_rcu_work(work), struct filter_head, rwork);
> +	filter_list = container_of(to_rcu_work(work), struct event_filter, rwork);
>  	free_filter_list(filter_list);
>  }
>  
>  static void free_filter_list_tasks(struct rcu_head *rhp)
>  {
> -	struct filter_head *filter_list = container_of(rhp, struct filter_head, rcu);
> +	struct event_filter *filter = container_of(rhp, struct event_filter, rcu);
>  
> -	INIT_RCU_WORK(&filter_list->rwork, free_filter_list_work);
> -	queue_rcu_work(system_dfl_wq, &filter_list->rwork);
> +	INIT_RCU_WORK(&filter->rwork, free_filter_list_work);
> +	queue_rcu_work(system_dfl_wq, &filter->rwork);
>  }
>  
>  /*
> @@ -1440,43 +1421,25 @@ static void free_filter_list_tasks(struct rcu_head *rhp)
>   * Instead of waiting for it, simply call these via the call_rcu*()
>   * variants.
>   */
> -static void delay_free_filter(struct filter_head *head)
> +static void delay_free_filter(struct event_filter *filter)
>  {
> -	call_rcu_tasks_trace(&head->rcu, free_filter_list_tasks);
> +	if (!filter)
> +		return;
> +	call_rcu_tasks_trace(&filter->rcu, free_filter_list_tasks);
>  }
>  
> -static void try_delay_free_filter(struct event_filter *filter)
> +static void free_filter_init(struct event_filter *filter)
>  {
> -	struct filter_head *head;
> -	struct filter_list *item;
> -
> -	head = kmalloc_obj(*head);
> -	if (!head)
> -		goto free_now;
> -
> -	INIT_LIST_HEAD(&head->list);
> -
> -	item = kmalloc_obj(*item);
> -	if (!item) {
> -		kfree(head);
> -		goto free_now;
> -	}
> -
> -	item->filter = filter;
> -	list_add_tail(&item->list, &head->list);
> -	delay_free_filter(head);
> -	return;
> +	if (!filter)
> +		return;
>  
> - free_now:
> -	/* Make sure the filter is not being used */
> -	tracepoint_synchronize_unregister();
> -	__free_filter(filter);
> +	INIT_LIST_HEAD(&filter->list);
> +	delay_free_filter(filter);
>  }
>  
> -static inline void __free_subsystem_filter(struct trace_event_file *file)
> +void free_event_filter(struct event_filter *filter)
>  {
> -	__free_filter(event_filter(file));
> -	file->filter = NULL;
> +	free_filter_init(filter);
>  }
>  
>  static inline void event_set_filter(struct trace_event_file *file,
> @@ -1495,47 +1458,33 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
>  					  struct event_filter *filter)
>  {
>  	struct trace_event_file *file;
> -	struct filter_head *head;
> -	struct filter_list *item;
> -
> -	head = kmalloc_obj(*head);
> -	if (!head)
> -		goto free_now;
> +	struct event_filter *filter_list = NULL;
> +	struct event_filter *efilter;
>  
> -	INIT_LIST_HEAD(&head->list);
> +	if (filter) {
> +		filter_list = filter;
> +		INIT_LIST_HEAD(&filter->list);
> +	}
>  
>  	list_for_each_entry(file, &tr->events, list) {
>  		if (file->system != dir)
>  			continue;
> -		item = kmalloc_obj(*item);
> -		if (!item)
> -			goto free_now;
> -		item->filter = event_filter(file);
> -		list_add_tail(&item->list, &head->list);
> -		event_clear_filter(file);
> -	}
> -
> -	item = kmalloc_obj(*item);
> -	if (!item)
> -		goto free_now;
> -
> -	item->filter = filter;
> -	list_add_tail(&item->list, &head->list);
>  
> -	delay_free_filter(head);
> -	return;
> - free_now:
> -	tracepoint_synchronize_unregister();
> +		efilter = event_filter(file);
> +		if (!efilter)
> +			continue;
>  
> -	if (head)
> -		free_filter_list(head);
> +		if (!filter_list) {
> +			filter_list = efilter;
> +			INIT_LIST_HEAD(&efilter->list);
> +		} else {
> +			list_add_tail(&efilter->list, &filter_list->list);
> +		}
>  
> -	list_for_each_entry(file, &tr->events, list) {
> -		if (file->system != dir || !file->filter)
> -			continue;
> -		__free_subsystem_filter(file);
> +		event_clear_filter(file);
>  	}
> -	__free_filter(filter);
> +
> +	delay_free_filter(filter_list);
>  }
>  
>  int filter_assign_type(const char *type)
> @@ -2377,14 +2326,14 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
>  				char *filter_string)
>  {
>  	struct trace_event_file *file;
> -	struct filter_list *filter_item;
>  	struct event_filter *filter = NULL;
> -	struct filter_head *filter_list;
> +	struct event_filter *filter_list;
> +	struct event_filter *efilter;
>  	bool fail = true;
>  	int ret = -ENOMEM;
>  	int err;
>  
> -	filter_list = kmalloc_obj(*filter_list);
> +	filter_list = kzalloc_obj(*filter_list);
>  	if (!filter_list)
>  		return -ENOMEM;
>  
> @@ -2413,18 +2362,16 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
>  			fail = false;
>  		}
>  
> -		filter_item = kzalloc_obj(*filter_item);
> -		if (!filter_item)
> -			goto fail_mem;
> -
> -		list_add_tail(&filter_item->list, &filter_list->list);
>  		/*
>  		 * Regardless of if this returned an error, we still
>  		 * replace the filter for the call.
>  		 */
> -		filter_item->filter = event_filter(file);
> +		efilter = event_filter(file);
>  		event_set_filter(file, filter);
>  		filter = NULL;
> +
> +		if (efilter)
> +			list_add_tail(&efilter->list, &filter_list->list);
>  	}
>  
>  	if (fail)
> @@ -2623,7 +2570,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
>  
>  		event_clear_filter(file);
>  
> -		try_delay_free_filter(filter);
> +		free_filter_init(filter);
>  
>  		return 0;
>  	}
> @@ -2646,9 +2593,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
>  			filter_disable(file);
>  
>  		event_set_filter(file, filter);
> -
> -		if (tmp)
> -			try_delay_free_filter(tmp);
> +		free_filter_init(tmp);
>  	}
>  
>  	return err;
> @@ -2702,7 +2647,7 @@ void ftrace_profile_free_filter(struct perf_event *event)
>  	struct event_filter *filter = event->filter;
>  
>  	event->filter = NULL;
> -	__free_filter(filter);
> +	free_filter_init(filter);
>  }
>  
>  struct function_filter_data {
> @@ -3145,7 +3090,7 @@ static __init int ftrace_test_event_filter(void)
>  
>  		mutex_unlock(&event_mutex);
>  
> -		__free_filter(filter);
> +		free_filter_init(filter);
>  
>  		if (test_pred_visited) {
>  			printk(KERN_INFO
> -- 
> 2.53.0
> 
