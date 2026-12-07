Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678793;
	b=geu5/JVAKTAlxmA0JlsMeu2//+x8K9ROopanSulGkYabUa0pZRqt0IW7pALbyjRopw0Q
	 EHMMXo+t0rjs+6AqY2/f66Nm75Y8NRkmFF40EX70uKzq6fpvhIAl5I5msQPTGUrzUmpaq
	 laAUgVL1iAXZAwjDEN4Lw9l/IaS6KOmxMUyG/+M6l6/9aY7av9fhVfRUod0VLxal9CGYH
	 VzquEb1dGpf8Ulu34p+wEaR+dVi+Vy2IfeGdOzHx6lIwwMvBzEAfRgV8Iw8zqfDj9+ElO
	 UEjM6wJ5WoHtJgXg0vua9J0BRne6abfU6C3X0KdiIRBuW9XWgYsQPEIlTFAyruJAF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ylfsfh8wuiBD3jPA5l4sukCiz9sGyIJMpEZlBBkjo4c=;
	b=4FNm9yNSRU4RubT5NcN1/47rUo8cw9vNy9d0GE14z1Wl6jXecGq2EQRYxhLVdeoES+qf
	 8vm9Iol198lUs7/Aq+HJWbyipsULmiQDO4EWim3z44/VEUrg9Irha/i2oBFxwFt4TlEG9
	 Fb7LFEgAXvhl0PteYJWSMrsQC8Ue+AhKH7+md1BLuvr0ximx8QyjZzLtazAX7RxIDYAIo
	 YOa1djKU49+aO2sQRNcsfSefJxqexW6ITihJ8lIjVzpPlwEtJ0Abl1q4epZqvPXu5uSSW
	 DLi6y8D3Es3oiTuJcf2vYU9f5K7G/KicnduS1PMKMmcmZP/tNKUxpNWxaL9JqC4hgqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BA4OPIU2;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A790D606A32F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A790D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BA4OPIU2
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so49069635ad.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678792; x=1797283592; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylfsfh8wuiBD3jPA5l4sukCiz9sGyIJMpEZlBBkjo4c=;
        b=BA4OPIU2BvmOt1P6P+5J58rK3sZC2JRUs3LGckeJrOsxnzvjwDkO2WELs/xGKExxU0
         YaGviu3vO7FkPQKnSilbvY5WZuRfSIyDzZUfaGQVx655Y8SvllLE2UDf/s07NGi89fyp
         lMQ4KwwaaFtz4aKAhjmMo7A8OJlubyfhrGqldfWgYu4kmalwQCa6/3Sbda/hddnz2OQ6
         bnbUDapskYMBdmYQkqFjrcuWRLz/vVbVDMRz+M1KU1ABkdHZF0WEgAMk3Sjvp4ayVO+A
         LM2z+oGgvmGaKw0/5HkgBKwcya3xy3ApeyUdmK/JRHmIgnlAArkWgKTYdIYf36SFgHkM
         YAHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678792; x=1797283592;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylfsfh8wuiBD3jPA5l4sukCiz9sGyIJMpEZlBBkjo4c=;
        b=F3VEbgL9uvMjW8zWlr2YQAkA0h1F5O2Ey0MjRgA7ASaA4stxMPsuyoKAHgXqOPFQAH
         aE2WlS5J5olm5Ha2q9NZWE0Qs4YEi7dCJGaAe10XwslQ3jrQlwECDAK1TZkiJV0XZHGp
         OuyfhEEaWUEFi5LC5McRtxTBd9m3mQ0haEd0R7qKoNOz0Asw4637c4Xbgecb3WF4qD7S
         KW/7YsvZFKMSX7QFjrRO+2tBeY1gQog4RqAntgoTZFFwbXBd1/9b6jo7SXe9kaHoXO3U
         whCCwfEaKfEaFW8fNNEm+lpKc6ZHiYMIcaEfrJviNqw44UFOKaccaGQQ8L+314nANLdt
         /uwA==
