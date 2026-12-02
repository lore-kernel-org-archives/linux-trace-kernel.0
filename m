Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201401;
	b=vWD/LGoUq7znKGeWWkZRkiu2JdA/kQS8sCZaI354M+lLE3e7EJDVxX41Cv4cTPesc9JH
	 zWxL/RAAAXGi5n8IJMF0Jsb7bm+zMxgBWz4xh+TUWh7ZQplOpprSYlNOgfBOyjlOnzHcn
	 EzfwvBtN75lyacSqFFHoC41+Zff1NhcD2Mke7VsOgYTH5M7ECf5RVS/7ZS/T1kQc0qebB
	 mGeXgkRE8GQ0nhq4sY6TFBcSqfes3wOb01S28wXv6FbxPOV+wqmDOctfgVB2sEUFgq/dG
	 72yw/P+DjFD+PChlHu3kW0IUsRv8buYyD5j/DyzCYqCZ73w1+7BrFaCtEFrx7KPpiBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201401;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OBb+mok3MIAVIeir7Bh8kEU7lMvkVyzQTMtlqs5XMOI=;
	b=muWuXyxtKAftXlxJvwVHLThNCDCV1V4T3vtAfs93QDS3b5BLUXO0Mhj5yv6yfa+1KmgD
	 Vofuibfav7ykI4xiWSynflV+DGWSxv4SXuOQzspG8fFJFJN5Fn5FcKyA5VHo48Jfx6IDs
	 wLneFI7MXN5wk/2iz3uc9lbhCvI0ku+VQewcXrOX0cneLhazRPKrw0ZbpzxFX1B7qVYQM
	 8P2iQCI8evneY5MgRKUdAmqtIoNdLZn3oOPZU9MhmMIWFqCynt0TExJ8mlsB1yt01D5uS
	 apkNBuMYphD7hS3+tA2K6w6/mPFXFR+Avt0KFV3Y4xFYkxiXrwrDmhr1mVJxkswzwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChOsT7vk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9A3606A68F;
	Wed,  2 Dec 2026 08:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChOsT7vk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7854C1F00899;
	Wed,  2 Dec 2026 08:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201401;
	bh=OBb+mok3MIAVIeir7Bh8kEU7lMvkVyzQTMtlqs5XMOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ChOsT7vkTHUJGXCLmn8liwcMXp3MevsMffluqW+LbvhaLQ4Ip6U80w0PrBb9CIT9H
	 FfwZ3vs04b6tyveXEED5iADG2/d2X0O0W3y/eQqdh5reRpcHQ/aZ81xrXjd2/tkzRM
	 st9eUR+IQgVlEvj9siOXl31l/TTfyhzmzisLh54w76FTAJ3h4L3B/3NVXnAiyQuYA+
	 IATy0+ZhGR/unrCuzAbCsIsLSZJ/FFtVotgiiVYM2L3g2DhmGnuIRygO0/5U63ekKY
	 NVUS9tIrNT34B7cfWE9JlAlxZ/uACZ/Bz9B7mNAVBgi96nns1Ll0TKNAVrtyO2smP6
	 lU2hp2OvoWTWg==
Date: Wed, 2 Dec 2026 08:49:56 +0000
From: Lee Jones <lee@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] tracing/synthetic: Bound dynamic string copy to
 reserved length
Message-ID: <20261202084956.GP90630@joneslee-mac.roam.internal>
References: <20261201142918.1849179-1-lee@kernel.org>
 <20261201142918.1849179-3-lee@kernel.org>
 <20261201173925.1bda8445@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201173925.1bda8445@gandalf.local.home>

On Tue, 01 Dec 2026, Steven Rostedt wrote:

> On Tue,  1 Dec 2026 14:29:07 +0000
> Lee Jones <lee@kernel.org> wrote:
> 
> >  static unsigned int trace_string(struct synth_trace_event *entry,
> >  				 struct synth_event *event,
> >  				 char *str_val,
> >  				 bool is_dynamic,
> >  				 unsigned int data_size,
> > +				 u16 max_len,
> >  				 unsigned int *n_u64)
> >  {
> >  	unsigned int len = 0;
> > @@ -442,14 +453,13 @@ static unsigned int trace_string(struct synth_trace_event *entry,
> >  
> >  		data->as_dynamic.offset = struct_size(entry, fields, event->n_u64) + data_size;
> >  
> > -		ret = fetch_store_strlen((unsigned long)str_val);
> > -		if (ret <= 0) {
> > +		if (!max_len) {
> 
> Why not just make this into:
> 
> 		if (!is_dynamic || !max_len) {

Thanks Steve.

I agree with your review comments and will follow-up shortly.

-- 
Lee Jones
