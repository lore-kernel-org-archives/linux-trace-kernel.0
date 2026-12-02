Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250042;
	b=yiFb6fAlfTkGENpRe7MiLBAaZF/sC6H6ISwDG4SeGl08c+dGroB9zXMKnN4CBcI4pchw
	 Y2vjk/7nUHgV/o3gXLUADE37xR0f/WbInuZH1XQxL4rphBPA7ybyAtdx3/PxdFsMV1F/n
	 yncQzjHj2moY74488JHuvYAvZ0cG2Otk0nrV8d/GkVwOPH+LTeyPuvmt5gQEZxvd+JwtJ
	 lOdWUoMQb6w+gBYnK0mFHV0UOda26q2e2eZYjVmJ5TtH+973ofh5woA8MzT/lSRyg+Qvz
	 CfxoFYO+coVSyK8EfXAFC13YOKhBAZ1Do5Yk2VGDLnz3JRge5zFe42uJo9MaiMHJvIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250042;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=cMGkn11hkcwfHJ4qoRkcExJYzLJNqTBIbbVBtFIL9iI=;
	b=lG6s7/xaQh7FAoOfHB2tAjo0Q3RUHkdbVuoeS55KpEGeEhbOCXlS+pTLXGOMbLMkbDSf
	 LdwXRx3JVyFnzSgRngiWF0f5ISPrLhtts0u1XmWU8sh+2vQLvtPRbV1SPeiFKTfbtcyd5
	 BmZn3v6TSTBQPGg//t10X4gVyc4hFIMFWvzkRBthEeHTmzX9mtKYAh+phQ7F92pSos7nr
	 zgwDH3cOA99zwkBgS+etBG8j9pczmc/H/bP0DITCyh3zoAeKWjLabFCcWdHMv282Ddv2V
	 ritCYjPiZaUgKSF09X1YepTTf0iu6qLiC1kTXj1l5N8si+IEFoFcqR6s7cnuFQTD8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ97O6NI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCCA606A322;
	Wed,  2 Dec 2026 22:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ97O6NI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5247D1F00899;
	Wed,  2 Dec 2026 22:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250041;
	bh=cMGkn11hkcwfHJ4qoRkcExJYzLJNqTBIbbVBtFIL9iI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hJ97O6NIL5vT0rSlWYA5+ShYmy5hqhvVKjnMLDOEpnGIup7Z8oUupZNlsr3zUIEyz
	 6H0vsD+L8HaQZ9gn3N51GNW2Wf3fdKIQZahDaCuZS1h0sksetnBmW6n1nQc/nUlpRY
	 ILrAriu3pIONpiqAO9njTOa443wqNvNT4oukybJps69KCkMAbXFG24pQQF4bcZNCzQ
	 BnREcm6lenIiZMpwo0vJUmd2fdifG9Kmi6Uzyn77NW7EuDCraIXvo+8snMCR5ufsGt
	 AVBpew0mSTWqFqAe/QhLCD4yHEeJ+rzMp7Yw+CEfhr6gz9EU8whFm4Bdo1YPKu4TrC
	 Gc/7OMW1xnjJw==
Message-ID: <ceeca96e582513d41c7fd49fe937b56499287664.camel@kernel.org>
Subject: Re: [PATCH v2] tracing: Free all event filters after RCU
 synchronization
From: Tom Zanussi <zanussi@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, LKML
 <linux-kernel@vger.kernel.org>,  Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, Antoine Tenart <atenart@kernel.org>
