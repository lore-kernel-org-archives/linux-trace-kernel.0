Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156610;
	b=qVtSfmRWlktl28P56lClZAK6v9Av59di5ZdSNZpanupcxXskzEmQmTbVi1LOQ7ZDVews
	 P+BV7KJCQa87NxvpsmONPZ+lqqiMQaIjaZEml+szyAtWV0lx/mI4sxVUD1iAQitIOqxwA
	 dC89di3xw9ZR8lmavUZoEQvLUBBAZw8RM0rRO91OLd5W9hMtLk8Y+NCD+jkhSUI3WGALM
	 YLvZolAy6P8AC3TWoTk8TAz6HDpkeHHnVAqnZ9idW7Sj62H9KnlFcUhFL/FGilmlGKlds
	 faqsGtDTPK4UJzeCixEyOhkjowidaeqrM4j6bn3BfaRulCH+AC9shezsrndyXDYisgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=d4QZVGq/rLefejoYIpAAtH72I6QoIq75WQPN+NnQnk0=;
	b=TwK2AG2/e+xkD/INguqGX2maxGm54L0eRpH3fedarrx9p/PSOM9eB+OgjdsDtiPpyTWs
	 CRWHG7w2sLYRxG3c0JLtEtJf6GUKL3Pqy4aUaWtPcEUGA7LcbaHY5vWT0NtyDlT3LIzb3
	 2AHZqegJ9GBk/Mmkm8HVppaOfN36h0TuWFYFnui9fML9LuP2nBQUwUGk/h0KkXudWWyt6
	 IMszHtIjQs0so+roCy0TV6EqJpTG0dOsTMRrH+cx/l9bHG5eR+yPkPXD4YdHEbGsYjPPL
	 etJZEHBxADLv4g3rOL/zeb4HSi2NJOXmV/5+vefapxbHgj2t6mWcjg/vKUe6WnucaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQMA0sv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B4F606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQMA0sv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCD71F00893;
	Tue,  1 Dec 2026 20:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156609;
	bh=d4QZVGq/rLefejoYIpAAtH72I6QoIq75WQPN+NnQnk0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iQMA0sv9+eoS0W38AFHlQPOyJKSiA3s6L6fJMCFKTl+gze0GsUDrojjBf9C/tjaex
	 yhttNRsV18+ddxezQHMGyRQbuNtFaqElyEq036LXPgBI92jnVa8nCXJWW2bbBAmaGO
	 vNVI0gTyOKCM8B0Q92+X0U3vhyAm50XFZoPM64Bj5NLemDyoy+b0LmMPmJPhOI4Tsn
	 2ufUTI2RAL3ltTXyUKRJatIaG1zH4X7dNme0BZ6NipQLRJCB9aC4AFUIMC/DPx75T9
	 IoR2nOe4CBQNeemEGX4sUA2DXx29dVwdRNE1dWcyVqfdTnqicny1jb2aDAFwnBSJV8
	 AaYY5VG+bF0ZQ==
Message-ID: <sashiko-outbox-244183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Free all event filters after RCU
 synchronization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Rostedt" <rostedt@goodmis.org>, "Linux Trace Kernel" <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <20261201151540.797d15a0@gandalf.local.home>
References: <20261201151540.797d15a0@gandalf.local.home>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:23:29 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] tracing: uninitialized filter_list freed in
  process_system_preds()
- [Low] tracing: unused helper __free_subsystem_filter() after cleanup
--

commit 518c7fa50c8e4292c7d8d3a95b21ff8e8a148b9f
Author: Steven Rostedt <rostedt@goodmis.org>

tracing: Free all event filters after RCU synchronization

This commit embeds the list_head, rcu_head, and rcu_work fields directly
in struct event_filter so that all filter freeing paths, including
free_event_filter() and ftrace_profile_free_filter(), defer freeing until
after RCU synchronization without allocating temporary list nodes.

Link: https://lore.kernel.org/linux-trace-kernel/20261126132830.14992-1-ate=
nart@kernel.org/

> diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_even=
ts_filter.c
> index 588215f7252ff..a5b527c8a8a08 100644
> --- a/kernel/trace/trace_events_filter.c
> +++ b/kernel/trace/trace_events_filter.c
[ ... ]
> @@ -1393,45 +1388,31 @@ static void filter_free_subsystem_preds(struct tr=
ace_subsystem_dir *dir,
>  	}
>  }
> =20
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
> =20
>  	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
> -		__free_filter(filter_item->filter);
>  		list_del(&filter_item->list);
> -		kfree(filter_item);
> +		__free_filter(filter_item);
>  	}
> -	kfree(filter_list);
> +	__free_filter(filter_list);
>  }
[ ... ]
> @@ -1495,47 +1464,33 @@ static void filter_free_subsystem_filters(struct =
trace_subsystem_dir *dir,
[ ... ]
> -	list_for_each_entry(file, &tr->events, list) {
> -		if (file->system !=3D dir || !file->filter)
> -			continue;
> -		__free_subsystem_filter(file);
> +		event_clear_filter(file);
>  	}
> -	__free_filter(filter);
> +
> +	delay_free_filter(filter_list);
>  }

[Severity: Low]
Removing the fallback path in filter_free_subsystem_filters() leaves
__free_subsystem_filter() unused.  Should it be removed as well?

> @@ -2377,9 +2332,9 @@ static int process_system_preds(struct trace_subsys=
tem_dir *dir,
>  				char *filter_string)
>  {
>  	struct trace_event_file *file;
> -	struct filter_list *filter_item;
>  	struct event_filter *filter =3D NULL;
> -	struct filter_head *filter_list;
> +	struct event_filter *filter_list;
> +	struct event_filter *efilter;
>  	bool fail =3D true;
>  	int ret =3D -ENOMEM;
>  	int err;
> @@ -2413,18 +2368,16 @@ static int process_system_preds(struct trace_subs=
ystem_dir *dir,
>  			fail =3D false;
>  		}
> =20
> -		filter_item =3D kzalloc_obj(*filter_item);
> -		if (!filter_item)
> -			goto fail_mem;
> -
> -		list_add_tail(&filter_item->list, &filter_list->list);
>  		/*
>  		 * Regardless of if this returned an error, we still
>  		 * replace the filter for the call.
>  		 */
> -		filter_item->filter =3D event_filter(file);
> +		efilter =3D event_filter(file);
>  		event_set_filter(file, filter);
>  		filter =3D NULL;
> +
> +		if (efilter)
> +			list_add_tail(&efilter->list, &filter_list->list);
>  	}

[Severity: High]
Does free_filter_list() pass uninitialized filter_list->prog and
filter_list->filter_string pointers to free_prog() and kfree()?

process_system_preds() still allocates a dummy filter_list with
kmalloc_obj() and only initializes filter_list->list:

kernel/trace/trace_events_filter.c:process_system_preds() {
	...
	filter_list =3D kmalloc_obj(*filter_list);
	if (!filter_list)
		return -ENOMEM;

	INIT_LIST_HEAD(&filter_list->list);
	...
}

Because free_filter_list() now calls __free_filter(filter_list) on the
list head itself instead of kfree(filter_list), writing a subsystem filter
causes __free_filter() to dereference and free uninitialized heap memory
from filter_list->prog and filter_list->filter_string.

Could process_system_preds() initialize filter_list to NULL and use the
first non-NULL efilter as the list head, matching
filter_free_subsystem_filters()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201151540.797d=
15a0@gandalf.local.home?part=3D1
