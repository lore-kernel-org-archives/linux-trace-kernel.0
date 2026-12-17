Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536476;
	b=KW8wtUEyi7K7GSwc5y0PyDnteimXMEgYATXM8ZvUfIqv0e4DjO/y3CTyhqTysFnw4ddb
	 HROTkE1gyLFYtEJIL6MWauDz25cB+TZEijFy3Bv2RYE9AvnAQxY4UjFgUZ2QI5SSq7rG3
	 w90oebE5OqeN+oelAZ1MBx/3XWSCbqGeeIei6byzqzAkX4IT+e1kO4h+ZhDiYjdngIlhI
	 cK2AIFJrX+H18s305jqbmnwdbAp0SHbT+5kv70fL/ilGgKgi1YVExnwev4dnfn/0H0D/z
	 GXGPXjraHujii1Kp3MMvTGFKyq549a1p/cdreLifdHVrM22axzHcBUAjghefaQjgf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536476;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Eo6JBk1ooYpGJOgapoSlClq0MAY9kGgscyW/glsfzKA=;
	b=smukeW8ww5F5brh6W3Y6U/E5t4sNVOmJJrQxMI8zyCv0iIJTCSttg4BdV2TL10ZdIXTL
	 bb0r8iC8BSZD9crZo98mDHignCaljgAZFMdh+Kvq2OZikPfjnmztAhKJCWZFVQoSsWLMZ
	 B1tRVpp97PIvwG7IzkFmsnTUMSRb2HBT9JCfRBmQZPJB2geYi5XxwPueKfRcWW80Tmj5W
	 8BtX2qNnniMnJXqjP3lpuEGSiyYsnkx/Dm9QxBoVWKSq5GXbvcUTtiXIkbEeR4fhZ2Gbi
	 P7WWV6CkP1A6IdKESDTcthrOq9DUDgQP5ZdL8Ho/O9oxuUEnLo8czvxHIiJfIMSjgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=l5AC7f7X;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68016606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68016606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=l5AC7f7X
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 29E3D1C3BCE;
	Thu, 17 Dec 2026 19:41:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id 863ED33;
	Thu, 17 Dec 2026 19:41:12 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:41:06 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Linux Trace Kernel"
 <linux-trace-kernel@vger.kernel.org>
Subject: Re: [PATCH] tracing: Disable named histogram triggers
Message-ID: <20261217144106.5cc09c63@gandalf.local.home>
In-Reply-To: <sashiko-outbox-276000@kernel.org>
References: <20261217140111.1bd9532f@gandalf.local.home>
	<sashiko-outbox-276000@kernel.org>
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
X-Rspamd-Queue-Id: 863ED33
X-Stat-Signature: iiqn5ocyzz53gb91gpmkcwifbzkmog9b
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+l4rS1wYUs1lh5V1iq2E3GOhRvSYmjaS8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Eo6JBk1ooYpGJOgapoSlClq0MAY9kGgscyW/glsfzKA=; b=l5AC7f7XvusBbxD/d3NkHStxbqwlKzJ64RyYaMVNw1Sn1Iug393NN+inajZTzNw6VnArJltW8EQwYBa6y5KjZLdgAyBFJhen9plTR3wsy8HAoJJBS6W515o7gowZzY7RY5FOTpFO4eBxskKfWicH0HptkI+nee1DLL7drswCHas=
X-HE-Tag: 1797536472-512316
X-HE-Meta: U2FsdGVkX1+952lQHwroOSdC3fD/JEiobWJtcK/YX1hHgM/rR2vFshT2HbmEJvMNSA703J9N1l0AlSQdIbtZY3Edup1DDF9YYzcqXU1fCKPubfAypaUHui5EbhABHcH98KZPasXUj2aloQptWYFtzcSBuQ9PU98XEp1u+zchiNiWNhtEgJhdjXsYsGdU0gu0sS47VXHy6ssjhpJ7HEons8RVJQeRt/w3Chc+uDQ3UUo8C91d/ALfSuQvvtLKoxDHv0OLb82Bm81XDToaupKFgd1l/rn2j7xJh5HSB1+voEbYTbvl+eSMfViHb381YQbIag0Y0hwF+GmVLUoU7xHLE+7UjeaCct1Q

