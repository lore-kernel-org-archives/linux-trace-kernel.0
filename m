Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416332;
	b=BqKTC4Ggjjmwyp+MLqqD0/QixSpOUWMdqHjf5Tz30pdiZqNQEwDe9OkBq0STYV3Z9dIH
	 sQrPsXbLrJQuh27gpM5WeJ2TIScbqv4bqbMObkMrjuDnBTmdtzWZEFnf9jEuW6ILFIdDN
	 9U6SY3xnu+otNOZvjUQ6kyaX2vmnj/k5IMMKMWQ6O7Miv85gUZwlYGtv/r0u5Fj9t3A5z
	 nxy+jA6ZZsYKSQ72eS8h38/GKgrXQxl99Pw/pPQJiSOUvWooD7NfKdmMIvWflao4SkneB
	 VdNKNL+Q7LjN4XTQcrcHCj7v/pANYSnNf2inXPC7wk/eiDuAHWEBsovYAZkpaQVUpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416332;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=rZT/82gCLbJbVHnS0RslPXoTWNQHfW9iA0RVg0gg9wo=;
	b=lB/+76Jio5o6hdopZqvtDoZWjuAgdoZYQ0JNtr1NzWtJljtLQKQZvploakoLirHMga4b
	 KBH7a1de5d8RJftsWHZq6SPiaabWDv7EP6Oo0vLXTvAiawp6oVcIPdqInP7dq3Cb1NhZ2
	 TU559YDb7vR8P0dX7gtBZVMYWDbnheGbV3G1N7w/zTUnSn/iIyyeovxK5jwxgLfwNMygy
	 YS7CLbGAMnQF4bEh8PGLy0NrrxcCAMm0p7gA67gjme3QybIvxjBCNmPbqjEWLoJeF5rxZ
	 xbcGCPkYhIxzf1ansqDgZbCPBKC0vv1I5DP+S8q4AkHxo1i89emh2Pugf/p+lYMrn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="l/mPnhdk";
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D17606A33F
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D17606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=l/mPnhdk
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8824E1405AA;
	Fri,  4 Dec 2026 20:32:09 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id ABC1D2002C;
	Fri,  4 Dec 2026 20:32:07 +0000 (UTC)
Date: Fri, 4 Dec 2026 15:32:06 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dominik Maier <dmnk@google.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, Lee
 Jones <lee@kernel.org>, linux-trace-kernel@vger.kernel.org,
 dmnk+artist@google.com
Subject: Re: [PATCH v3] tracing: Bound synthetic event dynamic string and
 stack stores to reserved size
Message-ID: <20261204153206.6a180c94@gandalf.local.home>
In-Reply-To: <20261203020420.3573008-1-dmnk@google.com>
References: <20261203020420.3573008-1-dmnk@google.com>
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: ABC1D2002C
X-Stat-Signature: 7pggsjhtp6qeutns7sp5y4aqujsewqpp
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+fHJ4tXNtpPsxiJjs+PAmmCKNayQNDO6c=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=rZT/82gCLbJbVHnS0RslPXoTWNQHfW9iA0RVg0gg9wo=; b=l/mPnhdkFhWMj1t0K3SLtZC2+54NkfLFc0TI0kpJurdStxKqjMISd+BnKrkixHqbtdXTgzD6Df66/6vYlRAYGTc0V1bO6ZZBYQ2VnsG7TZX3yY+bytEgbYFRcl0ZLFFj6X9eu3ii7miBZQPkMgfJ2BOGgS8V2oJQhTfADcK/L5g=
X-HE-Tag: 1796416327-153130
X-HE-Meta: U2FsdGVkX1+Yx1TKbGcpKteouehOBM/ga7LsYRK7lgZtK6QyKTRNPK/G4/un9LjtmqgynGqXE891P2KUEhfjDVNPf0P5ZCC/w1JEqT5mA7cogQ4X+765y8HFyc22C6JzF3/ATRgbVSeUbNTW/EDgtARoM0K0hny+1lg003bBslbGm8rXFu7TU+0NiintAdk3PdLDa0MIx+gDelSyni5frregoGwxmNu+YreQlNKbVLszNv0xo/Y1+OWBahHHyuL380vwDm6jUKEYf3xqLvPqwiBSuGY3RBZd3o0IY7OmVMKQDR9IcRZwYDZVLlPGa4HmL+R5FcCjWOFOdaA+Iori5O5I0u3SDJf9HnqDIoY65EkBsFpTYH1PsQ==

On Thu,  3 Dec 2026 02:04:20 +0000
Dominik Maier <dmnk@google.com> wrote:

> Synthetic events measure dynamic string and stack fields before
> reserving ring-buffer space, then copy from unlocked histogram variables
> without re-checking the reserved size.
> 
> If another CPU stores a longer string or deeper stack trace before the
> copy runs, trace_string() and trace_stack() write past the reserved
> entry and corrupt adjacent kernel memory. Truncated or empty dynamic
> fields can also cause out-of-bounds reads when formatting or keying
> events.
> 
> Reserve at least one NUL byte per dynamic string, bound string and stack
> copies to the remaining budget while NUL-terminating every string, and
> guard empty fields and stack depth in readers.
> 
> Fixes: bd82631d7ccd ("tracing: Add support for dynamic strings to synthetic events")
> Fixes: 00cf3d672a9d ("tracing: Allow synthetic events to pass around stacktraces")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dominik Maier <dmnk@google.com>
> ---
> v3:
> - Always NUL-terminate dynamic strings, guard zero-length strings in
>   print_synth_event(), and use "tracing: Bound ..." subject (Steven
>   Rostedt, Sashiko).
> - v2: https://lore.kernel.org/linux-trace-kernel/20261130160412.2637358-1-dmnk@google.com/
> - v1: https://lore.kernel.org/linux-trace-kernel/20261126035553.406453-1-dmnk@google.com/
> 
> Found with an AI-assisted code review tool (ARTIST) and verified in
> QEMU/KVM with KASAN, lockdep, and synth_event_gen_test.
> 
>  kernel/trace/trace_events_hist.c  |  10 ++-
>  kernel/trace/trace_events_synth.c | 141 +++++++++++++++++++++---------
>  kernel/trace/trace_synth.h        |   1 +
>  3 files changed, 109 insertions(+), 43 deletions(-)
> 
> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> index d4702ad..a3a093d 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -251,6 +251,9 @@ static u64 hist_field_dynstring(struct hist_field *hist_field,
>  	int str_loc = str_item & 0xffff;

Please add here:
	int str_len = str_item >> 16;

and use that, so we know what the hell that shift is for.

>  	char *addr = (char *)(event + str_loc);
>  
> +	if (!(str_item >> 16))
> +		return (u64)(unsigned long)"";
> +
>  	return (u64)(unsigned long)addr;
>  }
>  
> @@ -4384,10 +4387,14 @@ static u64 hist_field_stack(struct hist_field *hist_field,
>  			    struct ring_buffer_event *rbe,
>  			    void *event)
>  {
> +	static const unsigned long empty_stack;
>  	u32 str_item = *(u32 *)(event + hist_field->field->offset);
>  	int str_loc = str_item & 0xffff;

Same here.

-- Steve

>  	char *addr = (char *)(event + str_loc);
>  
> +	if ((str_item >> 16) < sizeof(unsigned long))
> +		return (u64)(unsigned long)&empty_stack;
> +
>  	return (u64)(unsigned long)addr;
>  }
