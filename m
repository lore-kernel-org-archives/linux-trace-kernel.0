Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371221;
	b=AFmQ5ORNfNkHPGyjjD4m1JVdbJgEfiqCNxPlw9Rh9hqq43lVKDSRYxfzfkTymAS/NN5i
	 kNRc2Ksj6qUbsQxcmveKuQT+SaWm2q6iD+63vUGPDbuzgmQmlPnsBmEr+0DPIOffxJWv+
	 wO3KrkszaRbn8+zqH1nWnDq8UESjj+YWB4E3PFFiA2oilQnyO5mMYaw9uskhI0rljetF+
	 I8k4kB2QD6Kmlo2QuogbkKl2i16TzNYjonAKZqUTXmLbywPYgj5qh+/ZUYdtYwj/eQ8W/
	 TQczgkP4dBoTdzocmwlBr7HFwbk0jda5eegsIMn4VZmjcXMIBgqlY5/CkpsUnQrnZMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371221;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=OUacfMVk8+1rCa8VLmvB8N8BfnfnIy+8c0qG5w7hz/8=;
	b=gBL36gelDdMT3FE6Dc4BFJGfU3o4pFX21mp2P5Wc/ZvAlTz0i2rDbUUP/Lu2jcVMhBvs
	 sM5aOmvjxS5jUt1farKQGxr6NjUU3ryIZJmHRPxVzhMIKSudiIa5VPJ3Z7TzwuG2nRnyF
	 98UFJQqjBakQfDxUnuaH8qmfew5uRf9KpJIoc6q2BCFaa6Llfci91uGr8YxkBF6GUKd/i
	 bnyqJri8X662+O9vEuPFLbHHAVFz/WqixIjkhcSNebjIG0zKOv6emxx1qKI7/C2aSfVg+
	 RFLlc8qX9DRWlMXtJ2WURl7ioaYK/VxKPUtP068Yeg7kN/+/gQse6uMgvNtaRO0Bg1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LHQ69Lxc;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B57606A31D;
	Tue, 15 Dec 2026 21:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LHQ69Lxc
Received: from omf13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7F0CD1A04AB;
	Tue, 15 Dec 2026 21:46:58 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf13.hostedemail.com (Postfix) with ESMTPA id 7D1D020010;
	Tue, 15 Dec 2026 21:46:56 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:46:55 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>,
 "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo
 <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/4] tracing: Roll back soft-mode and trigger-mode
 refs on register failure
Message-ID: <20261215164655.35f3568f@gandalf.local.home>
In-Reply-To: <20261206215935.55714-5-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
	<20261206215935.55714-5-mhiramat@kernel.org>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 7D1D020010
X-Stat-Signature: g3nq7cqknugk5h8qkkk9xtt3hs3869pu
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/ue5YHTgdJd3S4Z+4S5Ihnh7F4v2ZBRvA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=OUacfMVk8+1rCa8VLmvB8N8BfnfnIy+8c0qG5w7hz/8=; b=LHQ69LxcrQTdzpdrEvP3KV/rXRYz/Wo50YVehuyKI8aritq9JodY/XRYCRSUVcFpaWUg6A4VbrPBfJaVtoy3sbIjCcVRxLVq4WmzdsSkO+Y1nHebfqvQA5nkY4FzgvOnfQ6jmfXhOafvSZuHhYfTEFDrQWWSqu99VbTePt3b+xk=
X-HE-Tag: 1797371216-963446
X-HE-Meta: U2FsdGVkX19FYRBvmLVQ0gqEX1hoo8i0gFxmHC+GcpSIDfnr9AqZovQrwBaZDuWTMrUudh1qQxb8SgqPrAtA7Bu0FrXNgxFvvX+S+xpb+GS+VTbKmUwhT/lSADQdz4ChW7wXWftrp6ECdoewpD3+YoBQ85GAdQFO2B23E4RoMkZk00MKTDVdbdcXiHNlHLX9ce7tjeebWY670RFu4eFdZUuULdl8GyKftxzfJxlch/CwNN0EK2T4ANccJCFgN6VLNtV+slSfvIOH9CJbrAHSx4xyoRm1yiVeb8TntzvaUaZ29YP9y3MdQx5d4VvH7zUe/A9/44dEfoSWd32fmNR1ENOoRaclY+ua

On Mon, 07 Dec 2026 07:30:00 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> index 7f5ec9ff19e5..6fdcfd804a65 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c

Looks like this should be a separate patch.

> @@ -6704,18 +6704,17 @@ static int hist_register_trigger(char *glob,
>  static int hist_trigger_enable(struct event_trigger_data *data,
>  			       struct trace_event_file *file)
>  {
> -	int ret = 0;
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
> +	if (ret < 0) {
> +		list_del_rcu(&data->list);
> +		update_cond_flag(file);
> +	}
>  
>  	return ret;
>  }
> @@ -6992,8 +6991,15 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
>  		goto out_free;
>  
>  	ret = hist_trigger_enable(trigger_data, file);
> -	if (ret)
> -		goto out_unreg;
> +	if (ret) {
> +		struct hist_trigger_data *td = trigger_data->private_data;
> +
> +		if (td->enable_timestamps)
> +			tracing_set_filter_buffering(file->tr, false);
> +		if (trigger_data->cmd_ops->free)
> +			trigger_data->cmd_ops->free(trigger_data);
> +		goto out;

Please keep the goto out_unreg and put that code there. I'm guessing AI
likes to add ugly code in the middle of the logic?


> +	}
>  
>  	se = find_synth_event_call(file->event_call);
>  	if (se)
> @@ -7003,10 +7009,6 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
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
> index 96203ba72ab9..34943c648fa8 100644

Same here (separate patch).

-- Steve


> --- a/kernel/trace/trace_events_trigger.c
> +++ b/kernel/trace/trace_events_trigger.c
> @@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
>  			return ret;
>  		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
>  		ret = trace_event_enable_disable(file, 1, 1);
> +		if (ret < 0) {
> +			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
> +			atomic_dec(&file->tm_ref);
> +		}
>  	} else {
>  		if (atomic_dec_return(&file->tm_ref) > 0)
>  			return ret;
