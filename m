Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750727;
	b=x+B7Lrzk71C8b1oMJPKFbfqhA31/5Xbyyg/TNmDiEZXmDUIIeEzxihP7exdGrQ4/32RR
	 yHnuJiwnAI8kv2+0hHLpDi5vWF1vwYRrqG2ak7P8zvuYVGOaK+rlVn4mKGkNZ/coSgE04
	 IRzzVP2yZ9X1U/fsZhEqQED6MlGVcdkRGraF2FSfO9psvfuk4FCqH1LGetk20X17h2FNi
	 LoNiGhXkNhksd0H2ZV0TeTYn2LgEXPf4o2gIJGVVwT8bLCzAfrNB49n3WMIG6+9w4n6kL
	 VXz87i3JC94TFt0W9Fuend8xfb1HgOojuU7Ayngy9WFhiVuu71OoFDbZhLGXoKQI8pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750727;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Gbr13ykrxuAvf5BfPxA1aPq4cj0YEl4ahQ9cQ4JLSno=;
	b=jUAA+hW2RpF0LudVE00PpbFymKA4hJ82e8/IDnociZa/TqkJmXr2ixRSiGQyriVGurnM
	 VNHlM4jFxLgH+PPwdFa064kGFrSSQ6DVke2K4GxplHDx+OwhmOuwaan8f4EahyiTMztnZ
	 pSJhCJbhANpIcIzf7W+om7Z/MmKVXLINgkEhvVZhHn1IQ1CD3YnsjBpjsdwTWy1DoSahT
	 y5+kP5o2OYhiB9joZGDHW6APeVQlgWioL1Z5f/E+ODBgiG3HzoSj8zSvL4tpIpiSY19Wc
	 Dy6YfHp60umhYB3+bJGTy0ko+ajGGUVMO4zKbfi077zIIhI9EjC9KfO7i2NIvkOFnmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=bI13VMno;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CFE606A31D;
	Tue,  8 Dec 2026 17:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=bI13VMno
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7BA291A018E;
	Tue,  8 Dec 2026 17:25:24 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id A57892000E;
	Tue,  8 Dec 2026 17:25:22 +0000 (UTC)
Date: Tue, 8 Dec 2026 12:25:21 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call
 tracepoints
Message-ID: <20261208122521.4a7b84d2@gandalf.local.home>
In-Reply-To: <20261208110502.166600-1-parri.andrea@gmail.com>
References: <20261204153452.17096-1-parri.andrea@gmail.com>
	<e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com>
	<20261204155131.24670-1-parri.andrea@gmail.com>
	<20261207143031.313818a7@gandalf.local.home>
	<20261208110502.166600-1-parri.andrea@gmail.com>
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
X-Rspamd-Queue-Id: A57892000E
X-Stat-Signature: 8frq3ni59snk5w1o86tdba7zm5ip6y1b
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/MckIiNGXe511txNKMY7LRjp6bNW2/f5Q=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Gbr13ykrxuAvf5BfPxA1aPq4cj0YEl4ahQ9cQ4JLSno=; b=bI13VMnons2JU0oStdGBoG/+3yMrS4pWwLt56AQ/vzxx7S5Hq5jzi3TkH8YDm3niB5wZVzyz9dKebIHzu/Te725UEeqH1pj7RwTXCS7ee/W+MvwJU0HqT1Cqf/U/OCrkgH4MQ224LT3u5oSAx7yzFotltU22rKGErFopDZ/o/nQ=
X-HE-Tag: 1796750722-115121
X-HE-Meta: U2FsdGVkX18aNjM6X7XqrdSotP2Hu2eICuL7Mauih+bNvHtvn61AKHK6w7SCYis0CnhmXKdxVXETG8xyGsa71CivICmGkKpgTEUdKBnM0I2eSOy+AiwGeBbeHXXHntTJgE56LXWe5TpjndCVp3BMfNf1yKdU2qqC0PGqThKB3ptiSwqyR2Jb+uOdWWN50sOtaoiD5LH9F4JgXuH5sdNfPd3LjDhD7lEObi6paDlylXPShLy0asN3FEBQ0TkcfUxEnFBMzQKi0omnbrZYPn9MmCdIhxD8xJ/QALtJ5cHnHK693yJUzqc+tC8fvuMfds9iiX/pLVSmTiFx0Iv3kz0DbI6saqq2u1Vr

On Tue,  8 Dec 2026 12:05:00 +0100
Andrea Parri <parri.andrea@gmail.com> wrote:

> Alternatively, the static call can be kept for a single probe: it stays
> on the iterator until a call_rcu_tasks_trace() callback queues a work
> item that switches it to the probe, unless tp->funcs has changed
> meanwhile.  This is close to Mathieu's suggestion, but nothing waits
> for Tasks Trace under tracepoints_mutex.  I have a version that passes
> the v1 tests; it adds about 70 lines to kernel/tracepoint.c.  Would
> you prefer it over v1?

I won't know until I see it ;-)

-- Steve
