Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695768;
	b=09OFZamrPB//yJFDs1om6E/CW5Edpf7+oPwOi9nPKV9sN1b1ndvBENvjtw4Yp1gMAT8T
	 Kvryv+h1+1fGyVQ4zcbKsQcqFbaFM/Ez9N0FSNJHTyh3Qt3sJYDYiBqzqTSn+qvIJB1sB
	 VUNgxzQKlyW9JC6wtzIxurrS2W0aIwdErQC5nAj6cOCqUAgCXHEWKV9hSgzi836wApsUG
	 vWB3IQzeha7tN8IXelTpLOrGWEX8hDplg/lynVexqIOuw2OEY23QO7FqWx0uBzqlthTOQ
	 IFJCWwik+HPHcoK+UUqzaGg3PTeQHsZfjTGid1G4doN1Fx5iqYYWU0/QWNknzO3ApUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4cdsgWCi2vYVHoWcX995oVRdtQynR+Qr6uNEMRz2OCs=;
	b=1i+nYhVLNmUhP5A7q5G/wexeB33RxNrtgMMkSwFhqk+eLlJK97vpNDhGuIJ7GqsE39u0
	 KKAt9kJZnrsw+d2Qk2/LvvOyZbqimfZ5g3+gHCMHdgE0VpyywFobf2tTuhwHlons78sZx
	 ewLN6UZp5zt2Zur5LMbzing7xxwjC3tSTBOv/cGsjH56EN6j8i0BQS3xXUQZYZ4zniX8G
	 JgxCZ/71FnUDoThthfMLMtjT40CXstbPHMRi1EjsoO+npWS9CQ3EfKlAJU7MPMFI6fQ7H
	 rDC9M0BxJySSfSAukoKPpDYXBEcjQ1jLl/jErYvIJ3cpEUYiQ2zBb5Xz4zP9vedlcEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hX/Lt0Sx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3441606A31F;
	Thu, 31 Dec 2026 05:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX/Lt0Sx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2EA31F000DA;
	Thu, 31 Dec 2026 05:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798695768;
	bh=4cdsgWCi2vYVHoWcX995oVRdtQynR+Qr6uNEMRz2OCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hX/Lt0Sx0xt1ItOapIakoQIpWdF9z6BBhyLF2eMcT1Achd4aR3vp6j9O7AA6SKyf8
	 viGFlvAKugVdTXIbo56uWHiiYdLzOToC2WeeZGWrvxm3aUeewoPD2k896CwJuF1L0Q
	 a7mUmlckcO+f1C9/s5uAdI3Y7WEkVOyHJsgGrEpFXIHhNTiZjIhFeb3Uz3exrHplVg
	 WZoPXg2WVDN6i02XBiiWkqlLx1RbohK/RXL2Mq5Kp5pIhLUpG7xgyFn6Uvbr0i8yEy
	 S5/Jp6UZBGwIRqNdMe5IySuW4YKc4ze+YYL4UMT+XRAQtuouCPZq6u0UCwkFJFUpyw
	 pdH6hyRAMWm2g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] tracing: Fix deadlock when an enable_event function probe is removed
Date: Thu, 31 Dec 2026 14:42:41 +0900
Message-ID: <undine-1798695761996710437-36fd37aae4eec57f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229022653.1252141-2-sashal@kernel.org>
References: <20261229022653.1252141-1-sashal@kernel.org> <20261229022653.1252141-2-sashal@kernel.org>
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

On Mon, 28 Dec 2026 21:26:50 -0500, Sasha Levin <sashal@kernel.org> wrote:
> Removing an enable_event or disable_event function probe hangs when its
> event is still soft disabled and is a kprobe event on a function entry
> or an fprobe event:
> 
>   # cd /sys/kernel/tracing
>   # echo 'p:myevent vfs_read' > kprobe_events
>   # echo 'vfs_write:disable_event:kprobes:myevent' > set_ftrace_filter
>   # echo '!vfs_write:disable_event:kprobes:myevent' > set_ftrace_filter
> 
>   INFO: task sh:400 blocked for more than 15 seconds.
>   Call Trace:
>    __mutex_lock+0x5ea/0x1400
>    unregister_ftrace_function+0x2d/0x270
>    disarm_kprobe_ftrace+0xc8/0x270
>    __disable_kprobe+0x343/0x4a0
>    disable_kprobe+0x26/0x50
>    disable_trace_kprobe+0x22a/0x2b0
>    __ftrace_event_enable_disable+0x3ce/0x530
>    event_enable_free+0x98/0x1b0
>    unregister_ftrace_function_probe_func+0x7b0/0xa20
>    event_enable_func+0x12a/0x4e0
>    ftrace_process_regex+0x1d7/0x250
>    ftrace_regex_write+0x163/0x2c0
>   INFO: task sh:400 is blocked on a mutex likely owned by task sh:400.

