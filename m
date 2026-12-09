Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833103;
	b=XLd6K6xp6DinKoBQMDpmDRFJbASMo9/HOZYLNCf2z4RKNTIrrP5xHOhsUqumXqc5huzP
	 9mDZQbyYFoRp3ssNv8maTlgXSZASRosqoPNj6BdLYTJB1LX0I3ZdcWeLI/y7NSdrnOyEo
	 eandCuTqohcGzBwapvo+auIiqgqINMwWkBIlAIAhtaxQjHMI3JMZwPDWaXblwMtqw7y9T
	 f6y1oQKZ7EtbI3wlXiml7AuqSrOae3keJjVl09hM3I0ru+KOnDgMXThZTEBOlZ+458jze
	 HS+zvauTPyNEnDAQvXuV2CTrl/SDQZqn61T9QMKvehITHEIM6yeHOTCtKOYltoHaVuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OdRJBxtmQbGvYgbYuaDPbXMbKxFY4gFTAtPgZypOSLc=;
	b=VW14nlGuC3FrlIpJcVwtEiciGhTWFUO9Cqly6aJJOt4ag2qhJW6WPFMHD4tB5iBYjgGA
	 xvihVN/CQfG1OjLZR14lqy29RPa/bKBRZo70Ct7rmklEIcZqgmZGoIogdLlZw76GXb0cz
	 GeyczU2Ar7weOp/5sTqsH8578tKsiuPjhXH4Gwv0So/DbysaVgJ5Fr1CujgPcvgvlqOY1
	 0ek62lxf4yJE0TX0siyJpOaiq5zuH5zSs0aTAPaL8niSv090hKgSKFb8XZV2V0tjoD6bs
	 tgMQWanqHKw2+YGqigE/O2XvVu2FffaumHzdggzZjzd3IkOep6svMwLrCE0M9d3B/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZhLmjpz;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1DD606A32D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D1DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZhLmjpz
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso10560a12.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833101; x=1797437901; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OdRJBxtmQbGvYgbYuaDPbXMbKxFY4gFTAtPgZypOSLc=;
        b=RZhLmjpzjKUkhV8yTA3lCVhSEBNtXPiQTFkMfChtTmWfzF0ta7mSOa2/6k3CIMymiH
         Q2bg37d5zq9ZiN8nT8G4uYTACRFqTa54lIJpvgzParmUkvFOLlyJnf+nPa/BMAZqRky2
         5NsKh9jiCGD7lYctCDqvCC31FvZIW3u5Ie3LYjOVkl/e6tfn5x1E5JrZC1lr+b9b0Xdh
         DT3TuzM/ojr4/36ayO8iY4Q7YrkYLiTbv4YYv7XWDAs7yu99JkFY0MTh7Y3SgvQmJDdd
         07yxQZCKyIczDe9Acy1S+hBtXDw1gc7FKjNU1jtXIY3BfC6eRQU0/tZYnyvhBu++qZut
         xHTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833101; x=1797437901;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OdRJBxtmQbGvYgbYuaDPbXMbKxFY4gFTAtPgZypOSLc=;
        b=LhCnt+AV3hXVXA7jo2lBsmq4N+pPicFb7hsrZb4FNomCkWMVWSkrcuflXm2BfwHc75
         mS0WETSKoXbnDJd/xP/JN1M9E/2z05T2Q+UCN1OCmXUOfuDymsp2fHj2mQgSKUqojU8a
         dv26sW545WfBeUfwdvSm0V7d0uSdxTWw6HvrX18GQrhVOWuIVDXD14uATxKh9aZY/Oyr
         9Jyge3CAkBiUT18Xy5px4r/Cw1e/CA2ZZ+YKRYSNX121yqcnWEvcyl6Uww3G4+CyseL7
         X3GhxMcd/6w5jaaTe7LWZv9TYSxNhCzqpxgY4Ega/t3R4bb4aI7g34VXLInuZJaZRqL0
         B3Jw==
X-Forwarded-Encrypted: i=1; AL+hErFDJY1wQhgDUu5l166tKX1iMcDeoOAMJN0rSm8ALDLx613z8LxPO7ckb9Wr08deFSPuS9utxoHhPHiVmUuQLM36UTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc+5IDpBpCGrPp+BYJRqjjo7++cdZhjkBhH9Qt5zNG9vXuPUN/
	ixNA8RVZDM0zoTiTrXhLv8qqSEkJOwbV758VzDWABgUAhZZ9W7MNNiyc
X-Gm-Gg: AZFdTZc5tTh5xHbk8Bbbd7UdLuRlYfXh6m4QHzwhvigjRVbfHFdltW5bZ73QMFpfdBc
	PZaIpN5P7uRMNW0ViavUPN+eIn+ijWXaiKzBsGdnB/Ph45jlnSEI18MwR2iSKj6FCgoKPcM2wZC
	I4+BGsNMYJHubYBiE8LOC+ulhukaqwQ7ztkXfSEfB8Qg/sySg1BpSnRZ3Xp64J1dFWx1ivn8zan
	N1SE0s9arf1Lhu71RYLlHTg5Jdlw5XCJVnPExU1aB2ffV1Z6TeWPrJ/f8zzZhZqRdXWGc6TCdMw
	qZuysNmCkh0LgCM11yvdlC+XquWAUkB8St4MFnwjstWxQujGnCwtiV5n3+/B/YsfTBVuqxm+fb7
	eZ/0t70XJKGL3mAc9/3/koZfiGL7GmdPXKlD4NOUyJ9Y9W7qXLo0/VpgjLMstbYKCBt9p65+DCM
	qh/x9jIoetoPpSmkr5AeD6EMmXgmGjrii/R6lQCdhbU1WHGFLzGfmQuPOSNzJc/ZMhngsjEBfDJ
	Q3Wks55iKFYbd60AeKmzERL9TE8pXety/4OKzawVvVW2jw6EVv9SPNvnr2Nx08zt3mrvZwkSVrB
	QssnwcSjaBk+BM8TIf62CrdaHCfvbT5LqufVy3t8uYHsHMbyJR9Hsa5/mpVjhmXF9fnmQal5RFn
	4ULlU4Oq4VQ==
