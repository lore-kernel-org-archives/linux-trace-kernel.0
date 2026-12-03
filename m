Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326784;
	b=xRiL8/g3C4Kf0SmL8ybuuKBDHBjZpQv0edCj4C27eukh5ykqvPcyzct06Q+/hSKA9t/R
	 v0swBtK7mbVxlTCtNxVXcOB8t1fR6G1vlDGONB3/2Rk7mAin/VPSi56rGIwfSboYCFWFR
	 feQ5kt6Fv9b+llT/RMg39i9q6kWQooXkwfsz7TvjEDn9Fi7DJffz48DpWBk11VDPdFVFa
	 N55zwzIm3RAuPEinQL6J02YJyy2EE/z3bmgJbIxYw5213/+FBu9uJDrl1Nq6xP7j67dvm
	 R4uDCjtf2a5Vi2R+5sOU3QwcSsR2M9eeqZPp46bJjdJWtmvuyFehwk3YcMmGl90CNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
	b=s9dtlYNQqAb0uar7/mb0V0ISP5KeunjLoo/Nm9j8cxN8r11jlAabxMAjGJAp+ggRlIL7
	 uh3pQpNKN7/RTyPU/HguhXWJMz+lYGctAGnM2vWB9kg2DX2+Gl8dRgqrx274tGyYU9hWl
	 UMyGlieMI55V/XymNc0k4SoqB/0nx2eL1EzHs0CnMp3NdwttHKmmzNrr5ypK91kxJN1Vw
	 5sgP/j2mNvRn1RweTbxZvsNR2msOVgRbrrfcErbvzcq50JOCnf9k/6ACh7asyADmkyIuw
	 nd5UmEekbbSv4sO7qv6uG32Wd07X92ZyMGVZYpk83DRAgjFmaIdw+EBJN+lgIDcEI2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTeFu1i9;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2597F60A3808
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2597F60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTeFu1i9
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so248850a12.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326782; x=1796931582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
        b=NTeFu1i9dSXSDV5SbRtqfaiTgBjEqI+X9JRE6Eghq7bOyTrvad9mnGF1QzfaA+2p7s
         LTf8JySniyrra3RYYEMiEkFqPt9/yeS8xNg4t7GfNoiha4tuUuXNOcROCnWpnNaNuOJd
         2wox5ONl6U2vJnXb3b2mG3eR7DZrTiuY6jFimVHbpGklmS++MsBXCmXgD12ViYCSsNE9
         flUnfRHK1F19Z2e25Ds/fEc+I73JZyRLlcM5GPHZ22tKUKlNFkT5jQ2qkBU2xgiZPUNF
         9f57j51+oJ7XH3heKZWaVRJ5MN53mt262jJ2rZUdFkP3+uEKSVmplJbML451kaKb0b8C
         JsFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326782; x=1796931582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofANmqTDY7fN3FTwDSfz43ETIJnCHAoUSu0H+DcCmMo=;
        b=hbqPGBVM1kjkqcJG5ZCsE7c0KMyskzX4NI9VhEhVmFko9nBa60+0aCwZxYdBmKxZ0z
         t1DAFSM7osnVQgFzShV6F8v0FWNWNoD58OLOkEd8d2wtSLbDA48d6YBt6mneN6+Vd+0C
         O0jEBecCRXEyviSc4J/UWKY2AdyLagebgsKNxBU53olY4FdAsOT1nj6uDJUBhfhc4kyr
         nvMqPCfKXRwOPtuk0lKVV6kAYTkamJAcMKw6DX0Wvv4+gjNPnw5JZXrILeortKUZxbk6
         5wxjeCTIwgvLvSzxaUmgAn8QaaLZF3ZuM3FJ5kPzDvQI417A9npazA6vDQvMR0F5EOVr
         sItg==
X-Forwarded-Encrypted: i=1; AL+hErGocmhI0+jPBonTVyW1BbYVG0Sjo/Ndynr2BnnMWuNTTttAagxyTNE6q26i35UZcGT6KugsCgWH63VkcHgSZJU/DUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z+BvQvRyVYJybNtWiiGy96kwbhYvj8kzlaM2KHW1piNC9eY7L
	DC6DoTSIsRseh236KIMgs8Ibc8AFVSwGfUoqYJWTYMYnsFxRDk5/08jJ6C8lFvLET8Y=
X-Gm-Gg: AZFdTZcIw0C2x/K5A5UnNdmY+aA88fN7pnJ0hvGZIvL1E4fFLiwhJK0mYDR/FDGLGv+
	zSIBWGNYN9cv5BMHE0e4c4CYH2Y5f6TaWNC2lIxFZOxQ/szd7PWtEFEsc1VYZ/nZZiMK2Ht++2V
	vBl32NtfbH9XUQvw5WO79FjUt+VCm0zsU1CQ6KcefMhjLo7J7I6gRWy8iJkm1RxIGXQkWAfsGQ3
	adyy5OkS8qUfI4jRmT8ajqLFMmdanJfv/wfauw3ruIdPJ0/6YUFoDCC4X1ZYGi5TZ0TXRkFmo/j
	bQG0LfglJg3eDsLYuBcQ8s42Lqnjt5xaZNVKpSwilkJu28WFlMrF+ZoAFi8Mf713V9o5/QGrmHR
	MuTLejZ3w+Mh7+KXTPPQOYrWQrTrXqQcbNr1Aa2WBucsr4kztm8O9qHCzXSZCpRSw6XE7oy/Qvz
	5MqaGhBthNh6+Ldq/UAe0FOZUkhah2kGMXKyZpm/7oMOCCYr+dg+jIIINYA6JMBSyhCi4i8laBG
	lSzrW+Fdw6UyDn50FeEGwsLTEznL2cBAqlt0eGaEJW3TDN3GQfhnGoR4jD/PbBEK42dhaLx/haj
	p4U+bzdIMeiJxy5Owp20h25i/O1AqWKDlWkKAO9KRBTz2acglrX9NAlqFvE6PTSeCxaIs5dvfJ9
	008jMrSu6PPngF9yNeg==
X-Received: by 2002:a05:600c:3b0e:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bbe1990930mr62134635e9.13.1796326384609;
        Thu, 03 Dec 2026 11:33:04 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe9ff9774sm1329085e9.0.2026.12.03.11.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:33:04 -0800 (PST)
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
Subject: [PATCH] LoongArch: cleanup dead static ftrace files
Date: Thu,  3 Dec 2026 19:33:02 +0000
Message-ID: <20261203193302.2572186-1-julianbraha@gmail.com>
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
mcount.S dead code.

Let's remove these dead files, and their impossible Makefile branch.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 arch/loongarch/kernel/Makefile |   9 +--
 arch/loongarch/kernel/ftrace.c |  73 ------------------------
 arch/loongarch/kernel/mcount.S | 101 ---------------------------------
 3 files changed, 2 insertions(+), 181 deletions(-)
 delete mode 100644 arch/loongarch/kernel/ftrace.c
 delete mode 100644 arch/loongarch/kernel/mcount.S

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

