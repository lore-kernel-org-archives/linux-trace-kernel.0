Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370841;
	b=CmWR01+2JqTJkzyPdy0iXtqSPP+J66NFfMb+lbMDWewivBXd65IESjnJgX5kywk5nN1q
	 1DHXwzpCqr++oFwfqPNsj4TO38PtQlGcXV2ED4fvLLWuG7W1Xl8tp+wGQeY9c3FYaRZ6r
	 tbEh0cKIsZ50b3WrD2/M2wvfbBMmnsW53dio5eCcoVMzXsTRK1d9NaMt9XVoNdraPdSvH
	 ylPgGjdAjQ0JzEivgGQH5KYGiaQFNIcS+GNxp++RRMhZmCivRAeU2Ixfl4xf9Jc0PTXo1
	 JZ4THyY71X45TIHFqnJ/zlmcJilCNb0pU6NSa7Yp3IGg/Hdt/4JVAliK3j8fRNYx8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370841;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=86m8vW6ua8fS0Vvz4+23fta4R9/5JiEi+JjnfyLmZTc=;
	b=1NDpjqXcd1cwHPtazcVM0Rv+v8aebtXcsG2QUe87BYbm/k7IJu6JWZVxJQoNvJHiFJCq
	 8QS0jioDIKgIufgm9+CuScz8j2vYH+kp4XZcEFXmSxR4jnKbtAVZvdqkT+Xbnz/+6TCGi
	 mTInP4+fv8Mkj4o27b1gPgJ9TiPnMvgIWo/D3fnxXyo0xX7g0Sq/n5IEbjtiQStGPHcUi
	 /dbgFbqh98WPfekin+LzuaiV+PZhzVo7EFogY19hw0hzTClLLncpv5x0pas0DYcNRqBrD
	 T/1VGcyEUdwfNZ3YyvQN+ood8Q2e+y4xiLYK8jmmdak9xFqzwtje0FhbA2jIfowZp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=yPYOX1UG;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E109E606A31D;
	Tue, 15 Dec 2026 21:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E109E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=yPYOX1UG
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5FF8512080E;
	Tue, 15 Dec 2026 21:40:33 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id 7D7AC20025;
	Tue, 15 Dec 2026 21:40:31 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:40:30 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>,
 "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo
 <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/4] tracing: Roll back soft-mode and trigger-mode
 refs on register failure
Message-ID: <20261215164030.1da3bb1f@gandalf.local.home>
In-Reply-To: <20261206215935.55714-5-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
	<20261206215935.55714-5-mhiramat@kernel.org>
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
X-Rspamd-Queue-Id: 7D7AC20025
X-Stat-Signature: 8zf4q54q749x7sf3qj11khegfyp4fiqh
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+r+H70hap4mIwfN334X7umL2mkzh7Z7Cc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=86m8vW6ua8fS0Vvz4+23fta4R9/5JiEi+JjnfyLmZTc=; b=yPYOX1UG72nYkZINBrTo8Gxeu7B2nnjYAruPDtVJ4wv1RskyDpZY1l7dBk0YE4rGB8ldK5k8tSvCmE3WB0beLO7PrBI6Qsiz2hxeYANjs33TWsT0WDt6Mv8OAdrYeA63ho8FoqO7wAJU42PHtcWFphEtqF8XqtIcHT3E0a6W+pU=
X-HE-Tag: 1797370831-141596
X-HE-Meta: U2FsdGVkX18cISBgwll7IoIuiDuf2GR/LbLS5eq4GydpIfijekyYz8olgIkCCmvO0leLvDZm5N6qx7qJniYdMa4bvt6J5hoSwmWlRnUF0vguAj+qV+XbeCet/e8JVilbQzrFxRevIieH131ZM3IC8wjG5T25BIeWssdvRer0zwxK73Rvq3+ySPh4fmTmqBi94wpuRYYTksonutHwDQVOG0OrIb8r61mMtpUBamQWctDU4VG2JyiL8hahVuixGiOJm07N1sVIFfr2up1yr6cNh7h6bW9dsmMeuyD8FVbMYw/N1wXqd1jcpyhOplVADKdoq6qOuBwMBCM2uQnZYtbydxBm7UQrnoSU

On Mon, 07 Dec 2026 07:30:00 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> --- a/kernel/trace/trace_eprobe.c
> +++ b/kernel/trace/trace_eprobe.c
> @@ -597,7 +597,6 @@ static int enable_eprobe(struct trace_eprobe *ep,
>  		struct event_filter *filter = rcu_access_pointer(trigger->filter);
>  
>  		list_del_rcu(&trigger->list);
> -		trace_event_trigger_enable_disable(file, 0);
>  		tracepoint_synchronize_unregister();
>  		if (filter)
>  			free_event_filter(filter);

This patch should be before patch 2

-- Steve
