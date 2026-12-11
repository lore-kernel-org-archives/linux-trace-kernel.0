Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979961;
	b=LBgTGnnI2CsyqEEsjvh/A0kXKsbhyPFSKA4/+PmUB+iz18uBhNFpdtfPg8gZp//XcTGl
	 AtVZ46c2SJkXcdJvnZlWuhRPnENplB3CTILRq091I4WrlmHfAoezKIDoMJaFrnnb9nXdE
	 H7dJ6IwcaZvUV7w8L2bYOqoX/rO/CLKGIHuQX1FSSPDcEoruli6rsoeaYQqeH2BlrGTqY
	 rZPljUnZmdIIRjPDdjyKAg/zP6k4V016umzKgAgx6Yf1MJLxDWNZtC6cB0kaamdYRvOHz
	 1pTksAqen5pr9OP0A/olWXpBQ2exVK0xTx0B6EnjpId2U+GkmHtARYq5+RM7a+hMvRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T3dBMv5ZmnQx1JG0dLyVbyS9ZPRA9EJ0JHnRIE/U/VE=;
	b=UVO+Aeev4Z/c1YwZe1zXUPww9xjcySwm7Z5aanBeL9XesChR6rHNRNJ/f4c+0X8ydbX/
	 LPBF0E/A+8JkQvqH+mQPTBK06pXGU6ZLVimHqn0kWDETrVYUsp7NqPoknyueRpgYbsF0F
	 KIyO6Q21U3waxCFqpj4fjcfOYLq6udPsB58pPnzNPww2asvO1MEkuIxatLUEoPaRT71Io
	 yY6/u/TVGhxa4b+SLycGlEbNLpKOzhYglq46s/pRN054dO8UjPtoNTyWi9ucEBaCMVRxs
	 XzZI17u9P/HEnIjXeFmZPHWOIMPUkrNF8Ifmb+hrHgWMdEI+detVtv+54ICMUykEAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fl+5hUQr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208DB606A684
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fl+5hUQr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937011F0093B;
	Fri, 11 Dec 2026 09:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979960;
	bh=T3dBMv5ZmnQx1JG0dLyVbyS9ZPRA9EJ0JHnRIE/U/VE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fl+5hUQrqTS6ch3SZTh4htJx8k0JLDNcMWg3VMNtqhTT1Ga0pJQadDI/2QQdX+PwR
	 PTD2ppeV5vcpDn8V3cYZdwmZQ2dWWut+gBvTGEVFq0YGdy4GteekQ9wNwG1JGt+Myd
	 wBPJGx1fPFS2cHcgk0L7zNzYSVk0K2gCpLqq3G4Sxv1tShVikVFEQu80/8Vi/RNviD
	 apGZB2qz0fQhJjV+gP4VZZRI9GNi5Fc+cf8WzK6X1+1JFUGmwLsDj1EIRbrf6eXrxL
	 WQ3m7lMQeKEO2yhTk2UVZzkEfyN8k67UQPyUDVekWXUpMCO7RdTXd/VuepdTUswkYY
	 XvWRdyFkS3N7w==
Message-ID: <sashiko-outbox-262952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on
 panic
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261211085052.19721-1-mhiramat@kernel.org>
References: <20261211085052.19721-1-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 09:06:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] x86/tracing: arch_ring_buffer_flush_range() wbinvd() misses
  other SMP CPUs
--

commit 2be37be8175bfecc9f7df10738cd19f13db9f9c5
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

x86/tracing: Flush persistent ring buffer cache on panic

This commit implements arch_ring_buffer_flush_range() for x86 using
clflush_cache_range(), with a fallback to wbinvd() when
X86_FEATURE_CLFLUSH is not available.

> diff --git a/arch/x86/include/asm/ring_buffer.h b/arch/x86/include/asm/ri=
ng_buffer.h
> new file mode 100644
> index 0000000000000..fbeb00125e490
> --- /dev/null
> +++ b/arch/x86/include/asm/ring_buffer.h
> @@ -0,0 +1,31 @@

[ ... ]

> +/* Flush cache on persistent ring buffer */
> +static inline void arch_ring_buffer_flush_range(unsigned long start,
> +						unsigned long end)
> +{
> +	if (start >=3D end)
> +		return;
> +
> +	if (!cpu_feature_enabled(X86_FEATURE_CLFLUSH)) {
> +		wbinvd();
> +		return;
> +	}

[Severity: Medium]
Does this wbinvd() fallback flush dirty persistent ring buffer lines held in
other CPUs' private caches?

vpanic() calls panic_other_cpus_shutdown() before the panic notifier chain
invokes rb_flush_buffer_cb().  In stop_this_cpu(), secondary CPUs only run
wbinvd() when cache_state_incoherent is set, so they halt with normal
write-back ring buffer lines still dirty in their private caches.

Because wbinvd() only writes back the executing processor's caches, a
multi-CPU system without X86_FEATURE_CLFLUSH (such as an older 32-bit x86
system) can lose those dirty lines on hard reset, causing
rb_validate_buffer() to discard the affected CPU buffers on the next boot.

Since secondary CPUs are already halted with interrupts disabled by the time
arch_ring_buffer_flush_range() runs, covering this case would require
flushing their caches in stop_this_cpu() before they halt when a persistent
ring buffer is active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085052.1972=
1-1-mhiramat@kernel.org?part=3D1
