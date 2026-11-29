Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.90.104.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950574;
	b=BuGMuI7lyDN43k/J31nsYKoombYoDcVuL+hhj/7QVqVlirqMIPe7af/IP3VpDdE0RC2m
	 tz+g3QN1w28jB3Jhs88rEtbHgDNKo11RuNzRLAv6l45r74EVCWJ9iJnbfW2kBR6Z0bQ2p
	 5qveO2+h7UBoDWy/cgUQ9zBmxBihEQ0WEIelPFOsM/C7LCMz/WU6X/pPE+jL10mbuMf1Z
	 V3sCIjlY6+ERSVMc8hF1wb+W25HQQPMqNccAIqwLgUrEY6kZVe+LVEW9ZT8Xd4Bpn5YcP
	 S+lnnF98mfgp0QBk0kbQ7MXfij79RznuKuvg0BnIwDgRZDwHcYW3FlnpFfa5OY+h17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950574;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=QTrV3NNnaQdYHGEJh7iMMNtspaB/x4b3d/9ZldBOrvk=;
	b=YHsznjQLpvRzrl4W97xeIJQQPC2c37XvtWJFS3LcW0DK0fm5I962WPFrGIbQzZly0OVt
	 S+82Ehqhfchd01YKwxaNgaotLbR/WPv2owDitx+WqVs5JLj/5un8VgqKZW1qBW1GT985F
	 lZhC83mSErggEcstKz7p1AlLEFi9NUJmNU8FfkTUxkTxAuZyK2fYvrks+bFKBldhbwe9t
	 vk4kbkLGFss6eCcvZUfg7CeOsEneo6koV15jk6gKbRV/q8R/62GUTM2/de2khYn/feLdH
	 4jCLYSLjOmuxltl0sM6ux6et1o9cIN+IuzmECgOs2rWTcLY0oRTNPS4rbRSceMcuq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=23.90.104.144
Received: from esa1.hc555-34.eu.iphmx.com (esa1.hc555-34.eu.iphmx.com [23.90.104.144])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 558DA606A331;
	Sun, 29 Nov 2026 11:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558DA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1795950574; x=1827486574;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=S/h2yY1NM06EHwrC0govMQyUOaLUd67xZK9IuVM4/2I=;
  b=bjGUCWE7tT+Mw6lI6VOxbGiEbIcWAje91k6tTQfO6dGtFu3gCjC19YzL
   kRb53tBR3Y3Cx2vIHXmAUmtWO9WMLUFH30YX09Rpt+HG6u7P1/Or99y8v
   j+HymsECcbYF0x5PJKPVWQACy+gmH0A4ulLC0fWVLiy/ZL9DOHwHHifa5
   /Tm2x4I5k2LezCKXYJNUCBKp1Z2vcCaw73XMgY6CexufhFwtFYNzoQcmK
   gmVb1xaogm6pyUesB7WO49cm8ft3c14Ar+hUqynNPUtLlOi3O+MyBSblv
   7Q0Zd4cAIOyJNNbEoG4paKfxPGZAoKHxVjblZy1WAhWVa3snAO16An8l9
   w==;
X-CSE-ConnectionGUID: TknJdLAwS8aG/uEDnM39lA==
X-CSE-MsgGUID: vP1v7EW1TWK1qPsXyCD0Gg==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces03_data.me-corp.lan) ([146.255.191.134])
  by esa1.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 13:09:25 +0200
X-CSE-ConnectionGUID: 2hIOtHluSHinJDhVVoRxuw==
X-CSE-MsgGUID: ZVkuNORORr6vF2zeBcOypg==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces03_data.me-corp.lan with SMTP; 29 Nov 2026 13:17:43 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Sun, 29 Nov 2026 13:09:23 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Sun, 29 Nov 2026 13:09:17 +0200
Subject: [PATCH v6 3/3] riscv: kprobes: add KUnit test for LR/SC sequence
 rejection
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
Message-Id: <20261129-probes-in-lrsc-v6-3-f97e90cf07cf@mobileye.com>
References: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com>
In-Reply-To: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Guo Ren <guoren@kernel.org>, 
 Pekka Enberg <penberg@kernel.org>, 
 =?utf-8?q?Patrick_St=C3=A4hlin?= <me@packi.ch>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, 
 Palmer Dabbelt <palmerdabbelt@google.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Xiaofeng Yuan <yuanxiaofeng@eswincomputing.com>
