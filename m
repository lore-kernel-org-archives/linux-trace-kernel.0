Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996140;
	b=ljsgq6+V8Bk2HXLqhckxc9TCXi9PebePWB+wAV9tfMsbsYXYxIcdLauWb71mksikXJYP
	 SLsonoAnSTABTJMNwvhxYnFN/hYB0rcHN8V3PCBCGTh0YTEnsNs6HlJsEVJMHNxwNS3rR
	 yrppibX3++Z1ToYKuLGHu+vm1A9hEDq28Tn/WP0MVDwaPYalpGX+q3rdJVjLbmtTId9z8
	 McUMH9OOdyrPbR54NfcYwMR+ViYutu8TzioP4TXzm4uV1+ZwCpzpZEM2/1qu/K0iYYywv
	 4jQOcO0NO1Za1lzlffRuoHWVFMen/udNG+uMhGWkR5yeunIr7pqDqM7SSry3nVHIlsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B/lk3WTmB+zUxhbQIohyeGXusrFXW9Y38RRdBuZZ0Sk=;
	b=C0wQRh9xWdOvgxb3+X1v+H8dPk4tqb3GCkXiMop8Ym8W6ZT/eyGBYiZbV5xs0H8LWqas
	 0Bjuih0YWH+0XH6YBk2vLjCSxecAkLi3PvLc46eUziXiU+6mi5pPziq/0CojUlhOzZASF
	 +kgGUYMYLDYUlWgWKUzlEdKvDtci4j50os+IzuJfztLGkOp6OsNUeCz0NoLtQhJCyvlV/
	 s1EFl+88rKjbu5AdG5BGEAu8AuUVY9DAHGEGUDODmCRzaHdtbScrF8YdYr5cs9uiE18jR
	 rdNiKsULu6DP2v2x53vw0XT1Xh/OHRkGJVvK0TOg465OgNC/fwqYJsErt7ekZ0kPHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1POnWhb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E066606A325
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1POnWhb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8801F0093B;
	Fri, 11 Dec 2026 13:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996140;
	bh=B/lk3WTmB+zUxhbQIohyeGXusrFXW9Y38RRdBuZZ0Sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H1POnWhbUtTjPj7kMCBxKMIzUTN2SQIWUAiduBnZ+EhWj0EBwJ0Ye9ZV9+N8SfaA2
	 xu0IlAPoxTh5tICVaB//T+9dYRhJca/PCEyCC+C34CUNQ4zScLXiXlOmEh5mG0uxqE
	 2L6Pyy7QdcnGSpb6EMnGSneoDO/EDeyVtKoXRWO1VtAgizfgSVqLhGUbpCgLdOlGJK
	 hxdOG0LIYSJjJhBvsARyph4nF8bfoe8fTsk0dHdnbG8dKaNS3fe2Swj5EYY8AC//Yd
	 cg3yJWIUxSCOSeOIJW1y6qs/WdIfzzOCDuA/r/xFZ0tWWW6WyaorcTw07r45++tnf2
	 wKh2zj/oIFZoA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on panic
Date: Fri, 11 Dec 2026 22:35:37 +0900
Message-ID: <undine-1796996137261913470-222f9e161b44fd5b@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-262952@kernel.org>
References: <20261211085052.19721-1-mhiramat@kernel.org> <sashiko-outbox-262952@kernel.org>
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

On Fri, 11 Dec 2026 09:06:00 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Medium]
> Does this wbinvd() fallback flush dirty persistent ring buffer lines held in
> other CPUs' private caches?
>
> vpanic() calls panic_other_cpus_shutdown() before the panic notifier chain
> invokes rb_flush_buffer_cb().  In stop_this_cpu(), secondary CPUs only run
> wbinvd() when cache_state_incoherent is set, so they halt with normal
> write-back ring buffer lines still dirty in their private caches.
>
> Because wbinvd() only writes back the executing processor's caches, a
> multi-CPU system without X86_FEATURE_CLFLUSH (such as an older 32-bit x86
> system) can lose those dirty lines on hard reset, causing
> rb_validate_buffer() to discard the affected CPU buffers on the next boot.
>
> Since secondary CPUs are already halted with interrupts disabled by the time
> arch_ring_buffer_flush_range() runs, covering this case would require
> flushing their caches in stop_this_cpu() before they halt when a persistent
> ring buffer is active.

No, this is an intentional best-effort fallback.

X86_FEATURE_CLFLUSH is mandatory on all x86_64 CPUs and present on all
SSE2-capable 32-bit x86 CPUs, so the clflush_cache_range() path covers
all modern and x86_64 SMP systems.

The wbinvd() fallback only applies to pre-SSE2 32-bit CPUs. Also at panic
notifier time secondary CPUs are already halted with interrupts and local
APIC disabled so IPIs cannot be used.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

