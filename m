Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814800;
	b=rkn29Opx9aYm5gO1x2LxPsuEp3ACH/lzoFlCDJ5yz0BE6mPHpWq3Jxv8ivbD5+gF6AiV
	 ug7dy6PNIRGTWLD1PN+hVZm+wRL8/LwFJ9rv2DN+Diw9bUoF4iwVmPR+s6JtrG7RUs46a
	 N6//nqle5U1vSxwDU/PXdxiA5Tq8taoCrgHDhdwgkePXIPecqDoBHTjavObFEBBcoctvD
	 BWEop55xNaj5IUdyuyOgkAyDQrXTgyTFWvR0Jora89Yiv7OjQteFmMmVNmqNlSN5cvS5C
	 YKpTamRHeS8aqKvQmRqHeSlx5WcOdMqF+nr+WnSfRfnVFOQJemZdCyYE4w+v4ayeBqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:To:Cc:X-Mailer;
	bh=NZCkT3QPCssoP75UH8gUTGSqdqvX1+5iVKl2qUY4uRo=;
	b=GloGy5WH8SxuIe7Pn62pAOqNSNjuWDbU7a63utwo8iqFKXe8ey2y1qs8wAABdz0cCR+n
	 rguBUZ+TyOjITvX9gSeaV4fd4nOlD91I5IN/jPEeJkIglbnOpKqh71y6IwJsTYUtvjozU
	 2ys5mitaMnaYsP3m8ZX9dV9MjmBulAd/onyq/Lwi/KpbwilBpzoAUhheg4h73LOT44ZX8
	 znGXHLAa1fTG1RAMO+idMEnn5sG8gsv7YEdJAu1OxQpeftKdSmuNgoqz5HF9ofBP+GE60
	 AhC6iEfT2Xu6h0t+JWUOkWtiK4YA+ExQUOMBeZzMwZBEtj4vXzg1QCOYdqhEhW5R2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ffyfd40G;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A29606A32F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A29606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ffyfd40G
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so118654066b.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814798; x=1797419598; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NZCkT3QPCssoP75UH8gUTGSqdqvX1+5iVKl2qUY4uRo=;
        b=Ffyfd40GiX8p5W1xI5hEznCwPYWnnqRBRblqBLdgAGkvCS5/N3BjMd7rW3ihXLfYGa
         a4Pd7zswZhtRjxh6TWriqHi/wXv+DjyF0xlYNqMIVWzfxzwNT/Y5f+N7j5Satjft3uVW
         jsGKym7q4o9r0eIOTZFct68mIRcgUPums0pnw7Tzpoe9QVWbucwInYr+Wvw8maoBKSae
         Kt5A1ap2RmyDSw9TWOqVl3F+8eWEcBOL+7n0e9eN/1MceMQnsg/hFQ0YVd48itKcT/dX
         M/JQaaPtMUSH51VO3u9/Y1tGYva6g4D6r2rGbHO7uzSI1Z31PJogrLftJ/O+c1Y/SNYM
         5ekw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814798; x=1797419598;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NZCkT3QPCssoP75UH8gUTGSqdqvX1+5iVKl2qUY4uRo=;
        b=a32+siJxRcQoqJcIcBfX4hPSigIzQIIAtUKEWy7xvMqe8HdExsR+vJhsZYRhplhiSw
         hT5MzhR+sVeHCUU68RJ6E/MmELEvywSrrPAj0Vr2PkfFBfMFLNWnr8zn3Z2wfpNsxzJC
         /4c9gnahFRbDbqo1D19FBJV3RfQ6LfCmoNMjnXR0W3hhZl17GdFWNCtfQwzuzMnZBmAJ
         5Wd2537SDcXf/WycBCL8X10TYSr8b+XjIuW7gMTmXbK1yMpI0/+9oOfrs1Kv0YQhA6vB
         a3JZCOhPY3DFNXuEDvX2CFUo5MJ7ACkgY+2BZ+60ayrqObMtV/Op7NIvOBD7a9XeVSm2
         3bKw==
