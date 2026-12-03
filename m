Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263662;
	b=vlvVeqDVUNxiU94r0luNIWJcSppsrrtz6xjjTsBSi0HRAgKbGG1PHvOGCB2xwvOSZhA7
	 s7hqSENtZ3wRbjFkO2v+rXo/wxYPtgyES0f+KoPTBg4oXuTJYcOPRgMLxT+UhC2XwG8m+
	 BNpQRqLaBR3rkdjGO8Zd8HMW8vDHXDzeY2we38WhRZ4cx/VknIXtnGf1ztuRzi2lv+j6y
	 Qroloz1gh5UJD4jmDZHIhoeONGCNvk9QQ/6okM2ldV6JIBtIqEfsCe/9eWpuvqtadchWY
	 INXQhZ6u/cRnaBX4oOe/C7TkXWlnl2i207ctvpRjzWhgWqrDdYjnpvbRDS8e5uMuZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=peNR/uuLqV7DiLKtgUvRvA3AeNaZUJX7cQIVIosNZ20=;
	b=nXJV4caMdfqzayKrWgHS/iSpNPQ1h+ljYnN/ANg+SwLXDSUGOKfGrCbv06kLrKS55QFV
	 iWEIgDWE/1+C4ZP+s4/0PsuLwwpdV0cmw3uq2/yU3TkL/lXrIhl2/60cuxoLQRcJFFrzl
	 RP06YKV5fHbu+QJ9Fs/ZqLbJNlFd2ZahIhfotJoGc7XAjVsgYLkC1ZEDXplSfqelB9L4f
	 /h5e+lowtjisTn1Uzo1ACTeZgV3znbzHkIm1nQsNLlyUn4LBVef9Om1whl9JUxmahPBlG
	 yALY3stwFlZK76nJsoa2VzQ5nbSv3i5hXmsRA164UBP6OUX8EzRaHcrCRDHT4MTBXuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1I+ZoGe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D27606A330;
	Thu,  3 Dec 2026 02:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1I+ZoGe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A921F000C1;
	Thu,  3 Dec 2026 02:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263662;
	bh=peNR/uuLqV7DiLKtgUvRvA3AeNaZUJX7cQIVIosNZ20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S1I+ZoGeX/Bmremiz7V/AtscamhDnetceeXYHA6D0MLXvOcsgITcr4h5dpu2UGatW
	 6ivyJoLSGyp3a8Vo7rgsxReQeMywVfdZK6rtQc0y9guHF2aKKY4lOK7FT7wNSbZOOI
	 JKjx29QJy8jHCbrgZlmXXHUpBQFrafVNs8wQ4P8zNuPv8yfBcjHL4sdY8D6T7VmtSH
	 +lQ4TDwrNXPUFapTm45FNyomYsovYDx8QSyMifeeG7Jb4uLm5iydczaKWraTHntjXY
	 uxbDmJ8rmd2YxA/9h5d2LnICm8un/1RxI2kspBRBEMeZ6fTr8yuQiP2ovd0rVnpM6A
	 BSBYZ+wUOEaPA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on panic
Date: Thu, 03 Dec 2026 11:07:38 +0900
Message-ID: <undine-1796263658300348744-a6c3a632da02b14f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202085057.5a08a448@gandalf.local.home>
References: <20261202053440.2609843-1-mhiramat@kernel.org> <20261202085057.5a08a448@gandalf.local.home>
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

On Wed, 2 Dec 2026 08:50:57 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Wed,  2 Dec 2026 14:34:40 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > Persistent ring buffers (configured via reserve_mem= and
> > trace_instance=...@...) are mapped as write-back (WB) cached memory.
> > While x86-TSO keeps caches coherent across CPUs during normal
> > operation, it does not guarantee that dirty cache lines are written back
> > to DRAM before a hard reset triggered on panic (for example,
> > emergency_restart() via acpi_reboot() writing to port 0xcf9, where
> > neither stop_this_cpu() on normal WB memory nor acpi_reboot() flushes
> > CPU caches).
> > 
> > Currently arch/x86/include/asm/Kbuild falls back to
> > asm-generic/ring_buffer.h, leaving arch_ring_buffer_flush_range() as a
> > no-op on x86. On real x86 hardware, a panic-triggered reboot therefore
> > loses dirty cache lines in L1/L2/LLC for the persistent ring buffer: on
> > the next boot, rb_validate_buffer() either detects inconsistent pages
> > ("Ring buffer meta [N] invalid buffer page") and discards the affected
> > CPU buffer, or validates up to a stale commit pointer in DRAM and
> > silently drops the last several milliseconds of trace events immediately
> > preceding the panic.
> > 
> > Implement arch_ring_buffer_flush_range() for x86 using
> > clflush_cache_range() (chunked by SZ_2G to accommodate unsigned long
> > ranges against clflush_cache_range()'s unsigned int size parameter),
> > falling back to wbinvd() if X86_FEATURE_CLFLUSH is not available.
> > Because CLFLUSH/CLFLUSHOPT broadcast across the cache coherence domain
> > and require no IPIs, locks, or sleeping, the panicking CPU can safely
> > write back dirty lines from all halted CPUs in panic/NMI context.
> > 
> > Tested on an x86_64 Intel system with repeated sysrq-c panic reboots:
> > without this change, 0/5 runs preserved a trace_marker written
> > immediately before panic and 1-4 CPUs per reboot reported invalid buffer
> > pages; with this change, 5/5 runs preserved the final pre-panic
> > trace_marker with 0 invalid buffer pages across all 8 CPUs.
> > 
> > Fixes: a494d3c8d539 ("ring-buffer: Flush and stop persistent ring buffer on panic")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

Thanks! BTW, should we ask x86 maintainers to pick this via -tip tree?

Thank you,

> 
> -- Steve
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
