Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381742;
	b=arkU/bYzn+9xb6/x4g2FAlIs9O3XRLAxcuuVTijDK0eTjWe3iimcIZ7p7fq/GPJMLBrO
	 sRX060KQcleAeYtnwGZa8M91i5JVLcJ6ajV31YZMmAYNAf6RUNnDKsYOvQot/hAP4l5/1
	 hDnrCe57dovsRGwwps52Ac72h7wJAwZGSoaP6ziPjEDlWWyVCCclBaCFUgBlr0CFywh1p
	 K5EFqk2MECOzL8mZbDU1vuhF4/HJ/qdccVG5UyqpNNb9fQRUZw+kNOnU8RxUIalrwa8a8
	 2kX3qNRT6StIM8PxT7kcBLAEGUYZ0sBJ84P1PN7kczqbLqPYsXgWEleDA3cPzYBzyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=f0KHmCMRbXCyKjTaBUi17ihRY+cAS9RQbHf4YSoWiA4=;
	b=2RTaYtdzp9aJSsRkJrg6QYdQfSn88meRNvSSLPLBOGCZpu0LFTZC76fAviuj+Vund6g1
	 wqxVRhjIkGY9BB3SFEM6+VnNlKSwIyaOUmwC/oNwl2jhll8gv0EaTX/uXDLCjW/MvAWZz
	 JA2WnpJwuhurPPh3nJWkCsb3rkKS6f7n/sK2og0XTbdDu176GZJ/WNvOue48A1r0nNrTV
	 VOHMPNH6qA5isGSCMH85GAeqdMg0sw+WdTUDAobypEJSxP0WWE1/MUgKolt8WlV70G89d
	 solAo3Qz2WwQ+gPyrsz/Inw0MjS5l85R3ih3tsXBUqffCoC1kiDfPMBuBio7DZyS5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BacS/00g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CBB606A31D;
	Wed, 16 Dec 2026 00:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BacS/00g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAB1A1F00936;
	Wed, 16 Dec 2026 00:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381742;
	bh=f0KHmCMRbXCyKjTaBUi17ihRY+cAS9RQbHf4YSoWiA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BacS/00gUfJ0RcBP8RfEmqUPNfGWceVaa0E4Pc8cy1yhR3ge40MewRm0dJ2e5FFqO
	 FOPzLqNCZmLqhs6f3XdVlrfyuwZkzto1R4x1Z2SyDDCx+tnNanzqGoTNHJQbTstc3v
	 3BX+Ga0MjmWCrMxriV0hfEYHPyVoN84NNlIHu8hwLunfvDRQqItGJsiwVnerj0ZQsA
	 NQ4DCnjNahq7JzHTwsV6Im7Gu/TLfUO6UzmxghNrD5hIQD9RS09Kqh3kYBR2BULiy9
	 EB+7KXzNhvfBtetzakdek0/j5poh5BCkeupkBRq8dKSYZjh/QD5RS/esYC0yUJmrhe
	 pCaLSn+X22UJw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()
Date: Wed, 16 Dec 2026 09:42:19 +0900
Message-ID: <undine-1797381739220580780-3d46ec509d443efe@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261215163431.1106d876@gandalf.local.home>
References: <20261206215935.55714-1-mhiramat@kernel.org> <20261206215935.55714-3-mhiramat@kernel.org> <20261215163431.1106d876@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 16:34:31 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> > +	ret = trace_event_trigger_enable_disable(file, 1);
> > +	if (ret < 0) {
> > +		struct event_filter *filter = rcu_access_pointer(trigger->filter);
> > +
> > +		list_del_rcu(&trigger->list);
> > +		trace_event_trigger_enable_disable(file, 0);
> 
> This just looks wrong. If the trace_event_trigger_enable_disable() failed,
> it shouldn't expect its caller to undo it. Seems that
> trace_event_trigger_enabled_disable() needs to be fixed to clean up on
> error.

Agreed.

> > +		tracepoint_synchronize_unregister();
> > +		if (filter)
> > +			free_event_filter(filter);
> > +		kfree(trigger->private_data);
> > +		kfree(trigger);
> 
> The above is the same code in disable_eprobe(). I'm not sure if you used an
> AI agent or not as AI loves to duplicate code :-p, but I rather make this
> into a helper function that both use.

Good catch! OK, I will factor out the shared eprobe trigger cleanup into a
common helper function used by both enable_eprobe() and disable_eprobe().

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

