Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261815;
	b=URywiSS3Y4TwA8w4a4JD+FmFtWWlKO1x/Sox5p0NVmxG6AP5oqoJeJErmjZ8wT7HZ+tA
	 OLNhNiJ5HxUnPrHftmUsAlbwsd0iLTRP3dSb06u5FuvKesgeyKc0//56dtPCw/3QCv4Gr
	 ktqtuzbc4UreplrNKm3sZggSoPua9Rq3/fenIdRBZsHaFvIjsmgcyqeU0DRn6d+YZI8Vn
	 xxAcUvpSqRFqpp0DAAHUEYF2C19pkPvTU51xxjN2V0SZQRBV9Lf9UX6FbdmvkedIzDFoH
	 /PUqPVfsGf3vBuwIfWHlSj3iPnHcEXAjdb3Ad+vJnetNQQ7a46bnj0aQTlMavTG7TiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OrtfAzXoDGwI8QDv6g5lUV3Js9aU4SzEDyZPLaVUoKc=;
	b=QJ4Rvm26OE55t/8N8q28nBBzfjvsR0u1m5QuaOfhuSWC2ooX/pAIT9xZBuifA+nSfjRy
	 iYzQWMQBIge+uUzQj4JObA7o5fvs4dAe30LcBMSDby/1ZZMXNrHWd1B+aqkrXbOUd57p5
	 MQYImtVKzW0VdERBZO5V1fLEAX8HAsmRxTkz6gDDku3kdeT/a2KXdX6F2iEDg9s8YDohr
	 TOm6SmG83I541gvC9tTOW3d6ncrK48QhHhC6yTNRm1q8nVB/pWSwZKyWnnX0BGvjiUun1
	 1KlAh0qMQpcay5JUA2w/Ku62BFAl0HRpmdUasn8LfQI8qGwscsgJ+h+Otlp1oGovkWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idbt9LHB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830D0606A322;
	Thu,  3 Dec 2026 01:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idbt9LHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DEF71F000C1;
	Thu,  3 Dec 2026 01:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261815;
	bh=OrtfAzXoDGwI8QDv6g5lUV3Js9aU4SzEDyZPLaVUoKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=idbt9LHBg76dst7QluktuaV3EdIQnzvGaJDJLdVvJKXJ6LxpfkLpN82LP2Xno8k6h
	 G3R6lFG98cQBCbUXMcMq7FFoZnRiy/VD2wBvrnF7K0iX6jGFX8ErjtjYiOgeLuKvwz
	 yYwrV+B21csnDeGtFI/t9TE6N7aG1SOQ2qpDx+rc16PnnT++36Mj5vFnLHRsCc+7CH
	 bRitjmoocc0U+jRcolxTZItYNh6n0USz9c/r1fFf7gUBj2sXlVO7VIX7xcuz7fzyNy
	 wDEog97sEmXxM38FTR1QKe/BjoY2oivdU3sVL3OJDizSoElVKcFeByrZMsSI8EDJFk
	 wC//+woeXn6uQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] tracing: Fix deadlock and UAF when rmdir races with backup autoremove
Date: Thu, 03 Dec 2026 10:36:52 +0900
Message-ID: <undine-1796261812648239141-4f2f2ab240bb45a9@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202133510.4005dcf9@gandalf.local.home>
References: <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com> <179622394255.9100.293386091590852963.stgit@mhiramat.c.googlers.com> <20261202133510.4005dcf9@gandalf.local.home>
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

