Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472634;
	b=MzQx8wqPLlfZqPfKd3VrelQfTRHQJbq7iWkMXllUXqrfgpRK1SwH0gnJQN9tS/ljMD/V
	 U5NTASe1JC3SB9NYzSIp5CapBXVhdZru7Xt32aSCOGpPilDGxZEZOjCzuLjUpbAGEycXx
	 ZUNfeBemjPVOvFQXEaklHBFCVKwo1UufMl8QLgYPFwUAw2pbdnx99lk7+Cu82b3z52Iql
	 n39de3tudeIxxiaeVXhbKtDBu8eP28MOSDRs5qAQTiJ8gWFbqdnAeQZyxUWQOuDoQHbWr
	 3w5/6hrtjTPMNIcL2x2tYe1JHU4oAiClJ4JEIP+SPbcJDYySi+ZSICihv1K5D6pMrBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gNxdqKcGek8Peh0xd91evXictb1d8YbCl8I5yAsswf8=;
	b=opQzlKUZfBPm6ZDE/REj+i2PalCCvp53+mqP92JOWcXgfeiPpRq4pYhYrB3Nfx44DBTD
	 IymaVwepf0AyW474xOeMeL6JDU3jAt6hwbEx47edrkysc2ahNu/gJDoTOLYY2y90FslZX
	 020wBxEekG8kggpwqq8TYIIMbtCKQiCkfvlW53RgzZ0ov3MC8nhbxygL6ty/u9k0zCmE1
	 d9QcONKi6fYjGyYp6iQVXE+4u70gDsUQsNaoTBSpsGPneLwnW+nrp++i1NbHV9B9bL/mR
	 JBBFJhcl2t1+77/f/QwKHRbuu/B2gXxGvCWh3eij+ltU25WA4mOSn/xQkVmsYBiJUKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hpz/KV2d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518D9606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpz/KV2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705C91F00936;
	Thu, 17 Dec 2026 01:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472634;
	bh=gNxdqKcGek8Peh0xd91evXictb1d8YbCl8I5yAsswf8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hpz/KV2dYqhzSvAO0ArbAdwy+zqT7c8nu1wNDinyQmW+sRQIsnmXbg7azNCYTQmaR
	 UKlk80dLX0b1C8Wj3nl0WwPFZvcNPVKQLZQhj1mXdHyFp6bC5Jb4TtTeUNZItQ9d12
	 dRp2ujmeNmYfdGzMPm94Z7oF6+DJE+ynJq+L9loN4q73hRY/dcHglCfteHmlyg/BTm
	 K2pY7i1qDnC+hTWLd3guF8YvLSVQ/GYO8y5yDF5F8IoqlgQpWW9dGO6WAPLZ9NxZpD
	 pC1QF71KayPWLjuGK1nXL0tSsfctTe43N3+HzHBTevNwFMaxkAdhiKefv28yB2Q5CB
	 Y2AxE/tjDocfQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/6] tracing: Roll back soft-mode refs on register failure
Date: Thu, 17 Dec 2026 10:57:11 +0900
Message-ID: <undine-1797472631666279725-133cdb1ae8a73cc0@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-273486@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org> <20261216144524.46878-4-mhiramat@kernel.org> <sashiko-outbox-273486@kernel.org>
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

> Commit "tracing/trigger: Roll back trigger-mode refs on register failure" and
> commit "tracing/hist: Do not call event_trigger_unregister() on
> hist_trigger_enable() failure" fix this later in the series, so ordering the
> hist fix before this patch avoids a bisect and stable backport regression.
>
> [...]
>
> Commit "tracing/trigger: Roll back trigger-mode refs on register failure" and
> commit "tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in
> enable_eprobe()" fix this later in the series, so ordering the eprobe fix
> before this patch avoids a bisect and stable backport regression.

This per-file split (trace_events.c, trace_events_trigger.c,
trace_events_hist.c, and trace_eprobe.c) is intentional as requested by
Steven during v3 review to prioritize readability, and the series will be
backported together to stable.

I also verified the stable branch alignment across active LTS/stable
trees:
- 6.1.y, 6.6.y, 6.12.y, 6.18.y, and 7.3.y all contain commit 92383cef6679
  (backported to 6.1.y..6.18.y) and trace_eprobe.c (7491e2c44278), so
  patches [3/6]-[6/6] all apply together there.
- 5.10.y and 5.15.y do not contain commit 92383cef6679, so
  hist_trigger_enable() still unlinks the trigger on failure and does not
  underflow sm_ref/tm_ref without [5/6]. On 5.10.y, trace_eprobe.c does
  not exist, and on 5.15.y [6/6] applies alongside [3/6]-[4/6].

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

