Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134315;
	b=ekrL07YWXRiBEmV7qCYOoX+frdFhAUvLA8VkhmdPj1oVX4WdylZTYRxhKh3PDKssLhHu
	 FB5yTg6mTnZ2pbGBnQUAoqkC/jVYFyezmc2Q30GHfnkjXlHeRWh3gr/Xu7ouaup2Cs/HK
	 RUIBR8w4rTmfP4uF8uy60OXG/SqgeC839Uk54pocUAROx9gZv8VqGNmmHYEkEP5wvK5ij
	 mV9a3TxQ8mpFw4/X7+u1neNFW7ZsRgSfL7vbT9SJweRuJiXrUzm/nEYN/DL1NqVPpmlWG
	 Lp7Fjc2PggUpXPz7wh1VJanDYjS76NAyD6wMyf78XirIaux684ZNiWGZc/hqwWdhoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SrMJV6GwzRmq4q7JkVYRjJq04eNxFv+njqsim6U4RUw=;
	b=gwTgDuZl9fE5jhn1DiGfgq7iNPZD0b6VUz41+4tCL3C8rH9m9SgD1CLZeA6pngegNqSH
	 Q+yAay687ZHqmQ6AGNhW3GIIIL8cIiF9uTww3AZFNhXlFyWYEefkc5b3IRxDQzIKC8xnb
	 Yld1lQ+0ycP3LhqWSyN5RkLv9K3aE5z5WmT5VsOHZo8g2zMDW3fUCQRdTwLNEe7GAGoE7
	 qml9IqL6S5vR8b7mQY2x4K1lXtjfuzbeSORnyklFXHxGEvd7h7jLfAUtkpfrPFpNAE5PD
	 E5rkHB0LofSZgjhyNLeTcYr4ObHRwEvI6FAahMhpeBKdTjPVf9X/U7gzwiBSM/9sqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZufP+kWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90582606A337;
	Tue,  1 Dec 2026 14:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZufP+kWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6430C1F0093A;
	Tue,  1 Dec 2026 14:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134315;
	bh=SrMJV6GwzRmq4q7JkVYRjJq04eNxFv+njqsim6U4RUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZufP+kWyQ07vSmzcux1Fd1ACRXGAfS3Dcrv30SOFfJtyYovPwJ7O3Q4J7QBhssf/f
	 uROgunKADmpnbXXd4iDm4QXxAJ1Yc8Vbmja2ysDId7dUcyzeJ6AJrg4O/GC5QX6a52
	 BQc1BvFwPR+hQJojdSpAwYjysOwbP6VZlJxacdMDA19lO5PAZYHDyDXc1+uDYaqkaa
	 M0NJELu76VePUEEvAsgvcW54fyVkyycV1UZmLvEGGKNWULNT/SsmmaExMBEpMx3/cb
	 Dct7X6fRzYospG3+fEUeIV4u6nAlh473IkJIngtSWBre4Lw+1zNsGZsBs9ZGcPAJnn
	 EGQkeB/o5GlkA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jinchao Wang <wangjinchao600@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Thomas Gleixner <tglx@linutronix.de>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org, x86@kernel.org
Subject: [PATCH v21 01/11] x86/hw_breakpoints: Add arch_modify_local_hw_breakpoint_addr() API
Date: Mon, 30 Nov 2026 02:02:53 +0000
Message-ID: <20261130020252.32126-2-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261130020252.32126-1-mhiramat@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Wprobe needs to move an active per-CPU watchpoint without releasing and
reserving its hardware slot.

Add arch_modify_local_hw_breakpoint_addr() as the architecture backend for
modify_local_hw_breakpoint_addr(). It validates the new address, finds the
installed local slot, and updates the hardware debug register and per-CPU
shadow register. The core layer (modify_local_hw_breakpoint_addr()) handles
updating bp->attr.bp_addr and counter_arch_bp(bp)->address.

The caller must provide an installed local event and a valid address.
Slot ownership, breakpoint type, length, mask and DR7 remain unchanged.

Link: https://lore.kernel.org/all/59637b96946653393a7ad3c7de094094796b39c2.1785067572.git.wangjinchao600@gmail.com/

Signed-off-by: Jinchao Wang <wangjinchao600@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v21:
 - Check hardware DR7 against cpu_dr7 enable bits and return -EBUSY
   when host breakpoints are temporarily disabled or switched.
Changes in v18:
 - Drop perf_guest_in_guest() check and cpu_dr7_seq sequence loop
   since wprobe does not support updating DR7 in NMI context.
Changes in v17:
 - In arch_modify_local_hw_breakpoint_addr(), check perf_guest_in_guest()
   instead of cpu_dr_in_guest.
Changes in v16:
 - Clear breakpoint in shadow cpu_dr7 before setting hardware DR7 so
   an intervening NMI cannot re-enable the breakpoint via
   local_db_restore() while the address register is being updated,
   preventing spurious #DB exceptions.
 - Check cpu_dr_in_guest and return -EBUSY to reject modifying local
   breakpoints while executing a KVM guest.
