Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593814;
	b=0Qz9OF7g4tOOnAu6HSnofNzo5VMmUPqcveHAZVthlCOb8L2IZpRmu8o179pAupY4YVQf
	 MoKNnqn/TH5ZgsbLJqwOBjf43f03mAXG1CuKpfxX99J0ffoG4k2kJGkJUGf4ctFlOyWd2
	 rPTTzHiwX11deBbNN1UEfmbRdjFmhL7B0+jcpbbQ8PfxYyFMpbEDYmaDyrmCyQvFZVBlz
	 RPem09MUhhWgFycQhUmj2hHJ8kMhL3Z2L14LPAl+Elewy98+UFtI/LGcqIJs4cZJEPxq8
	 Vhrgzk9hOd32KPoj/QudI7buP8sCCnrUalyPPET5N4ZTVYQVphNsOROgkyaKwsQeMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=91MkSnO6Gdg25CsngRt1sX7bJuoSwzk2FMF2Zah1zsQ=;
	b=JkzcrV7s+69J63YJc+ngzMj5WT+FmvXQdWOGcSqvYVlnmB4r28uuLqNpt0FoAbUbzl8y
	 X6s38Dsdk09xo43/w1zGcYG759LJEfaM2LUtG+n2MImyzIEsw4GrsXstvXpgzN6DuSDQ8
	 1m7+c0uorL996JuKs45VjctGx/5Kv2WXjDY8EbqPpL33MAmSM+8ETO3daaVwHo1wW6i68
	 rVpnpz/mEvyKhe22gqSIut29JXHuY4ktArmJ/MPe9Jlch3MQfUwufNmwPEV6ar3M2a+5t
	 mTygUXVj5/tFNOog3MhPQzBDDdcC+rWOVAtPRrmxy6P7YyOZ/FsxMnidkr9P1WlsOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXnwXUO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B045606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXnwXUO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35A501F0093B;
	Sun,  6 Dec 2026 21:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593813;
	bh=91MkSnO6Gdg25CsngRt1sX7bJuoSwzk2FMF2Zah1zsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXnwXUO8j2TYQzMUKP18A115B+T/DaowHQmJ4KUVR1RN8bOUQ/sg9nZSy7EJjywX8
	 BTLHvSiXzRextLnIO6acGKFvrycbz9UZbKbrvC1HvkzC6g0yJ4Ov2fd8/gU1QD73Xt
	 mk+3JLVYDab2AUJ+0p9IHyOfXYUhtm+NHS9+4M3kLj5SoA4S9qjw3vli4Cex4gCeIf
	 ctFskop0IvgyhVayCzNqLO4QNV0k67mXkm7msS0DPwpgV48RlTnjzzfam4m+3rEeLM
	 A8TtITLLxmTJigcJMf3US4P5r4XrqV4Bib94LUnHUlgQw0puEi0zGtQzcZBBljr1eN
	 B3inSLzEJ2akw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] tracing: Roll back soft-mode and trigger-mode refs on register failure
Date: Mon, 07 Dec 2026 06:50:11 +0900
Message-ID: <undine-1796593811339705703-d65959174307e63c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-252492@kernel.org>
References: <20261206142805.70891-1-mhiramat@kernel.org> <20261206142805.70891-4-mhiramat@kernel.org> <sashiko-outbox-252492@kernel.org>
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

On Sun, 06 Dec 2026 14:51:32 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can moving trace_buffered_event_enable() after call->class->reg() expose
> an uninitialized ring_buffer_event header to remote CPUs?
>
> Previously, the per-CPU pages were initialized and published before the
> event could fire.  Now the newly registered soft-disabled event can run
> on another CPU while trace_buffered_event_enable() allocates an unzeroed
> page, zeroes the header, and stores the pointer without a release barrier:
...
> Publishing per_cpu(trace_buffered_event, cpu) with smp_store_release() in
> trace_buffered_event_enable() would order the header zeroing before the
> pointer becomes visible to remote CPUs.

Good catch! This race is pre-existing bug and should be fixed in a
separated patch. (trace_buffered_event_enable()'s bug.)

Thank you,
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>



