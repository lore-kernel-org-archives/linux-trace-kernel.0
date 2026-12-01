Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164771;
	b=sTDYhkBolvSSVly+FcjV8Mal53yHjeTkpKjO+zSytresBAMpzgcRqFi4nKD7s5u4buZ9
	 FPx6natr1fztc3tm4YOMvDuB2CM0LhjYuOM9RkMPDhU+2DrbPY80wkw5EJjNLsAff6VAz
	 5w8Kf6wkp2u8D5dHIZBG/DSaoDzsLn9Zp/VJ+AP7FfDxItVZbVk6RUlVa3TnkLWIO+5Rr
	 NZCMgrit3bXKkgbpBz0Tjy4tARSA5ANTXAutG6AMK0aEJ/xVj3uA5lUOoBsTV5wT8KMl/
	 ngaY4CriYCQRtLSiuSo9OoiKVJmBsO69TsBvh9l57TxdBaFmByW8FUgqR9pUiHUzkWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164771;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=ZP+PfsE+7t5MPR45kLNlTIkgr3WTpMs9RHBC13kJALc=;
	b=WCSuKIr8juZLsWr86kr9qrbz65KAwDLRDDT7jS0rdzRYoLarsYX6CRsN8bRG3KwB96v5
	 5yFGl4SFPiQXCuPjTgYQc3SUUqOvj9we3cS82PB6sZAD8uBfV1RGI9QygrkqPYN+adI9m
	 QmIy//XX5QIoc9/Jk+l3rqsg0hRgvoagErOlZj7pO622DXmWgaUqiBNM6VArF8Z8PEB7s
	 4IBzOJK29pHscVgdBQUEL2mtaJE9wY/NavHryJL8da9ndAFzcOwaSrc+vSOukM8nLTasJ
	 Nk+KdFi7k+G0SOTUnu/8Yrjatw80mhePvzebaxUHAaXeeTAy76gOLFZ8Ewj0/jmhAyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hTQLybm3;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B361606A31A;
	Tue,  1 Dec 2026 22:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B361606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hTQLybm3
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C0A684109A;
	Tue,  1 Dec 2026 22:39:28 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id D741B3D;
	Tue,  1 Dec 2026 22:39:26 +0000 (UTC)
Date: Tue, 1 Dec 2026 17:39:25 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Lee Jones <lee@kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi
 <tom.zanussi@linux.intel.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] tracing/synthetic: Bound dynamic string copy to
 reserved length
Message-ID: <20261201173925.1bda8445@gandalf.local.home>
In-Reply-To: <20261201142918.1849179-3-lee@kernel.org>
References: <20261201142918.1849179-1-lee@kernel.org>
	<20261201142918.1849179-3-lee@kernel.org>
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
X-Rspamd-Queue-Id: D741B3D
X-Stat-Signature: f1xc1ey3pgcngdxfenmnaqzbpiak1c7p
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+SI0ku0G3t16pe6Ns4K1MWo9iEMIs+6YM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ZP+PfsE+7t5MPR45kLNlTIkgr3WTpMs9RHBC13kJALc=; b=hTQLybm3uVF9iHXRSdcQHngte9EKkcYNc+lasXcOK0NdJCI5sW/2tZmvJgDrFR99yo4aSxKBkaaIMUFoZilE2QyoCVndN9yruX1spMtB250zJNKCOsd0AurLkCuJSrPK7lO/+mqBXAyregtIlfvsjto16pvczRPtnwvV650lKUw=
X-HE-Tag: 1796164766-910030
X-HE-Meta: U2FsdGVkX18DSeuBm6kg5tjq6JyCEk4iakCpg5sMZGIsiej4XRAkOU2u44N08T3jHypMb9qr+qFCKqCtB8oTEwjVNN9SsPX3ug/L2BrB3y2aelLfWpiyj5x2pXC3OUcZnF9Xqsu+BC3KUigsA27H2pASAdXT0F/98Q6mHb73WTxizPPeuIqSKXpWYAF3ZT/7qshQvIlRLZNJL34nIBiTEnf5RPz8FaIc0tbzhz1HtCWaIUq0bzHXTjxTKkf/BnciXCzgzWKy9ZizP/FMwGEPlZAJntBMt+faKrpuSTsVFBCB+wlcC/gYoK+SKIKOx2tuXk0LV7SxkfSxz9QTKmd6TrlnMI5H2rtR

