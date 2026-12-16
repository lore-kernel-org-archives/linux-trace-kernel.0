Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456868;
	b=XugKlcyybUz0BCC/AdAf11vZUGQs3ghvSd+m4TeEUIRPdzW0mCmKLUQDNKBfdQhNTC7j
	 UjBqxQtzDwZdHY2p8CTfnWpglOkGPf4MiReuqKJN65ekrGEXo8YAXD/fdEt3SygVc0ftQ
	 XNLKP11X0PpweBUIkL/jIKfKRgOdOp0QW8ISe+tzh0ze7ps7qzL4CWm4RvCp5V9slOnVb
	 ybJ2U6/G+wk3x1ZR4zQwZz58KgvkjxTV0mByDouzFujucHyq46Sc4BcnaYUf4Gz+zOfqS
	 ReDy+UAJ5THx4/ybSmpYS9ZqqbLJSnKtvYnVekTDG4mbuH6ovR+V6kNF25v90lR1ySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456868;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Q8/G3bL5RVnAu7665cT+Cp+9hNxzX1UvIeOzZJjP11k=;
	b=tShG8xvuZAaMxgED2EurTTuJScnj1bOXXFEgsQGXZwZ/LHPkfBZ0kUKlEcEITHcnha2i
	 cKow/pC5aFXsVfj8v9C5PlG795ks9LawT6IaioVmKqIFswTLKKATYGyyqxEa/b1muTY9u
	 xjqUP7XS3TkP0+dgpKD2USW23JX5MwCkvTDSHqQpWIViGLbrCbpxm9bvy1NKgbo3hLYer
	 l2a6xCDKTCX1tDqBey0ODxQ8OZ4BG3RgVozyKkGGrWzDy51tAjfPwVlhsoPSXwTms6ykK
	 zp/Xatyy0W+H94q8l8K7c3Wk4/VL0WhTCtBb4D9xCZA+9KzJbV+x3/pSG5PmJwT3yRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=0yx5pnNO;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC56606A321;
	Wed, 16 Dec 2026 21:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC56606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=0yx5pnNO
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C6B6C160AC9;
	Wed, 16 Dec 2026 21:34:24 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id BEDDA20018;
	Wed, 16 Dec 2026 21:34:22 +0000 (UTC)
Date: Wed, 16 Dec 2026 16:34:21 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-kernel@vger.kernel.org, kaloz@kernel.org, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-trace-kernel@vger.kernel.org (open list:TRACING)
Subject: Re: [PATCH v2] tracing: Batch evaluation maps by trace system
Message-ID: <20261216163421.2c0d24c8@gandalf.local.home>
In-Reply-To: <20261215002747.4194147-1-f.fainelli@gmail.com>
References: <20261215002747.4194147-1-f.fainelli@gmail.com>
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
X-Rspamd-Queue-Id: BEDDA20018
X-Stat-Signature: yn366i6n9463yso8iw4xdd7kgedhgaa8
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX199bzYv410Q4h7lAGg7JA3qxXHUUbxjlp0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Q8/G3bL5RVnAu7665cT+Cp+9hNxzX1UvIeOzZJjP11k=; b=0yx5pnNOsqrYXRT++RLnedXGzoLtH15q/dDcVdOXxkPQe5ZwKHBNxcRaYAUWloQ8JkwFWY4kOR3OirH9ji701ahS9dKPgofOibQH8m5+MH+o/xXxU2USsAf8mB663KjXjnvoXE2+gHzwM6voYz8lK7d/yS2CYdbx/V5Xp76Wtkc=
X-HE-Tag: 1797456862-385467
X-HE-Meta: U2FsdGVkX19r9lY8I1Sv51cLFfahBSI3SkVB/hjz7JhMit//0MsxHbfn3bFYPnU0c0kjPiLwOCJnaqubP8pBdgU49n5Gh2qx4mEeakR8XMaBhbjpSgeoy4iK4PD3+nIBVkzjEZr6nQNZKR5KqhA5FQ1lRjqMwJORghetCb2ziln80RYM9XgYq6tX5KlMxLhW837HUMBMyLeCJOGBVJPBJrnwlR6mEKlgsEw9sh193cMvbNiVQ2k4+mLuSXxWCaigD3u5QAMT9huypil8mx76dgkwlWLThtVdhv0Y/SL6Dotj9l8NzOLxdTKg9sW96IJXB0uNLKYyBpZZuerIQKokXTirmFficnUZR6nWeV762mM6ELbfCSAhmw==

