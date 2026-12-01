Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134896;
	b=37JGg+5VOYP6OOrVPJBMQl9+xH+ylheTJA+B3dGdoM84nL2EZqGsbX2/MXPBnSeJ74OP
	 PZGARYpXH24Ki4/rGkhq3TjXqOLDMcHBrsCRi3YINeu1B/2emT+ciOj8AHYU8vPy0P7SG
	 TYQYqYEMZtf9f38/dWPgDEDjJKeLD0SoVgPxH8bFJaDsDwxMfDyM7wncvPPjq14iL4xQP
	 8TTKhGWTPVbmgtWVu8rKNiS99qUhyfu/BWsKgADjkri3ijvwSIbsbvhJV4WF9v626N51P
	 a2WyREM5pRbD7HM/JgyfhpFe6BHB9ogXj1MSDM8eL0eWzJHak+oPQeEpV7QnFn+/Phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=E34tDQEaQiyoAig+k5qfPudV5Ncerl99HDHUr2tMd7c=;
	b=bzRvsNqz9mtGYbUEnS/BIc26hzBPQvCkRVDhILveRtNVTof7dKnihXzU/RQTv4QbfaH0
	 iw/cHs3iU9qePGqRfUJlNcBHSgv65jKk3kAucMw9Pwuxc+aL9L4bl39jX6lCcq/7FnMNi
	 UbPsgA6Nh2AteW+hpS0IX6ZCx8/bWfZ8fJgEf6oAhZnV5GjaLJ8DdXMPc8o664amX90E/
	 38AHCXk6gw8xD4z1UlIEeX4Dk6X/KxsgQX4gARPp334MtaXfyJyrfcME76pPbwPv6dnH9
	 wqSx+ojtSFDhejWlkq33Ge2VefRPyHzgZ8HqGn16c6+hh4EmFOGL/u6SRnxLHvTfnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV7cUtpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D9E606A320;
	Tue,  1 Dec 2026 14:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV7cUtpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE811F0089B;
	Tue,  1 Dec 2026 14:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134896;
	bh=E34tDQEaQiyoAig+k5qfPudV5Ncerl99HDHUr2tMd7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XV7cUtpyAlM6LYDsCpaFAIJxdMdt5k5pbGx7HNoVRlCSrdDiv/ozfworIHSCZLmI8
	 s5Tb7NGJiv9S89Qyp1nzdpEUfnBYhkiVbCqyST8LBrcvCSqXy9G1bHNR6fEzOGadNR
	 Zw3OXgriNGHLbXRJksB/wlcG87z/xkRY2p2xd3GQ/D17G+9XcRH5fI2lq5EAVzwSvT
	 RRlob4gQhX2dk55FxklTynMzqg9iK9Oc6zHJA2yNiparTicz6XU3pZqwAw2Tt+M0oZ
	 C+tm7k2QSkP+z49snGoxtno/dFjig9qjf4ihoN8mvcSMfBJexYV2ryiqzVNC1ry1pR
	 LxRzpaHd1fgrw==
Message-ID: <sashiko-outbox-243468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 05/11] x86: hw_breakpoint: Add a kconfig to clarify
 when a breakpoint fires
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
In-Reply-To: <20261130020252.32126-6-mhiramat@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org>
 <20261130020252.32126-6-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 14:21:35 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracing/wprobe: commit message omits WPROBE_EVENTS dependency
  rationale
--

commit 91984307300410f59e3d93b2096ceabba8f94e97
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> x86: hw_breakpoint: Add a kconfig to clarify when a breakpoint fires
>
> Add CONFIG_HAVE_POST_BREAKPOINT_HOOK which indicates the hw_breakpoint
> on that architecture fires after the target memory has been modified.
> This is currently x86 only behavior.
>
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Reviewed-by: Jinchao Wang <wangjinchao600@gmail.com>

[Severity: Low]
This isn't a bug, but the commit message does not mention the
WPROBE_EVENTS dependency change in kernel/trace/Kconfig or explain why
WPROBE_EVENTS requires CONFIG_HAVE_POST_BREAKPOINT_HOOK (that watchpoint
probes read the updated memory value from the breakpoint overflow
handler).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130020252.3212=
6-1-mhiramat@kernel.org?part=3D5
