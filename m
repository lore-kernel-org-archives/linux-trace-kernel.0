Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954126;
	b=rEHtGJ8BkgVCmfzwo9rnArmPYb5UJhRnwxeNoRZVsNrVaH1j3cv+NPkMBcKsv/ACkncD
	 6oHFM555V7RFOMDjwat1JsEGCuOhEeGcPbRn3gZqgkGSzcMFQ59VKrIhUNyEhzusRG8aQ
	 ogh5BaKfbzh/3veA8u3lCy/RJJiJAevOG7tHte0Q8G/mmZIff4QurGPjA2lYo0BCcuVae
	 L7rGWe+lQW29YcUDd4kgC4ZVcCkK28ClQ4/VDV9D39iPpPpuEKCR2TXDoYl1v8qZn72Qy
	 W1xKjpEjAcqncgtLeDpobuCbuZCRjNv6cG2ou4gGPqtBUzoylPtY4QbMXGXVCAiHYOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
	b=TLKQ056uGS1x2s2A0y4Vcl/Igm516KfmcHhPU2zljEiNoYQMpLSGOuOlYzq/K6HoB7BI
	 w1NS7K4+QC+RyrafHMS1wrykR2YrT0lRRj8USrskDW23Icd/N0HEp+a+0A+KOmMhFqdwK
	 qPKGz/lMq0d9yC0OlDmkzNwFsDZIv3UPShQq4ayuoUnLbDcin3ID4y+n1i+2v2VeDfsv0
	 J4T4Bach/E6LaR8/15YWP+OWQ1Ykqzh/tXD725/70j6hNosi9wCnUxN6iGKD+b+WYSFCW
	 7NPNGNm9JERQ2mWb5tfwzky3rkz+MCcHCzD0aAcMFYkvu6WTHJR78gSGGE7S9mn7ITw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfRjh6vy;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B8D606A325
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B8D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfRjh6vy
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949589c1495so35852285a.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954124; x=1797558924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=MfRjh6vylbFav3EurwyBscCtEuuLkv20ochf93T8tpsMSm69FFAesYD810Y+Pgs9Kd
         cAbdTdPaKzTdNJYGsLiyQYL8ga4NE9qVbFQ/mzR+1qNmaRN1eep2HsvwF0GTGXM8TWhM
         GVmLUT40p+RxKWe6Tk2GETE4VJo0NQ+tpOKZvpAoS6ApyyXRJiTBFSqDI7auSbLGIS6x
         WZqX9NmtPEZE5DzHJ9zXF8XtIAsnp7ilVWIkboGAeWRFBeMNsbbMHOQi3TOERNcKiax2
         fFq+bFhgoXCe5aDa3yWr3HF8Hu4wMGyPr+sJHcfQVU+z/jsSuO5gtYuCnC7/GC9C/uKS
         qDtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954124; x=1797558924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=YgHpxSAq65yIVlnp4a9kYU5S5EOr4qx137lv8uFq6lBNTgLsTE/r5iR2YDRs/GTHO5
         xuCsdwniZwzcuOX7Aio7Fc3tWH4JUTMCDmCyBwE/LgqzMbVffzR3ko/2ryG0Is6ZSR4N
         ptiaMg96FRMR+2qB9c3K/i6DITXLh+w90TqyhrJY4Py+XLklv6JtLtEUw/cuLlUjwnKC
         kH83FlrbT/m1Lf+USpu6AZo7KagZAH69DcO0M6a6EyXNA1v4NcoyIttXRfolw3GmALQP
         pPNd8bTi0jXiFa++qAMwuqTBHsbkmRxgBxxI7OFsMsSgIOy8pcoUtn7w7wnPHog89FO1
         NpFg==
X-Forwarded-Encrypted: i=1; AL+hErF2AmPZuos65JAWGZA5ms6Pv+JJXtsboske2dMnuDGMHDlAmLQYy84XodAhf39ARVhJgR9jbBSpHfIACJIYPX9kZmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4r9bJ3v27PLXj8HpPINMloZPWpDOfLlgYEl2a7m9qOk8cX/Lw
	MdVmRmp42dA9E6VMjdibL2X6xb3w5ZToyoS58hcs1wWtvYKSlvatWwzv
X-Gm-Gg: AZFdTZc5BpqdM9luQ1YyKJiLbFUM7FpAiMhSCgHJlwofBeZdnhKfDgtBZb14oSfUXmG
	fisDNfaDqF6czVxkx10f1gU4fnmhw7tGbE1CwKI0jbfkYrA/fYaEJU3TEWdYVEx2R1UA4xk+tRt
	2L6lf+QxRtoCCZJDC74JWphBj5h1ytkqVCUi789XcyP7sowBRirgxfia4xsq0SXQ/dNsIUR5+gJ
	cGZhKn/p75iI2ehTvuoaDBANYTXRoSqmrPaydBEea86HCCBu5ZZSDUwkGivDTYpHmYnF/YiLVTV
	DngWuH44/BlhYFQQ+ClzYwq+Uuy0RfItK4G+Q9WnNzPgfdPRH3QO00+XtJ3y8AebYesaw9nNWRi
	ttwjqn+AoH3GoNNCconbHaUUxpa1Ag5ygouHzH1W0no/dKKdwr3IVNohfAhEaeOjST3ioxfttwR
	2/rDIqvzGFMTwDwkvciSJ2St6cUDMUovrfdVc8lyJYrQI0HUAolWujvASPzW7FTuq/vSbghHS0m
	0t8tyyohyIMwRIxe8D8PW8yEtH9j0prxpGKOkf6WCy74EpAQrgiyj1sCgQVnwBOzZoamGqXhOCd
	5ly+RySh3Gp68BVXBQd4XKryf3amWupO1pVve66vEzlPR4ZLiYEXihcZcT6CC6nmAAZ61xVzZ3Z
	j6ppfPjmmEddz+7DNfBhKjWpuMGZEkjCdTg==
