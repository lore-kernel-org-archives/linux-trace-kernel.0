Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416363;
	b=LlyiG9g/Iiq/I3mMgcPhJwg+oe4ctgyKjtOkIz6+edRnR8CMMNISGlmDl+jgHE9W2IyM
	 LB4SR8d8jNoBriQlHPRzZm+XKKyx8ocf/wHJr1xITausmGhiU8t4uEyEVDeIouODkvhYM
	 PpgBM7ikDZtYmCx2l0HZAZC6BzqBZvSTk76E87Io1zfXwSprp6UdHPMu1Zlr/+8LsnYS+
	 RUKdgiqi73p5KRKl3pVAdsi31H9OutueLnnRGLqzbYIrJ3t57YchCaSSswOsnAcgD4d8e
	 /T4IELg0Pzklf+4JpDpFdgwKPXaFElvoikZjCfUE8Qwo8RG9b73ITZwcdmshvWEdgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416363;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Cm/XnQ/UobDehZr6QcLQr5QOBrGJie3YuJyVcXjljX8=;
	b=4yU3yFfG1D0y4+m4T0Y+j7WvhNYV7lxJ3Pr1g2nVivUjt+kuyTsWjsijzOXnVmDTf2ej
	 EPZ+EYVyTAssiBw7hGpg1opdq5ejD/I/daxrfKNsLQGLweJ1amGNH4zg22UgfbuE7ECSx
	 bgstZ2GtwfEH1zRh0RBozgyUkW7O3uAZIAbAoon6nLmopPWZeLK9uE8AHdZzLFp4AieEg
	 HRVGWLJWjRh9FU+MCDTqyknADfNEngogvQHjaL4Rx3+D3rzaYkmKuoO9wwFuZQh4vSdrH
	 /WgAnd6AZwe2bJ3UTomMM/2GHEtgpSeywt2y5BlcJ3p9PvLAnc+pxss8h+wPMufQEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=0p8WMmSB;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8643606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8643606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=0p8WMmSB
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 30E381605C8;
	Fri,  4 Dec 2026 20:32:36 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id E73AD2000F;
	Fri,  4 Dec 2026 20:32:33 +0000 (UTC)
Date: Fri, 4 Dec 2026 15:32:32 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Dominik Maier" <dmnk@google.com>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3] tracing: Bound synthetic event dynamic string and
 stack stores to reserved size
Message-ID: <20261204153232.1ffaf1df@gandalf.local.home>
In-Reply-To: <sashiko-outbox-246990@kernel.org>
References: <20261203020420.3573008-1-dmnk@google.com>
	<sashiko-outbox-246990@kernel.org>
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
X-Stat-Signature: 8obh5pw14y3z6btdhgzwoi6e64do7gj1
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: E73AD2000F
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/GuFdXaIw28PVPkCLPk6sUrXzB0BGTApE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Cm/XnQ/UobDehZr6QcLQr5QOBrGJie3YuJyVcXjljX8=; b=0p8WMmSBkA1775ms8uDymFwMA2/W63gFU6F1+JFWPwjkimhgb8rFzR2z8ZuK4r4wMbuSfykqVold75+nMmI+hqmpyd8C+lgy2jGx+/B1eGJzdRPlnnS1MSIZlt5u/9ACJDZKnwO68Uyrz6JxieoPZwYDU2lFkm3rWH/Im8tmukg=
X-HE-Tag: 1796416353-436451
X-HE-Meta: U2FsdGVkX1+JDw3z/IgXi8ImuOuq02r8CHPJ0VnFcGCWXxih2xCbNUcttGu/T/ZENyTG6QNmLTAg6rsiZmxZQ3rUu9XYJs73m6bBsm/WKKMKHBO7IQAOLltW5rKRTibziacLe8dqYXDyMbh5ZeSEqYQujvXIPRCmNzG5J1e1bEcTNVAstOBjvbXPgzbz/strXo88p+NNmVaCyJ1pVQROVJyRYq6e5gTI8FYOoA1UZ5NbZuB0fXz4l3xiRa8g1D5FwjneGMWlq8BuNPG+JQd47L+wFOf2BEQGNXHUSFFIu7EeCF841+rty8K3K26wK0agGMDDMgKD+noyClho1HKkXXivLgceZM7R

On Thu, 03 Dec 2026 02:24:33 +0000
sashiko-bot@kernel.org wrote:

> > @@ -1955,16 +2005,23 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
> >  		goto out;
> >  	}
> >  
> > +	maxlen = data_size;
> > +	rem_strings = state.event->n_dynamic_strings;
> >  	data_size = 0;
> >  
> >  	for (i = 0, n_u64 = 0; i < state.event->n_fields; i++) {
> >  		if (state.event->fields[i]->is_string) {
> >  			char *str_val = (char *)(long)vals[i];
> > +			unsigned int str_max = 0;
> > +
> > +			if (state.event->fields[i]->is_dynamic)
> > +				str_max = synth_dyn_budget(maxlen, --rem_strings);
> >  
> >  			len = trace_string(state.entry, state.event, str_val,
> >  					   state.event->fields[i]->is_dynamic,
> > -					   data_size, &n_u64);
> > +					   data_size, str_max, &n_u64);
> >  			data_size += len; /* only dynamic string increments */
> > +			maxlen -= len;
> >  		} else {
> >  			struct synth_field *field = state.event->fields[i];
> >  			u64 val = vals[i];  
> 
> [Severity: Medium]
> Can an is_stack field in synth_event_trace_array() or synth_event_trace()
> corrupt state.entry->fields[n_u64].as_dynamic and trigger an out-of-bounds
> read?
> 
> Skipping is_stack fields in the reservation loop reserves zero dynamic
> bytes for them, but the field-writing loop below has no is_stack branch
> and falls into the scalar switch, where field->size == sizeof(u64) writes
> vals[i] into state.entry->fields[n_u64].as_u64.  That overwrites
> as_dynamic.offset and as_dynamic.len with raw bits from vals[i], so
> print_synth_event() and hist_field_stack() read past the end of the ring
> buffer entry.
> 
> Should synth_event_trace_array() and synth_event_trace() either reserve
> and store stack fields via synth_stack_size() and trace_stack(), or
> reject events with is_stack fields with -ENOTSUPP like
> synth_event_trace_start()?

Can you address this as well?

-- Steve