X-Mailer: b4 0.16.0

Extend the kprobes KUnit test with a function containing an LR/SC
sequence and assert that register_kprobe() accepts a probe placed
right before or right after the sequence, and rejects a probe
placed on the LR, on an instruction inside the sequence, or on
the SC.

Add never-executed functions that imitates:
- valid short LR/SC loop
- valid maximum size LR/SC loop
- CAS like valid LR/SC with fail and success exit paths
  before, after or within the LR/SC loop
- LR without SC mimicking __cmpwait where LR is followed by
  the conditional branch
- literals inside code, with value interpreted as SC

Suggested-by: Xiaofeng Yuan <yuanxiaofeng@eswincomputing.com>
Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 arch/riscv/kernel/tests/kprobes/test-kprobes-asm.S | 171 +++++++++++++++++++++
 arch/riscv/kernel/tests/kprobes/test-kprobes.c     |  32 ++++
 arch/riscv/kernel/tests/kprobes/test-kprobes.h     |   6 +
 3 files changed, 209 insertions(+)

diff --git a/arch/riscv/kernel/tests/kprobes/test-kprobes-asm.S b/arch/riscv/kernel/tests/kprobes/test-kprobes-asm.S
index 15e50934bbd7..51821a777c3f 100644
--- a/arch/riscv/kernel/tests/kprobes/test-kprobes-asm.S
+++ b/arch/riscv/kernel/tests/kprobes/test-kprobes-asm.S
@@ -198,6 +198,135 @@ SYM_FUNC_END(test_kprobes_c_jal)
 
 #endif /* CONFIG_RISCV_ISA_C */
 
