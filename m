Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631115;
	b=QGwDsWPFQ/1XiNL1zxoQThmV0xVvHXCNlub14GyLlfaBJ5aT6hZxUYm9640GxQ1vQrRz
	 MAHefJMQsOpCAh+TEbX6IJUBzjPQRW/7kFQ7TDE+1ImvjjKWdyYQEPjzybcufyTXyQvc9
	 1+YSOVSZWSI9UOWRX7RvTpHANumZQUnXREggZwdCIIAUCjQpAE1To9D9V9K1Qr/KnW9+p
	 wB3MPrgVNdCqCNclgt7jHs0yAOlbeAGF0d3t7GfabefuB4VmcCNG/QFNPm3Au/CLEymE4
	 Q7Ghs2ewfM7XIXYubDeFn13Q7/IWa05N8xNRVs0geyBqh2WnW9e6edIyBjpFM4GoTPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631115;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=G0u7chD7kvKSNAGX/gmgmS0VScwvcbaqCd95tNoLreQ=;
	b=1rYISjg+xNsvbXeJychL6T4CGyb7wG/LaDSxmCwRJSj7BNSI3OzRUjO9v/qGlUsITzmJ
	 +XUlEDZOlECvFfOOHbIhfpauzPPPQfmnqA1lShCgIXjCOASriqXm6VPYedGasjoH5wNT4
	 MGUz4LKXiCBurYJVeIpFkDjczpoPOpidj4FcK6fjM5mhNrVPA93I9eZ495C/Jvo72dgd1
	 F/rSClGMuO2D88bQLZkaCMv2kMaBgp6AF84qjr6x+38QGygP2eJ0TMuLOKNZxt/xef1WJ
	 fAIhwBp8/oLdv08sjj9VPpbGBE2s7znPT88hBvbXQjn3X5gcgDEthb5GsOR5BW3OajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=NX1CjnqK;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D0D606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D0D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=NX1CjnqK
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3DF17A87E1;
	Fri, 18 Dec 2026 21:58:27 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 92B7718;
	Fri, 18 Dec 2026 21:58:25 +0000 (UTC)
Date: Fri, 18 Dec 2026 16:58:24 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Only apply trace_trigger= to the top level
 trace array
Message-ID: <20261218145012.3e4b9396@gandalf.local.home>
In-Reply-To: <20261218164737.3543937-1-sashal@kernel.org>
References: <20261218164737.3543937-1-sashal@kernel.org>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 92B7718
X-Stat-Signature: 4znharkt474igj1hhdq7xw579zxsknj5
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+1bLi6UEmFBEDs/cJT4QlKQ1aqYYA1zpk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=G0u7chD7kvKSNAGX/gmgmS0VScwvcbaqCd95tNoLreQ=; b=NX1CjnqKKzsP1QqZecI2OlNlcpPEwaYELVyQnwvdAZoI9aJgQFRrGGZWZvXNm2hsZquftyrr16ZES0n7L/XDi9Fmu5k+yVSner3swcCecXT/PoJDunMVEsRLmNZ4oScc11FOmX8aTGsnPtAC+9rQCuFpwyi7c/t3lBHwAd6hUnY=
X-HE-Tag: 1797631105-855765
X-HE-Meta: U2FsdGVkX18VPXTEGvN/hUhlqswvjOHSrml+IVQwMLT34a/CXr/mCIj57lOkBAp442a6cjigi8e/POjUegvPF16/slc8acSFgQ0RF0WVuTHPXPGIhA9a3qi1BkdJJagOtSLib6fb+WUdokMsErI4ADCjpyNBm4uGtEFZIPFGQ2Ln6CdoATUBl68Re/FThn36S2l0CJtC/yA3vYd6w93PwAYRO0BAoZ4+yZ16VzMXtSuvrzP2iAj3ho/KXohNpeUfkXKoTwo9yGooljFlYTcI/EPQMSCInz7CNZxg4x6xmlgON3qkrFtb/zRxny/QxBRrL8/OXnaZOUmDQlqBCRYFNl1EQDKl+dNe

On Fri, 18 Dec 2026 11:47:37 -0500
Sasha Levin <sashal@kernel.org> wrote:

> trace_array_get_by_name() holds event_mutex while it creates an instance.
> Before tracefs is up, creation reaches trace_early_triggers(), which takes
> event_mutex again for an event named in trace_trigger=. So a new bootconfig
> ftrace.instance and a matching trace_trigger= entry hang the boot:
> 
>   WARNING: possible recursive locking detected
>   swapper/0/1 is trying to acquire lock:
>   (event_mutex){+.+.}-{4:4}, at: __trace_early_add_events+0x2b2/0x420
>   but task is already holding lock:
>   (event_mutex){+.+.}-{4:4}, at: trace_array_get_by_name+0x2b/0x1c0
> 
> Apply the boot triggers only to the top level trace array. Instances from
> trace_instance= lose them. They got only the command name, as
> trigger_process_regex() splits the string in place: bare triggers worked,
> but "traceoff if <filter>" turned the instance off unconditionally.
> 

This is a bug when using bootconfig to enable instances and triggers but
this will cause a regression for kernel command line creation of instances
and triggers.

> Found with slockdep.
> 
> Fixes: a01fdc897fa5 ("tracing: Add trace_trigger kernel command line option")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Let me look at it more to come up with a real solution.

Thanks,

-- Steve
