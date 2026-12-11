Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027311;
	b=nq9cUFYOiQeREWXkyXL8yiMwp/kKuRr+DvamyRRxnOe9RN9fhNTpgigAbDJZQUy+aEPt
	 VDty5h0GiQMJPGHPVReNiEPnHBCzpDNln7apVkc4WEv47toBLCPKQL9rJX/9oj7RcDpcT
	 rE5ml0MdgUb8qMFQe8PqETUpD9ErF53MAovJ+Irxd2Qf8gY5pOtocBXoY41rKdlfNd3Xn
	 FbTtZjoB/DdnYCz8lVgKWpaYcYU5jidr4mmtbREZFPXDm+RqEMaZObFvp7WJdtuslP5b6
	 ctq83moGPkEru1IxVUE7hGQE+v0Yc0g79ksZ5K8Mqtvnl3VgOz8zqXvhVRA2qQa4MCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027311;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=1p/HkQQxKppsug9IU+ctdAGA/bxzdkT/ZkVgUV8yfac=;
	b=idNXxPdQvJhOt5/FlgmuGZh0WqWjU+txAYs0FLVzkLsR1wq4JtS7StGv2IfLFN8V3n4E
	 GCZF9c01G8Onb6NDXIVgKvyThWBmaVGQtB2cQDfvB+LjXDm9Xt+N8dd8BQI5JZjGn52+i
	 8sAqxSJfaaDTJFdznz2UhG7Jtv/BExawcxRECeWf9yqqD9RL6T/PnOrR+FtYzsHQnaQCm
	 FKSRO6mICYxKDmSPVGbFklp9j9f9JTG/uD2U+uWm3l36d8F6R8LCNLW7K156aBiuFaxts
	 zSA9SoBWuV/WxRRCbA9NOfQDK7AQpKa4kdtpTHY4p2eu9BM16hl22jCawvWhUoJCyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=qBl0lRuo;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29DC606A327;
	Fri, 11 Dec 2026 22:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=qBl0lRuo
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4151AC0B8C;
	Fri, 11 Dec 2026 22:15:08 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id F07442000E;
	Fri, 11 Dec 2026 22:15:05 +0000 (UTC)
Date: Fri, 11 Dec 2026 17:15:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Fengguang Wu <fengguang.wu@intel.com>,
 Tom Zanussi <tom.zanussi@linux.intel.com>, Tom Zanussi
 <zanussi@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4] tracing: compare named histogram expressions
 recursively
Message-ID: <20261211171504.3b8aa53f@gandalf.local.home>
In-Reply-To: <179654229702.483753.11725242665592417659@skku.edu>
References: <179654229702.483753.11725242665592417659@skku.edu>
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: F07442000E
X-Stat-Signature: ora5sbqpuzwgjud6xc9ezgf3yqjm334f
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18iZTVlMCEgIPtzAyxwIkRR5Ol7QLmhDdQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=1p/HkQQxKppsug9IU+ctdAGA/bxzdkT/ZkVgUV8yfac=; b=qBl0lRuoRsQd2fkCLstvDJXtt88fHqAoR9LTkKNXl5zKN8OwFU81VQafrOeaY0dFiGm7m8Z1NBQY6FIhFonXII5V6d4P1GEQKrn06NpPEiAnu9AK6fE0IatvJdUSse1Kpokh8oH1/Xg0hUFaWcT19LZUDm9pS4i8GPr1Hbmo6Ys=
X-HE-Tag: 1797027305-288222
X-HE-Meta: U2FsdGVkX19NLi7Lt0E7mntwqy/Pxh8wiDrgfAj1mqiQWd5m+k0FpK/qk3kBb7D4gA6/HfWqCTkoyrNPX3Mxbl8juf+qlmoNMiD6wisIhafcWdxo26eANBjTtCYMGPb89JdcZIx9I3xkcNcTSDH6ts6Uify6sMKfjNRf3Fume3acFSRe528a9a8DIlY0Fxz2fUS3ZFswHB1d4WUgo7c4ebojO0TMrkoD2tSQjzW3Bv52Ym5ACQfR0JEsl5YGsAeZlbr6+ssQKq/MQI+w7fXQoKUhJbYNhCrTUXXiRACVVYo9BSaMPrm7FIqywLPs//Z3