X-Forwarded-Encrypted: i=1; AL+hErGt7vQFW0dz22+C3x6Grg1+M+RfqC9VqetsTfmLfKPogtiDiTraB0FXV5umsslm+bYAhSvkpb0gcM3oMpVZqNICw4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAzBWHz4I+YXvvcI4YeqnFQoraCWsWxYe/i4Kc0uEWst1HmjAG
	Q13G4o/ND6fbGl5ANC5J3KD3Ja4OjEqlnKAaXgzoX+HBZ6x1op0q9lOlB8XGy0VnDL9xRlqPuao
	U12VlBzVbmg==
X-Received: from ploh16.prod.google.com ([2002:a17:902:f710:b0:2f1:176b:b7ae])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:38c5:b0:2f0:4f8d:377a
 with SMTP id d9443c01a7336-2f1ba195dcdmr114546985ad.34.1796678791916; Mon, 07
 Dec 2026 13:26:31 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:17 -0800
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
Message-ID: <20261207212625.1532012-1-irogers@google.com>
Subject: [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Overview
========

This RFC v3 series introduces Minimal DWARF Call Frame Information (CFI)
user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel
for deferred user callchains (unwind_user /
PERF_RECORD_CALLCHAIN_DEFERRED) across x86 (64-bit and 32-bit compat),
ARM64 (AArch64 and AArch32 compat), and RISC-V (RV64 and RV32 compat).

It enables reliable user-space stack unwinding across unmodified
binaries and shared libraries compiled with or without frame pointers
(-fomit-frame-pointer), using existing PT_GNU_EH_FRAME (.eh_frame_hdr /
.eh_frame) tables without introducing duplicate .sframe sections or
requiring new compiler, assembler, or dynamic-loader support.

Following feedback on RFC v2, this series has been narrowed strictly to
the core Minimal DWARF CFI interpreter, KUnit tests, user-space
unwind_user support, deferred perf_events kselftest, and MAINTAINERS.
All kernel-space unwinders, x86/arch .cfi_* assembly annotations, build
system changes, and build-time minification have been deferred from this
series. The optional standalone host verifier (renamed to verify_unwind
and extended with standalone x86-64 ORC verification) is split into a
separate companion RFC series.


Changes in v3
=============
Link: https://lore.kernel.org/r/20261125061523.1540234-1-irogers@google.com/

 - Restructured scope (feedback from Peter Zijlstra):
   * Deferred x86-64, ARM64, and RISC-V kernel-space unwinders, kernel
     .cfi_* assembly annotations, kbuild/linker changes, and
     scripts/min_eh_frame.c / scripts/eh_frame_min.py to separate future
     series.
   * Trimmed kernel-unwinder-only symbols (dwarf_cfi_scan_eh_frame_kmem,
     mod_dwarf_cfi_index, __start_eh_frame* linker declarations) from
     include/linux/unwind_dwarf_cfi.h and kernel/unwind/dwarf_cfi.c.
   * Split the optional standalone libLLVM static verifier out into a
     separate companion series (renamed from verify_cfi to verify_unwind
     and extended to verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries
     without .eh_frame).
 - s390 readiness & API cleanup (feedback from Jens Remus):
   * Renamed enum dwarf_cfi_base / cfa_base to enum dwarf_cfi_cfa_rule /
     cfa_rule in include/linux/unwind_dwarf_cfi.h, and simplified the
     @cfa_off kernel-doc comment.
   * Added DWARF_CFI_RULE_VAL_OFFSET (for implicit/explicit SP value
     offsets such as s390 CFA = SP + 160), DWARF_CFI_RULE_REGISTER
     (DW_CFA_register with {sp,fp,ra}_reg fields), and
     dwarf_cfi_arch.sp_off initialized in dwarf_cfi_parse_cie().
   * Replaced the boolean flag soup in struct unwind_user_frame with
     explicit enum unwind_user_cfa_rule and enum unwind_user_reg_rule
     fields (plus {cfa,sp,fp,ra}_reg) aligned with struct dwarf_cfi_row,
     with explicit rule validation in kernel/unwind/user.c and
     user_cfi.c.
   * Added KUnit coverage for s390-style sp_off = -160,
     DW_CFA_val_offset, DW_CFA_register, and .eh_frame_hdr lookup
     (both datarel|sdata4 and pcrel|sdata4 table encodings).
 - Hardening & bug fixes:
   * Fixed VMA ELF header lookup in kernel/unwind/user_cfi.c to require
     a real regular file backing (S_ISREG(file_inode(vma->vm_file)->i_mode))
     and skip VM_MAYSHARE/special mappings, avoiding faults on private
     /dev/zero or device mappings.
   * Replaced unaligned helpers in kernel/unwind/dwarf_cfi.c with
     native-endian always-inlined cfi_get_u16/32/64() (__builtin_memcpy)
     and prevented Clang loop-idiom memcpy() lowering in
     cfi_read_bytes(), eliminating objtool --noinstr warnings under
     CONFIG_KMSAN=y + CONFIG_PROFILE_ALL_BRANCHES=y.


Motivation
==========

1. Limitations of Frame-Pointer-Only Unwinding
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Many Linux distributions, language toolchains, and prebuilt shared
libraries compile with -fomit-frame-pointer by default, and even with
-fno-omit-frame-pointer, frame-pointer walks miss callers inside leaf
functions, prologues/epilogues, and hand-written assembly routines.

2. Drawbacks of SFrame (PT_GNU_SFRAME)
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
User-space ELF executables and shared libraries already ship .eh_frame
and .eh_frame_hdr (PT_GNU_EH_FRAME) for C++ exceptions, Rust panics,
pthread_cancel, and _Unwind_Backtrace(). Adding .sframe duplicates
unwind metadata (~2x footprint on disk), requires ecosystem-wide
rebuilds with -Wa,--gsframe, lacks upstream Clang/LLVM and RISC-V
relaxation support, and omits FDEs for DRAP stack-realigned frames.

3. Core Insight of Minimal DWARF CFI
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
With upstream deferred user-space unwinding
(PERF_RECORD_CALLCHAIN_DEFERRED / task_work) solving the faultability
barrier, an in-kernel .eh_frame_hdr / .eh_frame interpreter can match
SFrame's safety model by restricting its state machine to CFA, SP, FP,
and RA rules (plus AArch64 PAC-RET signing, a 4-entry remember_state
stack, and fixed 3-byte pattern matching for DRAP/sigreturn frames)
while decoding and ignoring callee-saved GPR spill opcodes:

 - O(1) stack memory, zero dynamic allocations, zero locks in the core
   interpreter, and bounded single-pass forward execution (CIE <= 128 B,
   FDE <= 4096 B, LEB128 <= 5 B, state stack <= 4) with Spectre v1/v1.1
   nospec hardening and KMSAN output unpoisoning.
 - Zero new UAPI and zero libc/ld.so changes: kernel/unwind/user_cfi.c
   resolves PT_GNU_EH_FRAME on demand from mapped ELF VMAs (vm_pgoff ==
   0) with a 4-slot per-walk VMA cache and drops mmap_read_lock() before
   issuing faultable copy_from_user() reads.
 - Full signal-frame unwinding (including SA_ONSTACK and interrupted
   leaf functions), 32-bit compat support (IA-32, AArch32, RV32), and
   per-frame fallback (CFI -> FP -> CFI) across anonymous/JIT VMAs.


Comparison with Related Upstream Work
=====================================

Jens Remus's RFC v2 for unwind_user .eh_frame handling (x86-64, s390):
Link: https://lore.kernel.org/r/20260821195259.2688377-1-jremus@linux.ibm.com/

Jens's series shares the same bounded Minimal DWARF motivation for
deferred user unwinding. Key differences:
 - On-demand VMA PT_GNU_EH_FRAME resolution (4-slot per-walk cache,
   zero mm_struct state, zero fork/clone duplication, zero new prctl()
   UAPI or ld.so changes) vs. mm maple tree + prctl() registration.
 - Multi-arch user unwinding across x86 (64/32), ARM64 (64/32 + PAC),
   and RISC-V (64/32), including signal frames and per-frame FP
   fallback.
 - Per Jens's feedback on RFC v2, this v3 incorporates the s390-ready
   rule model (sp_off, VAL_OFFSET, REGISTER, enum-based
   unwind_user_frame) so s390 support can layer directly on top.


Testing
=======

 - x86_64 KUnit in QEMU (CONFIG_UNWINDER_ORC=y +
   CONFIG_UNWIND_DWARF_CFI_KUNIT_TEST=y): 8/8 tests passed (including
   SP/FP/DRAP/sigreturn, ARM64 PAC / RISC-V leaf, s390 sp_off=-160 /
   VAL_OFFSET / DW_CFA_register, security rejections, and .eh_frame_hdr
   datarel/pcrel lookup).
 - Live QEMU boot (x86_64 v7.4-rc6+, CONFIG_UNWINDER_ORC=y,
   CONFIG_IA32_EMULATION=y):
   * Both 64-bit and 32-bit (-m32) builds of
     tools/testing/selftests/perf_events/unwind_user_cfi.c
     (-O2 -fomit-frame-pointer -fasynchronous-unwind-tables) passed
     live deferred perf_events unwinding across SP, VLA, DRAP,
     shrink-wrapped, and hybrid JIT FP frames (def=1 ok=1 leaf=1 shr=1
     jit=1 br=1 drap=1 vla=1 fp=1 entry=1).
   * Verified the booted ORC vmlinux with tools/unwind/verify_unwind:
     118,186 / 118,228 functions clean (99.96%, 4.46M instructions,
     0 kernel/unwind/ or FP mismatches).
 - Cross-builds with CONFIG_COMPAT=y:
   * arm64 (Clang LLVM=1): clean build, 0 warnings.
   * riscv64 (riscv64-linux-gnu-gcc): clean build, 0 warnings.
 - x86_64 KMSAN + CONFIG_PROFILE_ALL_BRANCHES=y + objtool --noinstr:
   0 warnings on kernel/unwind/{dwarf_cfi,user,user_cfi}.o.
 - kernel-doc -none -Werror and checkpatch.pl --strict: clean.

Ian Rogers (8):
  unwind: Add Minimal DWARF CFI bytecode interpreter
  unwind: Add KUnit tests for Minimal DWARF CFI interpreter
  unwind_user: Support Minimal DWARF CFI user-space unwinding
  x86: unwind_user: Support Minimal DWARF CFI user unwinding
  arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test
  MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry

 MAINTAINERS                                   |   11 +
 arch/Kconfig                                  |   19 +
 arch/arm64/Kconfig                            |    2 +
 arch/arm64/include/asm/unwind_user.h          |  148 ++
 arch/arm64/kernel/signal.c                    |   55 +
 arch/riscv/Kconfig                            |    2 +
 arch/riscv/include/asm/signal32.h             |    9 +
 arch/riscv/include/asm/unwind_user.h          |   85 +
 arch/riscv/kernel/compat_signal.c             |   45 +
 arch/riscv/kernel/signal.c                    |   57 +
 arch/x86/Kconfig                              |    1 +
 arch/x86/include/asm/unwind_user.h            |   45 +-
 include/linux/unwind_dwarf_cfi.h              |  160 ++
 include/linux/unwind_user.h                   |  104 +
 include/linux/unwind_user_types.h             |  143 +-
 kernel/unwind/Makefile                        |   14 +-
 kernel/unwind/dwarf_cfi.c                     | 1731 +++++++++++++++++
 kernel/unwind/dwarf_cfi_kunit.c               |  716 +++++++
 kernel/unwind/user.c                          |  244 ++-
 kernel/unwind/user_cfi.c                      |  404 ++++
 .../testing/selftests/perf_events/.gitignore  |    1 +
 tools/testing/selftests/perf_events/Makefile  |    4 +-
 .../selftests/perf_events/unwind_user_cfi.c   |  486 +++++
 23 files changed, 4452 insertions(+), 34 deletions(-)
 create mode 100644 arch/arm64/include/asm/unwind_user.h
 create mode 100644 arch/riscv/include/asm/unwind_user.h
 create mode 100644 include/linux/unwind_dwarf_cfi.h
 create mode 100644 kernel/unwind/dwarf_cfi.c
 create mode 100644 kernel/unwind/dwarf_cfi_kunit.c
 create mode 100644 kernel/unwind/user_cfi.c
 create mode 100644 tools/testing/selftests/perf_events/unwind_user_cfi.c

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
-- 
2.56.1.915.g69d5ec7298-goog

