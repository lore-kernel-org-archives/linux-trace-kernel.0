Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025905;
	b=ZitK8JLbx1UUAHzLw9TgxROgnXWAaDEHlBLTmZYwsUtS9kF67+U7i8O9J26ufICQtOZF
	 GzuvYYxro4A/vZISTqbAlmWPxNmF491LEjTEQpSN/obTxgq7Tz/zXt2/ojInsAAxjgqIR
	 YxKRoQnhCftk9+gbiN2Pj07dpbP3ZKN3uP9w79ZimXPfVYo3k6w7Pu+k+NInjKto6Z2Hu
	 E3jOgFxFBJTOXCc0M9n7f45k7LR9iO0cQNHHfFlcW9W8y9WgwFaLPJx6++PR64vpja1ID
	 hzPmA1tSUmtwdFVoWlNNH9GXPssvVOJC3XUMTH/tiV9mnOV5xhFHuUGVvY5n1HOSzzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025905;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=pJbxwiLIKYBgvxB+xYCZWafxT4J33PH1NeKqqHD7l7M=;
	b=XrdIUSRAA8Kh6F4D7PhWn91oSbXHw0HXW+yYjNgTQtUMWq0ANo3+c+ARaRWndrysEYj8
	 2YsJ1to7npD/YK06jykDPGV2ClvDOifME/zG49Xdb1NBErORiD4bJVnQ9Xtk1r9rs9NFN
	 rmSeIVrV9nOdQYO8ETpRv16dWqttBy6NFVGPTWXYntlj+zgsQ9UtwScosYCxXarpuUpTP
	 YRNfCJPjVveSQWl/8QjV4OKY5GIByrQk8NmAkf9MJPP2qWENMIYOSAXaZ7PIoFFRp3pNe
	 7xheqEisMUG5mjI0hKM0S3CymcIq2GqFN+VrOjrA9eHEv+XPSFi7utBY0OX60ArghpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jqX37Zkt;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A40B606A32D;
	Fri, 11 Dec 2026 21:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A40B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jqX37Zkt
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EB890160B6A;
	Fri, 11 Dec 2026 21:51:42 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id C1EA36000B;
	Fri, 11 Dec 2026 21:51:40 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:51:39 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>,
 sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3] tracing: unwind trigger state when event enable
 fails
Message-ID: <20261211165139.5555e6c6@gandalf.local.home>
In-Reply-To: <179633353385.76038.9601717840954822239@skku.edu>
References: <179633353385.76038.9601717840954822239@skku.edu>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: C1EA36000B
X-Stat-Signature: xa1xtbn586n1sj336f7yx7nxgtiwhgr4
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18Ld0byVWWsBrK2JK8J+dNtYPRtv5L2apY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=pJbxwiLIKYBgvxB+xYCZWafxT4J33PH1NeKqqHD7l7M=; b=jqX37ZktGpk6euVP8Yvrxkti2L9V1zqD/LQfU5/VP4pLJmtH5PlyOE0vPhARjROAPe0OJpI+YLOtVrnRlKsIpgOvWerTCOFvjnOD0GlZNVix0uS+4ZqViHpPMISQTLbnvgm83q3Rb/F30skGJw6lT1BpRX0ez6D9cVFep/DKBms=
X-HE-Tag: 1797025900-307240
X-HE-Meta: U2FsdGVkX19b+TEVd9Qe5T0OFSHHuojU76pf7oAWks2QRkW6OznYL79weJLFmqB6bA1kH73xMSfcGR57mR3AtWe3dJZhll94v2MBijrH7c/toQ7Us3zdTFj3LBk5tUzq4X4GhCEqMiI4zXZc8xkUXH5N05Ob+1t0ZtogbAm8PJjPsBe1G+86dmDJjm1HxOfpfq4kczaqUu5sQcTWfwwj1z1z0TI/ysQINepmLQMggSZetjTmAObHVxYkHwg9G2w80OeIo/6MowxXUb1SxFbEZ806P80KHkDPaUiKvHRZztYJKtaWExr7Oa93vOsSKXLHUCF5ggn92BlJ1Vymmgd9xQBUXV/MSN34