X-Forwarded-Encrypted: i=1; AL+hErE+og726NsWpF6tIWTItoWonkMQJmc0cczj6nfUt2JmD/L00jL4e04zlXeDM9cF1F39FpsTnDQS68PuerCrxIDp0eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh0fKCh8J5oaSHhJHmKtqLSA3c8n4SZCQ9wG6uWPfj+WLaL+g3
	aW2KVLTtMLKEB0h8BNKPS5of1jbm2FPFV5ilPvXfheg/j4xJ9rDLsZkU
X-Gm-Gg: AZFdTZdXCO/EKBs3Ds7mrIqi4KR4Sqb9Vvvbc6IVwxLJBfqjCN9HAzR62is1vMmSfjr
	OksAwNki2jdoBJiEvtCqLu3SeiI5Y0pJjLkbvUsAdDVTWErmcZlhMayW+R85PfYQ/66+P7XDJxv
	BVkTLvjEJ8+NWpjsJiiyvNYxtXBRhFDxRfVW/Ky6R1jiY6wouG4vRCNM2irIuulY3MrFOOMy/2i
	VMRnzIidlvKj866K77DSXRCtG4rWNp0Hr/3hFrI3rsIwv8ZAuALdqmMIczmHV1TUFGMbx6/8ALU
	gc7/0G2K8/v0/k9E8KPxrGwwnOW8q4epBI7dMbkWHZIS2xOPs8aJgoPsWkfGbwB5ROzTgrHJYIa
	HGbNtcVWWzVHQrsDxidLiQAVvQyX2RZdaby+c1o07xarICV/BJlPdnHwrVHPUFBGr5TBDvZ8N7E
	xFeJsg/4UIPeIfAatX+0+cfotojLHoCCWuBwGBwskhqoAQLBGfaFWYouFtWnaKewvVsAYb8qSpz
	1DF80JVX8xj5yunJOP9AZw7O/asc6xpuOllIc0epdXAHV5YUw3aoUoGGasy6JaiA2SAiQcuFD34
	AB5d+opCk8M0aaC+bqRPOLX8UAce6CMod7Ql4DgzXJBAAG1cBaHjBI0UtNAAbK4=
X-Received: by 2002:a17:907:1610:b0:c51:37ec:380f with SMTP id a640c23a62f3a-c5595e02372mr194961666b.0.1796814797848;
        Wed, 09 Dec 2026 03:13:17 -0800 (PST)
Received: from [127.0.1.1] (89-65-152-218.dynamic.play.pl. [89.65.152.218])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm69047966b.61.2026.12.09.03.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:13:17 -0800 (PST)
From: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
Date: Wed, 09 Dec 2026 12:13:06 +0100
Subject: [PATCH RESEND v8] riscv: mm: Trace TLB flush requests
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-tlb_tracepoint-v8-1-c724fb68536a@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <rkrcmar@ventanamicro.com>, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, 
 Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
X-Mailer: b4 0.14.3

Make RISC-V TLB flush requests observable together with the
architecture-specific context available when the request reaches
the RISC-V implementation.

The generic tlb:tlb_flush event provides reason and page-count
information. At the RISC-V implementation level, additional
context is available, including the invalidation range and stride,
ASID, target CPU mask, and invalidation scope.

This context is useful for debugging and workload analysis. The
target CPU mask shows the address-space CPU footprint involved in
an invalidation, while range and stride distinguish requests at
different mapping granularities. The ASID and scope help correlate
requests with MM, scheduler, IPI, and firmware activity.

Add riscv_tlb:riscv_tlb_flush_request in flush_tlb_all() and
__flush_tlb_range(). Record start, size, stride, ASID (or the
no-ASID sentinel), whether an mm is associated with the request,
the target CPU mask and its weight, and the derived scope.

Record the complete target mask because CPU identity cannot be
reconstructed from a count. Calculate its weight from the recorded
bitmap so both fields agree even if mm_cpumask() changes during
recording.

The event describes an invalidation request before dispatch. It
does not report whether a remote flush uses SBI RFENCE or Linux
cross-CPU coordination, since that choice is effectively established
during initialization rather than made for each request.