On Thu, 17 Dec 2026 19:09:43 +0000
sashiko-bot@kernel.org wrote:

> > diff --git a/Documentation/trace/histogram.rst b/Documentation/trace/histogram.rst
> > index 9b301b86a4df6..a23260323fefe 100644
> > --- a/Documentation/trace/histogram.rst
> > +++ b/Documentation/trace/histogram.rst  
> 
> [ ... ]
> 
> > +  attach:ed to an event, there will be a table for each trigger in the
> > +  output.  Each printed hash table entry is a simple list of the keys and  
> 
> [Severity: Low]
> There is a stray colon in "attach:ed" here.

Oops, that's what happens when you edit in vim ;-)


> 
> [ ... ]
> 
> > diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> > index 9569e919f140e..c6335f61ec79f 100644
> > --- a/kernel/trace/trace.c
> > +++ b/kernel/trace/trace.c
> > @@ -4418,7 +4418,6 @@ static const char readme_msg[] =
> >  	"\t            [:sort=<field1[,field2,...]>]\n"
> >  	"\t            [:size=#entries]\n"
> >  	"\t            [:pause][:continue][:clear]\n"
> > -	"\t            [:name=histname1]\n"
> >  	"\t            [:nohitcount]\n"
> >  	"\t            [:<handler>.<action>]\n"
> >  	"\t            [if <filter>]\n\n"  
> 
> [Severity: Low]
> Should the prose in readme_msg[] below this synopsis also be updated?  It
> still describes the 'name' parameter as sharing histogram data across
> triggers of the same name and displaying the same table for named triggers,
> which contradicts the updated synopsis and runtime behavior.

Ah missed that.

> 
> > diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> > index 7f5ec9ff19e56..27654f3be70ea 100644
> > --- a/kernel/trace/trace_events_hist.c
> > +++ b/kernel/trace/trace_events_hist.c
> > @@ -1514,6 +1514,11 @@ static int parse_assignment(struct trace_array *tr,
> >  			goto out;
> >  		}
> >  	} else if (str_has_prefix(str, "name=")) {
> > +		pr_warn("Named histogram triggers are no longer supported\n");
> > +		pr_warn("  If you actually use them for real work,\n");
> > +		pr_warn("  report it to linux-trace-kernel@vger.kernel.org\n");  
> 
> [Severity: Low]
> Should these three pr_warn() calls be a single pr_warn_once() or
> pr_warn_ratelimited()?
> 
> Every write of a name= trigger to a tracefs trigger file reaches
> parse_assignment() via event_trigger_regex_write() ->
> trigger_process_regex() while holding both event_mutex and
> trigger_cmd_mutex.  Repeated writes can flood dmesg, interleave the three
> lines across CPUs, and stall tracing operations on slow consoles.

Let them stall ;-)  It can only be triggered by privileged users so I do
not worry about DOS. I also want it shown for every use.

> 
> > +		ret = -EOPNOTSUPP;  
> 
> [Severity: Low]
> Should Documentation/trace/boottime-trace.rst, the comment in
> kernel/trace/trace_boot.c, and tools/bootconfig/scripts/bconf2ftrace.sh
> also be updated to drop the histogram name option?

Yes!

> 
> boottime-trace.rst still documents
> ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]name = NAME, and
> print_one_histogram() in bconf2ftrace.sh still emits :name= triggers that
> now fail with -EOPNOTSUPP here.  Keeping the pass-through in
> trace_boot_compose_hist_cmd() still lets existing bootconfigs emit the
> warning, while updating the docs and helper script avoids directing users
> to a disabled option.
> 
> > +		goto out;
> >  		attrs->name = kstrdup(str, GFP_KERNEL);
> >  		if (!attrs->name) {
> >  			ret = -ENOMEM;  
> 
> [Severity: Low]
> Does the unconditional goto out leave the kstrdup() and NULL check for
> attrs->name as unreachable dead code?  Removing those lines avoids
> unreachable-code warnings from compilers and static analyzers.
> 

I wanted to make it easily revertable in case someone is using it. But
yeah, I'll remove it as it will be easy to add back if needed.

-- Steve