On Wed, 2 Dec 2026 13:35:10 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Thu,  3 Dec 2026 00:05:42 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> > ---
> >  kernel/trace/trace.c |   78 +++++++++++++++++++++++++++++++++-----------------
> >  1 file changed, 51 insertions(+), 27 deletions(-)
> > 
> > diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> > index 5914b970b34e..f4aa6c06ee8a 100644
> > --- a/kernel/trace/trace.c
> > +++ b/kernel/trace/trace.c
> > @@ -574,11 +574,14 @@ void trace_set_ring_buffer_expanded(struct trace_array *tr)
> >  	tr->ring_buffer_expanded = true;
> >  }
> >  
> > +static int __trace_array_destroy(struct trace_array *this_tr,
> > +				 bool from_autoremove);
> > +
> >  static void trace_array_autoremove(struct work_struct *work)
> >  {
> >  	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
> >  
> > -	trace_array_destroy(tr);
> > +	__trace_array_destroy(tr, true);
> >  }
> >  
> >  static struct workqueue_struct *autoremove_wq;
> > @@ -593,16 +596,6 @@ static void trace_array_kick_autoremove(struct trace_array *tr)
> >  	}
> >  }
> >  
> > -static void trace_array_cancel_autoremove(struct trace_array *tr)
> > -{
> > -	/*
> > -	 * Since this can be called inside trace_array_autoremove(),
> > -	 * it has to avoid deadlock of the workqueue.
> > -	 */
> > -	if (work_pending(&tr->autoremove_work))
> > -		cancel_work_sync(&tr->autoremove_work);
> > -}
> > -
> >  static void trace_array_init_autoremove(struct trace_array *tr)
> >  {
> >  	INIT_WORK(&tr->autoremove_work, trace_array_autoremove);
> > @@ -8942,7 +8935,6 @@ static int __remove_instance(struct trace_array *tr)
> >  			set_tracer_flag(tr, 1ULL << i, 0);
> >  	}
> >  
> > -	trace_array_cancel_autoremove(tr);
> >  	tracing_set_nop(tr);
> >  	clear_ftrace_function_probes(tr);
> >  	event_trace_del_tracer(tr);
> > @@ -8972,39 +8964,71 @@ static int __remove_instance(struct trace_array *tr)
> >  	return 0;
> >  }
> >  
> > -int trace_array_destroy(struct trace_array *this_tr)
> > +static int __trace_array_destroy(struct trace_array *this_tr,
> > +				 bool from_autoremove)
> 
> Nit, but do not do the line break here. Without it, it's only 84
> characters. We live in the 21st century now and we can have lines up to 100
> characters.

OK.

