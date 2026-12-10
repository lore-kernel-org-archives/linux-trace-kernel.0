Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891869;
	b=qDfiW6lmlfOXvlsdGKpi5WcR0WVUnRpj2vaQpoCvu8ccRE0mGRR1wLjGSatoD/CDrfrt
	 wJ7HhZ7+o6DXUFVnhCDpz78s1ABKw68V7V7ka/gsklnt+hcG5pmmgd+1/9FBsMsm5Nzd5
	 V9aISuvr7UISaY4fJMqzJZ/VokOx+wWyZ6dg5aITkH7AHqGoL9R5UwOdbbrAMSdF3aVtc
	 8Li3oULW499JPMZw0p70KFckka8UFBIjO64465G12gkqtYpJ3NUGiBF0x2yk6ZVWjlfnY
	 X1PDxf2ZMtm5o69nS34UVoIYj84kFcAV1eQMW9SX/XhYi5b4P1EvMl1nlzeZcRNE/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y3NbN033EKSXMB79c3rfklUTgvU1BuVIbWNpTa5uuco=;
	b=WnC/08bNKJq+UXjMwmym5aGdsgWvzIrGuSkv6zkJk3drAyV7CpZYe1FdJcDocVfMhU5V
	 4prpXJEC6+oIy4WU3amwenpiYqqlR3ra25zhxAgfXx/wj+/7v5ph9lKtmi0Fs5hE7XoKS
	 V7L+os36/E/auhp+FV4AsJth/VZNiyTs/oepI4EUmR7+Yae+SMYQ65YVX9Hj198W5tt6X
	 BgvTOH/DyYpVujC9TTowbX6ZTOrbL60fIkWzNfYsyZJo08UcRGZb5dkwqm8yFCzOF6Chd
	 vmzy0pbEVVgalByrwM97bZgKSxw+PTyCWVbzEPmjbBMs8gaODIiejwFxCsbeWKA20Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEGa5HOy;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5D6606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEGa5HOy
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso13714335e9.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891867; x=1797496667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y3NbN033EKSXMB79c3rfklUTgvU1BuVIbWNpTa5uuco=;
        b=jEGa5HOyVjHkrSXJC4l/oUQgw6HWdVqZcoJcwyrhYB3f4K/FQX0VeFQyeb9v9E0D02
         bBxRCLIhmU94zySm8oEWce9uRPXqKGfU6jYupD484r27X/KeFTRoO7y7MlSPMWV3PxWy
         lP1/F+9USvz0fgvbnTeAs+8GjXybaMGWKkcCha3kN0PsZumlNOjh4ExWBG+C8GNxS8g+
         ba1m8u2wySOXJk6eUEAEckSbkSAqJh3WsOUMDLZRVX8nb+oOMZcRByHmOUChlwlUhkMw
         wpphXl2d7kfnXzeRVciqWFwNGWMb8kvJNxuF3Lrw51d5J6iMDhT25v5abhwIFyJDstpZ
         o0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891867; x=1797496667;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3NbN033EKSXMB79c3rfklUTgvU1BuVIbWNpTa5uuco=;
        b=yrKt5GtnajIKX5LvHAhfILUof5CJKDyXT5EAKBV7sAC4RukmDNpkbDuzNrJ8lfKsKP
         vamBdRZ4oU4+fO5GM9HAAx3CYLD/RgvCwDG8OBSxrwwyy0TwleR6HINap7ARWGNKnqlW
         B3JlJOe1GdLrgGNVs072+y10uSgivPuSBvTPk3L3eZEPSt4D++VcRFya6v9Pd+TWR553
         jUdIhScI5Cj3VasktSVs/6gJJphU1LUkmVHsOf4xXSSbWuMQr3741A/HVQruYi1GE2bk
         ACkHWmyNQ1LzZ9nXjLO6aiu1YGwL2Pt9KDj0aAYaVquJlpsgATgZKACEfBThDNkh/4KE
         gOqQ==
X-Forwarded-Encrypted: i=1; AL+hErG7ohoSXdqz3CCJI01KtgdsOvz7FqbnvCAv0vxAYzK5axX8T21XKRF0/2jWPzzujWR3Va8QRD2jCL0XFcK8ZXUrKvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DT5VlG4o9Wnzjw77G4Q56LVotsHc1S/v/IUdVshZqtaaXwabC
	sdXo5E64qmeKPOfh7CRcb582ymcRlwEgAWttOsTDCjF7nvu1rGFe710O
