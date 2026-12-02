Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219465;
	b=B+s04kP76GngXw6s6TKCVtIXBgwun32Osa6jXBOLnjFcNz1opXWlLtZWldi/ufohqWU6
	 WK6FyfLKLoS6scAOFn4hXRN72JK79aAbTkc0Mb4HWp7YLTp7USEMVQ3Z13jp3h+KeQHyT
	 Gs1NaF6ltZ3xxt+e83IMJ2DNVEPQHO6G2xQFZHXqegT+6wU7GyW81rVRE58Nw/myLdZLu
	 e0rzj4PGyqaIUBqHhvmsIc3Ibs43EEdzL++GVSC+/WJnXuauFcv1d8AZjn7TnZTxSz5Ph
	 LVa5ld/tbPpCJiPrEqBggDzH4YgVj0mGaK1ISa/Oq9SOUWhlZf6XC7EZK3dYmsrnfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219465;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=f84LLutg8FoA6/K3Xu4qCxzaRNh8yt/CMXiMoUMcap8=;
	b=r5YdJ69xzjnG9OjTduy5Fbr36H0p7nBqeCOImmmebz0COIPAEWrI+WWc7rQ8+6ZX0V0L
	 DpB3Mttr0xbywRLQJBTgx6qZB8PSKeYs3Mg2yFlDfoPUkOqURa6SPAAPqyN5LlCZgDahN
	 GwCvLkzgkcyk8TreOH59e4B3lw2UG1mpLBLmY4K82JBIwrzvGoU2kWRlvZWXo41nDFzBL
	 ECJi9XHgyjfZQo7EKQNq8LdGcIpJ9qDJVxInEiF4+PmBuMlJVeTUXXzZHia676zhUN+g9
	 6AQtMqc2axNuuD5qVRIAV90U0jUPTcYB7BLzouMW6FVzEk0h+x3+u79ScmPUSfvmrPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=gdzh1r7Y;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29271606A327;
	Wed,  2 Dec 2026 13:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29271606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=gdzh1r7Y
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C126E8021B;
	Wed,  2 Dec 2026 13:51:01 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id E90AC8000F;
	Wed,  2 Dec 2026 13:50:58 +0000 (UTC)
Date: Wed, 2 Dec 2026 08:50:57 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>, Vincent Donnefort
 <vdonnefort@google.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on
 panic
Message-ID: <20261202085057.5a08a448@gandalf.local.home>
In-Reply-To: <20261202053440.2609843-1-mhiramat@kernel.org>
References: <20261202053440.2609843-1-mhiramat@kernel.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9wwed88c8bpg4rueo7jr48shdiqq1nuo
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: E90AC8000F
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/1udk6w4rN04wRPiZeniqfFLOiRMzSk94=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=f84LLutg8FoA6/K3Xu4qCxzaRNh8yt/CMXiMoUMcap8=; b=gdzh1r7YX+mVra60D7Qiv3NMv4+gwPz8bkiDh2d1oAYuxmv/wc5grLgfRPRq3cNp1zMRHsmDw+wIY7Xnfy8tH3cUyr0kQnoibt7w62Uk0JoOm6KQ4fqXn+CE/IESaheT1wu1oB3EVeJaaqw8t9bi+gMLBLFVuPABS3H+xVoZu6c=
X-HE-Tag: 1796219458-585848
X-HE-Meta: U2FsdGVkX18+H8STYGoI+foHPHQKhaSccqakdR1WoGanAFrsEP78JKtI9+yfnRB1yuqEqDp4FqMhtpwrE5LkRd1smBNxu5OJ9q0Cpfb+FSO9CSZNpYiA8tsam+uJcZ0S4UfU8yO0XexoVQn10Fp/0gH6BRpxrFr0bJmNROGYD+HdrGCCY58zaOBJirXd7yIsYf6RXuGbmZos+/Ja63EgRPfhbD20xwslGW3n0MnewTwnp5mW/OlFEQUMCgjLfR2DOIqB3hisnrR+0RFBNBQGve7Kcqsgwy6TtPUPVlGymXXdjY1Aq3+jJ496VSity03WsWXYLJG/wsB1oSN5rIMD+1xTCyONmAbzO9r+C1SUt4mxZNdjwnT84pMyJuujr75Mja2Z2OPXTTnoYyeB6UrFxg==

On Wed,  2 Dec 2026 14:34:40 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Persistent ring buffers (configured via reserve_mem= and
> trace_instance=...@...) are mapped as write-back (WB) cached memory.
> While x86-TSO keeps caches coherent across CPUs during normal
> operation, it does not guarantee that dirty cache lines are written back
> to DRAM before a hard reset triggered on panic (for example,
> emergency_restart() via acpi_reboot() writing to port 0xcf9, where
> neither stop_this_cpu() on normal WB memory nor acpi_reboot() flushes
> CPU caches).
> 
> Currently arch/x86/include/asm/Kbuild falls back to
> asm-generic/ring_buffer.h, leaving arch_ring_buffer_flush_range() as a
> no-op on x86. On real x86 hardware, a panic-triggered reboot therefore
> loses dirty cache lines in L1/L2/LLC for the persistent ring buffer: on
> the next boot, rb_validate_buffer() either detects inconsistent pages
> ("Ring buffer meta [N] invalid buffer page") and discards the affected
> CPU buffer, or validates up to a stale commit pointer in DRAM and
> silently drops the last several milliseconds of trace events immediately
> preceding the panic.
> 
> Implement arch_ring_buffer_flush_range() for x86 using
> clflush_cache_range() (chunked by SZ_2G to accommodate unsigned long
> ranges against clflush_cache_range()'s unsigned int size parameter),
> falling back to wbinvd() if X86_FEATURE_CLFLUSH is not available.
> Because CLFLUSH/CLFLUSHOPT broadcast across the cache coherence domain
> and require no IPIs, locks, or sleeping, the panicking CPU can safely
> write back dirty lines from all halted CPUs in panic/NMI context.
> 
> Tested on an x86_64 Intel system with repeated sysrq-c panic reboots:
> without this change, 0/5 runs preserved a trace_marker written
> immediately before panic and 1-4 CPUs per reboot reported invalid buffer
> pages; with this change, 5/5 runs preserved the final pre-panic
> trace_marker with 0 invalid buffer pages across all 8 CPUs.
> 
> Fixes: a494d3c8d539 ("ring-buffer: Flush and stop persistent ring buffer on panic")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve
