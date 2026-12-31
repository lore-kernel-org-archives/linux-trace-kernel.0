Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696635;
	b=omJ+9ISl2o9DGvvxgohCJOD0eMfa2ZbPwh4f6eJeQXHP0js394uLgQS1iIBd9EgINzuA
	 sa9//J0Go0UgomLvJzsklHF1lko5tZMSlbkLn1d7NpgKNor+Cb4iUJSXcOzxUtm9bl1MY
	 0z5P1jq2cJ1g8IOF3bHRxWtKLvF5m5SegObnM0S8ORmhdW6Hdm2q9Tr6ltRTcstggYGK1
	 ijhg1d4354q+rzpOc4klBgVwim2dpuwNymwh+J0fPNdis8MJDxtktYy5+LLLxn9jqwONZ
	 Lybn/WS0P6nZ7lK1l0ELkQD52RTC05j4DJYdxwpgD/1wg0VzinRonQI2w/nLYNdNYjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BOAwq4xPx0NBPal9/sJPcMPSou7rJWgDeD0RB8i+sKo=;
	b=lSE/3oh/WVftX9vytjsEs9OykTZPSegIaIRnOMtUWj3R163JTwT0hyfBvP+ris2ruY98
	 v1i2A+ynyI8KTZlHtD22Pt1uxUa5Bh/6S13EiUBL+4fX9hwDge+9sssDuB6fI7wFzPL02
	 XRgWVQ5HSVrnMmkPWJttcwYhJ6qBZiymad2AQqA6tW3lljaRpUSaCxlOVdIyzcvYaXFOC
	 D1bwWd1KMWQRH8spZBA4DwASw3Mt2Dher+cr24wMLVez9CgevfE02XILXoFKkEcjtln01
	 xmoJXrUEizJvsxZXNiDFHKuHAY662C47AvKKINMHi1K/t9bnO4DPOWOxlrwnvS+Uo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQMIutkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEAC606A31F;
	Thu, 31 Dec 2026 05:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQMIutkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581151F000E7;
	Thu, 31 Dec 2026 05:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696635;
	bh=BOAwq4xPx0NBPal9/sJPcMPSou7rJWgDeD0RB8i+sKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MQMIutkS8sVxb+jyHpyHU8f77lH+ZYj+y4EEXp7GvLivt21YfeLF5VQBJIHtIrSCR
	 9N/CnGXWcNhd/YhGvRD49tvnt07UxeQVs4vdJM3CdMUWBw7DGHtyPCPXdtEtmPBZUc
	 b4D94CJXG1UsOCf7DSHhNdeakOK2VqzZ07/UBHLJdFMLtYbhgWYirKU478XPYDClyB
	 MRRG/dIbMKjnFIWSlStbp/5P4lcSLtliz3gt5d/twUbg8JvKCWXjXyfpg2IdBW2qWC
	 Td/rGiWpJpmJkeNu2Rk3KxDIUFWDBRXmAAscfzk4wRfwWbPc1MTTmg/5ydInrfHrKc
	 sl7xFy3BybDOQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] ftrace: Pass the data to the free_func of free_ftrace_func_mapper()
Date: Thu, 31 Dec 2026 14:57:08 +0900
Message-ID: <undine-1798696628684371165-d003f834bf982afb@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229022653.1252141-5-sashal@kernel.org>
References: <20261229022653.1252141-1-sashal@kernel.org> <20261229022653.1252141-5-sashal@kernel.org>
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

On Mon, 28 Dec 2026 21:26:53 -0500, Sasha Levin <sashal@kernel.org> wrote:
> free_ftrace_func_mapper() is documented to call @free_func on each data
> item, but passes the map entry that holds the item. Its only user with
> a free function, event_enable_free(), then decrements a field of the
> entry and not the reference count of its data. The data is never
> released, so its event stays in soft mode and keeps its reference.
> 
> The previous patches fix the error paths that could free a mapper which
> still has entries, so the free function is no longer called. Pass the
> right pointer all the same.
> 
> Found while analysing a report from slockdep, a static lock-order checker.
> 
> Fixes: 41794f190780 ("ftrace: Added ftrace_func_mapper for function probe triggers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

This also looks good to me.

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks!

> ---
>  kernel/trace/ftrace.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index f2cc36186182a..eaa492efce48a 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c
> @@ -5459,7 +5459,7 @@ void free_ftrace_func_mapper(struct ftrace_func_mapper *mapper,
>  			hhd = &mapper->hash.buckets[i];
>  			hlist_for_each_entry(entry, hhd, hlist) {
>  				map = (struct ftrace_func_map *)entry;
> -				free_func(map);
> +				free_func(map->data);
>  			}
>  		}
>  	}
> -- 
> 2.53.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

