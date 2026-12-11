Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025397;
	b=isrIbLrt6ej61wavA/8z7EIOMtvfqCiz89so/mCkywoaKQrplVh1jsTDH3q6w9DcLBqS
	 hityCEKt9+IyxTCIiKVOKLcvmulhk4eHIWupZk1vcg0XaJHQMm63fhARH6Wi+Jm335pOP
	 muqdSfxfstPa24tMJWEuzboMo1hMMCa1DFGScV1z6YglLqMBvJDch2vBbAda9IIXSDPH/
	 FGznYAj9FH2YugJ+K71D+MGo7Fv56LfQmLyF/be8myqoEeZ7qMz/bnC1VfL8/VkuPQuip
	 umFnXWC7nAx0ujd5/+6OpWURoKnIWiF+PARHHspfCTcmuqYkHQnTDKks+ho2HU1H6Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025397;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=PmMfXm4uhwoiuP1D6W/ro+9Vt5JmsJYuG0Y0nYr+XHs=;
	b=CFhXABOU2QTh/FOWPVYohdjiVD9bMTsjsWLJgZVO7LzGXv5DJVb/V0TkfeWckLoZ4kSv
	 vQdgEL2VjdDBOE430xDep7T0kBFCLNBrRxqMhCMwOMIom8zHMDWzpr2U7U487NEkFDYZx
	 v72Nww2Hn4rSGDh6hjyNRRTB0VllI7sGY34TYlmcYNfj+vo1MnS/lFBRda+32hdZXtOyn
	 qQzMuo7g/F9toe4Ks5SB5IMnzFIZ6J3Ny215BhNsPbcOIQ31SuBxllG4+3CHYgROUp6EH
	 pGBGD+x0QTT+Zk8zZ3BNZWFjaFm1a771QFo2J2WAStyPOW19lzfIfJRJhBDIUHvbcvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=lxuX+YSA;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8145606A31D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8145606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=lxuX+YSA
Received: from omf11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2AD68140B57;
	Fri, 11 Dec 2026 21:43:08 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf11.hostedemail.com (Postfix) with ESMTPA id 8EB412002A;
	Fri, 11 Dec 2026 21:43:06 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:43:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Kyuwon Cho" <kyuwon.cho@skku.edu>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: scope named triggers to a trace instance
Message-ID: <20261211164304.5d518a66@gandalf.local.home>
In-Reply-To: <sashiko-outbox-248354@kernel.org>
References: <179620737571.2194197.4278377734144085291@skku.edu>
	<sashiko-outbox-248354@kernel.org>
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
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 8EB412002A
X-Stat-Signature: rnqm6agqub6p61nrbamyuthikna5uxbr
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/YcCK4rlWl8iBPncY6v/Hg6EOVXH1Hex8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=PmMfXm4uhwoiuP1D6W/ro+9Vt5JmsJYuG0Y0nYr+XHs=; b=lxuX+YSAmbKaPef7Vds4E9TKY37H/lYaftudzeINVzNhjNf7mnue86P6oT5T2ehEv5n4cEVvWcRRh2ld0WgYb5c04p0UJ+ybepuchBvDdxuLe16tfGMsqJIhvfullnCqf0rqTyrNt8coX8DpDm4YTUErjfzgguw3PcpFMdscjgI=
X-HE-Tag: 1797025386-66914
X-HE-Meta: U2FsdGVkX1+y1Ot2I/23lTsts6iiWGY8sAel/uoWxNRR3J8lq3kcOGx9llGlFYP7qhLrtdic/hFW9f2hbPTOVhIN7yS4oCj/baN/tR6pfvy72Gcrln0ARHXthAdMHOtooEYAmlHcDgJK0cVuoqpctDpBDidJ9lTM1PccEd/8F97rT9qvWyTq+rzlPVtEXpDtWGP64lhbYd1EirVxM9nCPKW2nkVglL3qSnkR+DOsJv/vcWLWCn55h/DWDGPP8ly7LITi9WM4DuO7wvK0VK5ekY4xfZ6NIJVV3rLb0Dk+w7UIKQCansAMMKA+7KWNZdnu5yz5uI75EnyLL/QDc5cShesoJGxshgbW

On Thu, 03 Dec 2026 18:12:29 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] tracing: cold tr field pushes list.next to second cacheline
> --
> 
> commit 691921d27308db5056e717b3e5eb378c3c9b791e
> Author: Kyuwon Cho <kyuwon.cho@skku.edu>
> 
> tracing: scope named triggers to a trace instance

BTW, the tracing subsystem uses capital letters in subjects. Please look at
other commits in a subsystem to understand their policies.

  tracing: Scope named triggers to a trace instance

> 
> This commit records the owning trace_array on struct event_trigger_data and
> checks it during named-trigger lookup and pause operations so named histogram
> triggers are only shared within the same trace instance.
> 
> > diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> > index ff08474d6e798..67e904b8bc033 100644
> > --- a/kernel/trace/trace.h
> > +++ b/kernel/trace/trace.h
> > @@ -1935,6 +1935,7 @@ struct event_trigger_data {
> >  	struct event_filter __rcu	*filter;
> >  	char				*filter_str;
> >  	void				*private_data;
> > +	struct trace_array		*tr;
> >  	bool				paused;
> >  	bool				paused_tmp;
> >  	struct list_head		list;  
> 
> [Severity: Low]
> Does placing tr here push list.next into a second cacheline on 64-bit
> kernels?
> 
> struct event_trigger_data comes from kmalloc-128, so inserting tr before
> paused moves list.next from offset 56 to 64.  event_triggers_call() and
> event_triggers_post_call() only read earlier fields plus list.next, so each
> active trigger now loads two cachelines instead of one per event.
> 
> Since tr is only used under event_mutex on the control path, placing it
> after list alongside the other named-trigger fields (name, named_list,
> named_data) keeps list.next in the first cacheline with the same 128-byte
> struct size.
> 

This is a legitimate concern, please fix.

-- Steve
