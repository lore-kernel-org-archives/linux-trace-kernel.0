Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161462;
	b=mxHKOgq4LWmwBfEQ3q89LpLbklXgls+gt5c3RC3bfdEBDF7OXlqJuM7Mtvs/ZvTYiU3y
	 8qnf4tVmildnYJmVcO025okKxJDo6I2ZwhbyTYJHjIY7eBCLRaGQOayM8ihyrXeeoZlGu
	 E+cuHK6fXDiIMLy8nTwem69wi5OQQCncvni0RYXp0DyDVANCmnQG0uiGTRJGB2HYYAhOg
	 90KyCuh9L72EB7PVdFuoLKTYFfb/E5NcDpc+uhwN9jRytaWuKHkRAK/C/PqObDYL+LXT6
	 1ISOdhYF2e14Qco0td38kBUVSWzG7xvl3LTZ3ZsHWkMes2aJTaO6d+IhqyY9XcS6sMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PeDxJU9gTg09+zawU5wPC6bJONo0LzIMgFF9Te2zC+4=;
	b=O/G/xBLL+Ndx1qW164MUf3iMlS6uG491+zCql+gAxvRZwAb8hdVUdl4zBfoHUPrJdlxB
	 EH2Y6F1LSyzjKv2ulmRDvxkVHkuDZjrFHW+xPM8mry/6IQVHhCIjY+CHETf7Y2A1smhhL
	 iC10eTHJM9iTs9sYNHwxzvnlmTwthRhJxXlLAE5Jp/R5oU++JStk0HknOoaQTmmEu/rCh
	 I6PyZJZRKFe55gBqHx7f/0U9hDGlZdUlrR8nR4jSt+t2OM1ooGJ4cZJ8xts+cXIbmddl/
	 cawRWBXEraTFkvZR8ZEv6Esc7VABgHK2KyGclWfGV2tAntraq6JJbBhWs78h89sibSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQqvZ+O6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4FC606A31A;
	Tue,  1 Dec 2026 21:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQqvZ+O6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23B01F00897;
	Tue,  1 Dec 2026 21:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161462;
	bh=PeDxJU9gTg09+zawU5wPC6bJONo0LzIMgFF9Te2zC+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oQqvZ+O6IewYQchZnVAweeNWthyfnjR4aeTDTA6TKki9snwa16dQGYvf7eo0WIqfy
	 HDddtYtWU19PiWvn6M2SoZZB1HkpXMNNNPaPsoJS2EA/askOVa1JL5O2vRT1Jnv9Sl
	 +nmynd++RO0jdznTDWqYMTXsxo9UphFAwAX1siEfOWRfPLs7LforLbDMMlF5KaX7fG
	 vdWQPZsSxQHLk5BZZBF7rTZMw+P/MF+sCEcP4UIog54tx7KPXR7prmRV9w3ggtH2Cy
	 mmswQZVewokjA7P73LI/7+dL0mS+MdOrJ4kwAI2SyGebiHv4i7jeXak8TalxpegCo9
	 iy23HrT0kiI9g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v21 05/11] x86: hw_breakpoint: Add a kconfig to clarify when a breakpoint fires
Date: Wed, 02 Dec 2026 06:44:19 +0900
Message-ID: <undine-1796161459602827437-e86eb4740b634036@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-243468@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org> <20261130020252.32126-6-mhiramat@kernel.org> <sashiko-outbox-243468@kernel.org>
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

On Tue, 01 Dec 2026 14:21:35 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] tracing/wprobe: commit message omits WPROBE_EVENTS dependency
>   rationale
> --
> 
> commit 91984307300410f59e3d93b2096ceabba8f94e97
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> > x86: hw_breakpoint: Add a kconfig to clarify when a breakpoint fires
> >
> > Add CONFIG_HAVE_POST_BREAKPOINT_HOOK which indicates the hw_breakpoint
> > on that architecture fires after the target memory has been modified.
> > This is currently x86 only behavior.
> >
> > Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> > Reviewed-by: Jinchao Wang <wangjinchao600@gmail.com>
> 
> [Severity: Low]
> This isn't a bug, but the commit message does not mention the
> WPROBE_EVENTS dependency change in kernel/trace/Kconfig or explain why
> WPROBE_EVENTS requires CONFIG_HAVE_POST_BREAKPOINT_HOOK (that watchpoint
> probes read the updated memory value from the breakpoint overflow
> handler).

Yes, let me fix it.

Thanks,

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130020252.32126-1-mhiramat@kernel.org?part=5
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
