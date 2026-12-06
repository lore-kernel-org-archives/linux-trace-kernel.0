Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565444;
	b=aTJoOOaDdOq8fcmeVRTf+K0JmUH1wtOqR23llLoZtM5Y0S3WNvyMLRl1prq6QrZr8R9S
	 2czkFoM07sIzQpxqUOV+tGc+eFslyJpxtT0ll9Ca6kyuhaxx+Mxkr4HnYT44O/EYIdHM1
	 dDC8zbCj0ZGpSvR+CdQo/412IyYcRqnjsfW+XlBoGZtIhswuIEM1tKziljod78sU8gAV3
	 H7w1B3jwDoTWUjdqCvgInAB3BKr80E6DT/fKYJQBRzNF5WtUUJQwVGRugOLwyhY7ezEs+
	 pU4wDN13Nm9Re6tQoNLX70d0oirgG5qT/cbN7/BPNScXSck6Y0sm6QlTplJlTqhpn0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nW+gRcmvkFILXb6/i5ko2MeW3cjCJBuc2wXr2nBJnhQ=;
	b=F68ZyU//MncZR2Y3/gfGadHnaKQ4SMQvP1qw2Q9zG2BYDvY1gl5wn0WK6r4Zf9NqL7yL
	 Rdb/VK6X3jATu5NBHcCWABGcl/Bay+ArOi74GldWIff7k9UhAT5kIdOiY+uZsl3Dy34Re
	 XFBp4thC3TrU0zjqo52oypTZLDprKqTKTuP/dNcJnfyeYk7WnQgcQeTw6h+YcPCwfTGam
	 VJ8CQPScgsZm4OFdsznSEh8ZgxObtFA55GNN63JZkaFrsCntHUcODjGX17a41C6s7D9Yw
	 bIT8T9Mtqw9wpzp0htr4EGfpEOayg7pa3BKf+b+paxDMJaF55IQFemU8K46OjfR+YbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8i7rkrr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75471606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8i7rkrr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9641F0092B;
	Sun,  6 Dec 2026 13:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796565444;
	bh=nW+gRcmvkFILXb6/i5ko2MeW3cjCJBuc2wXr2nBJnhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U8i7rkrrrRyFC5T4gggK+8jdxXlHG6amp50xce1PtYc6YvnTyjykkbGTzxMzZvg9C
	 1GHLbU9mBI5LNbLiY/reGwvrOw2eVgjDDTBbfmJStv74XK9UUbv9ZAOanBgZn0QqLV
	 BHWRUw2dQwXs8lbj5xALIFKK/URHBRro3p1uo6n0y+c9gL/nFbTVjnh+ZK5wDKYxOP
	 O/5+/CNbtxVhU0cBN/KF3dHGzU1ur6hN0wjHcnXpECN+CQHYczRm0dIM9S7s6xh4Xx
	 DAhC3X5zGBnklXaf/LF5tQsfY1zEKww2tLYVpZ/dyIkJ78tGpIvUum55SEmTHrtr61
	 NpcBDvVqrQ45Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()
Date: Sun, 06 Dec 2026 22:57:21 +0900
Message-ID: <undine-1796565441408413799-b15045ac02b66b26@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-252418@kernel.org>
References: <20261206115150.61594-1-mhiramat@kernel.org> <20261206115150.61594-3-mhiramat@kernel.org> <sashiko-outbox-252418@kernel.org>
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

On Sun, 06 Dec 2026 12:40:16 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:

> [Severity: Medium]
> Does unlinking the trigger here leak file->tm_ref, file->sm_ref, and
> trace_buffered_event_ref at this commit?
> 
> At this point in the series, trace_event_trigger_enable_disable() and
> __ftrace_event_enable_disable() do not yet roll back those counts or the
> mode flags on registration failure.  With the trigger removed, later
> eprobe or trigger enables hit atomic_inc_return(&file->tm_ref) > 1 and
> return 0 without registering the target event.
> 
> If the target event is later enabled directly and the instance is removed,
> event_trace_del_tracer() sees empty file->triggers with sm_ref non-zero,
> skips TRACE_REG_UNREGISTER, and frees trace_event_file while it is still
> registered on the tracepoint, causing a use-after-free.
> 
> Although commit "tracing: Roll back soft-mode and trigger-mode refs on
> register failure" fixes the leak later in the series, this breaks
> bisectability and creates a stable-backport hazard because this commit
> carries Cc: stable@vger.kernel.org independently.
> 
> The Expected output in the commit message (tp=0) is also inaccurate at
> this commit because event_enable_read() appends "*" while sm_ref != 0.
> 
> To keep this commit self-contained, either call
> trace_event_trigger_enable_disable(file, 0) in this error path and remove
> it in commit "tracing: Roll back soft-mode and trigger-mode refs on
> register failure", or fold this change into that commit.

Ah, good catch! OK, I will call trace_event_trigger_enable_disable(file, 0)
in this error path so that this can fix this issue for bisectability.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
