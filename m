Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308582;
	b=PYVn/BarE1GHgYd5FhpfBv2/d02sEmOjiiGtTBLPkoBe8Prim3g45ZEUOMM81sjukPD1
	 gGbcukPpxfaO4Xkr5pX9fchWUE+wuoB1t/9iBF3uSoGn/b5obpLnoIzufOuVOI8osiR0c
	 YNQJa7raphB4n96WifQ0eQxnCULxVioj1xDbbmpHTy3LUvi5c+Nto0o/VCBfm/oBnxmsm
	 GVf429bOFshVq3+WyXDAWpL/l9nceH3wjvIgNAVhZu9lBMqX6cd/khKQZQuJ22+eREXL8
	 bkaNWfjIPGScuJ5YcjTR4rBpJXZN2OeOrDphdmfA1GJ1ZJTlQ6BhpKVDOjX8m4tB4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qsrMbBC+1te8ScuH3n7GiyC+61zvmhcQSmlrzmkWkME=;
	b=4YYNvxt5BsxDOODx/IyEwDLwK+oT6fbfPM3v6/oDmeWFGRsId7zATdtWs4B8NkuL2+Ub
	 7nhOnBkvXF9VVdePDt58BsEYcQsCEJYaPAbFhopHHVsnfZXyp3KpH2lqTBQriR5rP5pRy
	 WMyIh16mXxQWN1jO96DCxjIZnN+vCwJ+9sjW64uS46Ztn70J0Zl0TlLV4e0tq1Aeh7UGj
	 znjxOIUwXQIhSQzUaOGxEH4+bJ2uCEDCdQPGE3l6RPvgql4PAr5B9BsP437axD69aQEM+
	 8kCbAY9eH/JlYw/m3nViyaZ2k41c8FoaugA0zyqgFzqMdUZU8/5bW3jY/ubWXbriDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyA86UEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EB1606A322;
	Thu,  3 Dec 2026 14:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyA86UEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806A61F000C1;
	Thu,  3 Dec 2026 14:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308582;
	bh=qsrMbBC+1te8ScuH3n7GiyC+61zvmhcQSmlrzmkWkME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VyA86UEm1czyK/HCDkarkMBaJs0JMroFRQjXMXtebDRUKSGnQPnUECtOiQJ8lFWr9
	 6M+a2/q3qB7SGSR6tceZJbgs9gfRL5w0USKC6tdhNXIpioQSBmPxGZ6AAegn91EBov
	 tDQStIwtyiIuof3EFX7Ppa5EGKYKhx17O3H7XneZNDNfQnqJQXUSAl4phyynbCBz4K
	 yao9/duzKHW4znnlqSQC36ryQAYXPOtXUqFnToQ3CnanbYYrbzoGXW8DUptqBAskEk
	 JKZhtRzmKWgx+2maN4+xhe3DePuaR5yQb+XJFbZnAjCFB5LZvIsufcGPVMy+REKlhY
	 ZTRnjzQp35Fcw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, "Antoine Tenart" <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and event file removal
Date: Thu, 03 Dec 2026 23:36:19 +0900
Message-ID: <undine-1796308579583228907-e62aa3015b202709@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261203081157.4150cbf3@gandalf.local.home>
References: <20261202162333.168965-1-atenart@kernel.org> <sashiko-outbox-246248@kernel.org> <20261202134534.45108fef@gandalf.local.home> <undine-1796263434843269538-24408f00819fcaf0@undined.local> <20261203081157.4150cbf3@gandalf.local.home>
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

On Thu, 3 Dec 2026 08:11:57 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Thu, 03 Dec 2026 11:03:54 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > Yes, we need to solve this. Hmm, to solve this issue we can take 
> > guard(srcu_fast_notrace)(&tracepoint_srcu) in all probe event handlers?
> 
> I'm actually looking at removing tracepoint_srcu and using
> guard(rcu_tasks_trace)() everywhere. It looks like that is basically the
> equivalent to tracepoint_srcu.

Hmm, but it seems `guard(rcu_tasks_trace)()` can kick a lockdep and may be
fragile to NMI. Isn't it better to use (unify to) 
`guard(srcu_fast_notrace)(&tracepoint_srcu)` or introduce an new
`guard(rcu_tasks_trace_notrace)()` which based on local variable (T)
and avoid calling lockdep?

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
