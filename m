Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351250;
	b=PwYVtc5oXd4AZ4t4v9w/TELpk0JXZIL67cSqC6iK80xz3faZAwshBPwA8Who+ZvBy4jW
	 XZLzfFURA+1rHecfrLuAqXZhwd4+QQR5LC//ZqW+f/TK2cdL+wSH2rj5ZdbO+fhUTTSBm
	 LquWnmz5imVIWD4Opqebx0G3G6GbwmhMXEMlb/wNqKRSfwsVUOfvUxq3rpEfWdTQBCs1g
	 U5gF2v4KfTRRXTVnxEvQ/Se2iAaHX2GHFgAqw3bRQ2EekFtjE0Z+kZ1I4GzKoIBvUpYMu
	 zUBHqWNRhkJlB+YroV2Q16kYWFKnlw3qyoZ20lnuN8CC+af5zvpVziJ69eTK7ornLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351250;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=OGtPi5lk2TqWgrL8LptlG9FHMsUAbVQ1vXQX3PAVZlM=;
	b=Pl821DTrewc1qtyw7yAIkzzV8p13NdYEAxqlPhlHnJHizOdy/UWcfmEZAlje5Fg8B/7L
	 eV0V7WkF51ax7bcX60NlZpmdun4MNItjgIeaFkZRV0oLz5BSfA1c99asNmmEsn7USySaO
	 qCZ/163zJydWcpSjwTbdIWK4BsBPXRql40TMDAUOqt04jMCGaluVBa+zd1RxgKYU3CRLc
	 40irDEKarAbh+oJf1m+CD6ejdGVXVfL+Ps65bFbQBhqMG+D2xsK3pgH4NYKYazSfHTEkU
	 TUjC8QClQIzIOPpTTaiJC6WZBfg1Eu4F51whR0iO9QKodvL6e2R4BmZrQQs/kJq1Zhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=U8IwR19r;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6F1606A326;
	Tue, 15 Dec 2026 16:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6F1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=U8IwR19r
Received: from omf08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7223C1C4048;
	Tue, 15 Dec 2026 16:14:07 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf08.hostedemail.com (Postfix) with ESMTPA id 2DC6D20027;
	Tue, 15 Dec 2026 16:14:04 +0000 (UTC)
Date: Tue, 15 Dec 2026 11:14:02 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Ihor Solodrai <ihor.solodrai@linux.dev>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Jann Horn <jannh@google.com>,
 Oleg Nesterov <oleg@redhat.com>, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 2/3] tracing/perf: Wait for a normal RCU
 grace period on kprobe unregister
Message-ID: <20261215111402.7fa17921@gandalf.local.home>
In-Reply-To: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-2-b14fc1b976d5@linux.dev>
References: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev>
	<20261214-wip-bpf-detach-kprobe-gp-bn-v2-2-b14fc1b976d5@linux.dev>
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
X-Rspamd-Queue-Id: 2DC6D20027
X-Stat-Signature: 9736idxscu9u98ktx7jmdya4au7445dg
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18AUBR6Jn3tGnhNoh0yzCEcIzKqFXBTeAs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=OGtPi5lk2TqWgrL8LptlG9FHMsUAbVQ1vXQX3PAVZlM=; b=U8IwR19r4u+E0m51YwPFhx3ymxHyMIUR0Wnd66/R7a0tVxgMNOppiZFnZKdDnoumH/aGIRuOatHXyteJPC5rO3hBhsAQIF9BY+qqLJUEp3WUajLrepkqrtlWFplX5zNXFLlKIVELICPq6Xfw/eBlaRqGRJAeGvPmPjAYSUKK2Eo=
X-HE-Tag: 1797351244-883013
X-HE-Meta: U2FsdGVkX18gtW31uATgD7G5KpyEzSH4Cs0K8EWWeCEJy9ywQYDwHJEMREAZaqxo36vnzIaIo8Hsp8Frw6DQMT0G+B2UbxrY6HiQwgAk8Wl+nkwMk4o7LpAdUmjD2Lh1eQRyOQ98TJeeCJ6pR++kejrhuj44ENxPL98dBj6lI9/cvPKxDePZrcIbD5HdZWd2LJgLVNSLznnoWn3Jfn4BY9fxsL6SkMx/JugOodjAfKo40uL8M+2g0q9o5gDnywB34vZCcfea+EO3uhwIpLbFoEfM3bWhvKoMTDactYe7F5EJ1PrqX3KCFeJmbYkgv7ii

On Mon, 14 Dec 2026 11:20:36 -0500
Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> diff --git a/kernel/trace/trace_event_perf.c b/kernel/trace/trace_event_perf.c
> index a549897ee408f..51eed24fd58b4 100644
> --- a/kernel/trace/trace_event_perf.c
> +++ b/kernel/trace/trace_event_perf.c
> @@ -163,9 +163,13 @@ static void perf_trace_event_unreg(struct perf_event *p_event)
>  
>  	/*
>  	 * Ensure our callback won't be called anymore. The buffers
> -	 * will be freed after that.
> +	 * will be freed after that. Kprobe handlers run with preemption
> +	 * disabled, so a normal RCU grace period is enough for them.
>  	 */
> -	tracepoint_synchronize_unregister();
> +	if (tp_event->flags & TRACE_EVENT_FL_KPROBE)
> +		synchronize_rcu();
> +	else
> +		tracepoint_synchronize_unregister();
>  
>  	free_percpu(tp_event->perf_events);
>  	tp_event->perf_events = NULL;

I wonder if a better solution is to allow batching of freeing perf events?

-- Steve