The address field (start) may contain kernel virtual addresses
for flushes involving kernel mappings. Require perf tracepoint
permissions even for counting-only events, since perf filters
could otherwise reveal address information through event counts.

Tested on QEMU virt with OpenSBI using local and shared-mm
mprotect()/munmap() workloads, exercising single, range, and
address-space invalidations. A MADV_PAGEOUT reclaim workload
exercised global flushes. All four scope values were observed.

Confirmed that trace-cmd records the event and that perf can count
it with sufficient privileges. With perf_event_paranoid=0,
unprivileged attempts to count the event using perf were denied,
as intended.

Document the event fields, request semantics, limitations, and
usage through tracefs and userspace tracing tools.

Tested local and shared-mm invalidations with
CONFIG_UBSAN_ALIGNMENT=y on QEMU virt without tracepoint-related
alignment warnings.

Built with and without CONFIG_PERF_EVENTS.

Built and verified the RISC-V HTML documentation.

Signed-off-by: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
---
Add a RISC-V tracepoint for observing TLB invalidation requests
before they are dispatched by the architecture-specific
implementation.

The generic tlb:tlb_flush event describes TLB flush activity using
reason and page-count information. The RISC-V event records
additional context, including the invalidation range and stride,
ASID, target CPU mask and its weight, and derived request scope.

This context helps correlate TLB invalidation activity with MM,
scheduler, IPI, and firmware activity. The event describes the
request rather than the execution backend. SBI RFENCE versus Linux
cross-CPU coordination is effectively determined at initialization
rather than selected independently for each request.

The target CPU mask weight is derived from the recorded bitmap to
keep both fields consistent under concurrent mm_cpumask() updates.
Since the address field (start) may contain kernel virtual
addresses, the event requires perf tracepoint permissions even
for counting-only access.

Tested on QEMU virt with OpenSBI using local and shared-mm
mprotect()/munmap() workloads. A MADV_PAGEOUT reclaim workload
on QEMU virt with APLIC+IMSIC exercised global flushes. All four
scope values -- single, range, address-space, and all -- were
observed.

Confirmed trace-cmd recording and privileged perf counting.
With perf_event_paranoid=0, unprivileged attempts to count the
event using perf were denied, as intended. The kernel was built
with and without CONFIG_PERF_EVENTS.

Tested local and shared-mm invalidations with
CONFIG_UBSAN_ALIGNMENT=y on QEMU virt without tracepoint-related
alignment warnings.
---
Changes in v8:
- Rebase on the current RISC-V for-next branch (c9b3feb61e61)
- Add documentation describing the trace event fields, request
  semantics, limitations, and usage.
- Link to v7: https://lore.kernel.org/r/20261019-tlb_tracepoint-v7-1-4cc3e99d387a@gmail.com

Changes in v7:
- Rename the tracepoint header to asm/tlb_trace.h to make its
  purpose explicit, as suggested by Steven Rostedt.
- Link to v6: https://lore.kernel.org/r/20261018-tlb_tracepoint-v6-1-14476427870f@gmail.com

Changes in v6:
- Change the scope field from u8 to u32 to ensure the dynamic
  CPU mask is properly aligned for bitmap operations.
- Verify local and shared-mm TLB flush tracing with
  CONFIG_UBSAN_ALIGNMENT=y on QEMU virt.
- Link to v5: https://lore.kernel.org/r/20261017-tlb_tracepoint-v5-1-256fb5393a7f@gmail.com

Changes in v5:
- Move the architecture-specific trace event definition under
  arch/riscv/, as requested by Steven Rostedt.
- Calculate target_mask_weight from the recorded CPU mask to
  keep both fields consistent under concurrent updates.
- Require perf tracepoint permissions for counting-only access,
  since the event may expose kernel virtual addresses.
- Link to v4: https://lore.kernel.org/r/20261015-tlb_tracepoint-v4-1-f238a2bd8f7e@gmail.com