Date: Wed, 02 Dec 2026 16:20:40 -0600
In-Reply-To: <20261201155010.3f9d268d@gandalf.local.home>
References: <20261201155010.3f9d268d@gandalf.local.home>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 15:50 -0500, Steven Rostedt wrote:
> From: Steven Rostedt <rostedt@goodmis.org>
>=20
> The global functions free_event_filter() and ftrace_profile_free_filter()
> do not wait the full tracepoint synchronization needed before freeing a
> filter. That is, if a tracepoint was activated and disabled, there could
> still be an in-flight reading of the tracepoint that accesses the filter.
> If the filter is freed before that RCU synchronization, it could cause a
> use-after-free bug.
>=20
> Most of the filter freeing code uses a delay_free_filter() call or uses a
> try_delay_free_filter() to wait for the synchronization period to finish
> before freeing the filters.
>=20
> The try_delay_free_filter() allocates a temporary list object to use to
> hold the filters to attach to the RCU and work queue callbacks. If the
> allocation fails, it simply calls the trace RCU synchronization needed in
> the function (causing the caller to wait).
>=20
> Since filters are only created when used there's no reason to create a
> separate descriptor to hold the RCU and work queue fields. Just add them
> to the struct event_filter structure and then use the filter itself to
> add it to the RCU lists for freeing. This means that the
> try_delay_free_filter() call will always succeed.
>=20
> Instead of having a separate item and list head descriptor for the freein=
g
> of the filters, the event_filter itself is used. For freeing a list of
> filters, use the first one as the list_head and attach the rest to that
> filter and send that first one to the RCU function callbacks.
>=20
> The try_delay_free_filter() is replaced with a free_filter_init() that
> will initialize the filter->list to be an empty list and send it through
> the delay logic.
>=20
> Now update the free_event_filter() and the ftrace_profile_free_filter()
> functions to use the new free_filter_init() so that their filters wait th=
e
> necessary duration before being freed. This also removes a lot of code an=
d
> makes it simpler.
>=20
> Cc: stable@vger.kernel.org
> Fixes: a9d0aab5eb33 ("tracing: Fix regression of filter waiting a long ti=
me on RCU synchronization")
> Reported-by: Antoine Tenart <atenart@kernel.org>
> Link: https://lore.kernel.org/linux-trace-kernel/20261126132830.14992-1-a=
tenart@kernel.org/
> Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

Looks fine to me, thanks.

Acked-by Tom Zanussi <zanussi@kernel.org>

> ---
> Changes since v1: https://patch.msgid.link/20261201151540.797d15a0@gandal=
f.local.home
>=20
> - Remove newly unused function __free_subsystem_filter() (Sashiko)
>=20
> - Initialize the temporary filter_list variable with kzalloc_obj() (Sashi=
ko)
>=20
> =C2=A0kernel/trace/trace.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 5 +
> =C2=A0kernel/trace/trace_events_filter.c | 153 +++++++++-----------------=
---
> =C2=A02 files changed, 54 insertions(+), 104 deletions(-)
>=20
> diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> index ff08474d6e79..0e63332a664c 100644
> --- a/kernel/trace/trace.h
> +++ b/kernel/trace/trace.h
> @@ -1589,6 +1589,11 @@ struct prog_entry;
> =C2=A0struct event_filter {
> =C2=A0	struct prog_entry __rcu	*prog;
> =C2=A0	char			*filter_string;
> +	struct list_head	list;
> +	union {
> +		struct rcu_head		rcu;
> +		struct rcu_work		rwork;
> +	};
> =C2=A0};
> =C2=A0
> =C2=A0struct event_subsystem {
> diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_even=
ts_filter.c
> index 588215f7252f..9f3040f9a62a 100644
> --- a/kernel/trace/trace_events_filter.c
> +++ b/kernel/trace/trace_events_filter.c
> @@ -1370,11 +1370,6 @@ static void __free_filter(struct event_filter *fil=
ter)
> =C2=A0	kfree(filter);
> =C2=A0}
> =C2=A0
> -void free_event_filter(struct event_filter *filter)
> -{
> -	__free_filter(filter);
> -}
> -
> =C2=A0static inline void __remove_filter(struct trace_event_file *file)
> =C2=A0{
> =C2=A0	filter_disable(file);
> @@ -1393,45 +1388,31 @@ static void filter_free_subsystem_preds(struct tr=
ace_subsystem_dir *dir,
> =C2=A0	}
> =C2=A0}
> =C2=A0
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
> =C2=A0{
> -	struct filter_list *filter_item, *tmp;
> +	struct event_filter *filter_item, *tmp;
> =C2=A0
> =C2=A0	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, lis=
t) {
> -		__free_filter(filter_item->filter);
> =C2=A0		list_del(&filter_item->list);
> -		kfree(filter_item);
> +		__free_filter(filter_item);
> =C2=A0	}
> -	kfree(filter_list);
> +	__free_filter(filter_list);
> =C2=A0}
> =C2=A0
> =C2=A0static void free_filter_list_work(struct work_struct *work)
> =C2=A0{
> -	struct filter_head *filter_list;
> +	struct event_filter *filter_list;
> =C2=A0
> -	filter_list =3D container_of(to_rcu_work(work), struct filter_head, rwo=
rk);
> +	filter_list =3D container_of(to_rcu_work(work), struct event_filter, rw=
ork);
> =C2=A0	free_filter_list(filter_list);
> =C2=A0}
> =C2=A0
> =C2=A0static void free_filter_list_tasks(struct rcu_head *rhp)
> =C2=A0{
> -	struct filter_head *filter_list =3D container_of(rhp, struct filter_hea=
d, rcu);
> +	struct event_filter *filter =3D container_of(rhp, struct event_filter, =
rcu);
> =C2=A0
> -	INIT_RCU_WORK(&filter_list->rwork, free_filter_list_work);
> -	queue_rcu_work(system_dfl_wq, &filter_list->rwork);
> +	INIT_RCU_WORK(&filter->rwork, free_filter_list_work);
> +	queue_rcu_work(system_dfl_wq, &filter->rwork);
> =C2=A0}
> =C2=A0
> =C2=A0/*
> @@ -1440,43 +1421,25 @@ static void free_filter_list_tasks(struct rcu_hea=
d *rhp)
> =C2=A0 * Instead of waiting for it, simply call these via the call_rcu*()
> =C2=A0 * variants.
> =C2=A0 */
> -static void delay_free_filter(struct filter_head *head)
> +static void delay_free_filter(struct event_filter *filter)
> =C2=A0{
> -	call_rcu_tasks_trace(&head->rcu, free_filter_list_tasks);
> +	if (!filter)
> +		return;
> +	call_rcu_tasks_trace(&filter->rcu, free_filter_list_tasks);
> =C2=A0}
> =C2=A0
> -static void try_delay_free_filter(struct event_filter *filter)
> +static void free_filter_init(struct event_filter *filter)
> =C2=A0{
> -	struct filter_head *head;
> -	struct filter_list *item;
> -
> -	head =3D kmalloc_obj(*head);
> -	if (!head)
> -		goto free_now;
> -
> -	INIT_LIST_HEAD(&head->list);
> -
> -	item =3D kmalloc_obj(*item);
> -	if (!item) {
> -		kfree(head);
> -		goto free_now;
> -	}
> -
> -	item->filter =3D filter;
> -	list_add_tail(&item->list, &head->list);
> -	delay_free_filter(head);
> -	return;
> +	if (!filter)
> +		return;
> =C2=A0
> - free_now:
> -	/* Make sure the filter is not being used */
> -	tracepoint_synchronize_unregister();
> -	__free_filter(filter);
> +	INIT_LIST_HEAD(&filter->list);
> +	delay_free_filter(filter);
> =C2=A0}
> =C2=A0
> -static inline void __free_subsystem_filter(struct trace_event_file *file=
)
> +void free_event_filter(struct event_filter *filter)
> =C2=A0{
> -	__free_filter(event_filter(file));
> -	file->filter =3D NULL;
> +	free_filter_init(filter);
> =C2=A0}
> =C2=A0
> =C2=A0static inline void event_set_filter(struct trace_event_file *file,
> @@ -1495,47 +1458,33 @@ static void filter_free_subsystem_filters(struct =
trace_subsystem_dir *dir,
> =C2=A0					=C2=A0 struct event_filter *filter)
> =C2=A0{
> =C2=A0	struct trace_event_file *file;
> -	struct filter_head *head;
> -	struct filter_list *item;
> -
> -	head =3D kmalloc_obj(*head);
> -	if (!head)
> -		goto free_now;
> +	struct event_filter *filter_list =3D NULL;
> +	struct event_filter *efilter;
> =C2=A0
> -	INIT_LIST_HEAD(&head->list);
> +	if (filter) {
> +		filter_list =3D filter;
> +		INIT_LIST_HEAD(&filter->list);
> +	}
> =C2=A0
> =C2=A0	list_for_each_entry(file, &tr->events, list) {
> =C2=A0		if (file->system !=3D dir)
> =C2=A0			continue;
> -		item =3D kmalloc_obj(*item);
> -		if (!item)
> -			goto free_now;
> -		item->filter =3D event_filter(file);
> -		list_add_tail(&item->list, &head->list);
> -		event_clear_filter(file);
> -	}
> -
> -	item =3D kmalloc_obj(*item);
> -	if (!item)
> -		goto free_now;
> -
> -	item->filter =3D filter;
> -	list_add_tail(&item->list, &head->list);
> =C2=A0
> -	delay_free_filter(head);
> -	return;
> - free_now:
> -	tracepoint_synchronize_unregister();
> +		efilter =3D event_filter(file);
> +		if (!efilter)
> +			continue;
> =C2=A0
> -	if (head)
> -		free_filter_list(head);
> +		if (!filter_list) {
> +			filter_list =3D efilter;
> +			INIT_LIST_HEAD(&efilter->list);
> +		} else {
> +			list_add_tail(&efilter->list, &filter_list->list);
> +		}
> =C2=A0
> -	list_for_each_entry(file, &tr->events, list) {
> -		if (file->system !=3D dir || !file->filter)
> -			continue;
> -		__free_subsystem_filter(file);
> +		event_clear_filter(file);
> =C2=A0	}
> -	__free_filter(filter);
> +
> +	delay_free_filter(filter_list);
> =C2=A0}
> =C2=A0
> =C2=A0int filter_assign_type(const char *type)
> @@ -2377,14 +2326,14 @@ static int process_system_preds(struct trace_subs=
ystem_dir *dir,
> =C2=A0				char *filter_string)
> =C2=A0{
> =C2=A0	struct trace_event_file *file;
> -	struct filter_list *filter_item;
> =C2=A0	struct event_filter *filter =3D NULL;
> -	struct filter_head *filter_list;
> +	struct event_filter *filter_list;
> +	struct event_filter *efilter;
> =C2=A0	bool fail =3D true;
> =C2=A0	int ret =3D -ENOMEM;
> =C2=A0	int err;
> =C2=A0
> -	filter_list =3D kmalloc_obj(*filter_list);
> +	filter_list =3D kzalloc_obj(*filter_list);
> =C2=A0	if (!filter_list)
> =C2=A0		return -ENOMEM;
> =C2=A0
> @@ -2413,18 +2362,16 @@ static int process_system_preds(struct trace_subs=
ystem_dir *dir,
> =C2=A0			fail =3D false;
> =C2=A0		}
> =C2=A0
> -		filter_item =3D kzalloc_obj(*filter_item);
> -		if (!filter_item)
> -			goto fail_mem;
> -
> -		list_add_tail(&filter_item->list, &filter_list->list);
> =C2=A0		/*
> =C2=A0		 * Regardless of if this returned an error, we still
> =C2=A0		 * replace the filter for the call.
> =C2=A0		 */
> -		filter_item->filter =3D event_filter(file);
> +		efilter =3D event_filter(file);
> =C2=A0		event_set_filter(file, filter);
> =C2=A0		filter =3D NULL;
> +
> +		if (efilter)
> +			list_add_tail(&efilter->list, &filter_list->list);
> =C2=A0	}
> =C2=A0
> =C2=A0	if (fail)
> @@ -2623,7 +2570,7 @@ int apply_event_filter(struct trace_event_file *fil=
e, char *filter_string)
> =C2=A0
> =C2=A0		event_clear_filter(file);
> =C2=A0
> -		try_delay_free_filter(filter);
> +		free_filter_init(filter);
> =C2=A0
> =C2=A0		return 0;
> =C2=A0	}
> @@ -2646,9 +2593,7 @@ int apply_event_filter(struct trace_event_file *fil=
e, char *filter_string)
> =C2=A0			filter_disable(file);
> =C2=A0
> =C2=A0		event_set_filter(file, filter);
> -
> -		if (tmp)
> -			try_delay_free_filter(tmp);
> +		free_filter_init(tmp);
> =C2=A0	}
> =C2=A0
> =C2=A0	return err;
> @@ -2702,7 +2647,7 @@ void ftrace_profile_free_filter(struct perf_event *=
event)
> =C2=A0	struct event_filter *filter =3D event->filter;
> =C2=A0
> =C2=A0	event->filter =3D NULL;
> -	__free_filter(filter);
> +	free_filter_init(filter);
> =C2=A0}
> =C2=A0
> =C2=A0struct function_filter_data {
> @@ -3145,7 +3090,7 @@ static __init int ftrace_test_event_filter(void)
> =C2=A0
> =C2=A0		mutex_unlock(&event_mutex);
> =C2=A0
> -		__free_filter(filter);
> +		free_filter_init(filter);
> =C2=A0
> =C2=A0		if (test_pred_visited) {
> =C2=A0			printk(KERN_INFO

