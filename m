Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678798;
	b=hq1UTq9XxrrcskOLsNxcCBaA3VRsuaHNjmHKRKJPOzdyYN4pgYk/0jw8bZ8Fb42ISAWP
	 /82IzJyFXqo+TJcKsWoba6jyx8wmx1IQgYQiT4YpXeGz+dByVN2HdFkJ5aX3k1mCu+36A
	 KNepuN/GmhyGv0A2X7pPSvPXiqH3TsMJVA+Bn2ZHaT1UAJkj37hYPQtVbH6H6bNFuF0S6
	 rTVhT06DEJ+Us+5UkQIukECBgMPTuvpu9xOeaRzkArSIwvasTARjSGH6Gvt4GIuHNz0B1
	 WWSwph6gp/I7byLNKyB+GQnEAYnmAi3bLalzb8lFM3NQ+rSwr3JM4rF5M7oAHmCrccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zGU84EPLqpIaWS4z5AHJFbgBUMXoEH6ZVDTwYrpYKjc=;
	b=qkDVeR2bJXy+Wff57A4d7ioYihblP8cgc/r7uxUmWqtQ2iBE+F/jdqumyjgwPCAny1aO
	 zm9UTaZ1qA4rlAmRrXqeV8Ui3vCN9s2luYUhjaa1WZIrpt0nhwElCsbTQTUSRYWdoaC8Q
	 5CO+dFoMIbtEQydPon40WpuVIxk1X77Mu20niOd9JzYTjgDdSXQHt6uAZBpcsd1MVfLAD
	 cq6Ms+GjkmWx2wOYPG8juRu9ikTd1iE7bLBzXqtHi6hlbYFfC6L4UW9AXnJI0FENwgw0H
	 tHVwXrDsc2u2RZAVKYLewPjaP7BazORzR60NE+SQkj9JlqiJWziruB4w3GvCC9/aKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m/rahRQY";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD4B606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m/rahRQY
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so7554418eec.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678796; x=1797283596; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGU84EPLqpIaWS4z5AHJFbgBUMXoEH6ZVDTwYrpYKjc=;
        b=m/rahRQYFu7I3mIQFp3+aUgFMucXpS+gQw6oS/io7/Q+kxnA+TcrTGH8yHOP8Yaf1C
         xbL8xsI1jYpJme9noXpscRIAF7I6auGoqMCkMS8LpF+hvNisyYX5Smo4tGO2D677Qe5P
         ONxuU8cBHC3J70F2clU5HLXb/8wHML2iEy+XfFKXsl+LCu4w7513/B/b1roFxEkq0tIu
         WuBMOn6NGQK0S5kfQo+EGSDAunwH//o6mK3/Kx1gWDhNSp1/n6wh6i0vfXWawQXo+hY7
         dbWc+ub0wvLKY+hu/IDvmKWEcxiodERHn76nyyl+VC7QInw4j7CCvs4XfdmojE7k66ee
         m0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678796; x=1797283596;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGU84EPLqpIaWS4z5AHJFbgBUMXoEH6ZVDTwYrpYKjc=;
        b=0uCBSaZb+EbJRgawES0an/NqmPGi63+tS7JV9nR00pKarCMsdBFhdNa5CO9ytKacPt
         QJUZ6ZRWNsGhaeaAx6CQ8yL4W2dtWjm2SY9AJd7lx8rVH99x3lbmlQBgdKgrkwiNgL8d
         +lLDeJDqq1J3syAd3Z6GyleTxntkVr1uasBGbv23LhfmmaNBGuVP6jt3ilyCTi53xHsq
         nZJoEqLEyb6+8CZkiUPOvMZkuYM035JMjRvZxrOu/90yA6T7pP4FVhSgOmiVIF8FhHvW
         8XcS6ZazjLMk9kwUxfUUCvVJSz2WwgZf6xVlg39569Zta6D+8eL7DbSNNVPoy43GL0Jp
         n/bA==
X-Forwarded-Encrypted: i=1; AL+hErEUdxHbWvUhYwG1XcnwfRFGo5mN1uYjh2eawdHFHNluz1UpNfMVEvA8s3ml//OYmWG7NB89lKOpdj9O9TWoMDjESuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE9RVphH0J6sTX/OtegvEV4dU3KuWwgy6FHpeYBK2hihdbOEgN
	IivwiTBZL3NDeeDN/s/bnb7KG4kdg2hXJoKfo0zxBxFAgDR77vWdUtoGG+gfvG1Yl6+GqCmVyie
	Jx/2hNC2Kmg==