The subject should be:

  tracing: Unwind trigger state when event enable fails

On Fri,  4 Dec 2026 14:07:00 +0900
Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> trace_event_trigger_enable_disable() increments the trigger and soft-mode
> references before enabling the event. If event registration fails, it
> returns the error while leaving those references and the corresponding
> flags set.
> 
> Trigger registration callers remove the failed trigger from their lists,
> so later cleanup cannot balance the leaked state. A callback can remain
> registered after its trace instance and event file are freed.
> 
> Undo the soft enable, clear the recorded and trigger-mode flags, and drop
> the trigger reference before returning an enable error. Have histogram
> and event-probe registration remove failed triggers without disabling the
> already unwound state.
> 
> Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v3:
> - Move the soft-mode rollback into __ftrace_event_enable_disable(), as
>   identified by the Sashiko review, so direct callers also balance sm_ref,
>   trace_buffered_event_ref, and the recorded flags on registration failure.
> - Leave trace_event_trigger_enable_disable() to unwind only its trigger-mode
>   bit and tm_ref.
> - Rebase onto trace/for-next.
> 
> v2: https://lore.kernel.org/all/179632407670.3855722.18244996359414774386@skku.edu/
> v1: https://lore.kernel.org/all/179620737571.2194197.8563884881260690416@skku.edu/
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> A reproducer is available on request.
> 
>  kernel/trace/trace_eprobe.c         | 36 +++++++++++++++++++----------
>  kernel/trace/trace_events.c         | 16 +++++++++++--
>  kernel/trace/trace_events_hist.c    | 25 ++++++++++----------
>  kernel/trace/trace_events_trigger.c |  4 ++++

Hmm, each of these look like they should be their own patch. That is, none
of the changes in each of these files are dependent on any of the other
files. So they are technically separate bugs and therefore should be
separate patches.

-- Steve