On Tue,  1 Dec 2026 14:29:07 +0000
Lee Jones <lee@kernel.org> wrote:

>  static unsigned int trace_string(struct synth_trace_event *entry,
>  				 struct synth_event *event,
>  				 char *str_val,
>  				 bool is_dynamic,
>  				 unsigned int data_size,
> +				 u16 max_len,
>  				 unsigned int *n_u64)
>  {
>  	unsigned int len = 0;
> @@ -442,14 +453,13 @@ static unsigned int trace_string(struct synth_trace_event *entry,
>  
>  		data->as_dynamic.offset = struct_size(entry, fields, event->n_u64) + data_size;
>  
> -		ret = fetch_store_strlen((unsigned long)str_val);
> -		if (ret <= 0) {
> +		if (!max_len) {

Why not just make this into:

		if (!is_dynamic || !max_len) {

>  			data->as_dynamic.len = 0;
>  			(*n_u64)++;
>  			return 0;
>  		}
>  
> -		data->as_dynamic.len = ret;
> +		data->as_dynamic.len = max_len;
>  
>  		ret = fetch_store_string((unsigned long)str_val, &entry->fields[*n_u64], entry);
>  		if (ret > 0)
> @@ -512,7 +522,8 @@ static unsigned int trace_stack(struct synth_trace_event *entry,
>  
>  static __always_inline int get_field_size(struct synth_event *event,
>  					  u64 *var_ref_vals,
> -					  unsigned int *var_ref_idx)
> +					  unsigned int *var_ref_idx,
> +					  u16 *dyn_lens)
>  {
>  	int fields_size;
>  
> @@ -532,9 +543,8 @@ static __always_inline int get_field_size(struct synth_event *event,
>  			len = *((unsigned long *)str_val) + 1;
>  			len *= sizeof(unsigned long);
>  		} else {
> -			len = fetch_store_strlen((unsigned long)str_val);
> -			if (len <= 0)
> -				continue;
> +			len = synth_str_len(str_val);
> +			dyn_lens[field_pos] = len;
>  		}
>  
>  		fields_size += len;
> @@ -545,7 +555,8 @@ static __always_inline int get_field_size(struct synth_event *event,
>  static __always_inline void write_synth_entry(struct synth_event *event,
>  					      struct synth_trace_event *entry,
>  					      u64 *var_ref_vals,
> -					      unsigned int *var_ref_idx)
> +					      unsigned int *var_ref_idx,
> +					      const u16 *dyn_lens)
>  {
>  	int data_size = 0;
>  	int i, n_u64;
> @@ -556,10 +567,12 @@ static __always_inline void write_synth_entry(struct synth_event *event,
>  		val_idx = var_ref_idx[i];
>  		if (event->fields[i]->is_string) {
>  			char *str_val = (char *)(long)var_ref_vals[val_idx];
> +			bool is_dynamic = event->fields[i]->is_dynamic;
>  
>  			len = trace_string(entry, event, str_val,
> -					   event->fields[i]->is_dynamic,
> -					   data_size, &n_u64);
> +					   is_dynamic, data_size,
> +					   is_dynamic ? dyn_lens[i] : 0,

As you duplicate the above for each instance of trace_string, it would be
better to eliminate the conditional operator and simply have:

			len = trace_string(entry, event, str_val,
					   is_dynamic, data_size, dyn_lens[i],

> +					   &n_u64);
>  			data_size += len; /* only dynamic string increments */
>  		} else if (event->fields[i]->is_stack) {
>  			long *stack = (long *)(long)var_ref_vals[val_idx];
> @@ -600,6 +613,7 @@ static void trace_event_raw_event_synth(void *__data,
>  	struct trace_event_file *trace_file = __data;
>  	struct synth_trace_event *entry;
>  	struct trace_event_buffer fbuffer;
> +	u16 dyn_lens[SYNTH_FIELDS_MAX] = {};
>  	struct trace_buffer *buffer;
>  	struct synth_event *event;
>  	int fields_size;
> @@ -609,7 +623,7 @@ static void trace_event_raw_event_synth(void *__data,
>  	if (trace_trigger_soft_disabled(trace_file))
>  		return;
>  
> -	fields_size = get_field_size(event, var_ref_vals, var_ref_idx);
> +	fields_size = get_field_size(event, var_ref_vals, var_ref_idx, dyn_lens);
>  
>  	/*
>  	 * Avoid ring buffer recursion detection, as this event
> @@ -623,7 +637,7 @@ static void trace_event_raw_event_synth(void *__data,
>  	if (!entry)
>  		return;
>  
> -	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
> +	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, dyn_lens);
>  
>  	trace_event_buffer_commit(&fbuffer);
>  }
> @@ -635,6 +649,7 @@ static void perf_event_raw_event_synth(void *__data,
>  {
>  	struct trace_event_call *call = __data;
>  	struct synth_trace_event *entry;
> +	u16 dyn_lens[SYNTH_FIELDS_MAX] = {};
>  	struct hlist_head *perf_head;
>  	struct synth_event *event;
>  	struct pt_regs *regs;
> @@ -649,7 +664,7 @@ static void perf_event_raw_event_synth(void *__data,
>  	if (!perf_head || hlist_empty(perf_head))
>  		return;
>  
> -	fields_size = get_field_size(event, var_ref_vals, var_ref_idx);
> +	fields_size = get_field_size(event, var_ref_vals, var_ref_idx, dyn_lens);
>  
>  	size = ALIGN(sizeof(*entry) + fields_size, 8);
>  
> @@ -658,7 +673,7 @@ static void perf_event_raw_event_synth(void *__data,
>  	if (unlikely(!entry))
>  		return;
>  
> -	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
> +	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, dyn_lens);
>  
>  	perf_fetch_caller_regs(regs);
>  
> @@ -1834,6 +1849,7 @@ __synth_event_trace_end(struct synth_event_trace_state *trace_state)
>  int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
>  {
>  	unsigned int i, n_u64, len, data_size = 0;
> +	u16 dyn_lens[SYNTH_FIELDS_MAX] = {};
>  	struct synth_event_trace_state state;
>  	va_list args;
>  	int ret;
> @@ -1855,7 +1871,9 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
>  			    state.event->fields[i]->is_dynamic) {
>  				char *str_val = (char *)(long)val;
>  
> -				data_size += strlen(str_val) + 1;
> +				len = synth_str_len(str_val);
> +				dyn_lens[i] = len;
> +				data_size += len;
>  			}
>  		}
>  
> @@ -1881,10 +1899,12 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
>  
>  		if (state.event->fields[i]->is_string) {
>  			char *str_val = (char *)(long)val;
> +			bool is_dynamic = state.event->fields[i]->is_dynamic;
>  
>  			len = trace_string(state.entry, state.event, str_val,
> -					   state.event->fields[i]->is_dynamic,
> -					   data_size, &n_u64);
> +					   is_dynamic, data_size,
> +					   is_dynamic ? dyn_lens[i] : 0,

Because this...

> +					   &n_u64);
>  			data_size += len; /* only dynamic string increments */
>  		} else {
>  			struct synth_field *field = state.event->fields[i];
> @@ -1939,6 +1959,7 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
>  			    unsigned int n_vals)
>  {
>  	unsigned int i, n_u64, field_pos, len, data_size = 0;
> +	u16 dyn_lens[SYNTH_FIELDS_MAX] = {};
>  	struct synth_event_trace_state state;
>  	char *str_val;
>  	int ret;
> @@ -1952,9 +1973,12 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
>  
>  	if (state.event->n_dynamic_fields) {
>  		for (i = 0; i < state.event->n_dynamic_fields; i++) {
> +			if (!state.event->dynamic_fields[i]->is_string)
> +				continue;
>  			field_pos = state.event->dynamic_fields[i]->field_pos;
>  			str_val = (char *)(long)vals[field_pos];
> -			len = strlen(str_val) + 1;
> +			len = synth_str_len(str_val);
> +			dyn_lens[field_pos] = len;
>  			data_size += len;
>  		}
>  	}
> @@ -1973,10 +1997,12 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
>  	for (i = 0, n_u64 = 0; i < state.event->n_fields; i++) {
>  		if (state.event->fields[i]->is_string) {
>  			char *str_val = (char *)(long)vals[i];
> +			bool is_dynamic = state.event->fields[i]->is_dynamic;
>  
>  			len = trace_string(state.entry, state.event, str_val,
> -					   state.event->fields[i]->is_dynamic,
> -					   data_size, &n_u64);
> +					   is_dynamic, data_size,
> +					   is_dynamic ? dyn_lens[i] : 0,

and this, surely are error prone.

-- Steve

> +					   &n_u64);
>  			data_size += len; /* only dynamic string increments */
>  		} else {
>  			struct synth_field *field = state.event->fields[i];