X-Received: from dycoh7.prod.google.com ([2002:a05:7301:da07:b0:386:6850:930a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ce12:b0:386:b826:407
 with SMTP id 5a478bee46e88-3875217edf0mr10921523eec.20.1796678795489; Mon, 07
 Dec 2026 13:26:35 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:18 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-2-irogers@google.com>
Subject: [RFC PATCH v3 1/8] unwind: Add Minimal DWARF CFI bytecode interpreter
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

Add a strictly bounded DWARF Call Frame Information (.eh_frame /
.eh_frame_hdr) interpreter (CONFIG_UNWIND_DWARF_CFI) matching SFrame's
stack-unwinding state model and security properties, without requiring
new toolchain sections or duplicating user-space unwind metadata.

Instead of implementing a general DWARF expression virtual machine or
tracking arbitrary architectural register arrays, struct dwarf_cfi_row
tracks only:
 - CFA (cfa_rule / cfa_reg / cfa_off): (SP | FP | prologue scratch reg)
   + cfa_off, or fixed-pattern indirect CFA *(FP + off) (DRAP stack
   realignment) / *(SP + off) (signal trampolines)
 - Stack pointer save rule (SAME, VAL_OFFSET with optional arch->sp_off
   default such as -160 on s390, *(CFA + off) for signal frames such as
   32-bit x86 vdso32 __kernel_rt_sigreturn, or REGISTER)
 - Frame pointer save rule (SAME, *(CFA + off), *(FP + off), *(SP + off),
   or REGISTER)
 - Return address save rule (SAME in link register, *(CFA + off),
   *(SP + off), REGISTER, or UNDEFINED for bottom-of-stack termination),
   plus AArch64 PAC-RET signing state (DW_CFA_AARCH64_negate_ra_state)

Callee-saved general-purpose register spill/restore opcodes are decoded
and ignored in O(1) space. General DW_OP_* expressions, DW_CFA_set_loc
backward PC jumps, and non-SP DW_CFA_val_offset* rules are rejected with
-EINVAL; DW_EH_PE_indirect encodings are rejected whenever an encoded
address is evaluated (while unused 'P'/'L' CIE augmentation fields are
skipped by encoded width without dereferencing). CIEs (<= 128 B), FDEs
(<= 4096 B), LEB128 operands (<= 5 B), and DW_CFA_remember_state nesting
(<= 4 entries) execute in a single forward pass with zero dynamic memory
allocations, zero locks, native-endian always-inlined loads,
DISABLE_BRANCH_PROFILING, noinstr kernel-memory entry points (keeping
kmsan_unpoison_memory() strictly on non-noinstr paths), and Spectre v1 /
v1.1 nospec hardening (array_index_nospec() and barrier_nospec()).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/Kconfig                     |    3 +
 include/linux/unwind_dwarf_cfi.h |  160 +++
 kernel/unwind/Makefile           |   12 +-
 kernel/unwind/dwarf_cfi.c        | 1731 ++++++++++++++++++++++++++++++
 4 files changed, 1905 insertions(+), 1 deletion(-)
 create mode 100644 include/linux/unwind_dwarf_cfi.h
 create mode 100644 kernel/unwind/dwarf_cfi.c

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..04bddb58b581 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -500,6 +500,9 @@ config HAVE_HARDLOCKUP_DETECTOR_ARCH
 	  It uses the same command line parameters, and sysctl interface,
 	  as the generic hardlockup detectors.
 
+config UNWIND_DWARF_CFI
+	bool
+
 config UNWIND_USER
 	bool
 
diff --git a/include/linux/unwind_dwarf_cfi.h b/include/linux/unwind_dwarf_cfi.h
new file mode 100644
index 000000000000..1572c4bd34dd
--- /dev/null
+++ b/include/linux/unwind_dwarf_cfi.h
@@ -0,0 +1,160 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _LINUX_UNWIND_DWARF_CFI_H
+#define _LINUX_UNWIND_DWARF_CFI_H
+
+#include <linux/types.h>
+
+/*
+ * Minimal DWARF Call Frame Information (CFI) unwinder subset.
+ *
+ * Evaluates a strictly bounded, non-Turing-complete subset of .eh_frame and
+ * .eh_frame_hdr tables matching SFrame's stack-unwinding state model (plus
+ * fixed-pattern DRAP stack-realignment and signal-frame expressions):
+ *  - Advances PC monotonically through a single FDE (no backward jumps)
+ *  - Tracks CFA = (SP | FP | scratch) + cfa_off or *(FP/SP + cfa_off)
+ *  - Tracks stack save offsets, CFA-relative SP value offsets, and register
+ *    moves for SP, FP, and RA (ignoring callee-saved GPR spills)
+ *  - Rejects general DWARF expressions and DW_EH_PE_indirect FDE/table pointer
+ *    encodings (skipping CIE personality and LSDA fields without dereferencing).
+ */
+
+/* Hard safety bounds enforced on CIE/FDE lengths, offsets, and state stack */
+#define DWARF_CFI_MAX_CIE_LEN		128U
+#define DWARF_CFI_MAX_FDE_LEN		4096U
+#define DWARF_CFI_MAX_CIE_DELTA		(64U * 1024U * 1024U)
+#define DWARF_CFI_MAX_FDE_COUNT		(4U * 1024U * 1024U)
+#define DWARF_CFI_MAX_STATE_STACK	4U
+
+/**
+ * enum dwarf_cfi_cfa_rule - Addressing mode for computing the CFA
+ * @DWARF_CFI_CFA_UNDEFINED: CFA rule has not been established yet.
+ * @DWARF_CFI_CFA_SP: CFA = stack pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP: CFA = frame pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP_INDIRECT: DRAP stack realignment: CFA = *(FP + cfa_off).
+ * @DWARF_CFI_CFA_SP_INDIRECT: Signal trampoline frame: CFA = *(SP + cfa_off).
+ * @DWARF_CFI_CFA_REGISTER: Transient prologue/epilogue scratch register:
+ *                          CFA = reg(cfa_reg) + cfa_off.
+ */
+enum dwarf_cfi_cfa_rule {
+	DWARF_CFI_CFA_UNDEFINED = 0,
+	DWARF_CFI_CFA_SP,
+	DWARF_CFI_CFA_FP,
+	DWARF_CFI_CFA_FP_INDIRECT,
+	DWARF_CFI_CFA_SP_INDIRECT,
+	DWARF_CFI_CFA_REGISTER,
+};
+
+/**
+ * enum dwarf_cfi_rule - Recovery rule for caller's SP, FP, or return address
+ * @DWARF_CFI_RULE_SAME: Register retains its value from the current frame
+ *                       (or defaults to CFA for SP).
+ * @DWARF_CFI_RULE_OFFSET: Saved on the stack at *(CFA + off).
+ * @DWARF_CFI_RULE_FP_OFFSET: Saved relative to FP at *(FP + off) (DRAP frame).
+ * @DWARF_CFI_RULE_SP_OFFSET: Saved relative to SP at *(SP + off) (sigframe).
+ * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
+ * @DWARF_CFI_RULE_REGISTER: Saved in another register (DW_CFA_register).
+ * @DWARF_CFI_RULE_UNDEFINED: Explicitly undefined (DW_CFA_undefined); marks
+ *                            the bottom of a stack (e.g. _start or clone).
+ */
+enum dwarf_cfi_rule {
+	DWARF_CFI_RULE_SAME = 0,
+	DWARF_CFI_RULE_OFFSET,
+	DWARF_CFI_RULE_FP_OFFSET,
+	DWARF_CFI_RULE_SP_OFFSET,
+	DWARF_CFI_RULE_VAL_OFFSET,
+	DWARF_CFI_RULE_REGISTER,
+	DWARF_CFI_RULE_UNDEFINED,
+};
+
+/**
+ * struct dwarf_cfi_arch - Architecture DWARF register numbers and word size
+ * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
+ *          otherwise, caller SP = CFA + @sp_off.
+ *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
+ * @ws: Target address/word size in bytes (4 or 8).
+ * @sp_reg: DWARF register number for the stack pointer.
+ * @fp_reg: DWARF register number for the frame pointer.
+ * @ra_reg: Default DWARF return-address column number.
+ */
+struct dwarf_cfi_arch {
+	s32 sp_off;
+	u8 ws;
+	u8 sp_reg;
+	u8 fp_reg;
+	u8 ra_reg;
+};
+
+/**
+ * struct dwarf_cfi_row - Evaluated Minimal DWARF unwind state at a target PC
+ * @cfa_off: Byte offset added to the CFA base register.
+ * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
+ * @fp_off: Byte offset used to load the saved FP when @fp_rule is an offset.
+ * @ra_off: Byte offset used to load the saved RA when @ra_rule is an offset.
+ * @cfa_rule: CFA computation mode (&enum dwarf_cfi_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %DWARF_CFI_CFA_REGISTER.
+ * @sp_rule: Recovery rule for the stack pointer (&enum dwarf_cfi_rule;
+ *           %DWARF_CFI_RULE_SAME indicates caller SP equals CFA).
+ * @sp_reg: DWARF register number holding saved SP when @sp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @fp_rule: Recovery rule for the frame pointer (&enum dwarf_cfi_rule).
+ * @fp_reg: DWARF register number holding saved FP when @fp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @ra_rule: Recovery rule for the return address (&enum dwarf_cfi_rule).
+ * @ra_reg: DWARF register number holding saved RA when @ra_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @signal: True if the CIE carries the 'S' signal/interrupt frame augmentation,
+ *          indicating that the saved PC points directly to the interrupted
+ *          instruction rather than after a call instruction.
+ * @ra_signed: True on AArch64 when DW_CFA_AARCH64_negate_ra_state indicates
+ *             that the saved return address carries a PAC signature.
+ */
+struct dwarf_cfi_row {
+	s32 cfa_off;
+	s32 sp_off;
+	s32 fp_off;
+	s32 ra_off;
+	u8 cfa_rule;
+	u8 cfa_reg;
+	u8 sp_rule;
+	u8 sp_reg;
+	u8 fp_rule;
+	u8 fp_reg;
+	u8 ra_rule;
+	u8 ra_reg;
+	bool signal;
+	bool ra_signed;
+};
+
+/**
+ * struct eh_frame_hdr_entry - Binary-search index entry for an FDE
+ * @start_off: Signed 32-bit offset from the table base (or entry field) to the
+ *             FDE's initial PC location.
+ * @fde_off: Signed 32-bit offset from the table base (or entry field) to the
+ *           start of the FDE record in .eh_frame.
+ */
+struct eh_frame_hdr_entry {
+	s32 start_off;
+	s32 fde_off;
+};
+
+#ifdef CONFIG_UNWIND_DWARF_CFI
+
+int dwarf_cfi_eval_fde_kmem(const u8 *fde, const u8 *eh_start,
+			    const u8 *eh_end, unsigned long pc,
+			    const struct dwarf_cfi_arch *arch,
+			    struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_unwind_eh_frame_hdr(const u8 *hdr, size_t hdr_size,
+				  const u8 *eh_start, const u8 *eh_end,
+				  unsigned long pc,
+				  const struct dwarf_cfi_arch *arch,
+				  struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_unwind_user_eh_frame_hdr(unsigned long hdr_uaddr,
+				       size_t hdr_size, unsigned long pc,
+				       const struct dwarf_cfi_arch *arch,
+				       struct dwarf_cfi_row *out_row);
+
+#endif /* CONFIG_UNWIND_DWARF_CFI */
+
+#endif /* _LINUX_UNWIND_DWARF_CFI_H */
diff --git a/kernel/unwind/Makefile b/kernel/unwind/Makefile
index eae37bea54fd..f772fc607985 100644
--- a/kernel/unwind/Makefile
+++ b/kernel/unwind/Makefile
@@ -1 +1,11 @@
- obj-$(CONFIG_UNWIND_USER)	+= user.o deferred.o
+ifdef CONFIG_FUNCTION_TRACER
+CFLAGS_REMOVE_dwarf_cfi.o = $(CC_FLAGS_FTRACE)
+endif
+KASAN_SANITIZE_dwarf_cfi.o := n
+KCSAN_SANITIZE_dwarf_cfi.o := n
+UBSAN_SANITIZE_dwarf_cfi.o := n
+KMSAN_SANITIZE_dwarf_cfi.o := n
+KCOV_INSTRUMENT_dwarf_cfi.o := n
+
+obj-$(CONFIG_UNWIND_DWARF_CFI)		+= dwarf_cfi.o
+obj-$(CONFIG_UNWIND_USER)		+= user.o deferred.o
diff --git a/kernel/unwind/dwarf_cfi.c b/kernel/unwind/dwarf_cfi.c
new file mode 100644
index 000000000000..517ccb166bd1
--- /dev/null
+++ b/kernel/unwind/dwarf_cfi.c
@@ -0,0 +1,1731 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Minimal DWARF Call Frame Information (CFI) bytecode interpreter.
+ *
+ * Implements a strictly bounded subset of .eh_frame / .eh_frame_hdr matching
+ * SFrame's expressiveness: PC advancement, SP/FP-based CFA offsets, and
+ * SP/FP/RA stack save offsets. Callee-saved GPR spills are decoded and ignored;
+ * general DWARF expressions and DW_EH_PE_indirect FDE/table pointer encodings
+ * are rejected (skipping CIE personality and LSDA fields without dereferencing).
+ */
+
+#define DISABLE_BRANCH_PROFILING
+
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/kmsan-checks.h>
+#include <linux/limits.h>
+#include <linux/nospec.h>
+#include <linux/overflow.h>
+#include <linux/string.h>
+#include <linux/uaccess.h>
+#include <linux/unwind_dwarf_cfi.h>
+
+/*
+ * Always-inlined native-endian unaligned loads so noinstr kmem paths never
+ * emit out-of-line calls to <linux/unaligned.h> helpers under KMSAN/sanitizers
+ * and big-endian targets (e.g. s390) decode native-endian .eh_frame fields.
+ */
+static __always_inline u16 cfi_get_u16(const u8 *p)
+{
+	u16 val;
+
+	__builtin_memcpy(&val, p, sizeof(val));
+	return val;
+}
+
+static __always_inline u32 cfi_get_u32(const u8 *p)
+{
+	u32 val;
+
+	__builtin_memcpy(&val, p, sizeof(val));
+	return val;
+}
+
+static __always_inline u64 cfi_get_u64(const u8 *p)
+{
+	u64 val;
+
+	__builtin_memcpy(&val, p, sizeof(val));
+	return val;
+}
+
+/* DWARF Call Frame Instruction opcodes */
+#define DW_CFA_nop				0x00
+#define DW_CFA_set_loc				0x01
+#define DW_CFA_advance_loc1			0x02
+#define DW_CFA_advance_loc2			0x03
+#define DW_CFA_advance_loc4			0x04
+#define DW_CFA_offset_extended			0x05
+#define DW_CFA_restore_extended			0x06
+#define DW_CFA_undefined			0x07
+#define DW_CFA_same_value			0x08
+#define DW_CFA_register				0x09
+#define DW_CFA_remember_state			0x0a
+#define DW_CFA_restore_state			0x0b
+#define DW_CFA_def_cfa				0x0c
+#define DW_CFA_def_cfa_register			0x0d
+#define DW_CFA_def_cfa_offset			0x0e
+#define DW_CFA_def_cfa_expression		0x0f
+#define DW_CFA_expression			0x10
+#define DW_CFA_offset_extended_sf		0x11
+#define DW_CFA_def_cfa_sf			0x12
+#define DW_CFA_def_cfa_offset_sf		0x13
+#define DW_CFA_val_offset			0x14
+#define DW_CFA_val_offset_sf			0x15
+#define DW_CFA_val_expression			0x16
+#define DW_CFA_AARCH64_negate_ra_state		0x2d
+#define DW_CFA_GNU_args_size			0x2e
+#define DW_CFA_GNU_negative_offset_extended	0x2f
+
+/* Fixed DWARF expression opcodes for DRAP stack-realigned frames */
+#define DW_OP_deref				0x06
+#define DW_OP_breg0				0x70
+
+/* Exception Header Pointer Encoding formats */
+#define DW_EH_PE_omit		0xff
+#define DW_EH_PE_FORM		0x0f
+#define DW_EH_PE_SIGNED		0x08
+#define DW_EH_PE_absptr		0x00
+#define DW_EH_PE_uleb128	0x01
+#define DW_EH_PE_udata2		0x02
+#define DW_EH_PE_udata4		0x03
+#define DW_EH_PE_udata8		0x04
+#define DW_EH_PE_sleb128	0x09
+#define DW_EH_PE_sdata2		0x0a
+#define DW_EH_PE_sdata4		0x0b
+#define DW_EH_PE_sdata8		0x0c
+
+#define DW_EH_PE_ADJUST		0x70
+#define DW_EH_PE_abs		0x00
+#define DW_EH_PE_pcrel		0x10
+#define DW_EH_PE_datarel	0x30
+#define DW_EH_PE_indirect	0x80
+
+#define DWARF_CFI_WIN_SIZE	128U
+
+/**
+ * struct dwarf_cfi_cie - Parsed Common Information Entry (CIE) attributes
+ * @code_align: Multiplier applied to DW_CFA_advance_loc* deltas.
+ * @data_align: Signed multiplier applied to factored register/CFA offsets.
+ * @ra_reg: DWARF register column holding the return address for this CIE.
+ * @fde_enc: DW_EH_PE_* pointer encoding for FDE initial_location and range.
+ * @has_z: True if the CIE augmentation string starts with 'z' (length-prefixed
+ *         augmentation data present in both CIE and FDEs).
+ * @signal: True if the CIE augmentation string includes 'S' (signal/interrupt
+ *          frame where PC is not decremented before FDE lookup).
+ */
+struct dwarf_cfi_cie {
+	u32 code_align;
+	s32 data_align;
+	u8 ra_reg;
+	u8 fde_enc;
+	bool has_z;
+	bool signal;
+};
+
+/**
+ * struct dwarf_cfi_stream - Bounded byte reader over kernel or user memory
+ * @buf: Active byte buffer (direct kernel pointer or @scratch window).
+ * @pos: Current byte offset within @buf.
+ * @win_len: Number of valid bytes currently available in @buf.
+ * @rem_after_win: Remaining bytes in user memory after the current window.
+ * @next_uaddr: Next user virtual address to copy when refilling @scratch.
+ * @cur_base_addr: Virtual address corresponding to @buf[0] (used for
+ *                 DW_EH_PE_pcrel pointer decoding).
+ * @scratch: Caller-supplied %DWARF_CFI_WIN_SIZE stack buffer for user streams.
+ */
+struct dwarf_cfi_stream {
+	const u8 *buf;
+	size_t pos;
+	size_t win_len;
+	size_t rem_after_win;
+	unsigned long next_uaddr;
+	unsigned long cur_base_addr;
+	u8 *scratch;
+};
+
+static __always_inline void cfi_stream_init_kmem(struct dwarf_cfi_stream *s,
+						 const u8 *ptr, size_t len)
+{
+	s->buf = ptr;
+	s->pos = 0;
+	s->win_len = len;
+	s->rem_after_win = 0;
+	s->next_uaddr = 0;
+	s->cur_base_addr = (unsigned long)ptr;
+	s->scratch = NULL;
+}
+
+static int cfi_stream_init_user(struct dwarf_cfi_stream *s, unsigned long uaddr,
+				size_t len, u8 *scratch)
+{
+	size_t chunk = min_t(size_t, len, DWARF_CFI_WIN_SIZE);
+
+	if (chunk && copy_from_user(scratch, (const void __user *)uaddr, chunk))
+		return -EFAULT;
+
+	s->buf = scratch;
+	s->pos = 0;
+	s->win_len = chunk;
+	s->rem_after_win = len - chunk;
+	s->next_uaddr = uaddr + chunk;
+	s->cur_base_addr = uaddr;
+	s->scratch = scratch;
+	return 0;
+}
+
+static __always_inline bool cfi_stream_empty(const struct dwarf_cfi_stream *s,
+					     bool is_user)
+{
+	return s->pos >= s->win_len && (!is_user || s->rem_after_win == 0);
+}
+
+static __always_inline unsigned long
+cfi_stream_addr(const struct dwarf_cfi_stream *s)
+{
+	return s->cur_base_addr + s->pos;
+}
+
+static noinline int cfi_stream_refill(struct dwarf_cfi_stream *s)
+{
+	size_t chunk;
+
+	if (!s->rem_after_win || !s->scratch)
+		return -EINVAL;
+
+	chunk = min_t(size_t, s->rem_after_win, DWARF_CFI_WIN_SIZE);
+	if (copy_from_user(s->scratch, (const void __user *)s->next_uaddr, chunk))
+		return -EFAULT;
+
+	s->cur_base_addr = s->next_uaddr;
+	s->next_uaddr += chunk;
+	s->rem_after_win -= chunk;
+	s->pos = 0;
+	s->win_len = chunk;
+	return 0;
+}
+
+static __always_inline int cfi_read_u8(struct dwarf_cfi_stream *s, u8 *val,
+				       bool is_user)
+{
+	size_t idx;
+
+	if (unlikely(s->pos >= s->win_len)) {
+		int err;
+
+		if (!is_user)
+			return -EINVAL;
+		err = cfi_stream_refill(s);
+		if (err)
+			return err;
+	}
+	/*
+	 * Prevent Spectre v1 OOB reads past the 128-byte user stack window if
+	 * a preceding bounds check in cfi_skip_bytes() or here mispredicts.
+	 */
+	idx = is_user ? array_index_nospec(s->pos, DWARF_CFI_WIN_SIZE) : s->pos;
+	s->pos = idx + 1;
+	*val = s->buf[idx];
+	return 0;
+}
+
+static __always_inline int cfi_read_bytes(struct dwarf_cfi_stream *s,
+					  void *dst, size_t n, bool is_user)
+{
+	u8 *out = dst;
+	size_t i;
+
+	if (likely(n <= s->win_len && s->pos <= s->win_len - n)) {
+		size_t idx = is_user ?
+			array_index_nospec(s->pos, DWARF_CFI_WIN_SIZE - n + 1) :
+			s->pos;
+
+		for (i = 0; i < n; i++) {
+			out[i] = s->buf[idx + i];
+			/* Prevent loop-idiom pass from emitting memcpy() in noinstr */
+			asm volatile("" : "+r"(i));
+		}
+		s->pos = idx + n;
+		return 0;
+	}
+
+	if (!is_user)
+		return -EINVAL;
+
+	while (n--) {
+		int err = cfi_read_u8(s, out++, /*is_user=*/true);
+
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
+static __always_inline int cfi_skip_bytes(struct dwarf_cfi_stream *s, size_t n,
+					  bool is_user)
+{
+	size_t avail;
+
+	if (!is_user) {
+		if (n > s->win_len - s->pos)
+			return -EINVAL;
+		s->pos += n;
+		return 0;
+	}
+
+	avail = (s->win_len - s->pos) + s->rem_after_win;
+	if (n > avail)
+		return -EINVAL;
+
+	while (n > 0) {
+		size_t in_win = s->win_len - s->pos;
+
+		if (n <= in_win) {
+			barrier_nospec();
+			s->pos += n;
+			return 0;
+		}
+		n -= in_win;
+		s->pos = s->win_len;
+		if (n > 0) {
+			int err = cfi_stream_refill(s);
+
+			if (err)
+				return err;
+		}
+	}
+	return 0;
+}
+
+static __always_inline int cfi_read_uleb128_u32_tail(struct dwarf_cfi_stream *s,
+						     u32 val, u32 *out,
+						     bool is_user)
+{
+	unsigned int shift = 7;
+
+	for (;;) {
+		u8 b;
+		int err = cfi_read_u8(s, &b, is_user);
+
+		if (err)
+			return err;
+
+		if (shift == 28 && ((b & 0x7f) > 0x0f || (b & 0x80)))
+			return -EOVERFLOW;
+
+		val |= (u32)(b & 0x7f) << shift;
+		if (!(b & 0x80)) {
+			*out = val;
+			return 0;
+		}
+		shift += 7;
+	}
+}
+
+static noinline noinstr int
+cfi_read_uleb128_u32_slow_kmem(struct dwarf_cfi_stream *s, u32 val, u32 *out)
+{
+	return cfi_read_uleb128_u32_tail(s, val, out, /*is_user=*/false);
+}
+
+static noinline int
+cfi_read_uleb128_u32_slow_user(struct dwarf_cfi_stream *s, u32 val, u32 *out)
+{
+	return cfi_read_uleb128_u32_tail(s, val, out, /*is_user=*/true);
+}
+
+static __always_inline int cfi_read_uleb128_u32(struct dwarf_cfi_stream *s,
+						u32 *out, bool is_user)
+{
+	u8 b;
+	int err = cfi_read_u8(s, &b, is_user);
+
+	if (unlikely(err))
+		return err;
+	if (likely(!(b & 0x80))) {
+		*out = b;
+		return 0;
+	}
+	return is_user ? cfi_read_uleb128_u32_slow_user(s, b & 0x7f, out) :
+			 cfi_read_uleb128_u32_slow_kmem(s, b & 0x7f, out);
+}
+
+static __always_inline int cfi_read_sleb128_s32_tail(struct dwarf_cfi_stream *s,
+						     u32 val, s32 *out,
+						     bool is_user)
+{
+	unsigned int shift = 7;
+
+	for (;;) {
+		u8 b;
+		int err = cfi_read_u8(s, &b, is_user);
+
+		if (err)
+			return err;
+
+		if (shift == 28) {
+			u8 top = b & 0x78;
+
+			if ((b & 0x80) || (top != 0x00 && top != 0x78))
+				return -EOVERFLOW;
+		}
+
+		val |= (u32)(b & 0x7f) << shift;
+		shift += 7;
+		if (!(b & 0x80)) {
+			if (shift < 32 && (b & 0x40))
+				val |= ~0U << shift;
+			*out = (s32)val;
+			return 0;
+		}
+	}
+}
+
+static noinline noinstr int
+cfi_read_sleb128_s32_slow_kmem(struct dwarf_cfi_stream *s, u32 val, s32 *out)
+{
+	return cfi_read_sleb128_s32_tail(s, val, out, /*is_user=*/false);
+}
+
+static noinline int
+cfi_read_sleb128_s32_slow_user(struct dwarf_cfi_stream *s, u32 val, s32 *out)
+{
+	return cfi_read_sleb128_s32_tail(s, val, out, /*is_user=*/true);
+}
+
+static __always_inline int cfi_read_sleb128_s32(struct dwarf_cfi_stream *s,
+						s32 *out, bool is_user)
+{
+	u8 b;
+	int err = cfi_read_u8(s, &b, is_user);
+
+	if (unlikely(err))
+		return err;
+	if (likely(!(b & 0x80))) {
+		*out = (b & 0x40) ? (s32)((u32)b | ~0x7fU) : (s32)b;
+		return 0;
+	}
+	return is_user ? cfi_read_sleb128_s32_slow_user(s, b & 0x7f, out) :
+			 cfi_read_sleb128_s32_slow_kmem(s, b & 0x7f, out);
+}
+
+static __always_inline int cfi_encoded_ptr_size(u8 enc, u8 ws)
+{
+	if (enc == DW_EH_PE_omit)
+		return 0;
+
+	switch (enc & DW_EH_PE_FORM) {
+	case DW_EH_PE_absptr:
+		return ws;
+	case DW_EH_PE_udata2:
+	case DW_EH_PE_sdata2:
+		return 2;
+	case DW_EH_PE_udata4:
+	case DW_EH_PE_sdata4:
+		return 4;
+	case DW_EH_PE_udata8:
+	case DW_EH_PE_sdata8:
+		return 8;
+	default:
+		return -EINVAL;
+	}
+}
+
+/**
+ * cfi_read_encoded_ptr() - Decode a DW_EH_PE_* pointer from a CFI stream
+ * @s: Input byte stream.
+ * @enc: DWARF Exception Header pointer encoding byte.
+ * @ws: Target word size in bytes (4 or 8).
+ * @datarel_base: Base address added when @enc uses DW_EH_PE_datarel.
+ * @out: Decoded virtual address (0 when @enc is DW_EH_PE_omit).
+ * @is_user: True when reading from a windowed user-space stream.
+ *
+ * Decodes fixed-width and LEB128 pointer encodings with abs, pcrel, or datarel
+ * adjustments without ever dereferencing memory: any DW_EH_PE_indirect flag is
+ * strictly rejected with -EINVAL.
+ *
+ * Return: 0 on success, -EFAULT on user copy fault, -EOVERFLOW on LEB128
+ * overflow, or -EINVAL on unsupported or indirect encodings.
+ */
+static __always_inline int cfi_read_encoded_ptr(struct dwarf_cfi_stream *s,
+						u8 enc, u8 ws,
+						unsigned long datarel_base,
+						unsigned long *out,
+						bool is_user)
+{
+	unsigned long field_addr = cfi_stream_addr(s);
+	s64 raw = 0;
+	u8 buf[8];
+	int err;
+
+	if (enc == DW_EH_PE_omit) {
+		*out = 0;
+		return 0;
+	}
+	if (enc & DW_EH_PE_indirect)
+		return -EINVAL;
+
+	switch (enc & DW_EH_PE_FORM) {
+	case DW_EH_PE_absptr:
+		err = cfi_read_bytes(s, buf, ws, is_user);
+		if (err)
+			return err;
+		raw = (ws == 8) ? (s64)cfi_get_u64(buf) :
+				  (s64)cfi_get_u32(buf);
+		break;
+	case DW_EH_PE_udata2:
+		err = cfi_read_bytes(s, buf, 2, is_user);
+		if (err)
+			return err;
+		raw = cfi_get_u16(buf);
+		break;
+	case DW_EH_PE_sdata2:
+		err = cfi_read_bytes(s, buf, 2, is_user);
+		if (err)
+			return err;
+		raw = (s16)cfi_get_u16(buf);
+		break;
+	case DW_EH_PE_udata4:
+		err = cfi_read_bytes(s, buf, 4, is_user);
+		if (err)
+			return err;
+		raw = cfi_get_u32(buf);
+		break;
+	case DW_EH_PE_sdata4:
+		err = cfi_read_bytes(s, buf, 4, is_user);
+		if (err)
+			return err;
+		raw = (s32)cfi_get_u32(buf);
+		break;
+	case DW_EH_PE_udata8:
+	case DW_EH_PE_sdata8:
+		err = cfi_read_bytes(s, buf, 8, is_user);
+		if (err)
+			return err;
+		raw = (s64)cfi_get_u64(buf);
+		break;
+	case DW_EH_PE_uleb128: {
+		u32 uval;
+
+		err = cfi_read_uleb128_u32(s, &uval, is_user);
+		if (err)
+			return err;
+		raw = uval;
+		break;
+	}
+	case DW_EH_PE_sleb128: {
+		s32 sval;
+
+		err = cfi_read_sleb128_s32(s, &sval, is_user);
+		if (err)
+			return err;
+		raw = sval;
+		break;
+	}
+	default:
+		return -EINVAL;
+	}
+
+	switch (enc & DW_EH_PE_ADJUST) {
+	case DW_EH_PE_abs:
+		*out = (unsigned long)raw;
+		break;
+	case DW_EH_PE_pcrel:
+		*out = field_addr + (unsigned long)raw;
+		break;
+	case DW_EH_PE_datarel:
+		*out = datarel_base + (unsigned long)raw;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (ws == 4)
+		*out = (u32)*out;
+
+	return 0;
+}
+
+static __always_inline int cfi_factored_offset(s64 factor_operand,
+					       s32 data_align, s32 *out)
+{
+	s64 prod;
+
+	if (unlikely(check_mul_overflow(factor_operand, (s64)data_align, &prod)))
+		return -EOVERFLOW;
+	if (unlikely(prod < S32_MIN || prod > S32_MAX))
+		return -EOVERFLOW;
+
+	*out = (s32)prod;
+	return 0;
+}
+
+static __always_inline bool cfi_cfa_is_reg_off(const struct dwarf_cfi_row *row)
+{
+	return row->cfa_rule == DWARF_CFI_CFA_SP ||
+	       row->cfa_rule == DWARF_CFI_CFA_FP ||
+	       row->cfa_rule == DWARF_CFI_CFA_REGISTER;
+}
+
+static __always_inline bool cfi_reg_is_tracked(u32 reg,
+					       const struct dwarf_cfi_arch *arch,
+					       u8 ra_reg)
+{
+	return reg == arch->fp_reg || reg == ra_reg || reg == arch->sp_reg;
+}
+
+static __always_inline int cfi_set_cfa_reg(u32 reg,
+					   const struct dwarf_cfi_arch *arch,
+					   struct dwarf_cfi_row *row)
+{
+	if (reg > U8_MAX)
+		return -EINVAL;
+	if (reg == arch->sp_reg) {
+		row->cfa_rule = DWARF_CFI_CFA_SP;
+		row->cfa_reg = (u8)reg;
+		return 0;
+	}
+	if (reg == arch->fp_reg) {
+		row->cfa_rule = DWARF_CFI_CFA_FP;
+		row->cfa_reg = (u8)reg;
+		return 0;
+	}
+	/*
+	 * Allow transient prologue/epilogue DRAP scratch registers so scanning
+	 * reaches the body's FP/FP_INDIRECT state (or recovers from pt_regs).
+	 */
+	row->cfa_rule = DWARF_CFI_CFA_REGISTER;
+	row->cfa_reg = (u8)reg;
+	return 0;
+}
+
+/*
+ * Decode the fixed DRAP / sigreturn DWARF expression prefix:
+ *   DW_OP_breg(fp_reg | sp_reg) <sleb128> [DW_OP_deref]
+ * All other DWARF expressions are rejected.
+ */
+static __always_inline int
+cfi_parse_breg_expr(struct dwarf_cfi_stream *s, u32 expr_len,
+		    bool expect_deref, const struct dwarf_cfi_arch *arch,
+		    bool *is_fp, s32 *off, bool is_user)
+{
+	struct dwarf_cfi_stream es;
+	u32 min_len = expect_deref ? 3 : 2;
+	u32 max_len = expect_deref ? 7 : 6;
+	u8 expr_buf[8], op0;
+	int err;
+
+	if (expr_len < min_len || expr_len > max_len)
+		return -EINVAL;
+	/* Prevent Spectre v1.1 speculative stack overflow of expr_buf[8] */
+	barrier_nospec();
+
+	err = cfi_read_bytes(s, expr_buf, expr_len, is_user);
+	if (err)
+		return err;
+
+	if (expect_deref && expr_buf[expr_len - 1] != DW_OP_deref)
+		return -EINVAL;
+
+	cfi_stream_init_kmem(&es, expr_buf, expr_len - (expect_deref ? 1 : 0));
+	err = cfi_read_u8(&es, &op0, /*is_user=*/false);
+	if (err)
+		return err;
+
+	if (arch->fp_reg <= 31 && op0 == (u8)(DW_OP_breg0 + arch->fp_reg))
+		*is_fp = true;
+	else if (arch->sp_reg <= 31 && op0 == (u8)(DW_OP_breg0 + arch->sp_reg))
+		*is_fp = false;
+	else
+		return -EINVAL;
+
+	err = cfi_read_sleb128_s32(&es, off, /*is_user=*/false);
+	if (err || !cfi_stream_empty(&es, /*is_user=*/false))
+		return -EINVAL;
+
+	return 0;
+}
+
+static __always_inline int
+cfi_parse_indirect_cfa_expr(struct dwarf_cfi_stream *s, u32 expr_len,
+			    const struct dwarf_cfi_arch *arch,
+			    struct dwarf_cfi_row *row, bool is_user)
+{
+	bool is_fp;
+	s32 off;
+	int err;
+
+	err = cfi_parse_breg_expr(s, expr_len, /*expect_deref=*/true, arch,
+				  &is_fp, &off, is_user);
+	if (err)
+		return err;
+
+	row->cfa_rule = is_fp ? DWARF_CFI_CFA_FP_INDIRECT :
+				DWARF_CFI_CFA_SP_INDIRECT;
+	row->cfa_off = off;
+	return 0;
+}
+
+static __always_inline int
+cfi_parse_reg_expr(struct dwarf_cfi_stream *s, u32 reg, u32 expr_len,
+		   const struct dwarf_cfi_arch *arch, u8 ra_reg,
+		   struct dwarf_cfi_row *row, bool is_user)
+{
+	enum dwarf_cfi_rule rule;
+	bool is_fp;
+	s32 off;
+	int err;
+
+	err = cfi_parse_breg_expr(s, expr_len, /*expect_deref=*/false, arch,
+				  &is_fp, &off, is_user);
+	if (err)
+		return err;
+
+	rule = is_fp ? DWARF_CFI_RULE_FP_OFFSET : DWARF_CFI_RULE_SP_OFFSET;
+	if (reg == arch->fp_reg) {
+		row->fp_rule = rule;
+		row->fp_reg = 0;
+		row->fp_off = off;
+		return 0;
+	}
+	if (reg == ra_reg && rule == DWARF_CFI_RULE_SP_OFFSET) {
+		row->ra_rule = rule;
+		row->ra_reg = 0;
+		row->ra_off = off;
+		return 0;
+	}
+	if (reg == arch->sp_reg && rule == DWARF_CFI_RULE_SP_OFFSET &&
+	    row->cfa_rule == DWARF_CFI_CFA_SP_INDIRECT && off == row->cfa_off)
+		return 0;
+
+	return -EINVAL;
+}
+
+static __always_inline void
+cfi_apply_reg_rule(u32 reg, enum dwarf_cfi_rule rule, u8 src_reg, s32 off,
+		   const struct dwarf_cfi_arch *arch, u8 ra_reg,
+		   struct dwarf_cfi_row *row)
+{
+	if (reg == arch->fp_reg) {
+		row->fp_rule = rule;
+		row->fp_reg = src_reg;
+		row->fp_off = off;
+	} else if (reg == ra_reg) {
+		row->ra_rule = rule;
+		row->ra_reg = src_reg;
+		row->ra_off = off;
+	} else if (reg == arch->sp_reg) {
+		row->sp_rule = rule;
+		row->sp_reg = src_reg;
+		row->sp_off = off;
+	}
+	/* All other general-purpose registers are intentionally ignored. */
+}
+
+static __always_inline void
+cfi_restore_reg(u32 reg, const struct dwarf_cfi_arch *arch, u8 ra_reg,
+		const struct dwarf_cfi_row *cie_row, struct dwarf_cfi_row *row)
+{
+	if (reg == arch->fp_reg) {
+		row->fp_rule = cie_row->fp_rule;
+		row->fp_reg = cie_row->fp_reg;
+		row->fp_off = cie_row->fp_off;
+	} else if (reg == ra_reg) {
+		row->ra_rule = cie_row->ra_rule;
+		row->ra_reg = cie_row->ra_reg;
+		row->ra_off = cie_row->ra_off;
+	} else if (reg == arch->sp_reg) {
+		row->sp_rule = cie_row->sp_rule;
+		row->sp_reg = cie_row->sp_reg;
+		row->sp_off = cie_row->sp_off;
+	}
+}
+
+static __always_inline int cfi_advance_pc(unsigned long *loc, u32 delta,
+					  u32 code_align)
+{
+	unsigned long step;
+
+	if (likely(code_align == 1)) {
+		if (unlikely(check_add_overflow(*loc, (unsigned long)delta, loc)))
+			return -EOVERFLOW;
+		return 0;
+	}
+
+	if (check_mul_overflow((unsigned long)delta, (unsigned long)code_align, &step) ||
+	    check_add_overflow(*loc, step, loc))
+		return -EOVERFLOW;
+	return 0;
+}
+
+/**
+ * dwarf_cfi_exec_insns() - Execute Minimal DWARF CFA instructions up to a PC
+ * @s: Stream positioned at the start of CIE or FDE CFA instructions.
+ * @cie: Parsed CIE attributes providing alignment factors and @ra_reg.
+ * @arch: Target architecture DWARF register numbers.
+ * @cie_row: Initial CIE unwind row for DW_CFA_restore* (NULL while parsing CIE).
+ * @row: In/out unwind row updated in place as instructions execute.
+ * @check_pc: True when evaluating an FDE up to @target_pc; false for CIE init.
+ * @start_pc: Initial PC of the FDE when @check_pc is true.
+ * @target_pc: Target PC at which to stop FDE execution (inclusive).
+ * @is_user: True when reading from a windowed user-space stream.
+ *
+ * Interprets the strictly bounded Minimal DWARF CFA subset in a single forward
+ * pass with a 4-entry state stack for shrink-wrapped functions. Backward PC
+ * jumps (DW_CFA_set_loc), non-SP DW_CFA_val_offset*, and general DWARF
+ * expressions are rejected.
+ *
+ * Return: 0 on success, -EFAULT on user stream fault, -EOVERFLOW on arithmetic
+ * or LEB128 overflow, or -EINVAL on unsupported or malformed opcodes.
+ */
+static __always_inline int
+dwarf_cfi_exec_insns(struct dwarf_cfi_stream *s,
+		     const struct dwarf_cfi_cie *cie,
+		     const struct dwarf_cfi_arch *arch,
+		     const struct dwarf_cfi_row *cie_row,
+		     struct dwarf_cfi_row *row,
+		     bool check_pc, unsigned long start_pc,
+		     unsigned long target_pc, bool is_user)
+{
+	struct dwarf_cfi_row state_stack[DWARF_CFI_MAX_STATE_STACK];
+	unsigned int stack_depth = 0;
+	unsigned long loc = start_pc;
+
+	while (!cfi_stream_empty(s, is_user) && (!check_pc || loc <= target_pc)) {
+		u8 op, hi, lo;
+		u32 reg, uval;
+		s32 sval, off;
+		int err;
+
+		err = cfi_read_u8(s, &op, is_user);
+		if (err)
+			return err;
+
+		hi = op & 0xc0;
+		lo = op & 0x3f;
+
+		if (hi == 0x40) {
+			/* DW_CFA_advance_loc */
+			err = cfi_advance_pc(&loc, lo, cie->code_align);
+			if (err)
+				return err;
+			continue;
+		}
+		if (hi == 0x80) {
+			/* DW_CFA_offset */
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (cfi_reg_is_tracked(lo, arch, cie->ra_reg)) {
+				err = cfi_factored_offset(uval, cie->data_align, &off);
+				if (err)
+					return err;
+				cfi_apply_reg_rule(lo, DWARF_CFI_RULE_OFFSET,
+						   /*src_reg=*/0, off, arch,
+						   cie->ra_reg, row);
+			}
+			continue;
+		}
+		if (hi == 0xc0) {
+			/* DW_CFA_restore */
+			if (cie_row)
+				cfi_restore_reg(lo, arch, cie->ra_reg, cie_row, row);
+			continue;
+		}
+
+		switch (op) {
+		case DW_CFA_nop:
+			break;
+
+		case DW_CFA_advance_loc1: {
+			u8 d8;
+
+			err = cfi_read_u8(s, &d8, is_user);
+			if (err)
+				return err;
+			err = cfi_advance_pc(&loc, d8, cie->code_align);
+			if (err)
+				return err;
+			break;
+		}
+
+		case DW_CFA_advance_loc2: {
+			u8 b2[2];
+
+			err = cfi_read_bytes(s, b2, 2, is_user);
+			if (err)
+				return err;
+			err = cfi_advance_pc(&loc, cfi_get_u16(b2),
+					     cie->code_align);
+			if (err)
+				return err;
+			break;
+		}
+
+		case DW_CFA_advance_loc4: {
+			u8 b4[4];
+
+			err = cfi_read_bytes(s, b4, 4, is_user);
+			if (err)
+				return err;
+			err = cfi_advance_pc(&loc, cfi_get_u32(b4),
+					     cie->code_align);
+			if (err)
+				return err;
+			break;
+		}
+
+		case DW_CFA_def_cfa:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (uval > (u32)S32_MAX)
+				return -EOVERFLOW;
+			err = cfi_set_cfa_reg(reg, arch, row);
+			if (err)
+				return err;
+			row->cfa_off = (s32)uval;
+			break;
+
+		case DW_CFA_def_cfa_sf:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_sleb128_s32(s, &sval, is_user);
+			if (err)
+				return err;
+			err = cfi_factored_offset(sval, cie->data_align, &off);
+			if (err)
+				return err;
+			err = cfi_set_cfa_reg(reg, arch, row);
+			if (err)
+				return err;
+			row->cfa_off = off;
+			break;
+
+		case DW_CFA_def_cfa_register:
+			if (!cfi_cfa_is_reg_off(row))
+				return -EINVAL;
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_set_cfa_reg(reg, arch, row);
+			if (err)
+				return err;
+			break;
+
+		case DW_CFA_def_cfa_offset:
+			if (!cfi_cfa_is_reg_off(row))
+				return -EINVAL;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (uval > (u32)S32_MAX)
+				return -EOVERFLOW;
+			row->cfa_off = (s32)uval;
+			break;
+
+		case DW_CFA_def_cfa_offset_sf:
+			if (!cfi_cfa_is_reg_off(row))
+				return -EINVAL;
+			err = cfi_read_sleb128_s32(s, &sval, is_user);
+			if (err)
+				return err;
+			err = cfi_factored_offset(sval, cie->data_align, &off);
+			if (err)
+				return err;
+			row->cfa_off = off;
+			break;
+
+		case DW_CFA_offset_extended:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (cfi_reg_is_tracked(reg, arch, cie->ra_reg)) {
+				err = cfi_factored_offset(uval, cie->data_align, &off);
+				if (err)
+					return err;
+				cfi_apply_reg_rule(reg, DWARF_CFI_RULE_OFFSET,
+						   /*src_reg=*/0, off, arch,
+						   cie->ra_reg, row);
+			}
+			break;
+
+		case DW_CFA_offset_extended_sf:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_sleb128_s32(s, &sval, is_user);
+			if (err)
+				return err;
+			if (cfi_reg_is_tracked(reg, arch, cie->ra_reg)) {
+				err = cfi_factored_offset(sval, cie->data_align, &off);
+				if (err)
+					return err;
+				cfi_apply_reg_rule(reg, DWARF_CFI_RULE_OFFSET,
+						   /*src_reg=*/0, off, arch,
+						   cie->ra_reg, row);
+			}
+			break;
+
+		case DW_CFA_GNU_negative_offset_extended:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (cfi_reg_is_tracked(reg, arch, cie->ra_reg)) {
+				err = cfi_factored_offset(-(s64)uval,
+							  cie->data_align, &off);
+				if (err)
+					return err;
+				cfi_apply_reg_rule(reg, DWARF_CFI_RULE_OFFSET,
+						   /*src_reg=*/0, off, arch,
+						   cie->ra_reg, row);
+			}
+			break;
+
+		case DW_CFA_restore_extended:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			if (cie_row)
+				cfi_restore_reg(reg, arch, cie->ra_reg, cie_row, row);
+			break;
+
+		case DW_CFA_undefined:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			cfi_apply_reg_rule(reg, DWARF_CFI_RULE_UNDEFINED,
+					   /*src_reg=*/0, /*off=*/0, arch,
+					   cie->ra_reg, row);
+			break;
+
+		case DW_CFA_same_value:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			cfi_apply_reg_rule(reg, DWARF_CFI_RULE_SAME,
+					   /*src_reg=*/0, /*off=*/0, arch,
+					   cie->ra_reg, row);
+			break;
+
+		case DW_CFA_remember_state:
+			if (stack_depth >= DWARF_CFI_MAX_STATE_STACK)
+				return -EINVAL;
+			stack_depth = array_index_nospec(stack_depth,
+							 DWARF_CFI_MAX_STATE_STACK);
+			state_stack[stack_depth++] = *row;
+			break;
+
+		case DW_CFA_restore_state: {
+			unsigned int idx;
+
+			if (!stack_depth)
+				return -EINVAL;
+			idx = array_index_nospec(stack_depth - 1,
+						 DWARF_CFI_MAX_STATE_STACK);
+			stack_depth = idx;
+			*row = state_stack[idx];
+			break;
+		}
+
+		case DW_CFA_GNU_args_size:
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			break;
+
+		case DW_CFA_AARCH64_negate_ra_state:
+			if (arch->ws != 8 || arch->ra_reg != 30)
+				return -EINVAL;
+			row->ra_signed = !row->ra_signed;
+			break;
+
+		case DW_CFA_register:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (cfi_reg_is_tracked(reg, arch, cie->ra_reg)) {
+				if (uval > U8_MAX)
+					return -EINVAL;
+				cfi_apply_reg_rule(reg, DWARF_CFI_RULE_REGISTER,
+						   (u8)uval, /*off=*/0, arch,
+						   cie->ra_reg, row);
+			}
+			break;
+
+		case DW_CFA_val_offset:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (reg == arch->sp_reg) {
+				err = cfi_factored_offset(uval, cie->data_align, &off);
+				if (err)
+					return err;
+				cfi_apply_reg_rule(reg, DWARF_CFI_RULE_VAL_OFFSET,
+						   /*src_reg=*/0, off, arch,
+						   cie->ra_reg, row);
+			} else if (cfi_reg_is_tracked(reg, arch, cie->ra_reg)) {
+				return -EINVAL;
+			}
+			break;
+
+		case DW_CFA_val_offset_sf:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_sleb128_s32(s, &sval, is_user);
+			if (err)
+				return err;
+			if (reg == arch->sp_reg) {
+				err = cfi_factored_offset(sval, cie->data_align, &off);
+				if (err)
+					return err;
+				cfi_apply_reg_rule(reg, DWARF_CFI_RULE_VAL_OFFSET,
+						   /*src_reg=*/0, off, arch,
+						   cie->ra_reg, row);
+			} else if (cfi_reg_is_tracked(reg, arch, cie->ra_reg)) {
+				return -EINVAL;
+			}
+			break;
+
+		case DW_CFA_def_cfa_expression:
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			err = cfi_parse_indirect_cfa_expr(s, uval, arch, row,
+							  is_user);
+			if (err)
+				return err;
+			break;
+
+		case DW_CFA_expression:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (cfi_reg_is_tracked(reg, arch, cie->ra_reg)) {
+				err = cfi_parse_reg_expr(s, reg, uval, arch,
+							 cie->ra_reg, row,
+							 is_user);
+				if (err)
+					return err;
+				break;
+			}
+			err = cfi_skip_bytes(s, uval, is_user);
+			if (err)
+				return err;
+			break;
+
+		case DW_CFA_val_expression:
+			err = cfi_read_uleb128_u32(s, &reg, is_user);
+			if (err)
+				return err;
+			err = cfi_read_uleb128_u32(s, &uval, is_user);
+			if (err)
+				return err;
+			if (cfi_reg_is_tracked(reg, arch, cie->ra_reg))
+				return -EINVAL;
+			err = cfi_skip_bytes(s, uval, is_user);
+			if (err)
+				return err;
+			break;
+
+		/*
+		 * Strictly rejected: backward PC jumps and unknown opcodes.
+		 */
+		case DW_CFA_set_loc:
+		default:
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
+/**
+ * dwarf_cfi_parse_cie() - Parse a CIE header and its initial CFA instructions
+ * @s: Bounded stream covering the CIE body (after length and CIE ID fields).
+ * @arch: Target architecture DWARF register numbers and word size.
+ * @cie: Output parsed CIE attributes.
+ * @cie_row: Output initial unwind row established by the CIE's instructions.
+ * @is_user: True when reading from a windowed user-space stream.
+ *
+ * Supports CIE versions 1, 3, and 4 and 'z' augmentation strings containing
+ * 'R', 'L', 'P', 'S', and 'B' (skipping LSDA/personality encodings without
+ * dereferencing pointers).
+ *
+ * Return: 0 on success, -EFAULT on user copy fault, -EOVERFLOW on LEB128
+ * overflow, or -EINVAL on unsupported CIE headers or instructions.
+ */
+static __always_inline int
+dwarf_cfi_parse_cie(struct dwarf_cfi_stream *s,
+		    const struct dwarf_cfi_arch *arch,
+		    struct dwarf_cfi_cie *cie,
+		    struct dwarf_cfi_row *cie_row,
+		    bool is_user)
+{
+	char aug[8];
+	unsigned int aug_idx = 0;
+	u8 version;
+	u32 ra_col;
+	int err;
+
+	memset(cie, 0, sizeof(*cie));
+	cie->fde_enc = DW_EH_PE_absptr;
+
+	err = cfi_read_u8(s, &version, is_user);
+	if (err)
+		return err;
+	if (version != 1 && version != 3 && version != 4)
+		return -EINVAL;
+
+	/* Read NUL-terminated augmentation string (bounded to 7 chars) */
+	for (;;) {
+		u8 ch;
+
+		err = cfi_read_u8(s, &ch, is_user);
+		if (err)
+			return err;
+		if (ch == '\0') {
+			aug[aug_idx] = '\0';
+			break;
+		}
+		if (aug_idx >= sizeof(aug) - 1)
+			return -EINVAL;
+		aug_idx = array_index_nospec(aug_idx, sizeof(aug) - 1);
+		aug[aug_idx++] = (char)ch;
+	}
+
+	if (version == 4) {
+		u8 addr_sz, seg_sz;
+
+		err = cfi_read_u8(s, &addr_sz, is_user);
+		if (err)
+			return err;
+		err = cfi_read_u8(s, &seg_sz, is_user);
+		if (err)
+			return err;
+		if (addr_sz != arch->ws || seg_sz != 0)
+			return -EINVAL;
+	}
+
+	err = cfi_read_uleb128_u32(s, &cie->code_align, is_user);
+	if (err)
+		return err;
+	err = cfi_read_sleb128_s32(s, &cie->data_align, is_user);
+	if (err)
+		return err;
+	if (!cie->code_align || !cie->data_align)
+		return -EINVAL;
+
+	if (version == 1) {
+		u8 ra8;
+
+		err = cfi_read_u8(s, &ra8, is_user);
+		if (err)
+			return err;
+		ra_col = ra8;
+	} else {
+		err = cfi_read_uleb128_u32(s, &ra_col, is_user);
+		if (err)
+			return err;
+	}
+	if (ra_col > U8_MAX)
+		return -EINVAL;
+	cie->ra_reg = (u8)ra_col;
+
+	if (aug[0] == 'z') {
+		u32 aug_len;
+		unsigned long aug_end;
+		unsigned int i;
+
+		cie->has_z = true;
+		err = cfi_read_uleb128_u32(s, &aug_len, is_user);
+		if (err)
+			return err;
+		if (aug_len > DWARF_CFI_MAX_CIE_LEN)
+			return -EINVAL;
+
+		aug_end = cfi_stream_addr(s) + aug_len;
+		for (i = 1; aug[i] != '\0'; i++) {
+			u8 enc;
+			int psize;
+
+			if (cfi_stream_addr(s) > aug_end)
+				return -EINVAL;
+
+			switch (aug[i]) {
+			case 'R':
+				err = cfi_read_u8(s, &cie->fde_enc, is_user);
+				if (err)
+					return err;
+				if (cie->fde_enc & DW_EH_PE_indirect)
+					return -EINVAL;
+				break;
+			case 'L':
+				/* LSDA encoding byte; never dereferenced */
+				err = cfi_read_u8(s, &enc, is_user);
+				if (err)
+					return err;
+				break;
+			case 'P':
+				/* Personality encoding + pointer; skipped without deref */
+				err = cfi_read_u8(s, &enc, is_user);
+				if (err)
+					return err;
+				psize = cfi_encoded_ptr_size(enc & ~DW_EH_PE_indirect,
+							     arch->ws);
+				if (psize < 0)
+					return psize;
+				err = cfi_skip_bytes(s, psize, is_user);
+				if (err)
+					return err;
+				break;
+			case 'S':
+				cie->signal = true;
+				break;
+			case 'B':
+				break;
+			default:
+				return -EINVAL;
+			}
+		}
+
+		if (cfi_stream_addr(s) > aug_end)
+			return -EINVAL;
+		if (cfi_stream_addr(s) < aug_end) {
+			err = cfi_skip_bytes(s, aug_end - cfi_stream_addr(s),
+					     is_user);
+			if (err)
+				return err;
+		}
+	} else if (aug[0] != '\0') {
+		return -EINVAL;
+	}
+
+	memset(cie_row, 0, sizeof(*cie_row));
+	if (arch->sp_off) {
+		cie_row->sp_rule = DWARF_CFI_RULE_VAL_OFFSET;
+		cie_row->sp_off = arch->sp_off;
+	}
+	cie_row->signal = cie->signal;
+
+	return dwarf_cfi_exec_insns(s, cie, arch, /*cie_row=*/NULL, cie_row,
+				    /*check_pc=*/false, /*start_pc=*/0,
+				    /*target_pc=*/0, is_user);
+}
+
+/**
+ * dwarf_cfi_eval_fde_streams() - Evaluate a CIE/FDE stream pair at @pc
+ * @cie_s: Bounded stream over the CIE body.
+ * @fde_s: Bounded stream over the FDE body.
+ * @pc: Target instruction pointer to unwind.
+ * @arch: Target architecture DWARF register descriptor.
+ * @out_row: Output Minimal DWARF unwind row at @pc.
+ * @is_user: True when reading from windowed user-space streams.
+ *
+ * Return: 0 on success, -ENOENT if @pc lies outside the FDE's address range,
+ * -EFAULT on user copy fault, -EOVERFLOW on overflow, or -EINVAL on malformed
+ * CIE/FDE contents.
+ */
+static __always_inline int
+dwarf_cfi_eval_fde_streams(struct dwarf_cfi_stream *cie_s,
+			   struct dwarf_cfi_stream *fde_s,
+			   unsigned long pc,
+			   const struct dwarf_cfi_arch *arch,
+			   struct dwarf_cfi_row *out_row,
+			   bool is_user)
+{
+	struct dwarf_cfi_cie cie;
+	struct dwarf_cfi_row cie_row, row;
+	unsigned long init_loc, pc_range, end_loc;
+	int err;
+
+	err = dwarf_cfi_parse_cie(cie_s, arch, &cie, &cie_row, is_user);
+	if (err)
+		return err;
+
+	if (likely(cie.fde_enc == (DW_EH_PE_pcrel | DW_EH_PE_sdata4) &&
+		   fde_s->pos + 8 <= fde_s->win_len)) {
+		unsigned long faddr = cfi_stream_addr(fde_s);
+		s32 rel = (s32)cfi_get_u32(fde_s->buf + fde_s->pos);
+		u32 rng = cfi_get_u32(fde_s->buf + fde_s->pos + 4);
+
+		fde_s->pos += 8;
+		init_loc = faddr + (long)rel;
+		if (arch->ws == 4)
+			init_loc = (u32)init_loc;
+		pc_range = rng;
+	} else {
+		u8 range_enc = (cie.fde_enc & DW_EH_PE_FORM) & ~DW_EH_PE_SIGNED;
+
+		err = cfi_read_encoded_ptr(fde_s, cie.fde_enc, arch->ws,
+					   /*datarel_base=*/0, &init_loc,
+					   is_user);
+		if (err)
+			return err;
+		err = cfi_read_encoded_ptr(fde_s, range_enc, arch->ws,
+					   /*datarel_base=*/0, &pc_range,
+					   is_user);
+		if (err)
+			return err;
+	}
+
+	if (!pc_range || check_add_overflow(init_loc, pc_range, &end_loc))
+		return -EINVAL;
+	if (pc < init_loc || pc >= end_loc)
+		return -ENOENT;
+
+	if (cie.has_z) {
+		u32 aug_len;
+
+		err = cfi_read_uleb128_u32(fde_s, &aug_len, is_user);
+		if (err)
+			return err;
+		err = cfi_skip_bytes(fde_s, aug_len, is_user);
+		if (err)
+			return err;
+	}
+
+	row = cie_row;
+	err = dwarf_cfi_exec_insns(fde_s, &cie, arch, &cie_row, &row,
+				   /*check_pc=*/true, init_loc, pc, is_user);
+	if (err)
+		return err;
+
+	*out_row = row;
+	return 0;
+}
+
+static __always_inline int
+cfi_resolve_cie_kmem(const u8 *fde, u32 cie_delta,
+		     const u8 *eh_start, const u8 *eh_end,
+		     struct dwarf_cfi_stream *cie_s)
+{
+	const u8 *cie;
+	u32 cie_len;
+
+	if (cie_delta < 4 || (size_t)((fde + 4) - eh_start) < cie_delta)
+		return -EINVAL;
+
+	cie = (fde + 4) - cie_delta;
+	if (cie < eh_start || cie >= eh_end || (size_t)(eh_end - cie) < 8)
+		return -EINVAL;
+
+	cie_len = cfi_get_u32(cie);
+	if (cie_len <= 4 || cie_len > DWARF_CFI_MAX_CIE_LEN ||
+	    (size_t)(eh_end - cie) - 4 < (size_t)cie_len ||
+	    cfi_get_u32(cie + 4) != 0)
+		return -EINVAL;
+
+	cfi_stream_init_kmem(cie_s, cie + 8, cie_len - 4);
+	return 0;
+}
+
+/**
+ * dwarf_cfi_eval_fde_kmem() - Evaluate an in-kernel FDE record at @pc
+ * @fde: Pointer to the start of the FDE record within [@eh_start, @eh_end).
+ * @eh_start: Start of the containing kernel/module .eh_frame section.
+ * @eh_end: End (exclusive) of the containing kernel/module .eh_frame section.
+ * @pc: Target kernel instruction pointer.
+ * @arch: Target architecture DWARF register descriptor.
+ * @out_row: Output Minimal DWARF unwind row at @pc.
+ *
+ * Validates CIE/FDE bounds within [@eh_start, @eh_end) and executes the FDE
+ * directly in kernel memory with zero allocations, making it safe in atomic,
+ * NMI, and noinstr contexts.
+ *
+ * Return: 0 on success, -ENOENT if @pc is outside the FDE's PC range, or
+ * -EINVAL / -EOVERFLOW if the FDE or CIE is malformed or out of bounds.
+ */
+noinstr int dwarf_cfi_eval_fde_kmem(const u8 *fde, const u8 *eh_start,
+				    const u8 *eh_end, unsigned long pc,
+				    const struct dwarf_cfi_arch *arch,
+				    struct dwarf_cfi_row *out_row)
+{
+	struct dwarf_cfi_stream cie_s, fde_s;
+	u32 fde_len, cie_delta;
+	int err;
+
+	if (eh_end < eh_start || fde < eh_start || fde >= eh_end ||
+	    (size_t)(eh_end - fde) < 8)
+		return -EINVAL;
+
+	fde_len = cfi_get_u32(fde);
+	cie_delta = cfi_get_u32(fde + 4);
+	if (fde_len <= 4 || fde_len > DWARF_CFI_MAX_FDE_LEN)
+		return -EINVAL;
+	if ((size_t)(eh_end - fde) - 4 < (size_t)fde_len)
+		return -EINVAL;
+
+	err = cfi_resolve_cie_kmem(fde, cie_delta, eh_start, eh_end, &cie_s);
+	if (err)
+		return err;
+
+	cfi_stream_init_kmem(&fde_s, fde + 8, fde_len - 4);
+
+	return dwarf_cfi_eval_fde_streams(&cie_s, &fde_s, pc, arch, out_row,
+					  /*is_user=*/false);
+}
+
+static __always_inline unsigned long
+eh_hdr_entry_addr(unsigned long hdr_base, unsigned long entry_addr, s32 off,
+		  u8 table_enc, u8 ws)
+{
+	unsigned long addr;
+
+	if ((table_enc & DW_EH_PE_ADJUST) == DW_EH_PE_pcrel)
+		addr = entry_addr + (long)off;
+	else
+		addr = hdr_base + (long)off;
+
+	return (ws == 4) ? (u32)addr : addr;
+}
+
+/**
+ * dwarf_cfi_unwind_eh_frame_hdr() - Look up and evaluate kernel CFI via hdr
+ * @hdr: Pointer to the kernel's .eh_frame_hdr section.
+ * @hdr_size: Size in bytes of @hdr.
+ * @eh_start: Start of the kernel's .eh_frame section.
+ * @eh_end: End (exclusive) of the kernel's .eh_frame section.
+ * @pc: Target kernel instruction pointer.
+ * @arch: Target architecture DWARF register descriptor.
+ * @out_row: Output Minimal DWARF unwind row at @pc.
+ *
+ * Performs an O(log N) binary search over the sorted version-1 .eh_frame_hdr
+ * lookup table and evaluates the matching FDE in [@eh_start, @eh_end). Safe in
+ * NMI and noinstr contexts.
+ *
+ * Return: 0 on success, -ENOENT if @pc is not covered by any FDE in @hdr, or
+ * -EINVAL / -EOVERFLOW on invalid header or FDE encodings.
+ */
+noinstr int dwarf_cfi_unwind_eh_frame_hdr(const u8 *hdr, size_t hdr_size,
+					  const u8 *eh_start, const u8 *eh_end,
+					  unsigned long pc,
+					  const struct dwarf_cfi_arch *arch,
+					  struct dwarf_cfi_row *out_row)
+{
+	unsigned long hdr_base = (unsigned long)hdr;
+	unsigned long fde_cnt_ul, fde_addr;
+	const size_t ent_sz = sizeof(struct eh_frame_hdr_entry);
+	const u8 *table, *fent;
+	u32 lo, hi;
+	u8 table_enc;
+
+	if (!hdr || hdr_size < 12 || hdr[0] != 1)
+		return -EINVAL;
+
+	table_enc = hdr[3];
+	if (table_enc != (DW_EH_PE_datarel | DW_EH_PE_sdata4) &&
+	    table_enc != (DW_EH_PE_pcrel | DW_EH_PE_sdata4))
+		return -EINVAL;
+
+	if (likely(hdr[1] == (DW_EH_PE_pcrel | DW_EH_PE_sdata4) &&
+		   hdr[2] == DW_EH_PE_udata4)) {
+		fde_cnt_ul = cfi_get_u32(hdr + 8);
+		if (!fde_cnt_ul || fde_cnt_ul > DWARF_CFI_MAX_FDE_COUNT)
+			return -EINVAL;
+		if (hdr_size - 12 < fde_cnt_ul * ent_sz)
+			return -EINVAL;
+		table = hdr + 12;
+	} else {
+		struct dwarf_cfi_stream hs;
+		unsigned long eh_ptr;
+		int err;
+
+		cfi_stream_init_kmem(&hs, hdr + 4, hdr_size - 4);
+		err = cfi_read_encoded_ptr(&hs, hdr[1], arch->ws, hdr_base,
+					   &eh_ptr, /*is_user=*/false);
+		if (err)
+			return err;
+		err = cfi_read_encoded_ptr(&hs, hdr[2], arch->ws, hdr_base,
+					   &fde_cnt_ul, /*is_user=*/false);
+		if (err)
+			return err;
+
+		if (!fde_cnt_ul || fde_cnt_ul > DWARF_CFI_MAX_FDE_COUNT)
+			return -EINVAL;
+		if ((hs.win_len - hs.pos) < fde_cnt_ul * ent_sz)
+			return -EINVAL;
+
+		table = hs.buf + hs.pos;
+	}
+
+	lo = 0;
+	hi = (u32)fde_cnt_ul;
+	while (lo < hi) {
+		u32 mid = lo + (hi - lo) / 2;
+		const u8 *ent = table + (size_t)mid * ent_sz;
+		s32 off = (s32)cfi_get_u32(ent);
+		unsigned long e_pc = eh_hdr_entry_addr(hdr_base,
+						       (unsigned long)ent, off,
+						       table_enc, arch->ws);
+
+		if (e_pc <= pc)
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+	if (!lo)
+		return -ENOENT;
+
+	fent = table + (size_t)(lo - 1) * ent_sz + 4;
+	fde_addr = eh_hdr_entry_addr(hdr_base, (unsigned long)fent,
+				     (s32)cfi_get_u32(fent),
+				     table_enc, arch->ws);
+
+	return dwarf_cfi_eval_fde_kmem((const u8 *)fde_addr, eh_start, eh_end,
+				       pc, arch, out_row);
+}
+
+/**
+ * dwarf_cfi_unwind_user_eh_frame_hdr() - Evaluate user-space CFI from user hdr
+ * @hdr_uaddr: User virtual address of the binary's PT_GNU_EH_FRAME segment.
+ * @hdr_size: Size in bytes of the PT_GNU_EH_FRAME segment.
+ * @pc: Target user instruction pointer.
+ * @arch: User architecture DWARF register descriptor (native or compat).
+ * @out_row: Output Minimal DWARF unwind row at @pc.
+ *
+ * Binary-searches the user .eh_frame_hdr table via copy_from_user() and
+ * streams the matching FDE and its CIE through bounded 128-byte stack windows.
+ * Must be called in sleepable task context (calls might_fault()).
+ *
+ * Return: 0 on success, -ENOENT if @pc is not covered by @hdr_uaddr, -EFAULT
+ * on unmapped user memory, or -EINVAL / -EOVERFLOW on invalid encodings.
+ */
+int dwarf_cfi_unwind_user_eh_frame_hdr(unsigned long hdr_uaddr,
+				       size_t hdr_size, unsigned long pc,
+				       const struct dwarf_cfi_arch *arch,
+				       struct dwarf_cfi_row *out_row)
+{
+	struct dwarf_cfi_stream hs, cie_s, fde_s;
+	unsigned long eh_ptr, fde_cnt_ul, table_uaddr, fde_uaddr, cie_uaddr;
+	const size_t ent_sz = sizeof(struct eh_frame_hdr_entry);
+	u8 cie_win[DWARF_CFI_WIN_SIZE], fde_win[DWARF_CFI_WIN_SIZE];
+	u8 hdr_prefix[28];
+	u8 fde_hdr[8], cie_hdr[8];
+	u32 fde_len, cie_delta, cie_len, cie_id;
+	u32 lo, hi;
+	bool have_match = false;
+	size_t prefix_len;
+	u8 table_enc;
+	int err;
+
+	might_fault();
+
+	if (!hdr_uaddr || hdr_size < 12)
+		return -EINVAL;
+
+	prefix_len = min_t(size_t, hdr_size, sizeof(hdr_prefix));
+	if (copy_from_user(hdr_prefix, (const void __user *)hdr_uaddr, prefix_len))
+		return -EFAULT;
+
+	if (hdr_prefix[0] != 1)
+		return -EINVAL;
+
+	table_enc = hdr_prefix[3];
+	if (table_enc != (DW_EH_PE_datarel | DW_EH_PE_sdata4) &&
+	    table_enc != (DW_EH_PE_pcrel | DW_EH_PE_sdata4))
+		return -EINVAL;
+
+	cfi_stream_init_kmem(&hs, hdr_prefix + 4, prefix_len - 4);
+	hs.cur_base_addr = hdr_uaddr + 4;
+
+	err = cfi_read_encoded_ptr(&hs, hdr_prefix[1], arch->ws, hdr_uaddr,
+				   &eh_ptr, /*is_user=*/false);
+	if (err)
+		return err;
+	err = cfi_read_encoded_ptr(&hs, hdr_prefix[2], arch->ws, hdr_uaddr,
+				   &fde_cnt_ul, /*is_user=*/false);
+	if (err)
+		return err;
+
+	if (!fde_cnt_ul || fde_cnt_ul > DWARF_CFI_MAX_FDE_COUNT)
+		return -EINVAL;
+
+	table_uaddr = cfi_stream_addr(&hs);
+	if (hdr_size - (table_uaddr - hdr_uaddr) < fde_cnt_ul * ent_sz)
+		return -EINVAL;
+
+	lo = 0;
+	hi = (u32)fde_cnt_ul;
+	while (lo < hi) {
+		u32 mid = lo + (hi - lo) / 2;
+		unsigned long ent_uaddr = table_uaddr + (size_t)mid * ent_sz;
+		struct eh_frame_hdr_entry ent;
+		unsigned long e_pc;
+
+		if (copy_from_user(&ent, (const void __user *)ent_uaddr, sizeof(ent)))
+			return -EFAULT;
+
+		e_pc = eh_hdr_entry_addr(hdr_uaddr, ent_uaddr,
+					 ent.start_off, table_enc, arch->ws);
+		if (e_pc <= pc) {
+			unsigned long foff_uaddr =
+				ent_uaddr + offsetof(struct eh_frame_hdr_entry, fde_off);
+
+			fde_uaddr = eh_hdr_entry_addr(hdr_uaddr, foff_uaddr,
+						      ent.fde_off, table_enc,
+						      arch->ws);
+			have_match = true;
+			lo = mid + 1;
+		} else {
+			hi = mid;
+		}
+	}
+
+	if (!have_match)
+		return -ENOENT;
+
+	if (copy_from_user(fde_hdr, (const void __user *)fde_uaddr, sizeof(fde_hdr)))
+		return -EFAULT;
+
+	fde_len = cfi_get_u32(fde_hdr);
+	cie_delta = cfi_get_u32(fde_hdr + 4);
+	if (fde_len <= 4 || fde_len > DWARF_CFI_MAX_FDE_LEN ||
+	    cie_delta < 4 || cie_delta > DWARF_CFI_MAX_CIE_DELTA)
+		return -EINVAL;
+	if (fde_uaddr + 4 < cie_delta)
+		return -EINVAL;
+
+	cie_uaddr = (fde_uaddr + 4) - cie_delta;
+	if (copy_from_user(cie_hdr, (const void __user *)cie_uaddr, sizeof(cie_hdr)))
+		return -EFAULT;
+
+	cie_len = cfi_get_u32(cie_hdr);
+	cie_id = cfi_get_u32(cie_hdr + 4);
+	if (cie_id != 0 || cie_len <= 4 || cie_len > DWARF_CFI_MAX_CIE_LEN)
+		return -EINVAL;
+
+	err = cfi_stream_init_user(&cie_s, cie_uaddr + 8, cie_len - 4, cie_win);
+	if (err)
+		return err;
+	err = cfi_stream_init_user(&fde_s, fde_uaddr + 8, fde_len - 4, fde_win);
+	if (err)
+		return err;
+
+	err = dwarf_cfi_eval_fde_streams(&cie_s, &fde_s, pc, arch, out_row,
+					 /*is_user=*/true);
+	if (!err)
+		kmsan_unpoison_memory(out_row, sizeof(*out_row));
+	return err;
+}
-- 
2.56.1.987.g2ec0ab4260-goog

