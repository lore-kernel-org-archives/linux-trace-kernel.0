Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398855;
	b=kI9kgkMIFe3qMn7nP4jcoPbaZi1OWssVfAC7dMiWWG4J/lnIqgblBevbHIXNIgRG46zj
	 KrLt6bEvbx/EkI+gesiUId8FaZmsk7E2Zg9HZUZW4kskWopejeWr950jYzEV33Iiw0PjH
	 O3qCY9qVmoi4ZQNopC692NWlfLpmL0UFlohGgj3NcIW8AIIb9nNqtyOWMuvEmtQ1Dx+w1
	 jnw3ffCu0VJnMHSqnxhFJAwjs5DZ6PfX8lNY3TIxA0L0iuOI7kSolQLo5hBX5PAC62ePF
	 0+ofPeixGbHz1LlBkTNlyr2HRlOM+qPoRzi6xNq55e25PcYH6H9b88WpbP43i/QTdUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398855;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=vjNPtYn8u/7tMGB87vubScWfgt/C2DXWSIwJ5V5JnUI=;
	b=IG+befIQ8uGZZO6beldJXMX0Te0s3PO9ZkEXT/8qeN+wbtaIi+u2/Ctm0X0+LARMAEHQ
	 3qwPFAA1l4KAkVDrq7IszKhftmVCR7aAxaY610GflHAVMHAPKEf8dPOzrED5apc955P2h
	 9hrspWlqY0ACY2JV5tRWZWpvYfb41+1q0AZJ6d3i8tosHx2MHZABGeS2QMWQrs9FjIg1S
	 vm4gnKLhelEkPWiVS0dGElrbqIdA720NwHaMnVQCDomECEkWyrhxvksrbZz/EPSxNmRjs
	 ip0HFy73hC7aqDvmbHTUrAzP1V9fRxc/LrAoOZOsvXx4PpKPlqtRl4GbdWD06EJS8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nxy5WbhO;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A225606A322;
	Fri,  4 Dec 2026 15:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A225606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nxy5WbhO
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A0BC51A02E9;
	Fri,  4 Dec 2026 15:40:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id A0FD120015;
	Fri,  4 Dec 2026 15:40:50 +0000 (UTC)
Date: Fri, 4 Dec 2026 10:40:49 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, sashiko-reviews@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3] tracing: compare named histogram expressions
 recursively
Message-ID: <20261204104049.1216a2b7@gandalf.local.home>
In-Reply-To: <179633347054.69950.8886355849048927258@skku.edu>
References: <179633347054.69950.8886355849048927258@skku.edu>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: A0FD120015
X-Stat-Signature: iz9bafjaxyyfj3ci1hi1pr6wyhqmk5rt
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19zQvWyvcMNxElUlJCelA0nDCkWLHw3GYQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=vjNPtYn8u/7tMGB87vubScWfgt/C2DXWSIwJ5V5JnUI=; b=nxy5WbhObNXgHprWciKcJz1GRY/XmfF38Zs2fGS8b2eqbKIrI9FygC5ha9uLt6Sc69d1q6ia1ib5VTWixmzvimXsucBKUkpPkL7OyPGEKjDcnJC6DRQytKelyniCsNs4ZsIqZ/lff/Fx7bwskpU6Kjy3n9foNA5KkF904ntSTlY=
X-HE-Tag: 1796398850-796119
X-HE-Meta: U2FsdGVkX19FzhIfDGh3K+fQrUoJT0ZC61BUFf+DTF8o18+L5mo+dYKx0x6g5FMu3vDzeFJUL+C0k3wsF5m5lwsXAa3vVDrdT3A3oTGiGfhW7muMkbj+5mHnVRvJYCYucrLplsaBrIwGXQDpxUkiKWSVPzQwQA6OThhGN865wgKMJ0C2Bhs2sOSFKLBCZVp0Cx5SR8wB77f3satDaIKA9x2tqVtjEKu3BsTqNFRw6Oc5phvtlljMkSccu/5osEpIRf1KdsDaG/BLUIQnkVZB8pSQQsFVHZNU/dPvFYH85CcEmCvSQfaE9Rm0oaIouwqo1jcbb5tO03OYUUj3RJ0Uo2zYlNTEgkiv

On Fri,  4 Dec 2026 14:07:43 +0900
Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> Named histogram matching checks only the outer hist_field properties.
> Different expressions with compatible wrapper fields can therefore share
> the first trigger expression tree, which can read beyond records of the
> second event.
> 
> Compare the complete operand trees before sharing named histogram data.
> 
> Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v3:
> - Ignore the presentation-only field name when comparing constant fields,
>   as identified by the Sashiko review. A folded constant is printed as a
>   literal and reparsed without a name.
> - Rebase onto trace/for-next.
> 
> v2: https://lore.kernel.org/all/179632407670.3855722.5777623149223641405@skku.edu/
> v1: https://lore.kernel.org/all/179620737571.2194197.15463715908322121429@skku.edu/
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> A reproducer is available on request.

Yes please.

> 
>  kernel/trace/trace_events_hist.c | 66 +++++++++++++++++++++++---------
>  1 file changed, 48 insertions(+), 18 deletions(-)
> 
> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> index d4702ad4e003..67cdf64f06c2 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -6474,6 +6474,52 @@ static bool compatible_field(struct ftrace_event_field *field,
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
> +				  struct hist_field *test_field)

Kernel stack size is a fixed limit and recursive functions must have a
limiting field to make sure it can never exceed the expect call depth.

Add a level field:

static bool compatible_hist_field(struct hist_field *field,
				  struct hist_field *test_field, int level)

> +{
> +	unsigned int i;

How deep do you expect this to go? 2?

	if (level > 2)
		return false;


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
> +		return false;
> +
> +	for (i = 0; i < HIST_FIELD_OPERANDS_MAX; i++) {
> +		if (!field->operands[i] || !test_field->operands[i]) {
> +			if (field->operands[i] != test_field->operands[i])
> +				return false;
> +			continue;
> +		}
> +		if (!compatible_hist_field(field->operands[i],
> +					   test_field->operands[i]))

		if (!compatible_hist_field(field->operands[i],
					   test_field->operands[i], level + 1))


> +			return false;
> +	}
> +
> +	return true;
> +}
> +
>  static bool hist_trigger_match(struct event_trigger_data *data,
>  			       struct event_trigger_data *data_test,
>  			       struct event_trigger_data *named_data,
> @@ -6481,7 +6527,6 @@ static bool hist_trigger_match(struct event_trigger_data *data,
>  {
>  	struct tracing_map_sort_key *sort_key, *sort_key_test;
>  	struct hist_trigger_data *hist_data, *hist_data_test;
> -	struct hist_field *key_field, *key_field_test;
>  	unsigned int i;
>  
>  	if (named_data && (named_data != data_test) &&
> @@ -6506,23 +6551,8 @@ static bool hist_trigger_match(struct event_trigger_data *data,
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
> +					   hist_data_test->fields[i]))

		if (!compatible_hist_field(hist_data->fields[i],
					   hist_data_test->fields[i], 0))

-- Steve

>  			return false;
>  	}
>  

