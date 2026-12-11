Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979190;
	b=GjO0NWRHYVKOAfU5sJm2bWa5q0mQYOoFetYWYOHdjbTRjKvS6cdODUiCKt2P1AxhnYpJ
	 oW1N7ROXvrAO93Txv9E4wO324iOk24J0zFNxTxT8dIkxx6Oz/gD13Ca1N6uRDDTN0cuz5
	 ssl7Ss0Aqv7eus3batNo0Hjq03XMOJE0JtK56GOI+uzJHDqCR+0iuUdApNsWCDKnIW0V7
	 MKxB+GvNljzyJ+g7xG1xYBhiarvdGhck5t6MGpyP+Iqo5fXwDrsgxtrCOEAorJepQlmnF
	 iYf8vGxtGfanRmmDU/ZM4jf07jy8bsVq9Gb7jxuoucxe0j36Vq55Np6g2y5ppdtz4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PePyJn5PXPslvThKf4EmPn/maJ4rvnUvvTVrhjKg2Oo=;
	b=S5FQfDKA67KFPAy7OhMgFbGc/4UVIlVrDhVqfx/RSKObLHzdIw7FQE3/HVnLqLyldbJd
	 BQzrZdjF2CNUGw2ZFz3f2ajnTdBFySI7ojHV7MocLHzZ9c3ynfcBOpBjFygUzY4YvwwkH
	 vBuJ9U96QHz5Ti1xVI2B/gVVL5sggsYTRIdUlqwoMa1TEyfqXaXKBjJPXxZ5GusvAhvH/
	 Bu//Z8A1tcghac0zhXZ+dxBeodOrEuzLy1FhB9oF7/q0c/UxGhJ+19sSt7x68SrRgtNWm
	 wJOePlbx47zJXMakyrO88jROiauKijbjYEDIfR6CDORPEI6Wnkd4229teOQfsQY0EoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEDlqt3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9581C606A680;
	Fri, 11 Dec 2026 08:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEDlqt3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3D51F0093B;
	Fri, 11 Dec 2026 08:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979190;
	bh=PePyJn5PXPslvThKf4EmPn/maJ4rvnUvvTVrhjKg2Oo=;
	h=From:To:Cc:Subject:Date;
	b=AEDlqt3K4VMcn9k6pPF5etfz+vC5yZqLkdsmYeqA/byH/+GN/81kCM9nTIM9o01OZ
	 y7BsMyOO9WHOS0VHy+XeiQCAk385zrqzPQMOtj+XFltPa9M+ii6j4+b2x80uFLYy5b
	 UcHrcyEUWRBKcsjvG3dzfRvNoizi8oRHr0p+lbdwDPC/Caee0Q6vLRmCF90nWLTpsO
	 dShs3bBul69HvMYOTY6o47XgsG3bUDN++rLxeRN9h6huDttzZ+BQHIvEKxYvGd142H
	 zC50SoyMaTEAbwATiLQiJOldYUKoSl+CUCnEoVsh22bvlrstTYOuYzpP8P+AkN0IHj
	 Zc8xH1T9T4ZzQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on panic
Date: Fri, 11 Dec 2026 17:53:05 +0900
Message-ID: <20261211085052.19721-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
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

Persistent ring buffers (configured via reserve_mem= and
trace_instance=...@...) are mapped as write-back (WB) cached memory.
While x86-TSO keeps caches coherent across CPUs during normal
operation, it does not guarantee that dirty cache lines are written back
to DRAM before a hard reset triggered on panic (for example,
emergency_restart() via acpi_reboot() writing to port 0xcf9, where
neither stop_this_cpu() on normal WB memory nor acpi_reboot() flushes
CPU caches).

Currently arch/x86/include/asm/Kbuild falls back to
asm-generic/ring_buffer.h, leaving arch_ring_buffer_flush_range() as a
no-op on x86. On real x86 hardware, a panic-triggered reboot therefore
loses dirty cache lines in L1/L2/LLC for the persistent ring buffer: on
the next boot, rb_validate_buffer() either detects inconsistent pages
("Ring buffer meta [N] invalid buffer page") and discards the affected
CPU buffer, or validates up to a stale commit pointer in DRAM and
silently drops the last several milliseconds of trace events immediately
preceding the panic.

Implement arch_ring_buffer_flush_range() for x86 using
clflush_cache_range() (chunked by SZ_2G to accommodate unsigned long
ranges against clflush_cache_range()'s unsigned int size parameter),
falling back to wbinvd() if X86_FEATURE_CLFLUSH is not available.
Because CLFLUSH/CLFLUSHOPT broadcast across the cache coherence domain
and require no IPIs, locks, or sleeping, the panicking CPU can safely
write back dirty lines from all halted CPUs in panic/NMI context.

Tested on an x86_64 Intel system with repeated sysrq-c panic reboots:
without this change, 0/5 runs preserved a trace_marker written
immediately before panic and 1-4 CPUs per reboot reported invalid buffer
pages; with this change, 5/5 runs preserved the final pre-panic
trace_marker with 0 invalid buffer pages across all 8 CPUs.

Fixes: a494d3c8d539 ("ring-buffer: Flush and stop persistent ring buffer on panic")
Cc: stable@vger.kernel.org
Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Use min() instead of min_t() and change 'size' to unsigned long.
 - Add Reviewed-by from Steven Rostedt.

Link to v1: https://lore.kernel.org/all/20261202053440.2609843-1-mhiramat@kernel.org/

 arch/x86/include/asm/Kbuild        |  1 -
 arch/x86/include/asm/ring_buffer.h | 31 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 arch/x86/include/asm/ring_buffer.h

diff --git a/arch/x86/include/asm/Kbuild b/arch/x86/include/asm/Kbuild
index 47ef8cb482e3..b26bdb0f3699 100644
--- a/arch/x86/include/asm/Kbuild
+++ b/arch/x86/include/asm/Kbuild
@@ -14,5 +14,4 @@ generic-y += early_ioremap.h
 generic-y += fprobe.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
-generic-y += ring_buffer.h
 generic-y += kexec_handover.h
diff --git a/arch/x86/include/asm/ring_buffer.h b/arch/x86/include/asm/ring_buffer.h
new file mode 100644
index 000000000000..fbeb00125e49
--- /dev/null
+++ b/arch/x86/include/asm/ring_buffer.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _ASM_X86_RING_BUFFER_H
+#define _ASM_X86_RING_BUFFER_H
+
+#include <linux/cacheflush.h>
+#include <linux/minmax.h>
+#include <linux/sizes.h>
+#include <asm/cpufeature.h>
+#include <asm/special_insns.h>
+
+/* Flush cache on persistent ring buffer */
+static inline void arch_ring_buffer_flush_range(unsigned long start,
+						unsigned long end)
+{
+	if (start >= end)
+		return;
+
+	if (!cpu_feature_enabled(X86_FEATURE_CLFLUSH)) {
+		wbinvd();
+		return;
+	}
+
+	while (start < end) {
+		unsigned long size = min(end - start, SZ_2G);
+
+		clflush_cache_range((void *)start, size);
+		start += size;
+	}
+}
+
+#endif /* _ASM_X86_RING_BUFFER_H */
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
