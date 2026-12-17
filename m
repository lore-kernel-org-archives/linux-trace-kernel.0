Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472370;
	b=ME6ukD48A3B9UA4w4wUkRd6WYphEQv3j4r1j66XeO/Kdpyoq8TrA48WdcfDprhLJhHOs
	 elSHV9O54NHI/dyLjnD2QzFJlILmGH+0Q9FNgz9Ex+/VqH+MOEumjlf3+KimJTOEpyzFz
	 77eOcseFH+qpCy2iX6/AJFANmCVMlpLrLWhmFoCP8T1IbzYEIZ6v5RxVDLFUjusk6x0cY
	 A9DvU52xD6Bss91hizH5rsqijjEPO6Mbs6nuAF6L60gOXI24jN5GpK6unDTWqCFaZwxIt
	 65JAhaoDp+IGYHsEFWvae4EuTj+OJAZ04A66OvFNGPyzUHSuk0mo3QFT9w2sgfqkdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mus+dI3FwJCJiFst6KP4Q529VUn/jtBkSGCS4siUj9g=;
	b=yp/yE51FHvQatd9/m0VdxZQ0+zdAzfo0StWkL+HgcRFxjRZpmK32Z69ERD3O7ojFuNV/
	 SXqPVRJJI6iI78GGb3Wkwue5FQxUCHsP9OoyZRkLd7M8effReYhu02SyjMeZVrCgkgMI6
	 m/9BJUgAyvfeLlqTLBB/CXM+WHte2L9eySp2cp30Ku3xp48DdNCXFBvh5TSR/2e3sQEiT
	 ByTTbx1Rig1y3uE9KzF+57/fC4pzdt9QrcuTPX93s23rx2ryBH2BeHWFPdRQGEjLk26+h
	 HQM4GXBUCmLbtLcP5FsEV7dwdRzBkGxPOBnJi2cPVYT+6/TGLL6RpY4TADITx4kaxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fB/FlZ2a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D76606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB/FlZ2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A51111F00936;
	Thu, 17 Dec 2026 01:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472370;
	bh=Mus+dI3FwJCJiFst6KP4Q529VUn/jtBkSGCS4siUj9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fB/FlZ2ak/1q4gfo6tLTgSOvQGZRQVujCFd+PMo1hV8/0BcmFzw049ET3kdGyYC0W
	 jN6CVb//zdB0PTUFnKD+C4EI3rlvs4jOcTtpKZPq2SsBla+mf/ECnmSfLXxk5Y6vqg
	 XRNiIsX3vpNRUUxzmgVT+VTZhRAHBuWwTULa0GLD00ZZOMXmnO8Zota3QyIjeeHlYG
	 5MRQM9TvQrpgeu9uHQqAPVOPeTQKo1dnsOhp7At8YwvrvVDvi2a909dTBk3BgHW4D+
	 rjTrjIylKTy5IYSy01/T7yP2PopITG98KU7/yYIh2X09xJer0zo/MjdLPIjBrWg9j0
	 9e21IowhlKKiA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/6] tracing/trigger: Roll back trigger-mode refs on register failure
Date: Thu, 17 Dec 2026 10:52:47 +0900
Message-ID: <undine-1797472367745183280-84cfbc0e8905e0d5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-273510@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org> <20261216144524.46878-5-mhiramat@kernel.org> <sashiko-outbox-273510@kernel.org>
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

Hi,

> This is fixed later in the series by commit "tracing/hist: Do not call
> event_trigger_unregister() on hist_trigger_enable() failure", which carries
> a different Fixes: tag.  Combining the hist rollback update with this patch
> would avoid breaking git bisect and standalone stable backports.
>
> [...]
>
> This is fixed later in the series by commit "tracing/eprobe: Handle
> trace_event_trigger_enable_disable() failure in enable_eprobe()", which also
> uses a different Fixes: tag.  Ordering that fix ahead of this rollback patch
> would avoid the bisection and stable-backport window.

Keeping trace_events.c, trace_events_trigger.c, trace_events_hist.c, and
trace_eprobe.c as separate patches is intentional as requested by Steven
during v3 review for readability, with the rollback and caller fixes
intended to be backported together to stable.

Across active stable branches, commit 92383cef6679 is backported to
6.1.y, 6.6.y, 6.12.y, and 6.18.y (and in 7.3.y), so [3/6]-[6/6] match
all 6.1.y+ stable branches. Older 5.10.y and 5.15.y do not have
92383cef6679 (hist_trigger_enable() still unlinks on failure there), and
5.10.y does not have trace_eprobe.c, while 5.15.y matches [6/6].

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

