Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135515;
	b=2UdnH7TuW/uOyX8jRsTZx+5CwROC7Y2WktmxN4odvuN8ZO7ju21C626KKqPTB8VD6xeP
	 NRMYcYXlKCrKKV9Zwunzn4MbWnS8VOmcziPBXG39EOwHW3AxcrizrzVu26X/KuU4f0Yy3
	 6ipUBBdwxQdceuQdEG2iebiqUxaSZkS9SaaMnHzRehMq0zfzZKMAhT/HODHWcY/XxEel0
	 AH4cgn96VZqOIlBxrwphG3m/FZYqHpi55S4ZOIu2v4DDwqfDNM1knrzT6J+B86RUjWod0
	 7lA/Q7L/bj2H3H5y9rhUNRNMHWc6tmnY629HeWKPcRtqvD//KsaAlxumPe3HBncKO+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Rt94aRHarsw258oxIVP1CIi6SkCGoSoVI4pdG8mj5xo=;
	b=gLJfXULU13xxGq1Mo7DvDkGxyrUIeLwrV8IiMlUrgxFMJEpVluFlL3jrHnOwiF2Z3Tyo
	 Im5NCCOhQYIsfILZ0LkVAQLWtCxAgllRYykQL8kWNrjp6b28rcBaetwLtcZl4NwsvScDK
	 ozqO9zLVVbKZLYMuWLFkgUcPWfV6yxK+LPucYroV1ScKTvqEmDBib6nWzCDtf4ZB1oc5i
	 dOPZ/puEE0jImEdvsOr6eYgkIYa5xeVPgcvI2CXOJu2tDojYe+Q/Nt277Tt0GMTIF+1QD
	 07UQgJV/JxuMGZZI3Ju9DN0ChwNjckHfVIYMcm5RG5HRJz+RvY3EAZPf3MhzX5xf5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUUrtXSi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301B1606A31A;
	Tue,  1 Dec 2026 14:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUUrtXSi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98191F00893;
	Tue,  1 Dec 2026 14:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135515;
	bh=Rt94aRHarsw258oxIVP1CIi6SkCGoSoVI4pdG8mj5xo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lUUrtXSiVS5aqxtjS7wqZMuIcf81CeiVdeByYUNhb5z40nlCKfIM1ouCpsic2NKEx
	 Ngqf/ylqnCtCFWOMS55OtPwzGroilKDSoFB0HiSTu9UZIrXwi03WxFhZAaoEUSC3ng
	 vBV9X25WawqhhjyBQq26flbrqkoEGe+L/CLlFmtNC4jfe4OkIIeh1TTWl91vbp+vv6
	 /7LaQmru4XWDwif66j0h2PuE1rEXSePR3Hxt+NjHdcbhyVsKdlFSLmgfJKc2NZ/B69
	 ko3GRamoFXlsNS5j0Xo6N2I0II0AqQYNvZepKfS4U0Is0NXtYHETsxxo31IfjeT+h6
	 obOFO6wjmrUDQ==
Message-ID: <sashiko-outbox-243489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 08/11] tracing/wprobe: Add set_wprobe and
 clear_wprobe event triggers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
In-Reply-To: <20261130020252.32126-9-mhiramat@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org>
 <20261130020252.32126-9-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 14:31:54 +0000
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
- [High] tracing/wprobe: active wprobe not disabled in
  wprobe_trigger_free()
- [Medium] tracing/wprobe: missing trigger_ref check in
  enable_trace_wprobe()
--

commit b34209141a2f57610f24f8dfae5fab61ea9cb031
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing/wprobe: Add set_wprobe and clear_wprobe event triggers

This commit adds set_wprobe and clear_wprobe event triggers to dynamically
attach and detach hardware watchpoint address monitoring based on event
field values.

Link: https://lore.kernel.org/all/59637b96946653393a7ad3c7de094094796b39c2.=
1785067572.git.wangjinchao600@gmail.com/

> diff --git a/kernel/trace/trace_wprobe.c b/kernel/trace/trace_wprobe.c
> index 90073c9471e94..0d40082462a2d 100644
> --- a/kernel/trace/trace_wprobe.c
> +++ b/kernel/trace/trace_wprobe.c

[ ... ]

> @@ -826,9 +1015,717 @@ static int trace_wprobe_show(struct seq_file *m, s=
truct dyn_event *ev)

[ ... ]

