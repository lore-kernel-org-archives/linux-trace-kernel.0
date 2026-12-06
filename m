Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587898;
	b=amK//Kgd/sIXA2mZmxvVXMhQ8rKK2sDPu1ZCFQfOZ1OJbzHkna7QuVmiRIn2yL1rDvuT
	 RnuafGrWDkksjZ+CgJLboqJbCvOy5pHlgBdhJHAl0mt0El8kaOpy47doGm3YaWcRrEuBa
	 nf2m0GlEoA2pxfROBcIgisw3jfUGWFxbi/EQ5PY7sBUMATa6eLttFKZNdyfBQM/85uMdK
	 gY5LSE3DJwwv3/tH7dVgAogSsasNrpjpuO/kIEp5wj+lYAsD+dHPkfC6PX9NxseiuNF/6
	 gi9bLhKpKquZbUhpAa8z9/3rsgMsWEob478tSkc7ixS01HueTwAWxTkMDvSoQT2zrdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587898;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=uMgRz04OiwBFWm5PXrlWnrk++IVFTAUlhUMtfmZgwbc=;
	b=QZACSurvHLEtlUePlnzMPHzmcipNEcH4VsCDTV8XzCQH8gm8v8ywis6USnv9qLf0tOZ/
	 xo3WCHTIxfMHy4gITyp6qKOFxXI7vFlx5TVP3jf4nT3DjwWogZvTzeMrXsemCnk+j4NuY
	 MkzHwSaP1e7vsAB1bjXeZkrvn+aRqPRzod0BWAc0i/abPqToI/DrGLaFj3kOoAmyHxvPA
	 7XZOZo90CUVKSYuKLODtZPzdoavkIA8NCk9cJYTAZFe6+xg0rR38rl+y1t9oNpa97Vuxe
	 79N/QHiiHpyRR501nFPxmxqFb61fR+KP3ng9wT+xtczfEN09I4zlWbz275srB5oo4jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XzlWJssi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=nFiZDMAm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2515606A31F;
	Sun,  6 Dec 2026 20:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2515606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XzlWJssi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=nFiZDMAm
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796587896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uMgRz04OiwBFWm5PXrlWnrk++IVFTAUlhUMtfmZgwbc=;
	b=XzlWJssisroVFLaTyaiwluSJsyWosVI8ca5VB2blVVp4aUiVOGbO7Fd2cpKRpllVOebssp
	z/KfKl3P0PQjpGOaIscM76ySJ7wttEe1GTCZlaI+fQwJpPRHsWVqjtYcgdIqeuj8G5FZBY
	Ny+ReWLf4UTGNNae3mZ1Okpz68a8U9LavQkT/SKmxsQI2gIHNvPop+d5M6uzSc2xgPBJa9
	yJ0b7vlJKvWzrzl2F5LG+jt6fCF0nZlEwyrYSCaabaAdYOsqQarandTHQTh6Ic8KYkqJRn
	7o0XnA2KSkGzpAenp5yX913uDSWGNX5c1bqOoJ/KxqxTpywp4o18Z4crUH/Tnw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796587896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uMgRz04OiwBFWm5PXrlWnrk++IVFTAUlhUMtfmZgwbc=;
	b=nFiZDMAmF8z4gX55u5Dz3RmH39F2LQK2nsLTTCJjsuiIaWvyEYFUUiYfAfgna+EcbpjzxM
	CPNmZbwTkqy7n4Cg==
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
 <rostedt@goodmis.org>, Gabriele Monaco <gmonaco@redhat.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: Normalize opid IRQ state to a boolean
In-Reply-To: <20261020035158.90190-1-kmehltretter@gmail.com>
References: <20261020035158.90190-1-kmehltretter@gmail.com>
Date: Sun, 06 Dec 2026 21:11:34 +0100
Message-ID: <87zeuixj7t.fsf@yellow.woof>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Karl Mehltretter <kmehltretter@gmail.com> writes:
> The opid hybrid-automaton guards compare irq_off with 1. However,
> irqs_disabled() only guarantees zero or nonzero. On 32-bit Arm,
> arch_irqs_disabled_flags() returns the CPSR I bit, 0x80. Consequently,
> valid events with interrupts disabled fail the guard and spuriously
> trigger the reactor.
>
> Normalize the value before returning it. Add a KUnit regression test
> that handles a need-resched event with local interrupts disabled.
> Without the normalization, the test triggers a reaction on Arm.

This patch looks fine. But I wonder if instead we should change
irqs_disabled()'s return type to bool. Its name clearly hints a boolean
return type.

diff --git a/arch/arc/include/asm/irqflags-arcv2.h b/arch/arc/include/asm/irqflags-arcv2.h
index 30aea562f8aa..74fb1069f747 100644
--- a/arch/arc/include/asm/irqflags-arcv2.h
+++ b/arch/arc/include/asm/irqflags-arcv2.h
@@ -119,12 +119,12 @@ static inline long arch_local_save_flags(void)
 /*
  * Query IRQ state
  */
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & CLRI_STATUS_IE_MASK);
 }
 
-static inline int arch_irqs_disabled(void)
+static inline bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
diff --git a/arch/arc/include/asm/irqflags-compact.h b/arch/arc/include/asm/irqflags-compact.h
index 85c2f6bcde0c..72ec9ab891e2 100644
--- a/arch/arc/include/asm/irqflags-compact.h
+++ b/arch/arc/include/asm/irqflags-compact.h
@@ -146,7 +146,7 @@ static inline long arch_local_save_flags(void)
 /*
  * Query IRQ state
  */
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & (STATUS_E1_MASK
 #ifdef CONFIG_ARC_COMPACT_IRQ_LEVELS
@@ -155,7 +155,7 @@ static inline int arch_irqs_disabled_flags(unsigned long flags)
 		));
 }
 