+SYM_FUNC_START(test_kprobes_lrsc)
+test_kprobes_lrsc_addr0:
+	nop
+	/* valid short LR/SC loop */
+1:
+test_kprobes_lrsc_addr1: /* expect: rejected */
+	lr.w t0, 0(a0)
+test_kprobes_lrsc_addr2: /* expect: rejected */
+	addi t0, t0, 1
+test_kprobes_lrsc_addr3: /* expect: rejected */
+	sc.w t0, t0, 0(a0)
+test_kprobes_lrsc_addr4:
+	bnez t0, 1b
+
+	/* part of __cmpwait - not a valid LR/SC sequence - no SC */
+test_kprobes_lrsc_addr5:
+	lr.w	t0, 0(a0)
+test_kprobes_lrsc_addr6:
+	and	t0, t0, a1
+	xor	t0, t0, a2
+	bnez	t0, 1f
+test_kprobes_lrsc_addr7:
+	nop /* shoult be wrs.nto on platforms with zawrs */
+1:
+	nop
+	ret
+
+	/* valid LR/SC loop with maximum number of instructions */
+1:
+test_kprobes_lrsc_addr8: /* expect: rejected */
+	lr.w t0, 0(a0)
+test_kprobes_lrsc_addr9: /* expect: rejected */
+	.rept 13
+	nop
+	.endr
+	sc.w t0, t0, 0(a0)
+	bnez t0, 1b
+	ret
+SYM_FUNC_END(test_kprobes_lrsc)
+
+/*
+ * CAS with both success and fail exit paths using
+ * instructions not acceptable inside LR/SC loop. Probe
+ * rejected for "cas*" labels inside LR/SC and accepted for
+ * "after_cas*" locations
+ */
+SYM_FUNC_START(test_kprobes_cas)
+1:
+cas0: /* expect: rejected */
+	lr.w   t0, (a0)
+cas1: /* expect: rejected */
+	bne    t0, a1, 2f
+cas2: /* expect: rejected */
+	sc.w   t0, a2, (a0)
+after_cas0:
+	bnez   t0, 1b
+	li     a0, 0
+	ret
+2:
+after_cas1:
+	lw     a0, (a0)
+	ret
+SYM_FUNC_END(test_kprobes_cas)
+
+/*
+ * valid constrained LR/SC sequence can contain a backward branch on a failure path.
+ *
+ * Consider this CAS example, where the failure path placed before the LR/SC sequence
+ */
+
+SYM_FUNC_START(test_kprobes_inv_cas)
+before_invcas0:
+	j 1f
+2:
+	li a0, -1
+before_invcas1:
+	ret
+1:
+invcas0: /* expect: rejected */
+	lr.w   t0, (a0)
+invcas1: /* expect: rejected */
+	bne    t0, a1, 2b
+invcas2: /* expect: rejected */
+	sc.w   t0, a2, (a0)
+after_invcas0:
+	bnez   t0, 1b
+	li     a0, 0
+after_invcas1:
+	ret
+SYM_FUNC_END(test_kprobes_inv_cas)
+
+SYM_FUNC_START(test_kprobes_lrsc_cas_branch)
+0:
+cas_branch0: /* expect: rejected */
+	lr.w a0,(a1)
+cas_branch1: /* expect: rejected */
+	beq a0, a2, 1f
+cas_branch_exit0:
+	lw a0, (a1)
+cas_branch_exit1:
+	ret
+1:
+cas_branch2: /* expect: rejected */
+	nop
+cas_branch3: /* expect: rejected */
+	sc.w a3, a4, (a1)
+	bnez a3, 0b
+SYM_FUNC_END(test_kprobes_lrsc_cas_branch)
+
+/*
+ * Literals inside code, with value interpreted as CS
+ * shall not confuse the parser
+ * All locations acceptable
+ */
+SYM_FUNC_START(test_kprobes_literal)
+lit0:
+	nop
+lit1:
+	j 1f
+	.word 0x18c7b62f /* sc.d    a2,a2,(a5) */
+1:
+lit2:
+	jal x0, 1f /* force 32-bit jump instruction */
+	.word 0x18c7b62f /* sc.d    a2,a2,(a5) */
+1:
+lit3:
+	ret;
+SYM_FUNC_END(test_kprobes_literal)
+
 .section .rodata
 SYM_DATA_START(test_kprobes_addresses)
 	RISCV_PTR test_kprobes_add_addr1
@@ -253,3 +382,45 @@ SYM_DATA_START(test_kprobes_functions)
 #endif /* CONFIG_RISCV_ISA_C */
 	RISCV_PTR 0
 SYM_DATA_END(test_kprobes_functions)
