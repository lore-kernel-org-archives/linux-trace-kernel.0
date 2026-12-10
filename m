Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945020;
	b=NdyDcKTtZHc+3xzF6+0AwElCXotDa1sHST6cQe/1DvgExqGA4Q0xwb7zGFhjhCUMvHIa
	 ySNUArzHGZ1p9cm3juo913gX1n01AEj70OATDBTU4RJc+YDHR2RB/cGVLLDs32W2LsHDG
	 KLO8nUvxlzYnWNLfIM6D+yet9e+pox/tB79xasQuOkkpqkxHldpFt1JJ/UDpuvlJYChol
	 J3kKHSagkKf0j+/ejLLEwHYv27X3PZBJQCpDPtfm/FMfKnw8DLvRBkbMX8dzDFUCwroEs
	 S1SGeTdoskgZU3mYbYaPCXJ4F+73xB9Y5lkIVDZXvy81CdjOcN7km5qPgrwVvTEqnCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cLkHSwhBXA6pBu5emV21QKGnmd6AjWYNsJmjSYACgVo=;
	b=A5nrK7lYl8+Ssprc5FKHYjaDK3L8uY4ByNVfQLjZuOEk3+P1fTJoIG0x+428Z1T4r283
	 Duf+h+DYjpMeDM0V0PVwmKs7dm/2ElRp1g4VZXgRDBR/d3epMTGy5pwsxjyn6P75CDoXo
	 hcuZmhdW2Zafg2fbffhr8bSzxIWP3EoZCbvGjPuSEXKnOBik5HfDFHonVTs2Zc0INAyid
	 ml02S1XShmG/UVqo8mlzUHy6Pee5PETm6J1Bi1zEo1j2JajG/rF23FspfoaRyLiRIqRo+
	 yIihkXNU9daukm8Qe95JjGWAX95AMTbVMV3BTDc8ynzDBbKde73UMgWMFBsbpkolIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+hiUM1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B648606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+hiUM1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5EBD1F00936;
	Thu, 10 Dec 2026 23:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945020;
	bh=cLkHSwhBXA6pBu5emV21QKGnmd6AjWYNsJmjSYACgVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W+hiUM1m+rLdhaDfFkigygiFz9UHm/JnD+iyY9BaHioHD/x2vBiTmLKnu9JRvn6U4
	 qYqFRKXde6IfO5sdVVLXszN9avxukJAW0uPKX/1CAfk5ZnWk9//DpyHcM84dKxCFBd
	 KEv6rt6481QYLzDH6XYqpwcAvh+RgHPqjtLpMCCuF30RzcjWu2tRl79bTEGhsaKqQQ
	 oRK6CIAZLuTVyDTjmj2jblB85FjqZlxBUvXJOWB9bSCXN6d/XFi9xf/P4qj1DdNn6P
	 CSGfYsetRlPp0mppxy1GMUfNKJsRYsVxI8FcmdR0kTIw8wqTEF4jML0DsNfYQdYnGp
	 0p9MAW3+fbMTg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 08:23:38 +0900
Message-ID: <undine-1796945018089890663-5915f84776d19070@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-261515@kernel.org>
References: <20261210152924.65352-1-mhiramat@kernel.org> <20261210152924.65352-4-mhiramat@kernel.org> <sashiko-outbox-261515@kernel.org>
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

On Thu, 10 Dec 2026 15:54:03 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Medium]
> Can an unoptimizing optprobe still invoke kp->pre_handler() via
> aggr_pre_handler() while kprobes_all_disarmed is true?
> ...
> [Severity: Medium]
> Does putting smp_rmb() inside the loop in opt_pre_handler() regress the
> optprobe hot path on weakly ordered architectures?
>
> Synchronously unoptimizing and disarming unoptimizing_list probes in
> enable_kprobe() when kprobes_all_disarmed is true (as in
> reuse_unused_kprobe()), or gating the check with a static branch, would
> keep the barrier off the hot path.
> ...
> [Severity: Low]
> Do the unmarked flag updates here create a data race with
> kprobe_disabled() in opt_pre_handler()?

Good catches, thanks!

Hmm, it seems all of those comes from "asynchronously disarming" in
diable_all_kprobes(). So I think we can make it synchronous, that
means flush and wait all kprobes on unoptimizing queue.

This may take a while, but since this globally disable-all-kprobes is an
emergency method, and not a usual one. So I think it is OK.

I will verify that approach and update patch 3/5 in v4.

Thank you,

