Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370483;
	b=BpzzYGlWWxcmBVdM7anLmeDcX+z/27CRqRkfFVQT7BSFc1Kg0bhEbjqs/Ntlr0CDEqUL
	 FdJVq4Qo0ug5IDJM7vppuk4ySm4Vha0Gtonl/6GyRw/v8aZr3PLSFgFepolEcgOBtK8CK
	 C31SNechhCD5lI8B7o5fhyj1SHYG9SirJO+J9dzHOPoygHDj3/95VHk0MiMNBPWeEgK48
	 qBzz1QKknps8isk6KJFd8s/CCKsiJinVR6Qpe+A94D+N2mTutxzoOvPSGovQj3ckBwvYO
	 ULI7eWABBed3bSKEvfgxZbsmLm54oOZKSKMto/czi27cApTgw89kXoCqbhci7/H4iqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370483;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=YYkc52QqnbMDwfcv++lPBVYej7IZuEThL/PhorddmJs=;
	b=03KVtfMpw+QSzocqnMzbZXI7XADfcwvtmZgrsYGA6iNgPbiehdC3Lc1wjCUYgPKX6UW0
	 vsAUrkzdWwVP8SI9z//EKUTDtmZbjadKgREmSow91ZWMW2qbGzQmuywJ8Iy/EVnUzA7rU
	 7BBLkmCDx7oji/q+3M5DoNHrTVrj36jFre6n1qqXquXvEA3v5ZSQELMilvcaasZkGFo3t
	 SeMxhO4ZiioFV2BjAE3C6beOtAnb/C2But0GubN+hr1ykRxbDLcyllnHqyZaephzQ/FRF
	 3A2sDHhq7umqGNPSrfaQSSjun25ihqX0nDsHWxrVAjE6q36JmvJrNzLlh6zdAz7Dkpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ONRQjwGE;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B74606A321;
	Tue, 15 Dec 2026 21:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B74606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ONRQjwGE
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4B96214055D;
	Tue, 15 Dec 2026 21:34:35 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 608368000E;
	Tue, 15 Dec 2026 21:34:33 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:34:31 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>,
 "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo
 <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] tracing/eprobe: Handle
 trace_event_trigger_enable_disable() failure in enable_eprobe()
Message-ID: <20261215163431.1106d876@gandalf.local.home>
In-Reply-To: <20261206215935.55714-3-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
	<20261206215935.55714-3-mhiramat@kernel.org>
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
X-Rspamd-Queue-Id: 608368000E
X-Stat-Signature: 5gmciiz7nhswigsdquuyg9db7s66bfhu
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18S47CNLXQmFLON7fO8Z0YdT9xlb/xMbC0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=YYkc52QqnbMDwfcv++lPBVYej7IZuEThL/PhorddmJs=; b=ONRQjwGE/nLu+slm42he4SoOdY5op+rCpdW2cDbQnx8COcv95VgumR4PWtoF5k6HtjJVa/42oFhWpklwSRF64d0ukZ51M3P+Ea7w8zE4uaS0Dl5NRvDkyEScKskVc6slRStu5ixgY+iCUTt+LYjU0QySNFfEuJiCzV/KLV76CVw=
X-HE-Tag: 1797370473-185789
X-HE-Meta: U2FsdGVkX1+5+pbUy+RjRFBDNYxY+NsSc8BFa6ML+SLXC0KaeAhI/MqB8hmrDVllKat05Flqjm6mVBbiUxVWiKCbVCcs+peczH012KL5rH2DjkH0Tkc7WOzktPH1tdDg9Qoo9Dy4na0SxX1hoZaTYVteYjAzcC6f6/AA5aNHoOGVmtCb/lv1RTt1TlEsZCbbjGgVwk+eeBQ9UxpRt9JsS3X0fip1UEO3Dk6FXdY0GNcYg9Jb3S8GnqKFM4Tz0RyMcdQUbfZ3dr3F4l4p8Cl+ghkXbV4m+AhmjlRWCo6uezk6wYdR02cbtd65aBcWSBV4fRVFoBl7o/xwopHc18Ik0HOq7M7Zp4BB

On Mon, 07 Dec 2026 07:29:49 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
> index f65393fb1c10..61733cefc4d6 100644
> --- a/kernel/trace/trace_eprobe.c
> +++ b/kernel/trace/trace_eprobe.c
> @@ -581,6 +581,7 @@ static int enable_eprobe(struct trace_eprobe *ep,
>  	struct event_trigger_data *trigger;
>  	struct trace_event_file *file;
>  	struct trace_array *tr = eprobe_file->tr;
> +	int ret;
>  
>  	file = find_event_file(tr, ep->event_system, ep->event_name);
>  	if (!file)
> @@ -591,7 +592,19 @@ static int enable_eprobe(struct trace_eprobe *ep,
>  
>  	list_add_tail_rcu(&trigger->list, &file->triggers);
>  
> -	trace_event_trigger_enable_disable(file, 1);
> +	ret = trace_event_trigger_enable_disable(file, 1);
> +	if (ret < 0) {
> +		struct event_filter *filter = rcu_access_pointer(trigger->filter);
> +
> +		list_del_rcu(&trigger->list);
> +		trace_event_trigger_enable_disable(file, 0);

This just looks wrong. If the trace_event_trigger_enable_disable() failed,
it shouldn't expect its caller to undo it. Seems that
trace_event_trigger_enabled_disable() needs to be fixed to clean up on
error.

> +		tracepoint_synchronize_unregister();
> +		if (filter)
> +			free_event_filter(filter);
> +		kfree(trigger->private_data);
> +		kfree(trigger);

The above is the same code in disable_eprobe(). I'm not sure if you used an
AI agent or not as AI loves to duplicate code :-p, but I rather make this
into a helper function that both use.

-- Steve


> +		return ret;
> +	}
>  	update_cond_flag(file);
>  
>  	return 0;

