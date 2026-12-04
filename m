Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408157;
	b=kagxF4iQO6kjOXxF1K0EOdFa7B+ZmlPDMKIqnc5cf6MdtESyv30KIJuch87GQZI8jDN9
	 UmQBCwFe6N3KmdnfBNbkmZoWgzdTwQGNJ9q/mcviwatT4v+6vdQHECoZRIXpaW7zhhBHo
	 J/BnH6HeNs2ap39ylGN2T645kx24Hb9S4CrDUt+k0muaLRNIpXbDQGLmZyVkdmNqP4KSR
	 hMwdomNJhoV+wKjHkwQEMhXn5E/ATd3TH8XAPkQdo3D3COk4fOSB6Bl7QAVl8e4cQhPN3
	 FcUPb5ehJg2MNKhDmZyJriH4Uqepe0dX+1MWfrxM74bobr1yObjcjDYS9gyJvRDIfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408157;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=k8OnSPnn5uPeqgiTp6ehKNaAY/3mT+uJ5AbL/q/L6As=;
	b=EI0WlIH7D5jtRDh1caVycYys4DGJlYZAOizNU2ykWrIyzm++ELfNEg55mCKlrUoar1Jt
	 eSlTT5oZHQKcVnnWyQx0z91Lz7Z1aGRaMqEoYyVdoqcbttFF/MJhtBFexASIZwzSDcJuK
	 ug+3bKOYqX45VqUnQtYPiEoqm9IXvJNjmdrb2Y3C3+ak4znynFFsYCSUTz2aH0oXon1+m
	 co3Wpc0yJ3AL0EPSrCdA8OBF94Q69MkaLKa+FHlg2+55tSzZ4Inu4tTkquu2kjWzAkBc6
	 f1NuqwIJ4tNu7P3mDYVvYLJwAb5d336MDjr8jFDz/+4yyHH7U82idk1CFN4okz0LlzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=CShbSAxz;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB70606A32D;
	Fri,  4 Dec 2026 18:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=CShbSAxz
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1A94AA0155;
	Fri,  4 Dec 2026 18:15:55 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 688F020013;
	Fri,  4 Dec 2026 18:15:53 +0000 (UTC)
Date: Fri, 4 Dec 2026 13:15:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: EisenWalds <aerovynqueque@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] tracing: Clean up find_event_field()
 assignment-in-if and type truncation
Message-ID: <20261204131550.70562278@gandalf.local.home>
In-Reply-To: <20261204163630.17660-1-aerovynqueque@gmail.com>
References: <20261204163630.17660-1-aerovynqueque@gmail.com>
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
X-Rspamd-Queue-Id: 688F020013
X-Stat-Signature: s5w661rrqxjerrgu4dgnc6daupmrr4qd
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19f4V+rEBmBp6MLpqQJsnMvlaQkH71HK/M=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=k8OnSPnn5uPeqgiTp6ehKNaAY/3mT+uJ5AbL/q/L6As=; b=CShbSAxzZzh0PiKeUmgA+uS+ZMX6biXrDUD9s8b+M5x66bQIcj6ACgPMGewPxjQzHyx+xI2uo58k3niFpgvRrYI8UxvZZmwnOCEl8bugMdDCHqxN9TgOtyHuxY5y5VQ4au3OxA004GYMVJvmQy5yqoQTI284vS0uaq+xLKMe0LI=
X-HE-Tag: 1796408153-456670
X-HE-Meta: U2FsdGVkX1/BQL/CjDHJRsVqoO4/UqaeqhnSHCnU5GMhUFvFL72l5KQjMlKs0bm9tD5Xu4XQOskEtrNvBL3eEPurc7H+6xxozsG1hFbTgBl9egaxshuo2GPMTEEudFxsZVAnokF5jBQaC7XABR90TTlDzkx0ISycE6eVXZT1qHgkyTcBy1+5rCOdbBX3ifIaJ/YHX86m6GMUkiqSon8ihlFxktJMOX1EC+vFerj+UsgepP8ykTKGqOzNZjh0BcEENyeuc+jnNoGX1kRJGcc1THllGH3thNkxzWwcodMFMDxeFfPsbbtq2egIBKpPZR7zIiA0Ri7Bs+MYHFI5CLgzvVLCa0dyyq8M

On Fri,  4 Dec 2026 23:36:29 +0700
EisenWalds <aerovynqueque@gmail.com> wrote:

> find_event_field() assigns str_has_prefix() to an int and uses the
> assignment as an if condition. The int type truncates the size_t
> returned by str_has_prefix(), and checkpatch warns about the
> assignment-in-if pattern.

Checkpatch should never be used on code in the kernel.

> 
> Separate the assignment from the condition and use size_t for len.
> Also drop the redundant initializer of p, which is immediately
> overwritten by the loop.
> 
> No functional change.
> 
> Signed-off-by: EisenWalds <aerovynqueque@gmail.com>
> ---
>  kernel/trace/trace_events.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 394d7cde1..b5cbdd31c 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -263,12 +263,14 @@ static struct trace_event_fields *find_event_field(const char *fmt,
>  						   struct trace_event_call *call)
>  {
>  	struct trace_event_fields *field = call->class->fields_array;
> -	const char *p = fmt;
> -	int len;
> +	const char *p;
> +	size_t len;
>  
> -	if (!(len = str_has_prefix(fmt, "REC->")))

NACK!!!

This is exactly the use case I created str_has_prefix() for. It returns 0
or strlen("REC->") so there is no chance of size_t being truncated when
compared to int.

-- Steve



> +	len = str_has_prefix(fmt, "REC->");
> +	if (!len)
>  		return NULL;
>  	fmt += len;
> +
>  	for (p = fmt; *p; p++) {
>  		if (!isalnum(*p) && *p != '_')
>  			break;

