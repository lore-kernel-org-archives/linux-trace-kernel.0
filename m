Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678904;
	b=BpPmu1VRxANl7/IyyR2mKYeZWFbb9u+i9g8OiFskRNu9InC+khNoARA7x8zi+7EGGOaZ
	 5qPnCGXLVW19pLCCVuOSc61nGjTnTXQtIIMGtoXjxeQP2/MTQmLbj4i/G9nnmTNLCbHK/
	 JI7x8OOENEGum0fdRooVhQSWslYdFVKT41LnXpgsHCfUzLZpszJCVXHjpdsSmHDYn+hQY
	 5iGHjPGLxVW0RIng12MB+rBPW2mKI/+0ArL+FbJg3TYb83249jVh1tWaly1Vm8iAQB/QF
	 Xu35SrXt3bsQ2mXaYSoBv0jhPb7B/ROmto2X0fSUcq+IPN864GCKdmJvJJgXUyjjUXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZzwDD7+R6ZlkrCI0XA4BaTW4DAAiGJyQA4gvy1QH4CA=;
	b=kOf+EbVakTuUsyTLX6aTLcxsTEdxjVkk4fEiZ2T+yFSwLe352VBX+nE3p/bhzR/IzGtB
	 PxmqMTSD7rl4A+I81UY4lyAsmgLSuTi1CdGiKj7vglixt0K2mxKF1o/VcIa+MRF+1ROgr
	 Nr053MEsFxXUck6r/PQnEGPHYHhoa8mu+uJ/Lr3RdhrzCGZ8NjOeboaGTy/5zOXdmgUre
	 XyuvnHKInfMKLZ/Qx9QRAEfUzIbpZDi7BKyBXcK72JE5Zp6mOG4a+8bkX1MoVNGnzqrQH
	 ptcZij2SqNRDRQTgVZ/XbVn8gtPkoFlRyWd8I4UZfz1k1xCuIJDObjAhbQ//mWF7aEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=apSmFgTY;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE602606A682
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE602606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=apSmFgTY
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so1222124b3a.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678903; x=1797283703; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZzwDD7+R6ZlkrCI0XA4BaTW4DAAiGJyQA4gvy1QH4CA=;
        b=apSmFgTYqzJrDNuDLlK3/BwC1cCX0OAKc7DDywRmFx+pypcJw3uA0TimHc32/cvRZu
         8DO26w+Jqbr42poXRHi1NyQKga8qOjHJZK7C8D3DE5QhWn8I9nlvVR9U2IyIG8dajTjt
         +D8yTYoqbqhJnURyvp2l7pzwAq4doeYohsUObzjGncA8sTtKOdY2io/gNrqF/py8Loaq
         85OfQxcmpg+YqEoYFqMPrLTRNOkKSbiOmdSwz7sLb3e4iaRFaZLc5ONPCo9OS6J6Fn6S
         WcwAc9EVxHsI3MnuyS8f7CMV7Q5+8ZWOONQFmzfFgUQAxBuOIbbsdubYZm6wOfwfk2QV
         +0dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678903; x=1797283703;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzwDD7+R6ZlkrCI0XA4BaTW4DAAiGJyQA4gvy1QH4CA=;
        b=aNNJ0TU+IOeTZVOwFwpV5DUWCd2p/b/Gwu0zrsNjWzTvK1YIqpBtspeE4Vlarj8wt8
         RjpmutlpXbfKtiobh/Uy1I/vODy/w+cKRokwDp4+DzpiltqRkF3Pcelr/Cu63k7FkEB9
         0FqWVepZEIPIFVYTSJYrhB2fHgpc06T1ym8/+st7iXzdS/ktYog6kJMpGGeg8RyET9Ka
         veDQu0qxNA2It13t+0AUus+JLYYeN5EnNIukyWajLwGBHiZrmXlQOD+iKDQ3vbSlzkse
         HxKTZyiN6uUYleWdXkBK3YPUOg21CflmxdRZzLPSx5HYGjGox2/0qbLuqK6pAD85Q3ZZ
         muVA==
X-Forwarded-Encrypted: i=1; AL+hErGkFcwIb2Grhm1Vc1J+NBhzqPD4br8K57pVDMQ3j8J57SEb8zpp8xl16Ga0DNy1RTqy+ClYuq9EcqX9QywDe8d3AP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvSsOnPKWmvKv9DbGSYhfgf8OUjIRQ8DDxDgpUObD2sca9DsiT
	QCw0wODqnObJX9oj8rKMQut1yGVUJvuxNID1bt6LJQj/WOE9FXjrOBUsdnIspIi3gmCXp6xsUMR
	47uSE06RmHw==
