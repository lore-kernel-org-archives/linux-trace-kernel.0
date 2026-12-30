Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636213;
	b=Hgec/4KX825NmZbo/WH5G6sUjCiUT3rRlPfCDPl7v+jCcIEBVa7ncM7Tmw/WqW92n8ZF
	 SaS0ymZjPPz5nVcO+MllcxgzlwK2+OAWe5zVZBmmHQO6DsjWTqLv+qnlocel1KCV5aCXT
	 d/7YCJaiqYlIixkVbge7+uE3nrgjP6ga6bow22/N146Cue2t6UFgy4j/QgMjkfCR0b5uA
	 NQ7twfTWW/9oouwJYBi5v37/mHGHgesNDBandKR7dm/7XJ7H4lgxc89SRdOiScnUiL2qO
	 M61evpYsX3l8pPO5lN0tmfLNVJfQTFA+2bPr3T13OSCyJybBJaSsN6pFCTMOegysyuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NZgRK4AXWbVCfdvaxGkHgnbTIx5A5lXs4a2FshK+5CY=;
	b=hTbhrk0S7qCH2U95YHsGcfbnrWGyxxJvgSzCAEmGpQMH2zsVP0yhyat+S/rZ37BKzqWw
	 1eyVh/G9vskTRnuiftQAejO8+umpEwJ7u2MUF6uEbjHZ0Q1tqfRbtVj9JzWEDR11wb66m
	 HxktWWKlpEhpvGUYJOT7WhoWoYuB8yxjWVWdYlh3fUU1GOA8ccaJG1tb87lFUv4HZfor1
	 56kWEaw9AsqAiUP2UnAUk4M+3Lc8LOkjbHcUy25fPJaCVZd7z+QIONWyF3Q8N4vjjqVbp
	 VkQhsGjjvLyaYguhuEL2F/AyaSgv9fgLKLpz1eiK8+MEaplGXUNwnSQDsrZyYVkEW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7cjifKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCA1606A31F;
	Wed, 30 Dec 2026 13:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7cjifKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B391F000D9;
	Wed, 30 Dec 2026 13:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636212;
	bh=NZgRK4AXWbVCfdvaxGkHgnbTIx5A5lXs4a2FshK+5CY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d7cjifKYE15B80TmyctjUCHok2mJ8k7IofBT6P8uvNbrNfqKiWxle3UvtYr74N8jT
	 tZXh409zOQ82ZK0LhXnqxq1UvJ1k6L9XUOaQP0n+A7/Rk0TnHAk1qIBSN7TelFamy7
	 hRYaq9p6G7AJG7zOiOL2Ws2q6ujXTapZvJGV8I4cmojgl28J3gQIpDCK7EyU3cIFxg
	 IiQfhfJqz9y7/JWKF6DyJRNArtE5BaNYDKbpQgTvGJ3TCM+DTXFBNhrNYcytA9He33
	 ooQ3TK4UV+9KX78ktUEoBdhESoqjUvOHURTRfD7tzvlh8Ou9qxaaX7wb6mRKPTESgx
	 vFMhds3n6exsg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 06/26] fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
Date: Wed, 30 Dec 2026 22:10:10 +0900
Message-ID: <undine-1798636210588225285-81364ea31f2980da@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291887@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-7-mhiramat@kernel.org> <sashiko-outbox-291887@kernel.org>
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

On Tue, 29 Dec 2026 17:08:22 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] fprobe: Fixes tag cites function-graph rewrite instead of
>   ab51e15d535e
> --
> 
> commit 606cec2cf5ff3a8863fa39fd568ed4220fd84e3a
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> > fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler
> >
> > FPROBE_FL_KPROBE_SHARED protects callbacks shared with kprobes against
> > recursive invocation across normal and interrupt contexts using
> > kprobe_running() and kprobe_busy_begin()/end(). However, fprobe_return()
> > invoked fp->exit_handler() directly without checking
> > FPROBE_FL_KPROBE_SHARED, allowing a kprobe and the exit handler to nest
> > across interrupt context or if another kprobe became active before return.
> >
> > Introduce __fprobe_kprobe_exit_handler() to check kprobe_running() and
> > wrap fp->exit_handler() in kprobe_busy_begin()/kprobe_busy_end(), and
> > call it from fprobe_return() when FPROBE_FL_KPROBE_SHARED is set.
> >
> > Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> [Severity: Low]
> Should the Fixes: tag point to ab51e15d535e ("fprobe: Introduce
> FPROBE_FL_KPROBE_SHARED flag for fprobe") instead of 4346ba160409 ("fprobe:
> Rewrite fprobe on function-graph tracer")?
> 
> That commit only applied FPROBE_FL_KPROBE_SHARED to the entry handler,
> leaving fprobe_exit_handler() calling fp->exit_handler() directly, and the
> rewrite carried that omission over into fprobe_return().  With Cc: stable,
> older stable kernels using rethook-based fprobe would look unaffected:
> 
>   Fixes: ab51e15d535e ("fprobe: Introduce FPROBE_FL_KPROBE_SHARED flag for fprobe")

Indeed. Let me update the tag.

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