On Sun,  6 Dec 2026 17:07:19 +0900
Kyuwon Cho <kyuwon.cho@skku.edu> wrote:


  tracing: Compare named histogram expressions recursively

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> index d4702ad4e003..94928d8f4919 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -92,6 +92,7 @@ typedef u64 (*hist_field_fn_t) (struct hist_field *field,
>  				void *event);
>  
>  #define HIST_FIELD_OPERANDS_MAX	2
> +#define HIST_FIELD_DEPTH_MAX	4
>  #define HIST_FIELDS_MAX		(TRACING_MAP_FIELDS_MAX + TRACING_MAP_VARS_MAX)
>  #define HIST_ACTIONS_MAX	8
>  #define HIST_DIV_SHIFT		20  /* For optimizing division by constants */
> @@ -6474,6 +6475,57 @@ static bool compatible_field(struct ftrace_event_field *field,
>  	return true;
>  }
>  
> +static bool compatible_optional_string(const char *str, const char *test_str)
> +{
> +	if (!str || !test_str)
> +		return str == test_str;
> +
> +	return strcmp(str, test_str) == 0;
> +}
> +
> +static bool compatible_hist_field(struct hist_field *field,
> +				  struct hist_field *test_field,
> +				  unsigned int level)
> +{
> +	unsigned int i;
> +
> +	/* Three parsed subexpressions plus one modifier or alias wrapper. */
> +	if (level > HIST_FIELD_DEPTH_MAX)
> +		return false;
> +
> +	if (field->flags != test_field->flags ||
> +	    field->fn_num != test_field->fn_num ||
> +	    !compatible_field(field->field, test_field->field) ||
> +	    field->offset != test_field->offset ||
> +	    field->size != test_field->size ||
> +	    field->is_signed != test_field->is_signed ||
> +	    field->buckets != test_field->buckets ||
> +	    field->operator != test_field->operator ||
> +	    field->constant != test_field->constant ||
> +	    !compatible_optional_string(field->type, test_field->type) ||
> +	    (!(field->flags & HIST_FIELD_FL_CONST) &&
> +	     !compatible_optional_string(field->name, test_field->name)) ||
> +	    !compatible_optional_string(field->var.name,
> +					test_field->var.name) ||
> +	    !compatible_optional_string(field->system, test_field->system) ||
> +	    !compatible_optional_string(field->event_name,
> +					test_field->event_name))

There seems to be a lot more conditionals here than what was deleted. Never
change something in a move. Always make it two patches. If you need to add
more conditionals here, add that first as a separate patch. Then have the
second patch do the move. This way humans can know what changed.

In a move, the deleted part should be almost a 1 to 1 comparison with the
added part (with the exception of changes needed for the move itself).

-- Steve


> +		return false;
> +
> +	for (i = 0; i < HIST_FIELD_OPERANDS_MAX; i++) {
> +		if (!field->operands[i] || !test_field->operands[i]) {
> +			if (field->operands[i] != test_field->operands[i])
> +				return false;
> +			continue;
> +		}
> +		if (!compatible_hist_field(field->operands[i],
> +					   test_field->operands[i], level + 1))
> +			return false;
> +	}
> +
> +	return true;
> +}
> +
>  static bool hist_trigger_match(struct event_trigger_data *data,
>  			       struct event_trigger_data *data_test,
>  			       struct event_trigger_data *named_data,
> @@ -6481,7 +6533,6 @@ static bool hist_trigger_match(struct event_trigger_data *data,
>  {
>  	struct tracing_map_sort_key *sort_key, *sort_key_test;
>  	struct hist_trigger_data *hist_data, *hist_data_test;
> -	struct hist_field *key_field, *key_field_test;
>  	unsigned int i;
>  
>  	if (named_data && (named_data != data_test) &&
> @@ -6506,23 +6557,8 @@ static bool hist_trigger_match(struct event_trigger_data *data,
>  	}
>  
>  	for_each_hist_field(i, hist_data) {
> -		key_field = hist_data->fields[i];
> -		key_field_test = hist_data_test->fields[i];
> -
> -		if (key_field->flags != key_field_test->flags)
> -			return false;
> -		if (!compatible_field(key_field->field, key_field_test->field))
> -			return false;
> -		if (key_field->offset != key_field_test->offset)
> -			return false;
> -		if (key_field->size != key_field_test->size)
> -			return false;
> -		if (key_field->is_signed != key_field_test->is_signed)
> -			return false;
> -		if (!!key_field->var.name != !!key_field_test->var.name)
> -			return false;
> -		if (key_field->var.name &&
> -		    strcmp(key_field->var.name, key_field_test->var.name) != 0)
> +		if (!compatible_hist_field(hist_data->fields[i],
> +					   hist_data_test->fields[i], 0))
>  			return false;
>  	}
>  

