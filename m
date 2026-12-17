Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486759;
	b=IbswlDH51FKByblQOWPTbOe+LoWpQU7RJtB6k1DLovBP1QrW1UJMJhXFb7nX0vKFoV6/
	 YndeBopJ2pbxKbybphOUeEv0iDufBb4pYPBnthIYiOPGxAUa4Ax1eZKFf1CbGbUNSOWOo
	 zPx9NX0wotwsA4QrqMpIDAcaqbTQuJwGgCoz98EzsG3XDPOxqt6IKcvt02Jzm/wUF4iEJ
	 37Lff4q8NYEAsdq9T1i/JhRNEt5p3xUjjEWZH/XfOA6w4uPGLGA7kLde60SrL/gjKELjq
	 GizKAriuXDMF5PRnvIMafsG+KtKEWy5O/JkfaeXIpHSySexL3qyzWTujTubqoxth+2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Jmdq1Cn42gIR8h4BexKJDUe7SJS0jbN1dxIaG1FzOrM=;
	b=EfOYldUPJNhvmc5SWSXZCcmFMe/e0EvU78L5ZxizS6HMQHuXhjmRrNbznn+gM0TjQ0LA
	 6O5JQMHoXsrdvYGVXmifCQmdzeN8Iqed5vZC55aFgouFptzB7tq4luGG1fuVB1jQFJgbu
	 IkNQnNZYH0yr33DPiylukVT8wCi45lmfCuS7Ne3dFektWKt9Ma72mZQw9Z/n5e5VsASFr
	 SIgYozf3I32355p5iE73gQryyJOTOutCWUGQSSEyTREt1SRo29XNw8Ak8WLLVNoVSPHlb
	 5hCuEvlcb7W3eGpISFrOEAc9W58FOe0jRv4eN3Ybq9D1koiG70V/19AYTr//IIunf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iVhKM9T4;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E372606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E372606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iVhKM9T4
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso817189eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486758; x=1798091558; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jmdq1Cn42gIR8h4BexKJDUe7SJS0jbN1dxIaG1FzOrM=;
        b=iVhKM9T4pdus+wbYfhXWNmnUp/9XEtzgaodcjHH/trIlxo5fvGfBe8RJhcZdltdtEJ
         tLE/MOwHcgLcHkGAu8bJ7GTHkk5qtZFBjm/kJM2NzMHHMeLtMQK58rjWAn0s4gzjjwUU
         DCMvDUqo4v2PwsVpJbnb514S9HV1qjWpNT3NrRDMuL748WH3LB50ddT6LdD40SIMhn1J
         WRwBqFCCM19O2Sb55rKGdnCGWO+6yEZ7uFUESJVLfsf8q1ZOv2dKf5aX1KN6ZKhl2pcc
         WhG6Uk4lI9DeGuNH3vA1OtXqJnJ0BzMoDVIvTJO1UTJZFYs34HTB4c68LbamlOgFwbLP
         ge4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486758; x=1798091558;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jmdq1Cn42gIR8h4BexKJDUe7SJS0jbN1dxIaG1FzOrM=;
        b=tZ+xTy1otgitMeyydPnth0Om49exjP9yEEUD7pmt0w+zzhRFs4nvYg2+BRzvgLUb3f
         y/cDHYrB/eL87gSIrSULHELNSUhTSzKYt3mlN15DYy4/OgHMwkO4BFLH2tjLTDmucFXm
         gLrBYsWVzmOC2btAvE824J9VjGdXSiC/vaFGNiGZVUFRUnk4z7wT4iOWpz1VJMxdFkfp
         xQX8+pnWmEcv2DbM5CcBhRdanBg6z3OqaS8N/1LoNpNlMynuslzcoGkwY4AucYq94cV2
         3Hih77hd67wULJt9TVmjiqqe0Ce2RM6LyMv+S6oGgRqI9zL0m7zuE29o6YwYjrc1jEBb
         xCTA==
X-Forwarded-Encrypted: i=1; AL+hErFFZ14nGlAPYCoxwMZ/UISVkqUtklgC9gV8MD6ZMZ4hEGrsY/DdruQp1R1wKzq+0zjvaU2Dtsq0shQDstR51CP0rM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoCEpEyUmuKh5/eLu5ecYcDJvhIx5inxQEu/Eh7qT/pKn6zjHG
	HoWXFo/xNAFlwe4MZQiMEG9t4X+rQ/fisJiIXpnoz2lWNhs/oAOePHPAEpGSTKCmDvYkr8FPxpS
	q5pi+erF/TA==
X-Received: from dyx7.prod.google.com ([2002:a05:693c:8207:b0:38a:575:a200])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7496:b0:386:1901:d994
 with SMTP id 5a478bee46e88-38a725a95bcmr964482eec.5.1797486757670; Wed, 16
 Dec 2026 21:52:37 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:15 -0800
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-1-irogers@google.com>
Subject: [RFC PATCH v3 00/11] tools/unwind: Add standalone libLLVM unwind
 verifier (verify_unwind)
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Overview
========