X-Received: by 2002:a05:620a:25c6:b0:949:bba7:5708 with SMTP id af79cd13be357-94ae6deed4fmr142698085a.56.1796954124070;
        Thu, 10 Dec 2026 17:55:24 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:23 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 2/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:02 -0800
Message-Id: <20261211015502.55084-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

arch_rethook_prepare() does two things: it saves the return address and
the frame of the probed function in the node, and it replaces the
return address.  Move the second step into a new function,
arch_rethook_set_return(), on the five architectures that have rethook,
and let it store the trampoline address with WRITE_ONCE().

rethook_hook() now fills the node in, adds it to the list with
__llist_add_local(), and only then replaces the return address.  An
unwinder asks for the node only when it finds the trampoline address,
and by then the node is on the list.

__rethook_find_ret_addr() walks the list for the unwinders.  Let it
read the list pointers with READ_ONCE(), which __llist_add_local()
requires from a reader that interrupts the writer.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 7 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/arch/loongarch/kernel/rethook.c b/arch/loongarch/kernel/rethook.c
index db1c5f5024fd..0ae0714d2f46 100644
--- a/arch/loongarch/kernel/rethook.c
+++ b/arch/loongarch/kernel/rethook.c
@@ -18,11 +18,15 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->frame = 0;
 	rhn->ret_addr = regs->regs[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->regs[1] = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->regs[1], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* ASM function that handles the rethook must not be probed itself */
 NOKPROBE_SYMBOL(arch_rethook_trampoline);
diff --git a/arch/powerpc/kernel/rethook.c b/arch/powerpc/kernel/rethook.c
index 5f5f47ae82cf..70bbdf055549 100644
--- a/arch/powerpc/kernel/rethook.c
+++ b/arch/powerpc/kernel/rethook.c
@@ -32,11 +32,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->link;
 	rh->frame = regs->gpr[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->link = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->link, (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* This is called from rethook_trampoline_handler(). */
 void arch_rethook_fixup_return(struct pt_regs *regs, unsigned long orig_ret_address)
diff --git a/arch/riscv/kernel/probes/rethook.c b/arch/riscv/kernel/probes/rethook.c
index 5c27c1f50989..b69c0dbf4242 100644
--- a/arch/riscv/kernel/probes/rethook.c
+++ b/arch/riscv/kernel/probes/rethook.c
@@ -19,9 +19,14 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->ret_addr = regs->ra;
 	rhn->frame = regs->s0;
+}
+
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->ra = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->ra, (unsigned long)arch_rethook_trampoline);
 }
 
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/arch/s390/kernel/rethook.c b/arch/s390/kernel/rethook.c
index af10e6bdd34e..ce651b66eb4a 100644
--- a/arch/s390/kernel/rethook.c
+++ b/arch/s390/kernel/rethook.c
@@ -7,11 +7,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->gprs[14];
 	rh->frame = regs->gprs[15];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->gprs[14] = (unsigned long)&arch_rethook_trampoline;
+	WRITE_ONCE(regs->gprs[14], (unsigned long)&arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 void arch_rethook_fixup_return(struct pt_regs *regs,
 			       unsigned long correct_ret_addr)
diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
index 85e2f2d16a90..15ec718d4bea 100644
--- a/arch/x86/kernel/rethook.c
+++ b/arch/x86/kernel/rethook.c
@@ -120,8 +120,14 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 
 	rh->ret_addr = stack[0];
 	rh->frame = regs->sp;
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
+
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
+	unsigned long *stack = (unsigned long *)regs->sp;
 
 	/* Replace the return addr with trampoline addr */
-	stack[0] = (unsigned long) arch_rethook_trampoline;
+	WRITE_ONCE(stack[0], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/include/linux/rethook.h b/include/linux/rethook.h
index ba60962805f6..bf2f8e38c4ae 100644
--- a/include/linux/rethook.h
+++ b/include/linux/rethook.h
@@ -68,6 +68,7 @@ unsigned long rethook_find_ret_addr(struct task_struct *tsk, unsigned long frame
 
 /* Arch dependent code must implement arch_* and trampoline code */
 void arch_rethook_prepare(struct rethook_node *node, struct pt_regs *regs, bool mcount);
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount);
 void arch_rethook_trampoline(void);
 
 /**
diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 87a27f3aa4a6..b1cba17c2b40 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,7 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
+	__llist_add_local(&node->llist, &current->rethooks);
+	arch_rethook_set_return(regs, mcount);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
@@ -209,9 +210,9 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 	struct llist_node *node = *cur;
 
 	if (!node)
-		node = tsk->rethooks.first;
+		node = READ_ONCE(tsk->rethooks.first);
 	else
-		node = node->next;
+		node = READ_ONCE(node->next);
 
 	while (node) {
 		rh = container_of(node, struct rethook_node, llist);
@@ -219,7 +220,7 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 			*cur = node;
 			return rh->ret_addr;
 		}
-		node = node->next;
+		node = READ_ONCE(node->next);
 	}
 	return 0;
 }
-- 
2.39.3 (Apple Git-146)