X-Gm-Gg: AZFdTZfvybC/9rM+OP/hepZeCayP8U3AJgoWp99lq7GAZLu5q1l5tVnNR4QnbRzeKGe
	22IwRG5IEccH4xmtpMCfqwYcQFkHnrAnbDpTRiuSEWs3bURKsm3ITZVqO0Vk1qPnPtl2FiJiQDi
	FTgeXVZYNBpKzpe26eYjZ93PVR+0w3+XxAR5bJ9RyrRlqHq+BzxKbsozYbjo2+yALZ9x52SHntm
	2jRUMbK4UK265mNR7KhHteMTT5Y9koC4Qq1+bDIWJmcNd9xsX7BWCcEHqgc60l+LCu1z+68Ff5f
	I/LHcdTWrVXomc62wOaKD10LbJq66Vg/dGxhupVr7MqWWBMbwN8eyzQLMKpGSWzqnHkzYvCT75c
	LJpeRurcadZCPT3xY5nldnhbXZXhWySQVTfgJuQANj++3K0INMgbmAQk8ey1sGh5lDIUHbjLk/E
	pKW1aBFRhTDcNC92ZKtaa6oNS4hXydOraPk9Ww4CJ1teSxS/WsUlcl3PzosMVCcK5s78yy17STt
	mileEQX0207FxS4ZM3INEGfqi4Ftwz3qBci78HUgwEeZlFSKmuCgykRcdLTd23qj+Rq43uIdN01
	2aTISlXAnclKoiXM3J2VyQM+IJ44nLfaAEkynHpsCLVzFvwUs8r5rHfZre0j8olTPQ==
X-Received: by 2002:a05:600c:4f45:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bc21d16c25mr9157485e9.24.1796891867152;
        Thu, 10 Dec 2026 00:37:47 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm18226795e9.3.2026.12.10.00.37.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:37:46 -0800 (PST)
Date: Thu, 10 Dec 2026 08:37:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H . Peter Anvin"
 <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on
 panic
Message-ID: <20261210083741.2005add9@pumpkin>
In-Reply-To: <20261202053440.2609843-1-mhiramat@kernel.org>
References: <20261202053440.2609843-1-mhiramat@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
> ---
>  arch/x86/include/asm/Kbuild        |  1 -
>  arch/x86/include/asm/ring_buffer.h | 31 ++++++++++++++++++++++++++++++
>  2 files changed, 31 insertions(+), 1 deletion(-)
>  create mode 100644 arch/x86/include/asm/ring_buffer.h
> 
> diff --git a/arch/x86/include/asm/Kbuild b/arch/x86/include/asm/Kbuild
> index 47ef8cb482e3..b26bdb0f3699 100644
> --- a/arch/x86/include/asm/Kbuild
> +++ b/arch/x86/include/asm/Kbuild
> @@ -14,5 +14,4 @@ generic-y += early_ioremap.h
>  generic-y += fprobe.h
>  generic-y += mcs_spinlock.h
>  generic-y += mmzone.h
> -generic-y += ring_buffer.h
>  generic-y += kexec_handover.h
> diff --git a/arch/x86/include/asm/ring_buffer.h b/arch/x86/include/asm/ring_buffer.h
> new file mode 100644
> index 000000000000..2f0c03b009d0
> --- /dev/null
> +++ b/arch/x86/include/asm/ring_buffer.h
> @@ -0,0 +1,31 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#ifndef _ASM_X86_RING_BUFFER_H
> +#define _ASM_X86_RING_BUFFER_H
> +
> +#include <linux/cacheflush.h>
> +#include <linux/minmax.h>
> +#include <linux/sizes.h>
> +#include <asm/cpufeature.h>
> +#include <asm/special_insns.h>
> +
> +/* Flush cache on persistent ring buffer */
> +static inline void arch_ring_buffer_flush_range(unsigned long start,
> +						unsigned long end)
> +{
> +	if (start >= end)
> +		return;
> +
> +	if (!cpu_feature_enabled(X86_FEATURE_CLFLUSH)) {
> +		wbinvd();
> +		return;
> +	}
> +
> +	while (start < end) {
> +		unsigned int size = min_t(unsigned long, end - start, SZ_2G);

min() not min_t().

I'd use 'unsigned long size' as well.
Or just change clflush_cache_range() to take an 'unsigned long' size.

David

> +
> +		clflush_cache_range((void *)start, size);
> +		start += size;
> +	}
> +}
> +
> +#endif /* _ASM_X86_RING_BUFFER_H */