> +static void wprobe_trigger_free(struct event_trigger_data *data)
> +{
> +	struct wprobe_trigger_data *wprobe_data =3D data->private_data;
> +	struct trace_wprobe *tw =3D wprobe_data->tw;
> +
> +	if (WARN_ON_ONCE(data->ref <=3D 0))
> +		return;
> +
> +	data->ref--;
> +	if (!data->ref) {
> +		tw->trigger_ref--;
> +		if (tw->trigger_ref > 0) {
> +			/*
> +			 * Other triggers remain attached to this wprobe, so
> +			 * tw->bp_event and the event reference stay alive.
> +			 * Batch-free trigger data asynchronously via
> +			 * trigger_kthread; free_private_wprobe_trigger_data()
> +			 * does not touch tw or file.
> +			 */
> +			trace_event_enable_disable(wprobe_data->file, 0, 1);
> +			trigger_data_free(data);
> +			return;
> +		}
> +
> +		/*
> +		 * Last trigger on this wprobe: synchronize once so all
> +		 * in-flight wprobe_trigger() callbacks exit before tearing
> +		 * down tw->bp_event and releasing the dynamic event ref.
> +		 */
> +		tw->trigger_file =3D NULL;
> +		if (rcu_access_pointer(data->filter) && data->cmd_ops->set_filter)
> +			data->cmd_ops->set_filter(NULL, data, NULL);
> +		else if (system_state !=3D SYSTEM_BOOTING)
> +			tracepoint_synchronize_unregister();
> +
> +		/* Remove the SOFT_MODE flag */
> +		trace_event_enable_disable(wprobe_data->file, 0, 1);
> +		trace_event_put_ref(trace_probe_event_call(&tw->tp));
> +		free_wprobe_trigger_data(wprobe_data);
> +		kfree(data);
> +	}
> +}

[Severity: High]
Does removing the last trigger after a set_wprobe trigger has fired leave
tw->bp_event armed and the wprobe event enabled?

When set_wprobe fires, wprobe_trigger() clears
EVENT_FILE_FL_SOFT_DISABLED_BIT on wprobe_data->file->flags.  If the last
trigger is removed while the watchpoint is still set,
trace_event_enable_disable(wprobe_data->file, 0, 1) decrements
file->sm_ref to 0, but __ftrace_event_enable_disable() only unregisters
the event when EVENT_FILE_FL_SOFT_DISABLED is set:

kernel/trace/trace_events.c:__ftrace_event_enable_disable() {
    ...
		if (soft_disable) {
			if (atomic_dec_return(&file->sm_ref) > 0)
				break;
			disable =3D file->flags & EVENT_FILE_FL_SOFT_DISABLED;
			soft_mode =3D false;
    ...
		if (disable && (file->flags & EVENT_FILE_FL_ENABLED)) {
    ...
}

As a result, disable_trace_wprobe() and __unregister_trace_wprobe() are
skipped, leaving tw->bp_event active in CPU debug registers on the captured
address and leaving the wprobe event hard-enabled (so deleting the wprobe
or attaching new triggers fails with -EBUSY).  Setting
EVENT_FILE_FL_SOFT_DISABLED_BIT on wprobe_data->file->flags in the final
tw->trigger_ref =3D=3D 0 teardown path before trace_event_enable_disable()
would ensure the wprobe is unregistered.

> +
> +static int wprobe_trigger_cmd_parse(struct event_command *cmd_ops,
> +				    struct trace_event_file *file,
> +				    char *glob, char *cmd,
> +				    char *param_and_filter)
> +{

[ ... ]

> +	/*
> +	 * Reject attaching triggers to a manually enabled wprobe, or
> +	 * sharing one wprobe across different trace instances.
> +	 */
> +	if (!remove) {
> +		if (tw->trigger_ref) {
> +			if (tw->trigger_file !=3D wprobe_file) {
> +				wprobe_trigger_log_err(file, orig_cmd,
> +						       event_str - glob,
> +						       WPROBE_BUSY);
> +				return -EBUSY;
> +			}
> +		} else if (trace_probe_is_enabled(&tw->tp)) {
> +			wprobe_trigger_log_err(file, orig_cmd,
> +					       event_str - glob, WPROBE_BUSY);
> +			return -EBUSY;
> +		}
> +	}

[Severity: Medium]
Can a wprobe already managed by triggers in one trace instance still be
enabled from another trace instance?

wprobe_trigger_cmd_parse() checks tw->trigger_ref and
trace_probe_is_enabled() when attaching a trigger, but
enable_trace_wprobe() does not check tw->trigger_ref.  If a user attaches a
trigger in instance A and then enables the same wprobe in instance B,
enable_trace_wprobe() links instance B's trace_event_file onto tw->tp.
When the triggers in instance A are later removed,
disable_trace_wprobe() sees !trace_probe_has_single_file(tp) and skips
__unregister_trace_wprobe(), leaving tw->addr at the trigger-modified
address instead of restoring tw->orig_addr.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130020252.3212=
6-1-mhiramat@kernel.org?part=3D8
