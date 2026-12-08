Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738178;
	b=e7QH0qr2Wv3mDIUcYXMN+WFI3pfeUq3DRXVwtz3nKBnGRhIq1QMKzDqXafmgTM9KF/4A
	 Lgf9W4OQzK8kQzGKZuALJHa2zWlkGNT1wb7JU4Y238O+HrAPrNZjTbLmA+qr4Rj/xE9nE
	 QC5bIgnnOw63MFwLEWSsFULvCQVORQckOV9z3HAgL26vBe49t3IWeQCTQngO5QNhS69tF
	 +57EhCEUPc8bQAV4EKmc0/aJQGEmz3iFf05MmzLGcCi1+fUMw7td1MpJQMqgRK4fLYBvd
	 VyRmGUR6ioMq3yQ77yjgW91j+oKZKz2GSs9feSIT79PNfmIiMdi9GPBy+UewjnljJgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738178;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Y07yn0/e0BuRsETavAdNDJeYfwAyDZUeOy7Jqhzep5E=;
	b=OdZbVRk9jNNXIsLrNlAN8EH0VBmQ9q0A4tYeXu5CRufkqCCpA1OkaPl5CmG7TZexoMn9
	 p/GQwUrFgviTu0QSGdY5n8FpwfyZ8Jo68+b5YzLVCkUpZQASBLyYUBodZlCyXKub6xMKG
	 C88afBiZBTIkt1nj5eZdp9JZbEavFvglqI8fCgHSdL5dL/+sNzBHKI4a7L6vQk1ASGvHH
	 xG8zlOMrjbNd1wsJUUyKzPeTjkTQo0EFDyqfya1FfucdG4RmilxL6+dWK2eAWPJ5CCM0y
	 zqYIJcpCBBzYqqCDDMjmt2TJcRGIHX6skRhn8uUA6V07r4VU1xrVvxY9hLVB3CvxIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=V7ZyOAjo;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DD1606A31D;
	Tue,  8 Dec 2026 13:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=V7ZyOAjo
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 546A1160BF9;
	Tue,  8 Dec 2026 13:56:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id AEF4C20028;
	Tue,  8 Dec 2026 13:56:09 +0000 (UTC)
Date: Tue, 8 Dec 2026 08:56:08 -0500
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
Message-ID: <20261208085608.51ea3c7f@gandalf.local.home>
In-Reply-To: <20261207201254.15208-4-mason@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
	<20261207201254.15208-4-mason@kernel.org>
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
X-Rspamd-Queue-Id: AEF4C20028
X-Stat-Signature: 44g1q9mf3gg687iqgp7yh4r9o3yioix6
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/9Y6W2Fd+Oaz3tlVzzPGyBcphYjtFrxM8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Y07yn0/e0BuRsETavAdNDJeYfwAyDZUeOy7Jqhzep5E=; b=V7ZyOAjogm9NC4GxHXVKT/lqpFtHGHfNRsH9OKK68E1uqpZVO/+Q+EOioSyhSEB640BuCZHn8ryKJYu860KJuQwGRR6GzTC6UuNC8++CbmBcA0o0CtvYcZqHHIdPiC/ZBCHTk+MyW1ZLETJZnkKS98bCarzZsax10PFsLlaq1As=
X-HE-Tag: 1796738169-357368
X-HE-Meta: U2FsdGVkX1+udRb1pREaLSEAwX6Rh8GrPrHyyQ/POKdt8L0PQD7CeGCGSxK8fpBufjPR9A5TD0vvgrqJm9DmRiCR6G9EiSSkp3CMTGrkeI2DwBvty04TaSDJJkc8B042a0oHBhYZwRto8487FmkEoySbko8pz+iF8f6+NIx7XoBuaxIInrw3kJDy78D2wObuqQgxH07dvalYASHLrBo5kz6pxngHWuwljGmojIeyJaiUu1sxlSPf4s3XxBBC13LvVnfppjI6YLGEjj6PzPpwD+zKtjvfr4udssqBC3lIAWn6xxQtvkQ0wf5v0dl8YYBmqpwEVvcf3Z0NW3w5JOYNgrt8EBp7KDKW

On Mon, 07 Dec 2026 16:42:27 -0500
"Chris Mason" <mason@kernel.org> wrote:

> --- a/include/linux/trace_events.h
> +++ b/include/linux/trace_events.h
> @@ -431,7 +431,7 @@ static inline bool trace_event_try_get_ref(struct trace_event_call *call)
>  	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
>  		return trace_event_dyn_try_get_ref(call);
>  	else
> -		return try_module_get(call->module);
> +		return !strong_try_module_get(call->module);
>  }
>  
>  sta


Hmm, does this break cached events for modules? There's a feature to enable
events within a module when it gets loaded:

 ~# cd /sys/kernel/tracing
 ~# echo '*:mod:trace-events-sample' > set_event
 ~# cat set_event
*:*:mod:trace_events_sample
 ~# modprobe trace-events-sample
 ~# cat set_event
sample-trace:foo_bar
sample-trace:foo_bar_with_cond
sample-trace:foo_bar_with_fn
sample-trace:foo_with_template_simple
sample-trace:foo_with_template_cond
sample-trace:foo_with_template_fn
sample-trace:foo_with_template_print
sample-trace:foo_rel_loc
sample-trace:foo_timer_fn

I need to add a selftest to test this feature.

-- Steve