>  4 files changed, 55 insertions(+), 26 deletions(-)
> 
> diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
> index f65393fb1c10..6f1b5bef0427 100644
> --- a/kernel/trace/trace_eprobe.c
> +++ b/kernel/trace/trace_eprobe.c
> @@ -575,12 +575,27 @@ new_eprobe_trigger(struct trace_eprobe *ep, struct trace_event_file *file)
>  	return ERR_PTR(ret);
>  }
>  
> +static void free_eprobe_trigger(struct event_trigger_data *trigger)
> +{
> +	struct event_filter *filter;
> +
> +	/* Make sure nothing is using the trigger or its private data. */
> +	tracepoint_synchronize_unregister();
> +
> +	filter = rcu_access_pointer(trigger->filter);
> +	if (filter)
> +		free_event_filter(filter);
> +	kfree(trigger->private_data);
> +	kfree(trigger);
> +}
> +
>  static int enable_eprobe(struct trace_eprobe *ep,
>  			 struct trace_event_file *eprobe_file)
>  {
>  	struct event_trigger_data *trigger;
>  	struct trace_event_file *file;
>  	struct trace_array *tr = eprobe_file->tr;
> +	int ret;
>  
>  	file = find_event_file(tr, ep->event_system, ep->event_name);
>  	if (!file)
> @@ -591,9 +606,15 @@ static int enable_eprobe(struct trace_eprobe *ep,
>  
>  	list_add_tail_rcu(&trigger->list, &file->triggers);
>  
> -	trace_event_trigger_enable_disable(file, 1);
> -	update_cond_flag(file);
> +	ret = trace_event_trigger_enable_disable(file, 1);
> +	if (ret) {
> +		list_del_rcu(&trigger->list);
> +		update_cond_flag(file);
> +		free_eprobe_trigger(trigger);
> +		return ret;
> +	}
>  
> +	update_cond_flag(file);
>  	return 0;
>  }
>  
> @@ -606,7 +627,6 @@ static int disable_eprobe(struct trace_eprobe *ep,
>  {
>  	struct event_trigger_data *trigger = NULL, *iter;
>  	struct trace_event_file *file;
> -	struct event_filter *filter;
>  	struct eprobe_data *edata;
>  
>  	file = find_event_file(tr, ep->event_system, ep->event_name);
> @@ -630,15 +650,7 @@ static int disable_eprobe(struct trace_eprobe *ep,
>  	trace_event_trigger_enable_disable(file, 0);
>  	update_cond_flag(file);
>  
> -	/* Make sure nothing is using the edata or trigger */
> -	tracepoint_synchronize_unregister();
> -
> -	filter = rcu_access_pointer(trigger->filter);
> -
> -	if (filter)
> -		free_event_filter(filter);
> -	kfree(edata);
> -	kfree(trigger);
> +	free_eprobe_trigger(trigger);
>  
>  	return 0;
>  }
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 4722d9a8b222..efa9641dd6cb 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -912,10 +912,22 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
>  
>  			ret = call->class->reg(call, TRACE_REG_REGISTER, file);
>  			if (ret) {
> -				if (cmd)
> +				if (cmd) {
>  					tracing_stop_cmdline_record();
> -				if (tgid)
> +					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT,
> +						  &file->flags);
> +				}
> +				if (tgid) {
>  					tracing_stop_tgid_record();
> +					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT,
> +						  &file->flags);
> +				}
> +				if (soft_disable) {
> +					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
> +						  &file->flags);
> +					trace_buffered_event_disable();
> +					atomic_dec(&file->sm_ref);
> +				}
>  				pr_info("event trace: Could not enable event "
>  					"%s\n", trace_event_name(call));
>  				break;
> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> index d4702ad4e003..0fe78eda3f45 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -6701,18 +6701,23 @@ static int hist_register_trigger(char *glob,
>  static int hist_trigger_enable(struct event_trigger_data *data,
>  			       struct trace_event_file *file)
>  {
> -	int ret = 0;
> +	struct hist_trigger_data *hist_data = data->private_data;
> +	int ret;
>  
>  	list_add_tail_rcu(&data->list, &file->triggers);
>  
>  	update_cond_flag(file);
>  
> -	/*
> -	 * On failure the caller undoes the registration, and
> -	 * hist_unregister_trigger() can only find the trigger here.
> -	 */
> -	if (trace_event_trigger_enable_disable(file, 1) < 0)
> -		ret--;
> +	ret = trace_event_trigger_enable_disable(file, 1);
> +	if (ret >= 0)
> +		return ret;
> +
> +	list_del_rcu(&data->list);
> +	update_cond_flag(file);
> +	if (hist_data->enable_timestamps)
> +		tracing_set_filter_buffering(file->tr, false);
> +	if (data->cmd_ops->free)
> +		data->cmd_ops->free(data);
>  
>  	return ret;
>  }
> @@ -6990,7 +6995,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
>  
>  	ret = hist_trigger_enable(trigger_data, file);
>  	if (ret)
> -		goto out_unreg;
> +		goto out;
>  
>  	se = find_synth_event_call(file->event_call);
>  	if (se)
> @@ -7000,10 +7005,6 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
>  		hist_err_clear();
>  
>  	return ret;
> - out_unreg:
> -	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
> -	/* The unregister frees trigger_data, skip out_free */
> -	goto out;
>   out_free:
>  	remove_hist_vars(hist_data);
>  
> diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
> index a2487ad7fef8..bb917fb0df56 100644
> --- a/kernel/trace/trace_events_trigger.c
> +++ b/kernel/trace/trace_events_trigger.c
> @@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
>  			return ret;
>  		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
>  		ret = trace_event_enable_disable(file, 1, 1);
> +		if (ret) {
> +			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
> +			atomic_dec(&file->tm_ref);
> +		}
>  	} else {
>  		if (atomic_dec_return(&file->tm_ref) > 0)
>  			return ret;

