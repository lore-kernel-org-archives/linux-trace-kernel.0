Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585771;
	b=ptpewX+yUBqlCItbw2hDJ2/fajVpUtlgIv3UpmtnBs9A5RuGVNK8a/n93uFI6o+bzyjy
	 OfSCVBqM/mE4ux4e5UjXFvmC4eN0paB2eQrYpNLFRD8EMKpbxz8nkJ9aSENd5Y7WyEvOH
	 hBpEsliozpxwHIkKP2Yv1AkJyLQio4FKfvRMOpHsCwdMgw0RCPhXNBk5WO3us8TdpwO+l
	 ZHfJAZkQy/Dp7KMADPASfRVht2U99G/LtwGAZjx3RJOWT15+U562ks9CSw8vNygA+VpDi
	 IDCx2G7mFQUxI4RK9lLQaCXhPb3s5LGoyyd1jJy47uCIXJYcnW5X6aenVh6asfgog1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
	b=PJTT/lsFUaTBg0Zwu+V0KrOI0y6+/vQnX5XxEnMFYDgGI3A9ELyLzGPY7DIlJaKP0yj0
	 9Fpw4fqHsoEoqZOpPU25Ax2dQadym+QnjANvKie6STtt1iLUm5qLtPcAhKuvJGwwsU9hJ
	 YyqO45Dxj8sm2/gPpLIp86J5uhvWZ3WVlHzRgVweF4QrjM/HmJcxhgn2fWl4qJrqVOIzz
	 WXLxyHmAg6BcwlVbjxjexc56pw1CiQjd+Kw7tg2dDRxXWoJgrw01NA5RfPuz70FCuLQKb
	 amLPKKa8tAHu10/5KOshQ7i2r4YFRpLah+8xL8a8k7+449vLhe3mSdSV46owqOOw9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNC+59Ke;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3634606A322
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3634606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNC+59Ke
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2213692f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585769; x=1797190569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
        b=WNC+59Kepcg8eZQ8B1ObM+LS0R7YxxiqExK3Vzp/ztNsXxuypnVJofs4s8FHd9JQcn
         YtbmVVO2M31LDw8/nUe3WoMLB2u0BTqib+Z/xqum76S63N2m0SJghJ5MtZAtW3BcTIig
         NWF/pVXfWihTZNKLQjfhhatyGCzkN6JCC3ltp/9FVyL1MoM0VwDjEt4oPxgpw1KgUGuO
         D6Pfd7jpTaBZ+iG+6NOT3cVYeISvQ/t9ZN522AqIEWmxBQg6P6qYthBWQKKkzIooeVAH
         UIzTO+wapkBJSgE8UoVqX5FrzJrIH2lNP929mj8HwCcY5HvOYzzKRZUIM/QNXufqsstU
         9HxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585769; x=1797190569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z8NVbrkXZHasz2Fj0EMXWOjsqlkH6Z4cnN7unk045M=;
        b=SfxQaegZn6wkU5mbHm8MdVOEBFswH8sRTdfnCGFQVEm6NQW1ExKGabQiTnqhIHLmOC
         sKVt/zk/VsublEW0Myz6GhCW8UWL8m0+XcvUkw5a5ZAEcpSHTvXGNyClwUviuXRp/Wjr
         Djcu78XFE0WP3to/b8qxuEB95sWgMd5fOAIRKtc04ww+vNZXdseUbJhpqSNNw362CJFG
         tfpsEEBUSlsvlbhxnaITpR3E3BvVBncpP8ReUp2SvYbDZpW21N9T5Eyv9xwHItbo0ZML
         xnb3Tvz+4HLwyoMi9nOxJZYhCCPw6Od+i26Hu9/kz6gyn6jrP0tF5hvLtJUefjGht2Ts
         qmwg==
X-Forwarded-Encrypted: i=1; AL+hErENY/lksLpA5PA0cYHzYSJvc0YbtInZuzcE2X7JpnoMFLB8E3pEgl1fHPbjYc+al4xRlXV8ccNh5QnSDNI582cWgoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvHiWoAfQkBaRIMAM09Yq9To1dsgyH2GhLdbWWJ7FQ7yZYGLLP
	sZpFvHsQtWfBKq0USTRRHCO53d+DYA/IianuVtsMUYcq1twRlmBa7dFA