On Mon, 14 Dec 2026 16:27:47 -0800
Florian Fainelli <f.fainelli@gmail.com> wrote:

> trace_event_update_all() scans an event's print format and sanitizes
> its fields for every matching evaluation map. On a Cobalt Qube2 with
> 1,074 events and 899 maps, this processes nearly 24 MB of format strings
> for 2,194 substitutions. Only one field needs a substitution.
> 
> Pass each contiguous run of maps for the same system to both helpers.
> Parse the print format once per run and check candidate identifiers
> against the maps in order. Sanitize each field once per run and search
> the maps only for symbolic array dimensions. Keep sanitizing fields
> for events without a matching map.
> 
> With event tracing enabled, measure trace_event_update_all() with
> ktime_get_ns() and report the median of three boots per build,
> except for the Qube2 measurement marked below.
> 
> CPU                                    Before     After  Reduction
> BCM4708 2x Cortex-A9 (SR400AC)      110.61 ms  30.00 ms      72.9%
> A20 2x Cortex-A7 (Lamobo R1)       1696.09 ms 225.47 ms      86.7%
> BCM1250 2x SB1 (Sentosa, 32-bit)    126.37 ms  48.97 ms      61.3%
> BCM1250 2x SB1 (Sentosa, 64-bit)    125.36 ms  40.00 ms      68.1%
> JZ4780 XBurst (CI20, UP)           1097.47 ms 210.00 ms      80.9%
> Alchemy Au1500 (MTX-1)             1006.61 ms 414.29 ms      58.8%
> 88F6282 Feroceon (EA4500)           286.47 ms  97.32 ms      66.0%
> 4x Cortex-A72 (Pi 4B, 32-bit)       419.45 ms  86.53 ms      79.4%
> 4x Cortex-A72 (Pi 4B, 64-bit)       331.94 ms  61.30 ms      81.5%
> RM52xx 250 MHz (Qube2, 64-bit) *      1808 ms    452 ms      75.0%

Looks like good numbers.