X-Received: by 2002:a17:906:3c19:b0:c52:6893:127f with SMTP id a640c23a62f3a-c557702c87bmr332832466b.24.1796833100382;
        Wed, 09 Dec 2026 08:18:20 -0800 (PST)
Received: from [127.0.1.1] (89-65-152-218.dynamic.play.pl. [89.65.152.218])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11737sm90998866b.54.2026.12.09.08.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:18:19 -0800 (PST)
From: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
Date: Wed, 09 Dec 2026 17:18:16 +0100
Subject: [PATCH v9] riscv: mm: Trace TLB flush requests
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
Message-Id: <20261209-tlb_tracepoint-v9-1-3b1fa83dedc1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Qy2rDMBAF0F8JWtdFmtHLWfU/Sil6jBJBYgfbm
 Jbgf6+cRetatMs7cO4wc2cjDZlGdjzc2UBzHnPfldA+HVg4u+5ETY4lM+CguYW2mS7+fRpcoFu
 fu6mxUgqunFe8BVbQbaCUPx6Fr28ln/M49cPno38W6/TPqlk0ookpOopkyEjxcrq6fHkO/ZWtV
 TNsOPKKQ+GEwdoAMibl9xy/ueBCVRxXTgnLNei9xj2X/3NZeAK0Dny0ydCeqy03FVeFg9LJK2z
 RmbTnesttxXXhQkqjJRhreMXNltefN4XLEJDaNqI1bs/tDxdQ327X7db5SAiU+C++LMsX2RTQv
 GUCAAA=
X-Change-ID: 20260829-tlb_tracepoint-844105ab5092
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <rkrcmar@ventanamicro.com>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 Drew Fustini <fustini@kernel.org>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, 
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

Apply the permission check only to non-inherited events.
Inherited events have already been authorized through their
parent. Rechecking permissions during inheritance can cause
fork() to fail when a privileged perf session monitors an
unprivileged task.

Document the event fields, request semantics, limitations, and
usage through tracefs and userspace tracing tools. Describe the
target CPU mask semantics for batched invalidations and clarify
that the all scope does not necessarily imply all online CPUs.

Earlier testing on QEMU virt with OpenSBI used local and shared-mm
mprotect()/munmap() workloads, exercising single, range, and
address-space invalidations. A MADV_PAGEOUT reclaim workload
exercised global flushes. All four scope values were observed.

Confirmed that trace-cmd records the event and that perf can count
it with sufficient privileges.

Tested local and shared-mm invalidations with
CONFIG_UBSAN_ALIGNMENT=y on QEMU virt without tracepoint-related
alignment warnings.

Repeated local and shared-mm mprotect() workloads on the updated
kernel base, observing single, range, and address-space
invalidations.

With perf_event_paranoid=0, verified that an unprivileged task
monitored by privileged perf can fork with event inheritance
enabled. Also tested with inheritance disabled. Direct
unprivileged attempts to count the event were denied, while
privileged counting succeeded.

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
Reproduced the fork() failure reported by Sashiko on v8 and
verified the fix in v9. Direct unprivileged perf access remains
restricted.

Changes in v9:
- Fix perf event inheritance by skipping the permission check for
  inherited events.
- Document target CPU mask semantics for batched TLB invalidations.
- Clarify that scope=all does not necessarily imply all online CPUs.
- Rebase onto riscv/for-next (b06114f8e746).
- Link to v8: https://lore.kernel.org/r/20261209-tlb_tracepoint-v8-1-c724fb68536a@gmail.com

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
 Documentation/arch/riscv/tlb-trace.rst | 138 +++++++++++++++++++++++++++++++++
 arch/riscv/include/asm/tlb_trace.h     | 103 ++++++++++++++++++++++++
 arch/riscv/mm/tlbflush.c               |  45 ++++++++++-
 4 files changed, 283 insertions(+), 4 deletions(-)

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
index 000000000000..0959f4c59005
--- /dev/null
+++ b/Documentation/arch/riscv/tlb-trace.rst
@@ -0,0 +1,138 @@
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
+    request, it reflects the relevant address-space CPU mask.
+    For batched invalidations, it reflects the accumulated batch
+    CPU mask. For global and kernel-range flushes, it reflects
+    the online CPU mask. It does not prove which CPUs or harts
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
+      ``mm_struct``. It does not necessarily target all online CPUs.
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
index 000000000000..d20f1f2da2c5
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
+		      p_event->parent ? 0 : perf_allow_tracepoint());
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
base-commit: b06114f8e74680fa61f5f3fd403ab9f21c01e5f7
change-id: 20260829-tlb_tracepoint-844105ab5092

Best regards,
-- 
Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>