X-Gm-Gg: AZFdTZeD74XULvEN+QKcJD7t1gmFaHN2RG1HCBfEW8xEt3dCH5K2aXVBb/WM1hQ/tEo
	OTYkmbuL0lyw8wmKIZCnThIfN+pWjAXTUeUr1y8hXC+4Ir4LXS5gXtqPDE811ZNniTKyDoEBWqV
	fY4LLpVDCH3PXPa+Y/tgxvBhN1kXIFJfg1tyQ+r0uzpdEB00pwpe+xjPvyViwEmMXN/aO183OYo
	/X7LLZmURmtq8JLzQC4Y7w5854YuQTR+HuqaGzo6i1e8STzxk+VDswO15MoTsJVggfBcyB+jktb
	Y7E9RhvQ/YwREntqJ03+p/BJuG7gSaqd8KKGrMQ2fwciZ10obWVnOnOGY48uOHtvTKgdvi+Yhby
	iJZ4nTJbYNVs0N8GcqhtqlTtRzbi3O0NJhVGXr/Ovl2umbnYt4xheTbxBVEh63G7jpDCgogAJxp
	RImfKaPf1Xrg9WWnoWAI7B761u38ACB9f04sHf5/oyPDHx5DVgYFZmSEA+aq2M7/l83kx3fZBP+
	1BKWb+YfRoKanhvfDKr/GAcAM6dGYnhZeDC9wR3cCnB5DWxQCkIF+vXXzUmSnHh+ZkBrv88Nn8o
	8rbm2SpoN6bh3+wtKwisWRzrCycZnKkFhP77rIB6PxCtqPkwRoB4FAneFbHr8QS241lRwvuoqpd
	6BmEbwVNnUxzCxGH6AgT6v+4YccK3YdoUH8IViyU=
X-Received: by 2002:a05:6000:2308:b0:4a6:9f2f:414b with SMTP id ffacd0b85a97d-4d1ea1d5dccmr18525665f8f.32.1796585769187;
        Sun, 06 Dec 2026 11:36:09 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm18641661f8f.0.2026.12.06.11.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:36:08 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: chenhuacai@kernel.org
Cc: kernel@xen0n.name,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	guodongtai@kylinos.cn,
	lianyangyang@kylinos.cn,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v2] LoongArch: cleanup dead static ftrace files