This companion RFC v3 series (stacked on the Minimal DWARF CFI user-space
unwinding v6 series [1]) adds an optional standalone host static unwind
table verifier under tools/unwind/ (verify_unwind), built via
`make -C tools/unwind` or `make -C tools unwind` when HOSTCXX can compile
and link against libLLVM 21+ headers and libraries (and gracefully skipped
otherwise).

verify_unwind validates both user-space ELF binaries (.eh_frame /
.eh_frame_hdr) and kernel images (.orc_unwind / .orc_unwind_ip or
.eh_frame) across x86-64, ARM64, RISC-V, and SystemZ (s390x) using three
oracles:

1. Oracle 1 -- Reference DWARF vs. Kernel Minimal DWARF Interpreter:
   Links kernel/unwind/dwarf_cfi.c verbatim via dwarf_cfi_host.c (using
   synced tools/include/ headers verified by tools/perf/check-headers.sh)
   and cross-checks both the windowed user-stream path and the direct
   kmem path against libLLVM's reference llvm::dwarf::createUnwindTable()
   at every FDE start, row-transition boundary (pc - 1 and pc), and end.

2. Oracle 2 -- Multi-Architecture CFG Machine-Instruction Execution
   (DWARF CFI or standalone x86-64 ORC):
   Disassembles every covered STT_FUNC symbol via LLVM MC across x86_64,
   aarch64, riscv64, and systemz (s390x, z17), propagates symbolic
   register and stack state across basic-block CFGs with lattice meet
   merging at join points and PLT noreturn resolution, and checks at every
   reachable instruction that the unwind table recovers the exact caller
   CFA, RA (including AArch64 PAC-RET sign state), and FP.

3. Oracle 3 -- Direct x86-64 ORC vs. Minimal DWARF Cross-Check:
   Cross-checks every ORC_TYPE_CALL instruction against
   kernel/unwind/dwarf_cfi.c when both .orc_unwind and .eh_frame exist.


Changes since RFC v2 [4]
========================

- Rebased onto RFC v6 of the Minimal DWARF CFI series [1] and synced
  tools/include/linux/unwind_dwarf_cfi.h with cfa_deref_off and the
  explicit expression boundary documentation.
- Added DW_OP_plus_uconst post-dereference CFA addend (cfa_deref_off)
  comparison in Oracle 1 (verify_unwind.cpp) and evaluation in Oracle 2
  (verify_insn.cpp) and Oracle 3 (verify_orc.cpp), removing the separate
  sp_indirect_post_add special-case flag on UnwindTableView now that
  DWARF_CFI_CFA_SP_INDIRECT natively expresses *(SP + cfa_off) +
  cfa_deref_off for both DWARF and ORC_REG_SP_INDIRECT.
- Addressed Sashiko review feedback: invalidate overlapping 8-byte stack
  slots in AbsState::store(); add AArch64 S-register writeback variants
  and LDRBpre/LDRHpre in stepInstructionArm64(); avoid copying AbsState
  in verifyOracle2Instructions() and cache parsed dwarf_cfi_user_hdr in
  EhFrameTableView; use GPL-2.0-only SPDX in verify_insn.cpp and
  verify_orc.cpp (which include GPL-2.0 tools headers); and add
  tools/arch/x86/include/asm/orc_types.h to tools/unwind/Makefile deps.
- Verified against host Debian libcrypto.so.3 (OpenSSL perlasm): Minimal
  DWARF coverage rose from 13,327/13,364 (99.72%) to 13,360/13,364
  (99.97%) with 0 Oracle 1 mismatches across 157,026 transition PCs and
  5,878/5,882 (99.93%) functions 100% instruction-clean under Oracle 2.


Changes since RFC v1 [2]
========================

- Integrated Jens Remus's cross-endian decoding patch (Patch 10) and
  SystemZ (s390x) target & symbolic lifter patch (Patch 11) from [3],
  enabling cross-endian verification (e.g. big-endian s390x ELFs on an
  x86-64 host, or vice versa).
- Synced tools/include/linux/unwind_dwarf_cfi.h with RFC v4 Series 1,
  added user_read_access_begin()/unsafe_get_user()/user_read_access_end()
  and <linux/align.h> in dwarf_cfi_host.c, and synced verify_unwind.cpp
  with CIE return-column rules, generalized SP DW_CFA_expression, and
  explicit DW_CFA_same_value on SP rules.
- Hardened Oracle 2 and CLI/build handling: lattice meet state merging at
  CFG join points, PLT noreturn target resolution via
  ELFObjectFileBase::getPltEntries(), SystemZ branch control-flow
  normalization, strict ELF / non-ET_REL / 64-bit SystemZ validation,
  x86 segment-register / ARM64 PAC-AUT & stack-slot / RISC-V ADDIW /
  stack-realignment lifter precision, ORC scratch-register offset parity
  with arch/x86/kernel/unwind_orc.c, and an inline HOSTCXX libLLVM probe
  compatible with both GCC and LLVM=1 builds.


