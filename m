Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566454;
	b=lTZmEPtfOdttZxXG73ne6FmRAeseGZ2urE91CZ01lb5hyO8MJXLfUM2kd278sSDJNijW
	 5zIhF7E49szQBD6rCz0h8Um2nuqWr1URehZ/W2Dwqi8/n7mzuoeR3dndmTETvefwPueqj
	 fBzsqTSdDhKMNjWRw8CWTeJTZkcjzUpwUWfJP/mmgbJvT0it/RYket41/KobxznwqJe6O
	 xsJRgE/LuaMLUWCCmv7s4O7seGDPsfgaKN8y3gr68/JOfNsdMg2oLi+gboEQWtHfsZsX5
	 /gD0kHiGCoOfWdMHAOtKW6osZGKLaQylqU9GjMiEvZzhqQwU5UjbjBMjg4SfJ2K/mqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XPdHYd13gF508uI6EDsKsNdsq5r5FgFnfWyrdbwaYVw=;
	b=yuppHmVVL8PPfifGkCUfhb541bYKgsRHzoE77HuRgjy7QOMt+e21inTsdBv8307JCMpc
	 mkd3ltpWbgwHZTCOUsfjnhPDs8aFZT7aB9UNgd7UEd7x/3sUOuHAhreg+hrNYcPn2K6Wq
	 NdOQRMNJPwxMSmJtHtdFsK/O1/F/Z798jq1Y/p3bYrWB88PKq04DJ/RfshI7BlHhfskVk
	 3XzCk5zlEZ2GRsvXCzflvboDuyRNO5I71r5VqglLU1aCEkcBTFsoznos32y6PVaYsU+rm
	 q3huYbQopOx+rTJxMnjnsFCHLoCEPfNALqSSCMoxCPe+hkBSUZVQs+eGw0pRUo+p+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WF98/fcQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85781606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF98/fcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B603A1F0092B;
	Sun,  6 Dec 2026 14:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566454;
	bh=XPdHYd13gF508uI6EDsKsNdsq5r5FgFnfWyrdbwaYVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WF98/fcQxcMX/xKVCWB8zDh2h6iVbBFvmUbvjVk13UXwP8PlIT6DScuxyB1rqBrTC
	 9ecF0csKBpTDNhi+kxpBfS9/pBTjJMNsEBFrIgQm0E0ySOlNDGg9V7xy2mQ9CCdDAJ
	 GYSLAdRcaAgYasKHJUK/1ics0gu+CH+R941twVhSNXKksuo4jjMLOTqWTxPU0mOrjK
	 YgePpNuSFsLJrs9ypL3tSmy7xozwkwXMZlBe5W5kbIVjpoKVNpVVT23ueBzJpGQ2I2
	 uekpNXPeb5KCGYKeZn0oecMV4pMPAGNwN7sYzHeIiSkKQspwO4q37ypksF/7QEPIL3
	 KFLKKSjbtT26A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] tracing: Roll back soft-mode and trigger-mode refs on register failure
Date: Sun, 06 Dec 2026 23:14:12 +0900
Message-ID: <undine-1796566452050282481-d3dcb716b7738f20@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-252417@kernel.org>
References: <20261206115150.61594-1-mhiramat@kernel.org> <20261206115150.61594-4-mhiramat@kernel.org> <sashiko-outbox-252417@kernel.org>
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

On Sun, 06 Dec 2026 12:40:06 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> 
> [Severity: Medium]
> Can trace_buffered_event_enable() be deferred until after call->class->reg()
> succeeds, instead of rolling it back here with trace_buffered_event_disable()?

Ah, indeed. If we move it after reg(), we don't need to roll it back. yes.

> When trace_buffered_event_ref transitions 0 -> 1 -> 0 on a failed soft-mode
> registration, this allocates a page per possible CPU and immediately tears
> them down with two synchronous all-CPU IPIs and two synchronize_rcu() waits
> while holding event_mutex.

Ah, that's bad...

> 
> During bulk enablement such as __ftrace_set_clr_event_nolock() ->
> enable_trace_eprobe() -> enable_eprobe(), that cycle repeats for every
> failing event, interrupting online CPUs and stalling concurrent tracing
> operations.
> 
> Since trace_event_buffer_lock_reserve() checks trace_buffered_event and falls
> back to __trace_buffer_lock_reserve() when it is NULL, enabling the buffered
> event after the registration block avoids both the per-CPU page churn and the
> IPI/RCU teardown on failure.

OK. That sounds reasonable. Let me fix it.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