Date: Sun,  6 Dec 2026 19:35:45 +0000
Message-ID: <20261206193545.14291-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Linux v6.17 removed static ftrace for architectures that support dynamic
ftrace in commit 9b4d5d330fcd ("ftrace: Make DYNAMIC_FTRACE always enabled
for architectures that support it"). Now, the DYNAMIC_FTRACE config option
can not be disabled when FUNCTION_TRACER=y, which makes ftrace.c and
mcount.S dead code. Accordingly, the '#ifndef CONFIG_DYNAMIC_FTRACE'
static condition in arch/loongarch/include/asm/ftrace.h will always be
false.

Let's remove this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Changes since v1:
- cleanup the dead '#ifndef CONFIG_DYNAMIC_FTRACE' (sashiko/Jinyang)

Link to v1:
https://lore.kernel.org/all/20261203193302.2572186-1-julianbraha@gmail.com/
---
 arch/loongarch/include/asm/ftrace.h |  10 ---
 arch/loongarch/kernel/Makefile      |   9 +--
 arch/loongarch/kernel/ftrace.c      |  73 --------------------
 arch/loongarch/kernel/mcount.S      | 101 ----------------------------
 4 files changed, 2 insertions(+), 191 deletions(-)
 delete mode 100644 arch/loongarch/kernel/ftrace.c
 delete mode 100644 arch/loongarch/kernel/mcount.S

diff --git a/arch/loongarch/include/asm/ftrace.h b/arch/loongarch/include/asm/ftrace.h
index f4caaf764f9e..27260eb4135d 100644
--- a/arch/loongarch/include/asm/ftrace.h
+++ b/arch/loongarch/include/asm/ftrace.h
@@ -16,14 +16,6 @@
 
 #ifndef __ASSEMBLER__
 
-#ifndef CONFIG_DYNAMIC_FTRACE
-
-#define mcount _mcount
-extern void _mcount(void);
-extern void prepare_ftrace_return(unsigned long self_addr, unsigned long callsite_sp, unsigned long old);
-
-#else
-
 struct dyn_ftrace;
 struct dyn_arch_ftrace { };
 
@@ -39,8 +31,6 @@ static inline unsigned long ftrace_call_adjust(unsigned long addr)
 
 void prepare_ftrace_return(unsigned long self_addr, unsigned long *parent);
 
-#endif /* CONFIG_DYNAMIC_FTRACE */
-
 #ifdef CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS
 struct ftrace_ops;
 
diff --git a/arch/loongarch/kernel/Makefile b/arch/loongarch/kernel/Makefile
index 6260c15adaba..afc2c3dc0f1e 100644
--- a/arch/loongarch/kernel/Makefile
+++ b/arch/loongarch/kernel/Makefile
@@ -27,13 +27,8 @@ CFLAGS_traps.o		+= $(call cc-disable-warning, override-init)
 CFLAGS_perf_event.o	+= $(call cc-disable-warning, override-init)
 
 ifdef CONFIG_FUNCTION_TRACER
-  ifndef CONFIG_DYNAMIC_FTRACE
-    obj-y += mcount.o ftrace.o
-    CFLAGS_REMOVE_ftrace.o = $(CC_FLAGS_FTRACE)
-  else
-    obj-y += mcount_dyn.o ftrace_dyn.o
-    CFLAGS_REMOVE_ftrace_dyn.o = $(CC_FLAGS_FTRACE)
-  endif
+  obj-y += mcount_dyn.o ftrace_dyn.o
+  CFLAGS_REMOVE_ftrace_dyn.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_inst.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_time.o = $(CC_FLAGS_FTRACE)
   CFLAGS_REMOVE_perf_event.o = $(CC_FLAGS_FTRACE)
diff --git a/arch/loongarch/kernel/ftrace.c b/arch/loongarch/kernel/ftrace.c
deleted file mode 100644
index 8c3ec1bc7aad..000000000000
--- a/arch/loongarch/kernel/ftrace.c
+++ /dev/null
@@ -1,73 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Copyright (C) 2022 Loongson Technology Corporation Limited
- */
-
-#include <linux/init.h>
-#include <linux/ftrace.h>
-#include <linux/syscalls.h>
-#include <linux/uaccess.h>
-
-#include <asm/asm.h>
-#include <asm/asm-offsets.h>
-#include <asm/cacheflush.h>
-#include <asm/inst.h>
-#include <asm/loongarch.h>
-#include <asm/syscall.h>
-
-#include <asm-generic/sections.h>
-
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-
-/*
- * As `call _mcount` follows LoongArch psABI, ra-saved operation and
- * stack operation can be found before this insn.
- */
-
-static int ftrace_get_parent_ra_addr(unsigned long insn_addr, int *ra_off)
-{
-	int limit = 32;
-	union loongarch_instruction *insn;
-
-	insn = (union loongarch_instruction *)insn_addr;
-
-	do {
-		insn--;
-		limit--;
-
-		if (is_ra_save_ins(insn))
-			*ra_off = -((1 << 12) - insn->reg2i12_format.immediate);
-
-	} while (!is_stack_alloc_ins(insn) && limit);
-
-	if (!limit)
-		return -EINVAL;
-
-	return 0;
-}
-
-void prepare_ftrace_return(unsigned long self_addr,
-		unsigned long callsite_sp, unsigned long old)
-{
-	int ra_off;
-	unsigned long return_hooker = (unsigned long)&return_to_handler;
-
-	if (unlikely(ftrace_graph_is_dead()))
-		return;
-
-	if (unlikely(atomic_read(&current->tracing_graph_pause)))
-		return;
-
-	if (ftrace_get_parent_ra_addr(self_addr, &ra_off))
-		goto out;
-
-	if (!function_graph_enter(old, self_addr, 0, NULL))
-		*(unsigned long *)(callsite_sp + ra_off) = return_hooker;
-
-	return;
-
-out:
-	ftrace_graph_stop();
-	WARN_ON(1);
-}
-#endif	/* CONFIG_FUNCTION_GRAPH_TRACER */
diff --git a/arch/loongarch/kernel/mcount.S b/arch/loongarch/kernel/mcount.S
deleted file mode 100644
index b6850503e061..000000000000
--- a/arch/loongarch/kernel/mcount.S
+++ /dev/null
@@ -1,101 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * LoongArch specific _mcount support
- *
- * Copyright (C) 2022 Loongson Technology Corporation Limited
- */
-
-#include <linux/export.h>
-#include <asm/ftrace.h>
-#include <asm/regdef.h>
-#include <asm/stackframe.h>
-
-	.text
-
-#define MCOUNT_S0_OFFSET	(0)
-#define MCOUNT_RA_OFFSET	(SZREG)
-#define MCOUNT_STACK_SIZE	(2 * SZREG)
-
-	.macro MCOUNT_SAVE_REGS
-	PTR_ADDI	sp, sp, -MCOUNT_STACK_SIZE
-	PTR_S		s0, sp, MCOUNT_S0_OFFSET
-	PTR_S		ra, sp, MCOUNT_RA_OFFSET
-	move		s0, a0
-	.endm
-
-	.macro MCOUNT_RESTORE_REGS
-	move		a0, s0
-	PTR_L		ra, sp, MCOUNT_RA_OFFSET
-	PTR_L		s0, sp, MCOUNT_S0_OFFSET
-	PTR_ADDI	sp, sp, MCOUNT_STACK_SIZE
-	.endm
-
-SYM_FUNC_START(_mcount)
-	la.pcrel	t1, ftrace_stub
-	la.pcrel	t2, ftrace_trace_function	/* Prepare t2 for (1) */
-	PTR_L		t2, t2, 0
-	beq		t1, t2, fgraph_trace
-
-	MCOUNT_SAVE_REGS
-
-	move		a0, ra				/* arg0: self return address */
-	move		a1, s0				/* arg1: parent's return address */
-	jirl		ra, t2, 0			/* (1) call *ftrace_trace_function */
-
-	MCOUNT_RESTORE_REGS
-
-fgraph_trace:
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-	la.pcrel	t1, ftrace_stub
-	la.pcrel	t3, ftrace_graph_return
-	PTR_L		t3, t3, 0
-	bne		t1, t3, ftrace_graph_caller
-	la.pcrel	t1, ftrace_graph_entry_stub
-	la.pcrel	t3, ftrace_graph_entry
-	PTR_L		t3, t3, 0
-	bne		t1, t3, ftrace_graph_caller
-#endif
-
-SYM_INNER_LABEL(ftrace_stub, SYM_L_GLOBAL)
-	jr		ra
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-SYM_INNER_LABEL(ftrace_graph_func, SYM_L_GLOBAL)
-	bl		ftrace_stub
-#endif
-SYM_FUNC_END(_mcount)
-EXPORT_SYMBOL(_mcount)
-
-#ifdef CONFIG_FUNCTION_GRAPH_TRACER
-SYM_FUNC_START(ftrace_graph_caller)
-	MCOUNT_SAVE_REGS
-
-	PTR_ADDI	a0, ra, -4			/* arg0: Callsite self return addr */
-	PTR_ADDI	a1, sp, MCOUNT_STACK_SIZE	/* arg1: Callsite sp */
-	move		a2, s0				/* arg2: Callsite parent ra */
-	bl		prepare_ftrace_return
-
-	MCOUNT_RESTORE_REGS
-	jr		ra
-SYM_FUNC_END(ftrace_graph_caller)
-
-SYM_FUNC_START(return_to_handler)
-	/* Save return value regs */
-	PTR_ADDI	sp, sp, -PT_SIZE
-	PTR_S		a0, sp, PT_R4
-	PTR_S		a1, sp, PT_R5
-	PTR_S		zero, sp, PT_R22
-
-	move		a0, sp
-	bl		ftrace_return_to_handler
-
-	/* Restore the real parent address: a0 -> ra */
-	move		ra, a0
-
-	/* Restore return value regs */
-	PTR_L		a0, sp, PT_R4
-	PTR_L		a1, sp, PT_R5
-	PTR_ADDI	sp, sp, PT_SIZE
-
-	jr		ra
-SYM_FUNC_END(return_to_handler)
-#endif /* CONFIG_FUNCTION_GRAPH_TRACER */
-- 
2.56.1

