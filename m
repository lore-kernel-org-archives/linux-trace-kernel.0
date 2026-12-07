Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637675;
	b=0UK7+wkoQmbOR8RilWM5t8iNUFic0OuDv07RtL58HTb1Q7P6cj64kU9Yym0v3Hep6w9/
	 YWxWAn8ojk7ECpvOc1no4LiIUOsUnh89jq0q4cvCEPT3wEWja2M7P7L9zJ6syOYWWfZfh
	 ff6+CfUQludrMoltoP2D5yev36LAdM27eoIc2HGOKHKRQG9w0iVpC5DtauXh5clidKQe+
	 nwYkSEaJyhoJC0uBOFUzV9armZJS4S8o9E0rpdMuDzpD9bf+st6XQVqfXOQUcDaJPZqfX
	 Fr/TiGv+8dRlPDI6GA/xMo3DeW9emVxbzUItycjrtND86Ze99LokAbBuyaVy7bw9aeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637675;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=YDO/EyGHiMYhO7JEbtuh4eFsjSlV7pqE2Lksk3r1IubRA6mdqY2608zhL/J5ziRnx11Z
	 /FFLFUr+4lOdFnvpHMbcZSt+Cq57qvkPqEJFtFza2dlpfovDHdeSuvru4BZbFlJNiJeMb
	 VqvG96yfZTqpKEQoQ1CzMuMDsBYYAUj19gyqm+GiETU75r8miJwhmSI9LvweU0LrW+rsV
	 tro2u+j7bOzoQ0/4uty+4fhpTDLqin63xTMAcOdqb2e003SSu+J3Q0VRmyzWrA84N4o+r
	 tjcmLL+ZJAYh10PNtQg5UoPF7zfN+EsgQewn3a+eoZ8r+eAiogIYjFGxcF+Gun+hapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uyPmrFBK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u3bNx2K1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42638606A326;
	Mon,  7 Dec 2026 10:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42638606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uyPmrFBK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u3bNx2K1
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=uyPmrFBKoOIaApve7Ys4gpwrjnsirEWyNUeIBoWQl5l2+681mGkQKQzjq1moebmrlq1rT8
	obAOpFCYpFI5fuxiIdtSbtRz2Yuhomcz3Bg6AuPDWS2o79jWDBTjGC1IqpRpuOzvX2GtI9
	Va66sWrboFsKwbr7iwDrEfB/seZ/T+ZL+dSw8wIV83QeAnx6LroYQKMsRSZoFJ1IK+/jgN
	Gw0ig8u6N/3dae5CiC+nxcNH1n2M2gFAQnRJfuW4fWMAPmb7Y2s1a9yX5cvmKeCli7Dhk1
	p6u8ZA1bhegUPvTLu65LtS1WrqBoVDodsKfd0UICwz9949L9TRBaj6IYebvDAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XYr71ZoCKwPFC7LbbTUxRZcIHeb06YcRA7GjG0wEqM=;
	b=u3bNx2K13BXDrXwA+WF/40gx6pO/27r/YIer97QSlbZoTkHyDuRGp7tDPBD2PqZj3GGG6M
	8A42Jem3kG+PXPCw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH 2/2] mm: Generalize page fault trace points
Date: Mon,  7 Dec 2026 11:01:00 +0100
Message-ID: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
In-Reply-To: <cover.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The page fault trace points are only implemented for x86 and riscv.
However, there is some interest in adding this for arm64 as well.

Instead of repeating the same code for each architectures, move these trace
points into mm_account_fault() and make them available for all
architectures.

Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.=
com/
Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.co=
m/
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
 arch/riscv/mm/fault.c |  8 --------
 arch/x86/mm/fault.c   | 15 ---------------
 mm/memory.c           |  9 +++++++++
 3 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 83fc2e93ca48..aac99d23e86e 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -19,9 +19,6 @@
 #include <asm/ptrace.h>
 #include <asm/tlbflush.h>
=20
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 #include "../kernel/head.h"
=20
 static void show_pte(unsigned long addr)
@@ -293,11 +290,6 @@ void handle_page_fault(struct pt_regs *regs)
 	if (kprobe_page_fault(regs, cause))
 		return;
=20
-	if (user_mode(regs))
-		trace_page_fault_user(addr, regs, cause);
-	else
-		trace_page_fault_kernel(addr, regs, cause);
-
 	/*
 	 * Fault-in kernel-space virtual memory on-demand.
 	 * The 'reference' page table is init_mm.pgd.
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index 6e769477bf4d..a6cda486ee15 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -36,9 +36,6 @@
 #include <asm/fred.h>
 #include <asm/sev.h>			/* snp_dump_hva_rmpentry()	*/
=20
-#define CREATE_TRACE_POINTS
-#include <trace/events/exceptions.h>
-
 /*
  * Returns 0 if mmiotrace is disabled, or if the fault is not
  * handled by mmiotrace:
@@ -1454,22 +1451,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 }
 NOKPROBE_SYMBOL(do_user_addr_fault);
=20
-static __always_inline void
-trace_page_fault_entries(struct pt_regs *regs, unsigned long error_code,
-			 unsigned long address)
-{
-	if (user_mode(regs))
-		trace_page_fault_user(address, regs, error_code);
-	else
-		trace_page_fault_kernel(address, regs, error_code);
-}
-
 static __always_inline void
 handle_page_fault(struct pt_regs *regs, unsigned long error_code,
 			      unsigned long address)
 {
-	trace_page_fault_entries(regs, error_code, address);
-
 	if (unlikely(kmmio_fault(regs, address)))
 		return;
=20
diff --git a/mm/memory.c b/mm/memory.c
index 2ea57d557f06..1afb5a1f87d1 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -81,6 +81,10 @@
=20
 #include <trace/events/kmem.h>
=20
+#define CREATE_TRACE_POINTS
+#include <trace/events/exceptions.h>
+#undef CREATE_TRACE_POINTS
+
 #include <asm/io.h>
 #include <asm/mmu_context.h>
 #include <asm/tlb.h>
@@ -6902,6 +6906,11 @@ static inline void mm_account_fault(struct mm_struct=
 *mm, struct pt_regs *regs,
 	if (!regs)
 		return;
=20
+	if (user_mode(regs))
+		trace_page_fault_user(address, regs, flags);
+	else
+		trace_page_fault_kernel(address, regs, flags);
+
 	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
=20
 	if (major)
--=20
2.47.3