Changes in v4:
- Drop unrelated whitespace-only changes in arch/riscv/mm/tlbflush.c.
- Link to v3: https://lore.kernel.org/all/20261015-tlb_tracepoint-v3-1-eef305a3bb63@gmail.com/

Changes in v3:
- Rebase on current RISC-V for-next.
- Thanks to Jisheng Zhang for pointing out that SBI RFENCE versus Linux
  cross-CPU coordination is effectively a system-wide choice established
  during initialization rather than a per-request decision.
- Drop the local/SBI RFENCE/cross-CPU path field.
- Rename the event from riscv_tlb_flush_path to
  riscv_tlb_flush_request and refocus it on the semantic TLB
  invalidation request.
- Emit one request event independently of the mechanism subsequently
  used to perform the invalidation.
- Address checkpatch.pl --strict alignment issues.
- Link to v2: https://lore.kernel.org/r/20260830-tlb_tracepoint-v2-1-e3c88c24df5b@gmail.com

Changes in v2:
- Use trace_call__riscv_tlb_flush_path() after the explicit
  trace_riscv_tlb_flush_path_enabled() check to avoid a second
  tracepoint static-key test, as suggested by Steven Rostedt.
- Link to v1: https://lore.kernel.org/r/20260829-tlb_tracepoint-v1-1-dfdaede7e741@gmail.com
---
 Documentation/arch/riscv/index.rst     |   1 +
 Documentation/arch/riscv/tlb-trace.rst | 137 +++++++++++++++++++++++++++++++++
 arch/riscv/include/asm/tlb_trace.h     | 103 +++++++++++++++++++++++++
 arch/riscv/mm/tlbflush.c               |  45 ++++++++++-
 4 files changed, 282 insertions(+), 4 deletions(-)

diff --git a/Documentation/arch/riscv/index.rst b/Documentation/arch/riscv/index.rst
index ac535c52d509..a5450811e4af 100644
--- a/Documentation/arch/riscv/index.rst
+++ b/Documentation/arch/riscv/index.rst
@@ -9,6 +9,7 @@ RISC-V architecture
     boot
     boot-image-header
     vm-layout
+    tlb-trace
     hwprobe
     patch-acceptance
     uabi