Changes in v15:
 - Temporarily clear the breakpoint enable bit in DR7 before updating the
   debug address register, and re-enable it afterward, to comply with the
   x86 hardware specification and avoid spurious #DB exceptions.
Changes in v13:
 - Add compiler barrier (barrier()) before checking cpu_dr7_seq to
   prevent hoisting the sequence check before set_debugreg().
 - Clarify in commit log and code comment that the core layer manages
   updating bp->attr.bp_addr and counter_arch_bp(bp)->address.
Changes in v11:
 - Return int error code instead of void.
 - Validate the new address using hw_breakpoint_arch_parse() before
   updating registers.
 - Increment cpu_dr7_seq in a sequence loop for NMI protection.
 - Return -ENOENT if the breakpoint slot is not found on the local CPU.
---
 arch/x86/include/asm/hw_breakpoint.h |  2 +
 arch/x86/kernel/hw_breakpoint.c      | 68 ++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/arch/x86/include/asm/hw_breakpoint.h b/arch/x86/include/asm/hw_breakpoint.h
index 0bc931cd0698..f35ec491f6dd 100644
--- a/arch/x86/include/asm/hw_breakpoint.h
+++ b/arch/x86/include/asm/hw_breakpoint.h
@@ -59,6 +59,8 @@ extern int hw_breakpoint_exceptions_notify(struct notifier_block *unused,
 
 
 int arch_install_hw_breakpoint(struct perf_event *bp);
+int arch_modify_local_hw_breakpoint_addr(struct perf_event *bp,
+					 unsigned long addr);
 void arch_uninstall_hw_breakpoint(struct perf_event *bp);
 void hw_breakpoint_pmu_read(struct perf_event *bp);
 void hw_breakpoint_pmu_unthrottle(struct perf_event *bp);
diff --git a/arch/x86/kernel/hw_breakpoint.c b/arch/x86/kernel/hw_breakpoint.c
index f846c15f21ca..b2d63c487a5e 100644
--- a/arch/x86/kernel/hw_breakpoint.c
+++ b/arch/x86/kernel/hw_breakpoint.c
@@ -133,6 +133,74 @@ int arch_install_hw_breakpoint(struct perf_event *bp)
 	return 0;
 }
 
+/*
+ * Modify the address of an installed perf counter breakpoint on local CPU.
+ *
+ * This updates the debug address register and per-CPU shadow state without
+ * changing slot allocation or DR7. The core layer (modify_local_hw_breakpoint_addr())
+ * manages updating bp->attr.bp_addr and counter_arch_bp(bp)->address.
+ *
+ * Atomic: called with IRQs disabled and handles variables and registers
+ * local to this CPU.
+ */
+int arch_modify_local_hw_breakpoint_addr(struct perf_event *bp,
+					 unsigned long addr)
+{
+	struct arch_hw_breakpoint *info = counter_arch_bp(bp);
+	struct arch_hw_breakpoint hw;
+	struct perf_event_attr attr = bp->attr;
+	unsigned long dr7, hw_dr7;
+	int i, ret;
+
+	lockdep_assert_irqs_disabled();
+
+	attr.bp_addr = addr;
+	ret = hw_breakpoint_arch_parse(bp, &attr, &hw);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < HBP_NUM; i++) {
+		if (this_cpu_read(bp_per_reg[i]) == bp)
+			break;
+	}
+
+	if (WARN_ONCE(i == HBP_NUM, "Can't find any breakpoint slot"))
+		return -ENOENT;
+
+	/*
+	 * Verify that host hardware breakpoints are currently active in
+	 * hardware DR7 before touching DR[i] or writing cpu_dr7 back.
+	 * Paths such as KVM vcpu_enter_guest(), use_temporary_mm() ->
+	 * hw_breakpoint_disable(), and local_db_save() clear hardware DR7
+	 * to DR7_FIXED_1 or load guest DR0-DR3 without updating cpu_dr7.
+	 *
+	 * TODO: Support safely updating the shadow register while host
+	 * breakpoints are temporarily suppressed when restoration via
+	 * hw_breakpoint_restore() is guaranteed. For now, return -EBUSY
+	 * to avoid corrupting guest DRs or prematurely re-enabling DR7.
+	 */
+	dr7 = this_cpu_read(cpu_dr7);
+	get_debugreg(hw_dr7, 7);
+	if ((hw_dr7 & (DR_GLOBAL_ENABLE_MASK | DR_LOCAL_ENABLE_MASK)) !=
+	    (dr7 & DR_GLOBAL_ENABLE_MASK))
+		return -EBUSY;
+
+	/*
+	 * Temporarily clear the breakpoint enable bit in DR7 before updating the
+	 * debug address register, and re-enable it afterward, to comply with the
+	 * x86 hardware specification and avoid spurious #DB exceptions.
+	 */
+	set_debugreg(dr7 & ~__encode_dr7(i, info->len, info->type), 7);
+
+	this_cpu_write(cpu_debugreg[i], addr);
+	barrier();
+	set_debugreg(addr, i);
+
+	set_debugreg(dr7, 7);
+
+	return 0;
+}
+
 /*
  * Uninstall the breakpoint contained in the given counter.
  *
-- 
2.43.0

