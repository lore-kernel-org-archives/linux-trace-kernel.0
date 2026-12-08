Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743513;
	b=zYb/BTzakXauovV13f6JwpkzzUXPH4pWbqiai6Y6xbKu0rSYjAoWF2fZdHDjhVwovMgx
	 kgfVHNhE1n16HwbclNSgvmvMRnia3V0A+G7lfD1+VMPZjWEuT1sKczI4heQICkUUUQSK9
	 cd94jNYMBi+OwPnHIpvdwcE7wE7T8v/5MmqFCctfaNVE1I99EXHRK0R8I61j6bOTQrcqK
	 Uo1rdfoWMZYsLFDt94JsuFo9zxZiEU2lQWsCwYpKVLyuE66OJEpzQgIM8sEk1blwDPhI2
	 HOvr8YwyRA9T0nbjH+wbTpW97MXLlmyL1MXoVR2HSSrm0iHxCcRFDJlQN/8EZZNBj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743513;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=LfS+GmajxgOfUZsVtnBJkqkLVfur7k40RyVT7PZwNAc=;
	b=KWexamLq+/qoCkm7lhli9b4g30G+/Hq7WH3Gk3yT0/1+YJXIHD2yqIUcKIvPUk+Omxu2
	 2i9cLzZabUdBMtWjkgZDoDz3bQdTNTILlZbUhdAIdBpxkmOUTpuFoSsWNdlElXy8bwaUW
	 pG1HJV4TJ3fdELiZ9qeHu5iHrHiPqedU/opNAsNv9dj580AqSNw1mf/qyCdLMKm1YMkUc
	 QVcD8FNRlU3Vf3pyyYxVfWaDGAl4FwzsqKy7A5rpksVDjV94RAi0vlLUg6eL8oc226Cjy
	 BfkiAvvOf1aVKtwTdBTHyJY7uJ3vls1I58W5rnmP6tUoXBPq3PckhYtOoFvrgLutTwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=EcbIIfcw;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E13606A31D;
	Tue,  8 Dec 2026 15:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=EcbIIfcw
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C046AA8B97;
	Tue,  8 Dec 2026 15:25:03 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id C5D6D20010;
	Tue,  8 Dec 2026 15:24:58 +0000 (UTC)
Date: Tue, 8 Dec 2026 10:24:57 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Chris Mason" <mason@kernel.org>
Cc: mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] tracing: Reject event references on coming
 modules
Message-ID: <20261208102457.04ff615f@gandalf.local.home>
In-Reply-To: <1796742253.1.5864.0@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
	<20261207201254.15208-4-mason@kernel.org>
	<20261208085608.51ea3c7f@gandalf.local.home>
	<1796742253.1.5864.0@kernel.org>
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
X-Stat-Signature: h7rmm8wm1sktpbyg3xwc3gc3giusi8g4
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: C5D6D20010
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19hncbr8LsdHI1W/YpN65SNgKKml2L+Bcc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=LfS+GmajxgOfUZsVtnBJkqkLVfur7k40RyVT7PZwNAc=; b=EcbIIfcwhrznW4DHI/6vDiLDnO3TnwK/BEEsOxJadwkUbwNBoaEoGXzfV8SOINp5nPrL9UnSMGRisTzr1AxSsaohnUBqvKPxrHhvnuvRYhVB0frtr8573fYONCIk2PNmYdqBnqdj31/qa7ZfnaxCaAgMCrNBUWzorDvuPY0B6d0=
X-HE-Tag: 1796743498-978045
X-HE-Meta: U2FsdGVkX19hr4HfhVJTUrnItM1tu9+rvtiLMQSNMUN2wBySEb1pInD9WaIvUni69BK3WvQZ1YG92sN6wxYjp7C/WhawMT7FYB7qSGhGUK+RkuH1owx3mvOqBDfNrmbkDpnquGd3SMOhrkntEjSk5WJ0h0jsBfM8/FZHUzo8wYeEwcOocSorFSqD1CKjiFzIWCcwhjPRBv6MKid7sa9WlJobe2iFgKVjbi7XzOVGOmtwloOW/PDf9M48QU/jYMIEtQeaybfEvU5aM3cSRJlTxDdim2a2CySMZBC3El4rFjAfl2TCh/mypLG66PcizrY/BIsOtp2GM4GJnnhk+8wjkRdCm8gzzYjlhjPhH47qL0D/1dX9Qh3uOYQV4mc9Z4QhXMRkfndxXd/2QRNa/AaXqQ==

On Tue, 08 Dec 2026 10:19:31 -0500
"Chris Mason" <mason@kernel.org> wrote:

> On Tue, Dec 8, 2026, at 8:56 AM, Steven Rostedt wrote:
> > On Mon, 07 Dec 2026 16:42:27 -0500
> > "Chris Mason" <mason@kernel.org> wrote:
> >   
> > > --- a/include/linux/trace_events.h
> > > +++ b/include/linux/trace_events.h
> > > @@ -431,7 +431,7 @@ static inline bool trace_event_try_get_ref(struct trace_event_call *call)
> > >  	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
> > >  		return trace_event_dyn_try_get_ref(call);
> > >  	else
> > > -		return try_module_get(call->module);
> > > +		return !strong_try_module_get(call->module);
> > >  }  
> > 
> > Hmm, does this break cached events for modules? There's a feature to enable
> > events within a module when it gets loaded:
> > 
> >  ~# cd /sys/kernel/tracing
> >  ~# echo '*:mod:trace-events-sample' > set_event
> >  ~# cat set_event
> > *:*:mod:trace_events_sample
> >  ~# modprobe trace-events-sample
> >  ~# cat set_event
> > sample-trace:foo_bar
> > sample-trace:foo_bar_with_cond  
> [ ... ]
> 
> No, those still work.  update_mod_cache() enables the events without
> calling trace_event_try_get_ref().  With this series applied, your commands
> give the same output.

In that case.

Acked-by: Steven Rostedt <rostedt@goodmis.org>

> 
> > I need to add a selftest to test this feature.  
> 
> It looks like your event-mod.tc already tests it, and it passes with this
> series.
> 

Heh, I should have checked. I was more competent than I thought I was ;-)

-- Steve