X-Received: from pjblb2.prod.google.com ([2002:a17:90b:4a42:b0:3ab:d09d:a37a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3d90:b0:3b4:1926:9e9c
 with SMTP id 98e67ed59e1d1-3b5e06370damr9927196a91.30.1796678903010; Mon, 07
 Dec 2026 13:28:23 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:07 -0800
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-1-irogers@google.com>
Subject: [RFC PATCH 0/9] tools/unwind: Add standalone libLLVM unwind verifier (verify_unwind)
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Overview
========

This companion RFC series (stacked on the Minimal DWARF CFI user-space
unwinding v3 series) adds an optional standalone host static unwind
table verifier under tools/unwind/ (verify_unwind), built via
`make -C tools/unwind` or `make -C tools unwind` when libLLVM 21+
development files are detected via tools/build/Makefile.feature (and
gracefully skipped otherwise).

In RFC v2 of the Minimal DWARF CFI series, this tool was included as
tools/unwind/verify_cfi. Following feedback on RFC v2, it has been
split into its own optional tooling series, renamed to verify_unwind,
and extended with standalone x86-64 ORC verification so it can verify
stock upstream CONFIG_UNWINDER_ORC=y vmlinux binaries directly even
when no .eh_frame section is present.

While verify_unwind was originally written to validate
kernel/unwind/dwarf_cfi.c, its machine-instruction CFG oracle is
format-neutral (via UnwindTableView) and directly verifies both
user-space ELF binaries (.eh_frame / .eh_frame_hdr) and kernel images
(.orc_unwind / .orc_unwind_ip or .eh_frame) across x86-64, ARM64, and
RISC-V. It can also help audit compiler/assembler unwind metadata and
catch toolchain CFI bugs (which affect .eh_frame, .sframe, and derived
tables alike).


Three Verification Oracles
==========================

1. Oracle 1 -- Reference DWARF vs. Kernel Minimal DWARF Interpreter
   (when .eh_frame + .eh_frame_hdr are present):
   Links kernel/unwind/dwarf_cfi.c verbatim via dwarf_cfi_host.c
   (using synced tools/include/ headers verified by
   tools/perf/check-headers.sh) and cross-checks both the windowed
   user-stream path (dwarf_cfi_unwind_user_eh_frame_hdr()) and the
   direct kmem path (dwarf_cfi_unwind_eh_frame_hdr()) against libLLVM's
   reference llvm::dwarf::createUnwindTable() at every FDE start,
   row-transition boundary (pc - 1 and pc), and end PC.

2. Oracle 2 -- Multi-Architecture CFG Machine-Instruction Execution
   (DWARF CFI or standalone x86-64 ORC):
   Disassembles every covered STT_FUNC symbol via LLVM MC across
   x86_64, aarch64, and riscv64, propagates symbolic register and stack
   state across basic-block CFGs (reusing tools/objtool/noreturns.h for
   kernel noreturn callees), and verifies at every reachable
   instruction that the unwind table recovers the exact caller CFA, RA
   (including AArch64 PAC-RET sign state), and FP.
   - Automatically verifies .orc_unwind / .orc_unwind_ip when an x86-64
     binary has ORC without .eh_frame (stock CONFIG_UNWINDER_ORC=y
     vmlinux).
   - Accepts --orc to verify .orc_unwind directly even when .eh_frame
     is also present.

3. Oracle 3 -- Direct x86-64 ORC vs. Minimal DWARF Cross-Check
   (when both .orc_unwind and .eh_frame are present):
   Cross-checks every ORC_TYPE_CALL instruction against
   kernel/unwind/dwarf_cfi.c using tools/arch/x86/include/asm/orc_types.h
   (host-architecture independent).


Empirical Verification Results
==============================

Running `./tools/unwind/verify_unwind` on real user-space ELF binaries,
stock upstream CONFIG_UNWINDER_ORC=y vmlinux images, and multi-arch
CFI vmlinux builds:

  Binary                           Table      Oracle 1     Oracle 2 (funcs clean / insns)
  -------------------------------- ---------- ------------ --------------------------------
  /bin/bash (x86_64)               DWARF CFI  0 / 32,949   1,759 / 1,760 (99.94%, 116K)
  libc.so.6 (x86_64)               DWARF CFI  0 / 42,518   2,269 / 2,271 (99.91%, 106K)
  vmlinux (stock x86_64 ORC, s1)   ORC only   n/a          39,568 / 39,599 (99.92%, 1.49M)
  vmlinux (stock x86_64 ORC, full) ORC only   n/a          128,854 / 128,899 (99.97%, 7.35M)
  vmlinux (arm64 Clang 21)         DWARF CFI  0 / 696,322  68,176 / 68,196 (99.97%, 4.34M)
  vmlinux (riscv64 GCC)            DWARF CFI  0 / 264,674  3,950 / 3,951 (99.97%, 261K)

Real toolchain bugs already uncovered by verify_unwind during testing:
 - LLD 21.1.8 (--eh-frame-hdr): sorts signed datarel|sdata4 table
   offsets as unsigned u32, inverting .init.text vs .text ordering and
   breaking binary search on kernel images.
 - Clang 21.1.8 (AArch64): post-RA prologue scheduler moves
   `stp xN, x30, [sp, #off]` after `sub sp, sp, #imm` without moving
   `.cfi_offset w30` (seen in panic, skb_panic, clk_register_mux_table).
 - GCC 15.2 (AArch64): epilogue .cfi mis-scheduling on certain
   __builtin_frame_address(0) frames with outgoing stack arguments.


Series Structure
================

 - Patches 1-4: Sync tools/include/linux/{kmsan-checks,nospec,
   unwind_dwarf_cfi}.h (registered in tools/perf/check-headers.sh) and
   add a minimal tools/include/linux/uaccess.h stub.
 - Patch 5: Add tools/unwind/ build integration, host wrapper for
   kernel/unwind/dwarf_cfi.c, CLI harness, and Oracle 1.
 - Patch 6: Add multi-arch symbolic instruction lifters (x86_64, arm64,
   riscv64) and generic MCInstrDesc register-def clobber fallback.
 - Patch 7: Add format-neutral UnwindTableView and Oracle 2 CFG
   instruction abstract execution.
 - Patch 8: Add x86-64 ORC standalone verification (Oracle 2) and
   ORC-vs-CFI cross-check (Oracle 3).
 - Patch 9: Update MAINTAINERS with tools/unwind/ and
   tools/include/linux/unwind_dwarf_cfi.h.

Ian Rogers (9):
  tools headers: Add linux/kmsan-checks.h copy from the kernel sources
  tools headers: Add linux/nospec.h copy from the kernel sources
  tools headers: Add linux/unwind_dwarf_cfi.h copy from the kernel
    sources
  tools include: Add linux/uaccess.h stub for userspace tools
  tools/unwind: Add standalone libLLVM unwind verifier (verify_unwind)
  tools/unwind: Add multi-arch symbolic instruction lifters for
    verify_unwind
  tools/unwind: Add CFG instruction abstract execution oracle to
    verify_unwind
  tools/unwind: Add x86-64 ORC standalone verification and cross-check
    to verify_unwind
  MAINTAINERS: Add tools/unwind/verify_unwind entry

 MAINTAINERS                            |   2 +
 tools/Makefile                         |  13 +-
 tools/include/linux/kernel.h           |   1 +
 tools/include/linux/kmsan-checks.h     |  98 +++
 tools/include/linux/nospec.h           |  74 ++
 tools/include/linux/uaccess.h          |   9 +
 tools/include/linux/unwind_dwarf_cfi.h | 160 +++++
 tools/perf/check-headers.sh            |   3 +
 tools/unwind/.gitignore                |   4 +
 tools/unwind/Makefile                  | 139 ++++
 tools/unwind/dwarf_cfi_host.c          |  80 +++
 tools/unwind/dwarf_cfi_host.h          |  41 ++
 tools/unwind/verify_insn.cpp           | 394 +++++++++++
 tools/unwind/verify_insn.hpp           | 104 +++
 tools/unwind/verify_insn_arch.cpp      | 811 ++++++++++++++++++++++
 tools/unwind/verify_orc.cpp            | 365 ++++++++++
 tools/unwind/verify_unwind.cpp         | 921 +++++++++++++++++++++++++
 tools/unwind/verify_unwind.hpp         | 176 +++++
 18 files changed, 3389 insertions(+), 6 deletions(-)
 create mode 100644 tools/include/linux/kmsan-checks.h
 create mode 100644 tools/include/linux/nospec.h
 create mode 100644 tools/include/linux/uaccess.h
 create mode 100644 tools/include/linux/unwind_dwarf_cfi.h
 create mode 100644 tools/unwind/.gitignore
 create mode 100644 tools/unwind/Makefile
 create mode 100644 tools/unwind/dwarf_cfi_host.c
 create mode 100644 tools/unwind/dwarf_cfi_host.h
 create mode 100644 tools/unwind/verify_insn.cpp
 create mode 100644 tools/unwind/verify_insn.hpp
 create mode 100644 tools/unwind/verify_insn_arch.cpp
 create mode 100644 tools/unwind/verify_orc.cpp
 create mode 100644 tools/unwind/verify_unwind.cpp
 create mode 100644 tools/unwind/verify_unwind.hpp

base-commit: d627bd468cbcf10035b5731269b780aa5013afe3
-- 
2.56.1.915.g69d5ec7298-goog