diff --git a/Documentation/arch/riscv/tlb-trace.rst b/Documentation/arch/riscv/tlb-trace.rst
new file mode 100644
index 000000000000..c664df20d7ef
--- /dev/null
+++ b/Documentation/arch/riscv/tlb-trace.rst
@@ -0,0 +1,137 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+========================
+RISC-V TLB Flush Tracing
+========================
+
+Overview
+========
+
+The RISC-V Linux kernel provides the
+``riscv_tlb:riscv_tlb_flush_request`` trace event to observe TLB
+invalidation requests at the architecture-specific implementation.
+The event records the virtual address range, stride, ASID, target CPU
+mask, and derived request scope.
+
+This information can help correlate TLB invalidation requests with
+memory management, scheduler, IPI, and firmware activity. The event
+reports the request before dispatch; it does not identify the mechanism
+used to carry it out or confirm that a particular hart invalidated its
+TLB. In particular, it does not distinguish SBI RFENCE from Linux
+cross-CPU coordination.
+
+Event fields
+============
+
+``start``
+    Starting virtual address supplied with the invalidation request.
+    It is not a meaningful range boundary for a full global flush.
+    Requests involving kernel mappings may contain kernel virtual
+    addresses.
+
+``size``
+    Size of the requested range in bytes. ``FLUSH_TLB_MAX_SIZE``
+    denotes a full-range invalidation.
+
+``stride``
+    Invalidation granularity supplied to the RISC-V implementation.
+    It may be zero for a full global flush.
+
+``asid``
+    Address-space identifier, or ``FLUSH_TLB_NO_ASID`` when no ASID
+    is specified. ASIDs can be reused and must not be treated as
+    persistent identifiers of address spaces.
+
+``has_mm``
+    Whether the request is associated with an ``mm_struct``.
+
+``target_cpus``
+    CPU mask associated with the request. For an mm-associated
+    request, it reflects the relevant address-space CPU mask;
+    for a global request, it reflects the online CPU mask supplied
+    at the tracepoint. It does not prove which CPUs or harts
+    actually performed an invalidation.
+
+``target_mask_weight``
+    Number of CPUs in the recorded ``target_cpus`` bitmap.
+
+``scope``
+    Derived invalidation scope:
+
+    * ``single``: a range no larger than one stride.
+    * ``range``: a range larger than one stride.
+    * ``address-space``: a full-range request with an associated
+      ``mm_struct``.
+    * ``all``: a full-range request without an associated
+      ``mm_struct``.
+
+Using the event
+===============
+
+The event is available through tracefs when kernel event tracing is
+configured. The commands below assume tracefs is mounted at
+``/sys/kernel/tracing`` and are run with sufficient privileges.
+
+Inspect the available event fields::
+
+    # cat /sys/kernel/tracing/events/riscv_tlb/riscv_tlb_flush_request/format
+
+To record requests, clear the current trace buffer and enable the event::
+
+    # cd /sys/kernel/tracing
+    # echo > trace
+    # echo 1 > events/riscv_tlb/riscv_tlb_flush_request/enable
+
+Run a workload that changes memory mappings or permissions, for example
+one using ``munmap()`` or ``mprotect()``. Then disable the event and
+read the buffer::
+
+    # echo 0 > events/riscv_tlb/riscv_tlb_flush_request/enable
+    # cat trace
+
+``trace_pipe`` can be used instead of ``trace`` to consume events as
+they occur. Clearing ``trace`` affects the current tracing instance;
+avoid doing so while another tracing session is using it.
+
+Example output
+==============
+
+The following lines were captured in separate QEMU ``virt`` test runs.
+Addresses, ASIDs, CPU masks, and timestamps depend on the workload and
+system configuration::
+
+    tlb_workload-ri-290 [000] ...5. 748.436198: riscv_tlb_flush_request: start=0xfffffffffff000 size=0x1000 stride=0x1000 asid=0x158 has_mm=1 target_mask_weight=1 target_cpus=00000000,00000001 scope=single
+    tlb_workload-ri-290 [000] ...1. 748.580051: riscv_tlb_flush_request: start=0x7fff891e2000 size=0x20000 stride=0x1000 asid=0x158 has_mm=1 target_mask_weight=2 target_cpus=00000000,00000003 scope=range
+    tlb_scope_all-r-309 [000] ...1. 986.214468: riscv_tlb_flush_request: start=0 size=0xffffffffffffffff stride=0x1000 asid=0xffffffffffffffff has_mm=0 target_mask_weight=3 target_cpus=0-2 scope=all
+
+The first request covers one 4 KiB stride. The second covers a 128 KiB
+range and records two target CPUs (mask ``0x3``). The last is an
+mm-independent full-range request; its target mask includes CPUs 0-2.
+The different CPU-mask representations reflect tracing output options.
+
+Userspace tools
+---------------
+
+The event may also be recorded with the external ``trace-cmd`` tool::
+
+    # trace-cmd record -e riscv_tlb:riscv_tlb_flush_request ./workload
+    # trace-cmd report
+
+It is also accessible to perf and other tools supporting kernel trace
+events, subject to access permissions. For general tracefs usage and
+event filtering, see ``Documentation/trace/events.rst``.
+
+Limitations
+===========
+
+This event describes a Linux TLB invalidation request, not hardware TLB
+state, the execution path within firmware, or completion of remote
+invalidation operations.
+
+The recorded CPU mask and its weight agree, but copying a concurrently
+changing mask does not provide an atomic snapshot of all CPU or
+address-space state.
+
+Since the event can contain kernel virtual addresses, access to its
+trace data must be appropriately restricted. Perf access permissions
+also apply to counting-only use of this event.
diff --git a/arch/riscv/include/asm/tlb_trace.h b/arch/riscv/include/asm/tlb_trace.h
new file mode 100644
index 000000000000..60b48eb0d355
--- /dev/null
+++ b/arch/riscv/include/asm/tlb_trace.h
@@ -0,0 +1,103 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM riscv_tlb
+
+#if !defined(_TRACE_RISCV_TLB_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_RISCV_TLB_TRACE_H
+
+#include <linux/cpumask.h>
+#include <linux/tracepoint.h>
+#include <linux/perf_event.h>
+
+#ifndef _TRACE_RISCV_TLB_ENUMS
+#define _TRACE_RISCV_TLB_ENUMS
+
+enum riscv_tlb_flush_scope {
+	RISCV_TLB_FLUSH_SCOPE_SINGLE,
+	RISCV_TLB_FLUSH_SCOPE_RANGE,
+	RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE,
+	RISCV_TLB_FLUSH_SCOPE_ALL,
+};
+
+#endif /* _TRACE_RISCV_TLB_ENUMS */
+
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_SINGLE);
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_RANGE);
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE);
+TRACE_DEFINE_ENUM(RISCV_TLB_FLUSH_SCOPE_ALL);
+
+#define show_riscv_tlb_flush_scope(scope) \
+	__print_symbolic(scope, \
+		{ RISCV_TLB_FLUSH_SCOPE_SINGLE,        "single" }, \
+		{ RISCV_TLB_FLUSH_SCOPE_RANGE,         "range" }, \
+		{ RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE, "address-space" }, \
+		{ RISCV_TLB_FLUSH_SCOPE_ALL,           "all" })
+
+/*
+ * Record the invalidation request received by the RISC-V architecture code
+ *
+ * The target CPU mask represents the CPUs Linux intends to cover for the
+ * request. It can be correlated with per-CPU activity, but does not describe
+ * which harts ultimately performed an invalidation.
+ *
+ * The ASID is hardware-visible and may be reused. It must not be treated as a
+ * persistent identifier for an mm.
+ *
+ * The stride describes the invalidation granularity supplied to the RISC-V
+ * implementation.
+ *
+ * The event records the invalidation request before it is dispatched. It does
+ * not describe the mechanism used to execute the request.
+ *
+ */
+TRACE_EVENT(riscv_tlb_flush_request,
+	    TP_PROTO(unsigned long start, unsigned long size,
+		     unsigned long stride, unsigned long asid, bool has_mm,
+		     const struct cpumask *cmask,
+		     enum riscv_tlb_flush_scope scope),
+
+	TP_ARGS(start, size, stride, asid, has_mm, cmask, scope),
+
+	TP_STRUCT__entry(__field(unsigned long, start)
+		__field(unsigned long, size)
+		__field(unsigned long, stride)
+		__field(unsigned long, asid)
+		__field(bool, has_mm)
+		__field(unsigned int, target_mask_weight)
+		__cpumask(target_cpus)
+		__field(u32, scope)
+	),
+
+	TP_fast_assign(__entry->start = start;
+		__entry->size = size;
+		__entry->stride = stride;
+		__entry->asid = asid;
+		__entry->has_mm = has_mm;
+		__assign_cpumask(target_cpus, cpumask_bits(cmask));
+		__entry->target_mask_weight = cpumask_weight((const struct cpumask *)
+						     __get_cpumask(target_cpus));
+		__entry->scope = scope;
+	),
+
+	TP_printk("start=%#lx size=%#lx stride=%#lx asid=%#lx has_mm=%d target_mask_weight=%u target_cpus=%s scope=%s",
+		  __entry->start, __entry->size, __entry->stride,
+		  __entry->asid, __entry->has_mm,
+		  __entry->target_mask_weight, __get_cpumask(target_cpus),
+		  show_riscv_tlb_flush_scope(__entry->scope))
+);
+
+#ifdef CONFIG_PERF_EVENTS
+TRACE_EVENT_PERF_PERM(riscv_tlb_flush_request,
+		      perf_allow_tracepoint());
+#endif
+
+#endif /* _TRACE_RISCV_TLB_TRACE_H */
+
+#undef TRACE_INCLUDE_PATH
+#undef TRACE_INCLUDE_FILE
+
+#define TRACE_INCLUDE_PATH asm
+#define TRACE_INCLUDE_FILE tlb_trace
+
+/* This part must be outside protection. */
+#include <trace/define_trace.h>
diff --git a/arch/riscv/mm/tlbflush.c b/arch/riscv/mm/tlbflush.c
index a74a7d5258aa..815867c34e18 100644
--- a/arch/riscv/mm/tlbflush.c
+++ b/arch/riscv/mm/tlbflush.c
@@ -9,6 +9,9 @@
 #include <asm/mmu_context.h>
 #include <asm/cpufeature.h>
 