Empirical Verification Results
==============================

Running `./tools/unwind/verify_unwind` on an x86-64 host across all four
target architectures (including cross-endian big-endian s390x ELFs) and
on Fedora 45 s390x natively (Jens Remus [3]):

  Binary                           Arch     Table  Oracle 1     Oracle 2 (clean / insns)
  -------------------------------- -------- ------ ------------ -----------------------------
  libcrypto.so.3 (Debian OpenSSL)  x86_64   DWARF  0 / 157,026  5,878 / 5,882 (99.93%, 263K)
  libc.so.6 (Debian)               x86_64   DWARF  0 / 42,518   2,263 / 2,271 (99.65%, 157K)
  libc.so.6 (Debian cross)         aarch64  DWARF  0 / 54,754   2,248 / 2,251 (99.87%, 160K)
  libc.so.6 (Debian cross)         riscv64  DWARF  0 / 76,508   2,226 / 2,231 (99.78%, 211K)
  vmlinux (7.4-rc7+ stock ORC)     x86_64   ORC    n/a          118,230 / 118,272 (99.96%, 5.47M)
  vdso.so (Fedora 45 GCC [3])      s390x    DWARF  0 mismatches 15 / 15 (100.00%)
  libc.so.6 (Fedora 45 GCC [3])    s390x    DWARF  0 mismatches 3,629 / 3,635 (99.83%)
  ld64.so.1 (Fedora 45 GCC [3])    s390x    DWARF  0 mismatches 298 / 299 (99.67%)
  vdso.so (7.4-rc7+ Clang 21 BE)   s390x    DWARF  0 / 72       12 / 13 (92.31%, 191)

Real toolchain bugs already uncovered by verify_unwind during testing:
 - LLD 21.1.8 (--eh-frame-hdr): sorts signed datarel|sdata4 table offsets
   as unsigned u32, inverting .init.text vs .text ordering.
 - Clang 21.1.8 (AArch64): post-RA prologue scheduler moves
   `stp xN, x30, [sp, #off]` after `sub sp, sp, #imm` without moving
   `.cfi_offset w30`.
 - GCC 15.2 (AArch64): epilogue .cfi mis-scheduling on certain
   __builtin_frame_address(0) frames with outgoing stack arguments.
 - GCC (s390x, found by Jens Remus [3]): bad epilogue CFI in ydhms_diff
   when r11 is spilled into an FPR and restored.
 - Clang 21.1.8 (s390x): missing epilogue DWARF CFI (caught on vdso.so
   __s390_vdso_getcpu and stack-clashed functions).


References
==========

[1] [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
    unwinding (companion series)
    https://lore.kernel.org/lkml/20261217054630.1711222-1-irogers@google.com/
[2] [RFC PATCH 0/9] tools/unwind: Add standalone libLLVM unwind verifier
    (verify_unwind),
    https://lore.kernel.org/all/20261207212817.1541814-1-irogers@google.com/
[3] [RFC PATCH v1 00/10] s390: unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261210165420.4052566-12-jremus@linux.ibm.com/
[4] [RFC PATCH v2 00/11] tools/unwind: Add standalone libLLVM unwind
    verifier (verify_unwind),
    https://lore.kernel.org/all/20261214233929.2816999-1-irogers@google.com/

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

Jens Remus (2):
  tools/unwind: Decode DWARF CFI in target endianness in verify_unwind
  tools/unwind: Add SystemZ target and symbolic lifter to verify_unwind

 MAINTAINERS                            |    2 +
 tools/Makefile                         |   13 +-
 tools/include/linux/kernel.h           |    1 +
 tools/include/linux/kmsan-checks.h     |   98 +++
 tools/include/linux/nospec.h           |  149 ++++
 tools/include/linux/uaccess.h          |    9 +
 tools/include/linux/unwind_dwarf_cfi.h |  231 +++++
 tools/perf/check-headers.sh            |    3 +
 tools/unwind/.gitignore                |    2 +
 tools/unwind/Makefile                  |  121 +++
 tools/unwind/dwarf_cfi_host.c          |  132 +++
 tools/unwind/dwarf_cfi_host.h          |   49 ++
 tools/unwind/verify_insn.cpp           |  437 ++++++++++
 tools/unwind/verify_insn.hpp           |  116 +++
 tools/unwind/verify_insn_arch.cpp      | 1104 ++++++++++++++++++++++++
 tools/unwind/verify_orc.cpp            |  370 ++++++++
 tools/unwind/verify_unwind.cpp         | 1028 ++++++++++++++++++++++
 tools/unwind/verify_unwind.hpp         |  178 ++++
 18 files changed, 4037 insertions(+), 6 deletions(-)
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


base-commit: 1b8aac519d3920f08d36ac36741dc6ed0e15e709
-- 
2.98.0.rc1.299.g237ac43ce3-goog
