Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371296;
	b=E0vpSlD5cOEbt91rTiYCHA+AmXHHMUckNQ1y/TMkIGz145vblOQnJSY/F3WgvntgpG86
	 jxGIFnQB2F2kTuIXvJmVX5fvdhl3C/auqPW7CQwwaNVKgc/MzIUly+uGmRdN7ESlEtxwq
	 JIFsy6TwbY2g2ZhP8DDxMwy7D33Q7KOceOLqLpU/H5Nh1XMRVxRWM3om4S2tmO4hK93Uq
	 wMyHuYcgMIyVGXcM9o/jv4mnpyFBVANIotEiCHyT8MH6hTzQ36v1C2F36ouqBEJKzoNvR
	 YkhbvWB0JKKZV788RvxtGWgsyB5QgvEgEPb60EOZ1jUO8DdXV0pjpSA5rb4gbsbsJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371296;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=8ugskKx30Y7V+s2vjg9NJcUEkBC1MADeVqdNtQlBdHM=;
	b=FD17SXCSrgH9XP6QXrVnLZQM8L6Jdx0KittBfRnO0BiM6gwbrbkRCc4LCG7fIotJILMR
	 vNnpsiXG0727gs73zQ8C505+eQy+kTO7HeOqyD6uaVWXyM0TgirwEFEYBtOKUdLp93hJT
	 J+H8sz793EAaaWBJLcCVYnLrfZnSK3FFqmSb+JR/RB1ka4QGN6U+eeeIXxqSsdU1t7YNV
	 r0TQ3YcEa83nWRPSvh2HvR+NVvEHbVXoAr4KCDOBIt7lS+SVHOw+GLaTMKo3kDp9Tbm60
	 4uvRTJh5MqknomP5YNWUu8QtbfGZBkkL+VORcuJkV7Nc5aCs2Uv+GW2F4n9DFSIUEhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="wnrCi/6i";
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEB0606A696;
	Tue, 15 Dec 2026 21:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEB0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=wnrCi/6i
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 878711C4887;
	Tue, 15 Dec 2026 21:48:12 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id B520D20026;
	Tue, 15 Dec 2026 21:48:10 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:48:09 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>,
 "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo
 <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] tracing: Clear RECORDED_CMD and RECORDED_TGID
 flags on register failure
Message-ID: <20261215164809.0d08ff1d@gandalf.local.home>
In-Reply-To: <20261206215935.55714-2-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
	<20261206215935.55714-2-mhiramat@kernel.org>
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
X-Stat-Signature: kjwn6byjddabztpn7sgwzqgb6yo9zmcx
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: B520D20026
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+Cnf42J8FCRhvsjUTq7CZ4XG+PNVDztlg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=8ugskKx30Y7V+s2vjg9NJcUEkBC1MADeVqdNtQlBdHM=; b=wnrCi/6i6WE7TOoP37EOchfxk5GT1p12KR5Z7v3aTbNEzQVdzgW96NkG32iuHxsmFDEyocChX/WzPXlZNuEKRvwvYVcP7Iec9yyfnpH4besNDki/8B1JitK3iPkNLk+qhJ03MHDbyOazuOmZbqLDPcsuIob50m25+xo/Cmy7zmg=
X-HE-Tag: 1797371290-209811
X-HE-Meta: U2FsdGVkX1+I/H9jr2w0DKXOTTIvTPqgJv3qgW7CmkmcAG3iDV+s1p0wf00pAkusLHBnsafhAe3UhNLUM/eGXj9scLcrlK7oRUDBpe4UPvxc4Nff5dz9TrUijXEz/N/Yu3eqmcNI3HF0RXLQkhC8mkN7YIDERnPuHUxYhTN3DLlsaCN8e5kY1L4/DURz8dMINJFmp9COZ2uK8LMH12/SgRzIXt8vIyYa9Iif++nNjkPYAsG4Xi2t2EzH27RdG06jqbg+YLTa5zuf6JyW8TO/WDxAN3mcWDtoM4jlLqlIgmK7ElyG+yOHBbK70ito6p1oA2AMvWYMEP7PzOdIIq2XhT8Ok6voWy1E

On Mon, 07 Dec 2026 07:29:43 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Fixes: e870e9a1240b ("tracing: Allow to disable cmdline recording")
> Fixes: d914ba37d714 ("tracing: Add support for recording tgid of tasks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> ---
>  kernel/trace/trace_events.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 60720d9236a1..f33fd00d2604 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -912,10 +912,16 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
>  
>  			ret = call->class->reg(call, TRACE_REG_REGISTER, file);
>  			if (ret) {
> -				if (cmd)
> +				if (cmd) {
> +					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT,
> +						  &file->flags);
>  					tracing_stop_cmdline_record();
> -				if (tgid)
> +				}
> +				if (tgid) {
> +					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT,
> +						  &file->flags);
>  					tracing_stop_tgid_record();
> +				}
>  				pr_info("event trace: Could not enable event "
>  					"%s\n", trace_event_name(call));
>  				break;

This looks good so I'll pull it in. The other 3 patches can come in v4.

I'm going to send this in the next merge window and not for v7.4.

-- Steve