+#define CREATE_TRACE_POINTS
+#include <asm/tlb_trace.h>
+
 #define has_svinval()	riscv_has_extension_unlikely(RISCV_ISA_EXT_SVINVAL)
 
 /*
@@ -63,6 +66,32 @@ void local_flush_tlb_kernel_range(unsigned long start, unsigned long end)
 	local_flush_tlb_range_asid(start, end - start, PAGE_SIZE, FLUSH_TLB_NO_ASID);
 }
 
+static enum riscv_tlb_flush_scope
+riscv_tlb_get_flush_scope(unsigned long size, unsigned long stride, bool has_mm)
+{
+	if (size == FLUSH_TLB_MAX_SIZE)
+		return has_mm ? RISCV_TLB_FLUSH_SCOPE_ADDRESS_SPACE :
+			RISCV_TLB_FLUSH_SCOPE_ALL;
+
+	return size <= stride ? RISCV_TLB_FLUSH_SCOPE_SINGLE :
+		RISCV_TLB_FLUSH_SCOPE_RANGE;
+}
+
+static __always_inline void
+riscv_tlb_trace_flush_request(const struct cpumask *cmask, unsigned long start,
+			      unsigned long size, unsigned long stride,
+			      unsigned long asid, bool has_mm)
+{
+	enum riscv_tlb_flush_scope scope;
+
+	if (!trace_riscv_tlb_flush_request_enabled())
+		return;
+
+	scope = riscv_tlb_get_flush_scope(size, stride, has_mm);
+	trace_call__riscv_tlb_flush_request(start, size, stride, asid, has_mm,
+					    cmask, scope);
+}
+
 static void __ipi_flush_tlb_all(void *info)
 {
 	local_flush_tlb_all();
@@ -70,12 +99,18 @@ static void __ipi_flush_tlb_all(void *info)
 
 void flush_tlb_all(void)
 {
-	if (num_online_cpus() < 2)
+	riscv_tlb_trace_flush_request(cpu_online_mask, 0,
+				      FLUSH_TLB_MAX_SIZE, 0,
+				      FLUSH_TLB_NO_ASID, false);
+
+	if (num_online_cpus() < 2) {
 		local_flush_tlb_all();
-	else if (riscv_use_sbi_for_rfence())
-		sbi_remote_sfence_vma_asid(NULL, 0, FLUSH_TLB_MAX_SIZE, FLUSH_TLB_NO_ASID);
-	else
+	} else if (riscv_use_sbi_for_rfence()) {
+		sbi_remote_sfence_vma_asid(NULL, 0, FLUSH_TLB_MAX_SIZE,
+					   FLUSH_TLB_NO_ASID);
+	} else {
 		on_each_cpu(__ipi_flush_tlb_all, NULL, 1);
+	}
 }
 
 struct flush_tlb_range_data {
@@ -105,6 +140,8 @@ static void __flush_tlb_range(struct mm_struct *mm,
 
 	cpu = get_cpu();
 
+	riscv_tlb_trace_flush_request(cmask, start, size, stride, asid, !!mm);
+
 	/* Check if the TLB flush needs to be sent to other CPUs. */
 	if (cpumask_any_but(cmask, cpu) >= nr_cpu_ids) {
 		local_flush_tlb_range_asid(start, size, stride, asid);

---
base-commit: c9b3feb61e6134d61656e5ec2516de82ea0d0f27
change-id: 20260829-tlb_tracepoint-844105ab5092

Best regards,
-- 
Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>