-static inline int arch_irqs_disabled(void)
+static inline bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
diff --git a/arch/arm/include/asm/irqflags.h b/arch/arm/include/asm/irqflags.h
index aeec7f24eb75..21de8f1af50b 100644
--- a/arch/arm/include/asm/irqflags.h
+++ b/arch/arm/include/asm/irqflags.h
@@ -176,7 +176,7 @@ static inline void arch_local_irq_restore(unsigned long flags)
 }
 
 #define arch_irqs_disabled_flags arch_irqs_disabled_flags
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return flags & IRQMASK_I_BIT;
 }
diff --git a/arch/csky/include/asm/irqflags.h b/arch/csky/include/asm/irqflags.h
index 9e3a569a55d6..01a14ec929de 100644
--- a/arch/csky/include/asm/irqflags.h
+++ b/arch/csky/include/asm/irqflags.h
@@ -38,7 +38,7 @@ static inline void arch_local_irq_restore(unsigned long flags)
 }
 #define arch_local_irq_restore arch_local_irq_restore
 
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & (1<<6));
 }
diff --git a/arch/loongarch/include/asm/irqflags.h b/arch/loongarch/include/asm/irqflags.h
index 620163628a7f..1da9b571d825 100644
--- a/arch/loongarch/include/asm/irqflags.h
+++ b/arch/loongarch/include/asm/irqflags.h
@@ -70,12 +70,12 @@ static inline unsigned long arch_local_save_flags(void)
 	return flags;
 }
 
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & CSR_CRMD_IE);
 }
 
-static inline int arch_irqs_disabled(void)
+static inline bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
diff --git a/arch/mips/include/asm/irqflags.h b/arch/mips/include/asm/irqflags.h
index 70e5b05fd88b..4586aa0a4ad1 100644
--- a/arch/mips/include/asm/irqflags.h
+++ b/arch/mips/include/asm/irqflags.h
@@ -132,12 +132,12 @@ static inline unsigned long arch_local_save_flags(void)
 }
 
 
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & 1);
 }
 
-static inline int arch_irqs_disabled(void)
+static inline bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
diff --git a/arch/nios2/include/asm/irqflags.h b/arch/nios2/include/asm/irqflags.h
index 25acf27862f9..bdfa2a32457d 100644
--- a/arch/nios2/include/asm/irqflags.h
+++ b/arch/nios2/include/asm/irqflags.h
@@ -37,12 +37,12 @@ static inline void arch_local_irq_enable(void)
 	arch_local_irq_restore(flags | STATUS_PIE);
 }
 
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return (flags & STATUS_PIE) == 0;
 }
 
-static inline int arch_irqs_disabled(void)
+static inline bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
diff --git a/arch/riscv/include/asm/irqflags.h b/arch/riscv/include/asm/irqflags.h
index 6fd8cbfcfcc7..c756836032c3 100644
--- a/arch/riscv/include/asm/irqflags.h
+++ b/arch/riscv/include/asm/irqflags.h
@@ -34,13 +34,13 @@ static inline unsigned long arch_local_irq_save(void)
 }
 
 /* test flags */
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & SR_IE);
 }
 
 /* test hardware interrupt enable bit */
-static inline int arch_irqs_disabled(void)
+static inline bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
diff --git a/arch/sparc/include/asm/irqflags_64.h b/arch/sparc/include/asm/irqflags_64.h
index 0071566c2c22..bb58287367f0 100644
--- a/arch/sparc/include/asm/irqflags_64.h
+++ b/arch/sparc/include/asm/irqflags_64.h
@@ -57,12 +57,12 @@ static inline notrace void arch_local_irq_enable(void)
 	);
 }
 
-static inline notrace int arch_irqs_disabled_flags(unsigned long flags)
+static inline notrace bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return (flags > 0);
 }
 
-static inline notrace int arch_irqs_disabled(void)
+static inline notrace bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
diff --git a/arch/x86/include/asm/irqflags.h b/arch/x86/include/asm/irqflags.h
index 6f25de05ed58..764b76d1fa4f 100644
--- a/arch/x86/include/asm/irqflags.h
+++ b/arch/x86/include/asm/irqflags.h
@@ -141,12 +141,12 @@ static __always_inline unsigned long arch_local_irq_save(void)
 #endif /* CONFIG_PARAVIRT_XXL */
 
 #ifndef __ASSEMBLER__
-static __always_inline int arch_irqs_disabled_flags(unsigned long flags)
+static __always_inline bool arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & X86_EFLAGS_IF);
 }
 
-static __always_inline int arch_irqs_disabled(void)
+static __always_inline bool arch_irqs_disabled(void)
 {
 	unsigned long flags = arch_local_save_flags();
 
diff --git a/include/asm-generic/irqflags.h b/include/asm-generic/irqflags.h
index 19ccbf483a24..1c25222b173c 100644
--- a/include/asm-generic/irqflags.h
+++ b/include/asm-generic/irqflags.h
@@ -58,7 +58,7 @@ static inline void arch_local_irq_disable(void)
 
 /* test hardware interrupt enable bit */
 #ifndef arch_irqs_disabled
-static inline int arch_irqs_disabled(void)
+static inline bool arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
