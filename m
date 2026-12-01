Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158863;
	b=TbBf0DGZLnLnleclBfTtabiZVvD7vRFF00tdJZjIk3cRWwC862/xNJZHNVy5s6LIFsTD
	 QzgdQpEcb3CZaMXM5Sy4IyXudN6l/Vf2uC6F10XV0uZv6e5sHV8yUnu23+SYMNshFLYgi
	 1D3JDQ/KtWdM96LPW6bPSCmihvBMVmAli+ihV/iIPSk/RnqlNHIOUvSafi5Avzc3ddpmN
	 pCyHZ2Zg6bC2IJWKQ0m98EX7uUkRRKJPrTDzDAK2qcl2+wPpA5D7QbO2hYbaW+s6SXkTg
	 nm1HvsJ6myHQQQP3Hxrl3mbTm1rpC4P3rc8MYPI8HgLtmXj0K/CGUh/uMw1JrETpxKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158863;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=TEgrmBIBukp85E7FLspWn/ohRf3jQeJ+/iVOCkszmNU=;
	b=z3RnBXRjm1VohXHwl4+h+ot/f6+G7if09WN0zf5VolU6iaWW1Th/BGlY3yziu/LHpduW
	 HobO9QUmSEDR4jLMAUAKC3M1KNu4KNnL4pE6jl7RJOgkdfA+QygBAoncR2dVrDQFW1UO0
	 s70WXrJyiC+a2lMOgy23Xh1tgEA5MRlZoOKq9v2Gq3F+r85eCdT2PaH13ylYVIJwIBGra
	 B4wDSsGJ3qDF7jEnyzyeLfw/Y366ECm2irCCEHGX5e8doFqa0x9doDnCrv23fQ6nXdB7z
	 wYRzGxM20GnrQkOMvcz7ZMKRoDPkrwnV0DrDtNr/VIUphhIDAuCx2LYYwilCpM3AXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=OO+P10Cx;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38803606A31A;
	Tue,  1 Dec 2026 21:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38803606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=OO+P10Cx
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B813EC10F0;
	Tue,  1 Dec 2026 21:00:54 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id A0E7F8000F;
	Tue,  1 Dec 2026 21:00:52 +0000 (UTC)
Date: Tue, 1 Dec 2026 16:00:51 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Carlier <devnexen@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tracing: Fix trace_event_file leak on read-only
 instances
Message-ID: <20261201160051.1989a5a4@gandalf.local.home>
In-Reply-To: <20261126214544.1202386-1-devnexen@gmail.com>
References: <20261126214544.1202386-1-devnexen@gmail.com>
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
X-Rspamd-Queue-Id: A0E7F8000F
X-Stat-Signature: mp3x5criyijuj7pjuqxxfdjgqxahuaet
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18F9Bdu89LtqBn29g405/KvMJUA+D6yyLk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=TEgrmBIBukp85E7FLspWn/ohRf3jQeJ+/iVOCkszmNU=; b=OO+P10Cx3BMRWOE1Fncz1JRIrgbuMomIeKlrCSwl9g9d0CzCmJxbAZIxcvLkmGeiT6o6yL4vC8T4HQSGxPqvXEDdkpbtLmXjrNllsaNSlMTBUSP6QVyaodfl7FLlVLXlatQyAS6+g3wqnl3+Wq4VtyHf2h5CvMSD2n74t0J/1AY=
X-HE-Tag: 1796158852-775220
X-HE-Meta: U2FsdGVkX1+PDKoHmBK+mQEfDLdzaL7u72oBwrSFN9jVFkJq3IELpIs4Uv9Mvyfu/FSGr8XYGiO27xNfo9QZpKPpzwyOPrMayYmxxOxHkfT4+GsiNZKPOAjXL1hIOgoraifWyIrDP2Dwfc1lFPyQtvDhKMZ9I4XNqNGpoYuL59nUsybqcnGj82aC+FEbAIFqJNGrlolSYSFCK6hUEeklD7Ly3OBChlD4CKrfNoyEDA9SRseLR0Ko31NYE06LNMiRHM6fXu1HkwoP70AL3h+SBaLi0fjWDzDb8I28QSTQDoaqchCBmeU63Xp/8XJrDnDRHTPDINAI1j5RsxNDR/1ATTaLyUUDQswUwwNfht9Pk+uS4TgPBMOHHg==

On Thu, 26 Nov 2026 21:45:44 +0000
David Carlier <devnexen@gmail.com> wrote:

> event_create_dir() takes a reference on the trace_event_file that is
> dropped by the release callback of the "enable" eventfs entry. A
> read-only (backup) instance only registers the first
> NR_RO_EVENT_ENTRIES entries, so release_ei() never reaches that
> callback and every trace_event_file of the instance is leaked when it
> is removed.
> 
> Move the release callback to the "format" entry, which all instances
> have.
> 
> Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
> Cc: stable@vger.kernel.org # 7.1+
> Signed-off-by: David Carlier <devnexen@gmail.com>
> ---
>  kernel/trace/trace_events.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 7f89160aeff3..b3f63b1f86e0 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -3276,7 +3276,7 @@ static int event_callback(const char *name, umode_t *mode, void **data,
>  	return 0;
>  }
>  
> -/* The file is incremented on creation and freeing the enable file decrements it */
> +/* The file is incremented on creation and freeing the event directory decrements it */
>  static void event_release(const char *name, void *data)
>  {
>  	struct trace_event_file *file = data;
> @@ -3298,6 +3298,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
>  		{
>  			.name		= "format",
>  			.callback	= event_callback,
> +			.release	= event_release,
>  		},
>  #ifdef CONFIG_PERF_EVENTS
>  		{
> @@ -3317,7 +3318,6 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
>  		{
>  			.name		= "enable",
>  			.callback	= event_callback,
> -			.release	= event_release,
>  		},
>  		{
>  			.name		= "filter",
> @@ -3380,7 +3380,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
>  
>  	file->ei = ei;
>  
> -	/* Gets decremented on freeing of the "enable" file */
> +	/* Gets decremented by event_release() when the ei is freed */

The above should replace "enable" with "filter" because that's what you
did. You just removed the comment that says what actually releases this
descriptor.

-- Steve




>  	event_file_get(file);
>  
>  	return 0;