+
+.section .rodata
+SYM_DATA_START(test_kprobes_lrsc_allowed_addresses)
+	RISCV_PTR test_kprobes_lrsc_addr0
+	RISCV_PTR test_kprobes_lrsc_addr4
+	RISCV_PTR test_kprobes_lrsc_addr5
+	RISCV_PTR test_kprobes_lrsc_addr6
+	RISCV_PTR test_kprobes_lrsc_addr7
+	RISCV_PTR after_cas0
+	RISCV_PTR after_cas1
+	RISCV_PTR lit0
+	RISCV_PTR lit1
+	RISCV_PTR lit2
+	RISCV_PTR lit3
+	RISCV_PTR before_invcas0
+	RISCV_PTR before_invcas1
+	RISCV_PTR after_invcas0
+	RISCV_PTR after_invcas1
+	RISCV_PTR cas_branch_exit0
+	RISCV_PTR cas_branch_exit1
+	RISCV_PTR 0
+SYM_DATA_END(test_kprobes_lrsc_allowed_addresses)
+
+.section .rodata
+SYM_DATA_START(test_kprobes_lrsc_rejected_addresses)
+	RISCV_PTR test_kprobes_lrsc_addr1
+	RISCV_PTR test_kprobes_lrsc_addr2
+	RISCV_PTR test_kprobes_lrsc_addr3
+	RISCV_PTR test_kprobes_lrsc_addr8
+	RISCV_PTR test_kprobes_lrsc_addr9
+	RISCV_PTR cas0
+	RISCV_PTR cas1
+	RISCV_PTR cas2
+	RISCV_PTR invcas0
+	RISCV_PTR invcas1
+	RISCV_PTR invcas2
+	RISCV_PTR cas_branch0
+	RISCV_PTR cas_branch1
+	RISCV_PTR cas_branch2
+	RISCV_PTR cas_branch3
+	RISCV_PTR 0
+SYM_DATA_END(test_kprobes_lrsc_rejected_addresses)
diff --git a/arch/riscv/kernel/tests/kprobes/test-kprobes.c b/arch/riscv/kernel/tests/kprobes/test-kprobes.c
index 027424a3ff7b..ff9d5bb2b998 100644
--- a/arch/riscv/kernel/tests/kprobes/test-kprobes.c
+++ b/arch/riscv/kernel/tests/kprobes/test-kprobes.c
@@ -43,8 +43,40 @@ static void test_kprobe_riscv(struct kunit *test)
 	kfree(kp);
 }
 
+static void test_kprobe_riscv_lrsc(struct kunit *test)
+{
+	/* probes outside the LR/SC sequence must be accepted */
+	for (int i = 0; test_kprobes_lrsc_allowed_addresses[i]; i++) {
+		struct kprobe kp = {};
+		int ret;
+
+		kp.pre_handler = kprobe_dummy_handler;
+		kp.addr = test_kprobes_lrsc_allowed_addresses[i];
+
+		ret = register_kprobe(&kp);
+		KUNIT_EXPECT_EQ_MSG(test, ret, 0, "location %pS rejected", kp.addr);
+		if (!ret)
+			unregister_kprobe(&kp);
+	}
+
+	/* probes on or inside the LR/SC sequence must be rejected */
+	for (int i = 0; test_kprobes_lrsc_rejected_addresses[i]; i++) {
+		struct kprobe kp = {};
+		int ret;
+
+		kp.pre_handler = kprobe_dummy_handler;
+		kp.addr = test_kprobes_lrsc_rejected_addresses[i];
+
+		ret = register_kprobe(&kp);
+		KUNIT_EXPECT_LT_MSG(test, ret, 0, "location %pS accepted", kp.addr);
+		if (!ret)
+			unregister_kprobe(&kp);
+	}
+}
+
 static struct kunit_case kprobes_testcases[] = {
 	KUNIT_CASE(test_kprobe_riscv),
+	KUNIT_CASE(test_kprobe_riscv_lrsc),
 	{}
 };
 
diff --git a/arch/riscv/kernel/tests/kprobes/test-kprobes.h b/arch/riscv/kernel/tests/kprobes/test-kprobes.h
index 537f44aa9d3f..93393e77a2cf 100644
--- a/arch/riscv/kernel/tests/kprobes/test-kprobes.h
+++ b/arch/riscv/kernel/tests/kprobes/test-kprobes.h
@@ -19,6 +19,12 @@ extern void *test_kprobes_addresses[];
 /* array of functions that return KPROBE_TEST_MAGIC */
 extern long (*test_kprobes_functions[])(void);
 
+/* probe points that must be accepted, terminated by NULL */
+extern void *test_kprobes_lrsc_allowed_addresses[];
+
+/* probe points that must be rejected, terminated by NULL */
+extern void *test_kprobes_lrsc_rejected_addresses[];
+
 #endif /* __ASSEMBLER__ */
 
 #endif /* TEST_KPROBES_H */

-- 
2.43.0