> 
> * On Qube2, time trace_eval_init() with an explicit worker flush
>   in one boot per build. With normal scheduling, /init started at
>   7.27 s instead of 8.73 s. All 1074 event formats matched.
> 
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> ---
> Changes in v2:
> - Keep the original cursor when eval_replace() fails and skip the
>   offending token instead of abandoning the rest of the batch. This
>   lets later tokens in the same print format be replaced. Thanks to
>   Sashiko for pointing this out.
> 
>  kernel/trace/trace_events.c | 90 +++++++++++++++++++------------------
>  1 file changed, 47 insertions(+), 43 deletions(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 60720d9236a1..d7b865590417 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -3496,11 +3496,11 @@ static char *eval_replace(char *ptr, struct trace_eval_map *map, int len)
>  }
>  
>  static void update_event_printk(struct trace_event_call *call,
> -				struct trace_eval_map *map)
> +				struct trace_eval_map **maps, int nr)
>  {
>  	char *ptr;
>  	int quote = 0;
> -	int len = strlen(map->eval_string);
> +	int i;
>  
>  	for (ptr = call->print_fmt; *ptr; ptr++) {
>  		if (*ptr == '\\') {
> @@ -3531,12 +3531,22 @@ static void update_event_printk(struct trace_event_call *call,
>  			continue;
>  		}
>  		if (isalpha(*ptr) || *ptr == '_') {
> -			if (strncmp(map->eval_string, ptr, len) == 0 &&
> -			    !isalnum(ptr[len]) && ptr[len] != '_') {
> -				ptr = eval_replace(ptr, map, len);
> -				/* enum/sizeof string smaller than value */
> -				if (WARN_ON_ONCE(!ptr))
> -					return;
> +			for (i = 0; i < nr; i++) {
> +				struct trace_eval_map *map = maps[i];
> +				char *next;
> +				int len;
> +

I take it, the below is a shortcut to quickly skip over doing a full string
compare when the first character doesn't match. Would be nice to comment that.

				/* Shortcut to avoid full compare when first character doesn't match */

> +				if (*map->eval_string != *ptr)
> +					continue;

> +				len = strlen(map->eval_string);
> +				if (strncmp(map->eval_string, ptr, len) ||
> +				    isalnum(ptr[len]) || ptr[len] == '_')
> +					continue;
> +				next = eval_replace(ptr, map, len);
> +				/* Skip only the token that is too short. */
> +				if (WARN_ON_ONCE(!next))
> +					goto skip_more;
> +				ptr = next;
>  				/*
>  				 * No need to decrement here, as eval_replace()
>  				 * returns the pointer to the character passed
> @@ -3544,8 +3554,10 @@ static void update_event_printk(struct trace_event_call *call,
>  				 * back to back without something in between.
>  				 * We can skip that something in between.
>  				 */
> -				continue;
> +				break;
>  			}
> +			if (i < nr)
> +				continue;
>  		skip_more:
>  			do {
>  				ptr++;
> @@ -3640,33 +3652,12 @@ static char *sanitize_field_type(const char *type)
>  	return ret;
>  }
>  
> -static char *find_replacable_eval(const char *type, const char *eval_string,
> -				  int len)
> -{
> -	char *ptr;
> -
> -	if (!eval_string)
> -		return NULL;
> -
> -	ptr = strchr(type, '[');
> -	if (!ptr)
> -		return NULL;
> -	ptr++;
> -
> -	if (!isalpha(*ptr) && *ptr != '_')
> -		return NULL;
> -
> -	if (strncmp(eval_string, ptr, len) != 0)
> -		return NULL;
> -
> -	return ptr;
> -}
> -
>  static void update_event_fields(struct trace_event_call *call,
> -				struct trace_eval_map *map)
> +				struct trace_eval_map **maps, int nr)
>  {
>  	struct ftrace_event_field *field;
> -	const char *eval_string = NULL;
> +	struct trace_eval_map *map;
> +	int i;
>  	struct list_head *head;
>  	int len = 0;
>  	char *ptr;
> @@ -3676,19 +3667,24 @@ static void update_event_fields(struct trace_event_call *call,
>  	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
>  		return;
>  
> -	if (map) {
> -		eval_string = map->eval_string;
> -		len = strlen(map->eval_string);
> -	}
> -
>  	head = trace_get_fields(call);
>  	list_for_each_entry(field, head, link) {
>  		str = sanitize_field_type(field->type);
>  		if (!str)
>  			return;
>  
> -		ptr = find_replacable_eval(str, eval_string, len);
> -		if (ptr) {
> +		ptr = strchr(str, '[');
> +		if (ptr && (isalpha(ptr[1]) || ptr[1] == '_')) {
> +			ptr++;
> +			for (i = 0; i < nr; i++) {
> +				map = maps[i];
> +				len = strlen(map->eval_string);
> +				if (!strncmp(map->eval_string, ptr, len))
> +					break;
> +			}
> +			if (i == nr)
> +				goto sanitized;
> +
>  			if (str == field->type) {
>  				str = kstrdup(field->type, GFP_KERNEL);
>  				if (WARN_ON_ONCE(!str))
> @@ -3704,6 +3700,7 @@ static void update_event_fields(struct trace_event_call *call,
>  			}
>  		}
>  
> +sanitized:
>  		if (str == field->type)
>  			continue;
>  		/*
> @@ -3762,14 +3759,21 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
>  					last_i = i;
>  					first = false;
>  				}
> -				update_event_printk(call, map[i]);
> -				update_event_fields(call, map[i]);
> +				/* Keep disjoint runs in their original order. */
> +				{
> +					int start = i;
> +
> +					while (i + 1 < len && map[i + 1]->system == last_system)
> +						i++;
> +					update_event_printk(call, map + start, i - start + 1);
> +					update_event_fields(call, map + start, i - start + 1);
> +				}

Please no anonymous blocks. That is, lose the squiggly brackets. Put the
"int start" at the top of the last block.

-- Steve


>  				updated = true;
>  			}
>  		}
>  		/* If not updated yet, update field for sanitizing. */
>  		if (!updated)
> -			update_event_fields(call, NULL);
> +			update_event_fields(call, NULL, 0);
>  		cond_resched();
>  	}
>  	up_write(&trace_event_sem);