> 
> 
> >  {
> >  	struct trace_array *tr;
> > +	bool wait_autoremove = false;
> > +	int ret = -ENODEV;
> >  
> >  	if (!this_tr)
> >  		return -EINVAL;
> >  
> > -	guard(mutex)(&event_mutex);
> > -	guard(mutex)(&trace_types_lock);
> > -
> > +	scoped_guard(mutex, &event_mutex) {
> > +		scoped_guard(mutex, &trace_types_lock) {
> 
> If you have two locks with the same scope, please only use one scoped_guard().
> 
> 	scoped_guard(mutex, &event_mutex) {
> 		guard(mutex)(&trace_types_lock);
> 
> It does the same thing without the extra indentation.

Ah, indeed.

> 
> 
> > +			/* Making sure trace array exists before destroying it. */
> > +			list_for_each_entry(tr, &ftrace_trace_arrays, list) {
> > +				if (tr != this_tr)
> > +					continue;
> > +				if (!from_autoremove && tr->autoremove_queued)
> > +					wait_autoremove = true;
> > +				else
> > +					ret = __remove_instance(tr);
> > +				break;
> > +			}
> > +		}
> > +	}
> >  
> > -	/* Making sure trace array exists before destroying it. */
> > -	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
> > -		if (tr == this_tr)
> > -			return __remove_instance(tr);
> > +	if (wait_autoremove) {
> > +		/*
> > +		 * Wait outside event_mutex and trace_types_lock for
> > +		 * trace_array_autoremove() to finish destroying this instance.
> > +		 */
> > +		flush_workqueue(autoremove_wq);
> >  	}
> >  
> > -	return -ENODEV;
> > +	return ret;
> > +}
> > +
> > +int trace_array_destroy(struct trace_array *this_tr)
> > +{
> > +	return __trace_array_destroy(this_tr, false);
> >  }
> >  EXPORT_SYMBOL_GPL(trace_array_destroy);
> >  
> >  static int instance_rmdir(const char *name)
> >  {
> >  	struct trace_array *tr;
> > +	bool wait_autoremove = false;
> > +	int ret = -ENODEV;
> >  
> > -	guard(mutex)(&event_mutex);
> > -	guard(mutex)(&trace_types_lock);
> > +	scoped_guard(mutex, &event_mutex) {
> > +		scoped_guard(mutex, &trace_types_lock) {
> 
> Same here.

Got it.

> 
> 
> > +			tr = trace_array_find(name);
> > +			if (!tr)
> > +				return -ENODEV;
> >  
> > -	tr = trace_array_find(name);
> > -	if (!tr)
> > -		return -ENODEV;
> > +			if (tr->autoremove_queued)
> > +				wait_autoremove = true;
> > +			else
> > +				ret = __remove_instance(tr);
> > +		}
> > +	}
> >  
> > -	return __remove_instance(tr);
> > +	if (wait_autoremove)
> > +		flush_workqueue(autoremove_wq);
> > +
> > +	return ret;
> >  }
> >  
> >  static __init void create_trace_instances(struct dentry *d_tracer)
> 
> Actually, instead of duplicating the logic, consolidate it to something
> like this. Not tested nor compiled, but I created this on top of this
> patch, so you can fold it into this commit.

OK, thanks! Let me send v2.

> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index 842efb5efd22..35ee03a97617 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -574,14 +574,14 @@ void trace_set_ring_buffer_expanded(struct trace_array *tr)
>  	tr->ring_buffer_expanded = true;
>  }
>  
> -static int __trace_array_destroy(struct trace_array *this_tr,
> +static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
>  				 bool from_autoremove);
>  
>  static void trace_array_autoremove(struct work_struct *work)
>  {
>  	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
>  
> -	__trace_array_destroy(tr, true);
> +	__trace_array_destroy(tr, NULL, true);
>  }
>  
>  static struct workqueue_struct *autoremove_wq;
> @@ -8946,71 +8946,63 @@ static int __remove_instance(struct trace_array *tr)
>  	return 0;
>  }
>  
> -static int __trace_array_destroy(struct trace_array *this_tr,
> -				 bool from_autoremove)
> +static int try_remove_instance(struct trace_array *this_tr, const char *name,
> +			       bool from_autoremove)
>  {
>  	struct trace_array *tr;
> -	bool wait_autoremove = false;
> -	int ret = -ENODEV;
>  
> -	if (!this_tr)
> -		return -EINVAL;
> +	/* Making sure trace array exists before destroying it. */
> +	guard(mutex)(&event_mutex);
> +	guard(mutex)(&trace_types_lock);
>  
> -	scoped_guard(mutex, &event_mutex) {
> -		scoped_guard(mutex, &trace_types_lock) {
> -			/* Making sure trace array exists before destroying it. */
> -			list_for_each_entry(tr, &ftrace_trace_arrays, list) {
> -				if (tr != this_tr)
> -					continue;
> -				if (!from_autoremove && tr->autoremove_queued)
> -					wait_autoremove = true;
> -				else
> -					ret = __remove_instance(tr);
> +	if (name) {
> +		tr = trace_array_find(name);
> +		if (!tr)
> +			return -ENODEV;
> +	} else {
> +
> +		list_for_each_entry(tr, &ftrace_trace_arrays, list) {
> +			if (tr == this_tr)
>  				break;
> -			}
>  		}
> +		if (tr != this_tr)
> +			return -ENODEV;
>  	}
>  
> -	if (wait_autoremove) {
> -		/*
> -		 * Wait outside event_mutex and trace_types_lock for
> -		 * trace_array_autoremove() to finish destroying this instance.
> -		 */
> -		flush_workqueue(autoremove_wq);
> -	}
> +	if (!tr->autoremove_queued || from_autoremove)
> +		return __remove_instance(tr);
>  
> -	return ret;
> +	/* Return positive to flush autoremove work queue */
> +	return 1;
> +}
> +
> +static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
> +				 bool from_autoremove)
> +{
> +	struct trace_array *tr;
> +	int ret;
> +
> +	if (!this_tr && !name)
> +		return -EINVAL;
> +
> +	ret = try_remove_instance(this_tr, name, from_autoremove);
> +	if (ret <= 0)
> +		return ret;
> +
> +	flush_workqueue(autoremove_wq);
> +
> +	return 0;
>  }
>  
>  int trace_array_destroy(struct trace_array *this_tr)
>  {
> -	return __trace_array_destroy(this_tr, false);
> +	return __trace_array_destroy(this_tr, NULL, false);
>  }
>  EXPORT_SYMBOL_GPL(trace_array_destroy);
>  
>  static int instance_rmdir(const char *name)
>  {
> -	struct trace_array *tr;
> -	bool wait_autoremove = false;
> -	int ret = -ENODEV;
> -
> -	scoped_guard(mutex, &event_mutex) {
> -		scoped_guard(mutex, &trace_types_lock) {
> -			tr = trace_array_find(name);
> -			if (!tr)
> -				return -ENODEV;
> -
> -			if (tr->autoremove_queued)
> -				wait_autoremove = true;
> -			else
> -				ret = __remove_instance(tr);
> -		}
> -	}
> -
> -	if (wait_autoremove)
> -		flush_workqueue(autoremove_wq);
> -
> -	return ret;
> +	return __trace_array_destroy(NULL, name, false);
>  }
>  
>  static __init void create_trace_instances(struct dentry *d_tracer)
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