Oops, good catch! It needs to modify ftrace, so nested deadlock is caused.

> 
> The task keeps event_mutex and ftrace_lock, so every later user of them
> hangs as well. Removing a tracing instance that has such a probe hangs
> in the same way.
> 
> The function probe code calls ->free() with ftrace_lock held. For the
> last function of a probe, event_enable_free() takes the event out of
> soft mode, which unregisters an event that is still soft disabled, and
> that takes ftrace_lock again for these events. For other kprobe events
> it takes kprobe_mutex inside ftrace_lock, against the order in which a
> kprobe on a function entry is armed.
> 
> Let the callback only queue the data, and release the event when the
> function probe code has returned, in event_enable_func() and in
> event_trace_del_tracer(), which run with event_mutex held all along.
> Calling ->free() outside of ftrace_lock is not enough: the regex_lock
> of the probe is held as well, and lockdep cannot tell it from the one
> that arming a kprobe takes inside kprobe_mutex.
> 
> Found while analysing a report from slockdep, a static lock-order checker.
> 
> Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
> Cc: stable@vger.kernel.org # 6.1.x: db29e94eb113: tracing: Fix double free of event probe data on registration failure
> Cc: stable@vger.kernel.org # 6.1.x
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thank you!

> ---
>  kernel/trace/trace_events.c | 42 +++++++++++++++++++++++++++++++++----
>  1 file changed, 38 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index de74a9da718d5..56ace39b93759 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -4307,8 +4307,19 @@ struct event_probe_data {
>  	unsigned long			count;
>  	int				ref;
>  	bool				enable;
> +	struct list_head		list;
>  };
>  
> +/*
> + * Probe data that has lost its last reference. The function probe code
> + * calls event_enable_free() with ftrace_lock held, and removing the soft
> + * mode can unregister the event, which takes ftrace_lock for a kprobe or
> + * fprobe event. So the data waits here for release_probe_data(), which is
> + * called once the function probe code has returned.
> + * Protected by event_mutex.
> + */
> +static LIST_HEAD(event_probe_free_list);
> +
>  static void update_event_probe(struct event_probe_data *data)
>  {
>  	if (data->enable)
> @@ -4420,14 +4431,27 @@ static int free_probe_data(void *data)
>  {
>  	struct event_probe_data *edata = data;
>  
> +	lockdep_assert_held(&event_mutex);
> +
>  	edata->ref--;
> -	if (!edata->ref) {
> +	if (!edata->ref)
> +		list_add_tail(&edata->list, &event_probe_free_list);
> +	return 0;
> +}
> +
> +static void release_probe_data(void)
> +{
> +	struct event_probe_data *edata, *tmp;
> +
> +	lockdep_assert_held(&event_mutex);
> +
> +	list_for_each_entry_safe(edata, tmp, &event_probe_free_list, list) {
> +		list_del(&edata->list);
>  		/* Remove soft mode */
>  		__ftrace_event_enable_disable(edata->file, 0, 1);
>  		trace_event_put_ref(edata->file->event_call);
>  		kfree(edata);
>  	}
> -	return 0;
>  }
>  
>  static void
> @@ -4523,8 +4547,11 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
>  	else
>  		ops = param ? &event_disable_count_probe_ops : &event_disable_probe_ops;
>  
> -	if (glob[0] == '!')
> -		return unregister_ftrace_function_probe_func(glob+1, tr, ops);
> +	if (glob[0] == '!') {
> +		ret = unregister_ftrace_function_probe_func(glob + 1, tr, ops);
> +		release_probe_data();
> +		return ret;
> +	}
>  
>  	if (param) {
>  		number = strsep(&param, ":");
> @@ -4567,6 +4594,9 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
>  	 * Consider no functions a failure too.
>  	 */
>  
> +	/* Its error paths call event_enable_free() as well */
> +	release_probe_data();
> +
>  	/* Just return zero, not the number of enabled functions */
>  	if (ret > 0) {
>  		data->ref--;
> @@ -4608,6 +4638,7 @@ static __init int register_event_cmds(void)
>  }
>  #else
>  static inline int register_event_cmds(void) { return 0; }
> +static inline void release_probe_data(void) { }
>  #endif /* CONFIG_DYNAMIC_FTRACE */
>  
>  /*
> @@ -4843,6 +4874,9 @@ int event_trace_del_tracer(struct trace_array *tr)
>  {
>  	lockdep_assert_held(&event_mutex);
>  
> +	/* For the function probes that clear_ftrace_function_probes() removed */
> +	release_probe_data();
> +
>  	/* Disable any event triggers and associated soft-disabled events */
>  	clear_event_triggers(tr);
>  
> -- 
> 2.53.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
