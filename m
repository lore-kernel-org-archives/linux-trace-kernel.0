Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348913;
	b=Qq+PJqsl231D4aTOEqBr8WXZHNT7Kj61fDNXTMB6hTQdi8wQx2np4uvOtPRA3rdfTIZf
	 /PPpcSxnEETqcr4dK6px6UhcZ2+HDu5t2O/RWW14bzgGu73nX3l/8mm/M/0QfNfEy8feX
	 3+NS776E3aECS49QXDyj/7pS/QwI+UVcEHXaBMrdNCQTnsC4XmHmDYB7Li53mJKiNBiej
	 CUswgwdTo0oCzqx39TDJUygZgasvcmHfBB5a7BigJMLIdOdtbS730+c7NDjMz4Cr7vHzh
	 fpBrpvAXa67fgQhK0qLQE0bzBsT65Yl8QsJtW2Ti8K0jfHjhoj+Pi6zDBMKZc/koLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g1AxiPogsvDhQ3y6U4lR25bGBR/S6xMSwqhUpmYaF8I=;
	b=g6lRb+/nF3a+DPNSIl6bzg1fKWxTFyUhUrz8vGTW/sIi6aRw6INwwDtN5N1x3SemX+j8
	 vZ9up1qBr0ih4kG/UuS4XwaN/NcDDiGnMflzyFqg0v14YRwmFTT2eRYd9EjzZ6u2RGLIg
	 IkaOpQjRnSO6i6Tx5uskaplSCglL+48q68BzKsHQPfIYEzOFkeS6WHzerkvSNk3OWkv73
	 Mzu1e9QCPGVz/3iy2z8IQjG+SYxcFOF/sq8yjlUbOYDYWE3yss2g9RaYCFH3iqdeIlXAD
	 2BIuL3LN5gyPY7XMOZ11BESrCiW9ez3elv6djkiYGgcJQNLuZh6ttZFuziwt0ZtY6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYOkDsrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735AB606A31D;
	Tue, 15 Dec 2026 15:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYOkDsrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335DB1F00936;
	Tue, 15 Dec 2026 15:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348913;
	bh=g1AxiPogsvDhQ3y6U4lR25bGBR/S6xMSwqhUpmYaF8I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AYOkDsrN+izUb2ZslFdl5ZYeASWafPyKQKLboIXR8X0qTk/tnKqO2qGpiFFN78J4p
	 9AsVA0TjwdbTxg/dmWu9DVJjJRtLCY34CPnd17IAA0wdWoJ/BnvzwPVGjTXWJVRtD+
	 HfRw3BwXaGdREpEiAczueL4jcu0d6aRo2GhfUA7ZN7hNH3kqQhqjGNZ0WuZa4Pv9sv
	 7mH9Mk22KcDk6zqDdh5xTxPE+Sbp4jYP+Jv8+mQyjGV0NKhtbY1IMSOqU4z0AMTLC6
	 yGKKUP7spCgb4T185O4Vzu9ahTohK1cRgvFjGPyg2nHauXChXJxGUWsNa8pgV0jVny
	 b4Tw6cE53Ft4A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] x86/tracing: Flush persistent ring buffer cache on panic
Date: Wed, 16 Dec 2026 00:35:08 +0900
Message-ID: <20261215153310.55349-3-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261215153310.55349-1-mhiramat@kernel.org>
References: <20261215153310.55349-1-mhiramat@kernel.org>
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

Persistent ring buffers (configured via memmap= or reserve_mem= with
trace_instance=) are per-CPU buffers mapped as write-back cached memory.
On panic, after other CPUs are halted, dirty cache lines for all CPUs'
buffers must be written back to DRAM before reboot so the next boot can
validate and read the trace data.

Currently x86 does not flush the cache on panic, so the most important
last trace entries written right before a panic can be lost on reboot.

Implement arch_ring_buffer_flush_range() on x86 using
clflush_cache_range(), which broadcasts across CPUs without needing IPIs
in panic context. Note that if X86_FEATURE_CLFLUSH is unavailable, it
cannot flush the cache and simply warns once.

Fixes: a494d3c8d539 ("ring-buffer: Flush and stop persistent ring buffer on panic")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Tested on an x86_64 Intel system with repeated sysrq-c panic reboots:
without this change, 0/5 runs preserved a pre-panic trace_marker and 1-4
CPUs reported invalid buffer pages; with this change, 5/5 runs preserved
the final trace_marker with 0 invalid buffer pages across all 8 CPUs.

Changes in v3:
 - Drop the SZ_2G chunking loop now that clflush_cache_range() takes size_t.
 - Drop the wbinvd() fallback; warn once and skip if X86_FEATURE_CLFLUSH is
   unavailable, and document this in Documentation/trace/debugging.rst.
 - Trim the commit log to be concise and clarify the per-CPU buffer goal.
Changes in v2:
 - Use min() instead of min_t() and change 'size' to unsigned long.
 - Add Reviewed-by from Steven Rostedt.
---
 Documentation/trace/debugging.rst  |  5 +++++
 arch/x86/include/asm/Kbuild        |  1 -
 arch/x86/include/asm/ring_buffer.h | 24 ++++++++++++++++++++++++
 3 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 arch/x86/include/asm/ring_buffer.h

diff --git a/Documentation/trace/debugging.rst b/Documentation/trace/debugging.rst
index bca1710d92bf..4b4d002c511d 100644
--- a/Documentation/trace/debugging.rst
+++ b/Documentation/trace/debugging.rst
@@ -138,6 +138,11 @@ layout and mark the buffer as invalid.
 
 NB: Both the mapped address and size must be page aligned for the architecture.
 
+NB: On x86, flushing the persistent ring buffer cache on panic requires CPU
+support for ``CLFLUSH`` (present on all x86_64 and SSE2-capable 32-bit CPUs).
+On older x86 CPUs without ``CLFLUSH``, cache flushing on panic is skipped with
+a warning and recent trace data may be lost across a reboot.
+
 Using trace_printk() in the boot instance
 -----------------------------------------
 By default, the content of trace_printk() goes into the top level tracing
diff --git a/arch/x86/include/asm/Kbuild b/arch/x86/include/asm/Kbuild
index 8414d0124381..13a7cceadbf6 100644
--- a/arch/x86/include/asm/Kbuild
+++ b/arch/x86/include/asm/Kbuild
@@ -13,5 +13,4 @@ generated-y += cpufeaturemasks.h
 generic-y += early_ioremap.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
-generic-y += ring_buffer.h
 generic-y += kexec_handover.h
diff --git a/arch/x86/include/asm/ring_buffer.h b/arch/x86/include/asm/ring_buffer.h
new file mode 100644
index 000000000000..ea7e896a67f0
--- /dev/null
+++ b/arch/x86/include/asm/ring_buffer.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _ASM_X86_RING_BUFFER_H
+#define _ASM_X86_RING_BUFFER_H
+
+#include <linux/cacheflush.h>
+#include <linux/printk.h>
+#include <asm/cpufeature.h>
+
+/* Flush cache on persistent ring buffer */
+static inline void arch_ring_buffer_flush_range(unsigned long start,
+						unsigned long end)
+{
+	if (start >= end)
+		return;
+
+	if (!cpu_feature_enabled(X86_FEATURE_CLFLUSH)) {
+		pr_warn_once("x86/tracing: CLFLUSH is not supported; cannot flush persistent ring buffer cache\n");
+		return;
+	}
+
+	clflush_cache_range((void *)start, end - start);
+}
+
+#endif /* _ASM_X86_RING_BUFFER_H */
-- 
2.43.0
