Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349489;
	b=qtk1Tuz6HCoQ7t0ptWYIgC1KkCmNuHnEOVKPEOHfpTTxx10a5rh1i2Nw+5ekyhsH+3Ww
	 XqdxPKLkWuzVliQJhogWZMiRRabMWqufFxjj0ZxioRhmgFPW8ZEAB2kUBJNsOop6XU0iV
	 RmuWNDG3jK6sNF7ajV6SIkNK+o969aphLmoEAnr8DEDZc7hWAnQVLWJU7CupgRpEmGvpm
	 AK3BIitFzTZ91ZaxpiJrb8pfM2fOyUAfXWGtkcw0OYLLpCKfjEYGk7J/5kiP0lzwNhz5Z
	 fSkz3uoGD8zIpk0ABTGLuVEsQIZe7T+tG8KMbYZ+8tdLhoRZl46UbXOsj/lKiFV7Gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uSWy2SG/GeXyHFB9Bz4dphuJX8pV6dOuYuXguFfIGdw=;
	b=pA3xe/aT9lF6IX2tFaQTO97K7S52vqWvmC18xWmR4MVZHWeFp8M9tIa0FpgcYLo/8ign
	 r0x+ZPBrFYBrKdkUOCyEM8/aNzOevUqTy9UUAtJ2DRIuWM0/qwL55ntEkaEPgxPiC0fat
	 hfCuqUUi0hC7LmkxEdosQAQV1EUusQ+FO0+HW6XydX6GXyYz5zt+1Gh9btgx/FinMOof6
	 WlokZe3nT9gay4bjP0ws68Svl9M3txvuA+k8k3f4zYeTvkFAuTVJDL/jS2g0tfCz0XPRs
	 y/iNiTPFQVN3jqy6JHh4Old6y93gvblnnLfrI827HMvuPhd94ZQcd9yFtDPfXWfM2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZnq1lmM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4E160A2615
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZnq1lmM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31D41F0156C;
	Tue, 15 Dec 2026 15:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349488;
	bh=uSWy2SG/GeXyHFB9Bz4dphuJX8pV6dOuYuXguFfIGdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eZnq1lmMKPX7PTPvBJaUL6GtDrX38pFJA9kWW/uGWgN/rjlFza+3ciArf6bt7TiJ+
	 Qvnc6Zhvi0eNUd1I4L5Td7aFR9PCQ9StoBGUhO6Yr8dMfP5V+VWSE0ubfdzzXbh48r
	 HPHc4Fd60mDLlHnzyF1RgROXRcMe5AHRHnHLSfDtD5joi7JsTnHijDCJQghIMT5erH
	 nnyvdOgJ8Wgmq3dcIcwwSqd5RsQoOGV2TJvuuJZZi3mHodTQfkcVfPT4nLDEJdd/yM
	 8qmIT82Zhs6ULqiP/z7l5FqmrEI49wB2e22YmnjuJJSLY4ly6rEJI3mXgIyxIg9peM
	 EFVUuRZiKwr/g==
Message-ID: <sashiko-outbox-270996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] x86/tracing: Flush persistent ring buffer cache
 on panic
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215153310.55349-3-mhiramat@kernel.org>
References: <20261215153310.55349-1-mhiramat@kernel.org>
 <20261215153310.55349-3-mhiramat@kernel.org>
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
Date: Tue, 15 Dec 2026 15:44:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] x86/tracing: missing stable prerequisite for
  clflush_cache_range() size_t
--

commit fc7f07f90f523fe542de3270c19e60b4da99b9c1
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> x86/tracing: Flush persistent ring buffer cache on panic
>
> Persistent ring buffers (configured via memmap=3D or reserve_mem=3D with
> trace_instance=3D) are per-CPU buffers mapped as write-back cached memory.
> On panic, after other CPUs are halted, dirty cache lines for all CPUs'
> buffers must be written back to DRAM before reboot so the next boot can
> validate and read the trace data.
>
> Currently x86 does not flush the cache on panic, so the most important
> last trace entries written right before a panic can be lost on reboot.
>
> Implement arch_ring_buffer_flush_range() on x86 using
> clflush_cache_range(), which broadcasts across CPUs without needing IPIs
> in panic context. Note that if X86_FEATURE_CLFLUSH is unavailable, it
> cannot flush the cache and simply warns once.
>
> Fixes: a494d3c8d539 ("ring-buffer: Flush and stop persistent ring buffer =
on panic")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[Severity: Medium]
Should commit "x86/mm: Change clflush_cache_range() size parameter to
size_t" also be marked for stable, or declared as a prerequisite?

arch_ring_buffer_flush_range() passes (end - start) as an unsigned long
directly to clflush_cache_range().  Backported without that earlier patch,
it compiles against the unsigned int parameter and silently truncates
ranges of 4 GiB or larger on x86_64, losing pre-panic trace data on reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215153310.5534=
9-1-mhiramat@kernel.org?part=3D2
