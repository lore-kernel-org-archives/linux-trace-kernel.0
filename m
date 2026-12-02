Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214652;
	b=RbRmi/yAzrrcg87Tlit+951gJdK3ZbU2l+meUBuTFXqhAymWfV99mqNzgCuRe3JCsmpc
	 FqphoP/h+49oF29agWybY04JD6nnzVCoeAufYtclIYGLngn+pPWKRF+WryBUg5LykgW9p
	 +LHWpVi29PWI7uUYewQTMiTxUveqBcrdCwdel7qT3bfbt9w/VPkOvguoJ3g7K0hol56s+
	 vpYIys2H2LnS0+KneifvhFIVUcavfFkhBe6tMQ/ytAIS+ihgDcz7BoPiSRWSzvQU9pIvM
	 iYYW8mnNdntvkV3ks8K/hdbAmV++DKeq/b2fCj0LFupl+lArE0GPLtq0dTDR6KaL1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1gzD+z4kj3rrJdd7FdN1zBidbSXv47I5l5lOtvarSjQ=;
	b=WaoCMwmAbL1M8WDYR4AxtO/aUC5/babVbmSIcbgmYEXWTySs+N41H+IrckhVpPm1xSj5
	 qM6qOaXx2uuuaI/jHXTe310kOce9nSHOu4GU0Z2UecwFAMi3BsVJcuLMTo+dnpvpfB5lJ
	 dFZ3fkWsxiVO4lbHVWX5nqK/XCwnKectNFtkfCq/QQAGeGzPP8nJodrpQKC9mwvcv3UCS
	 u6OM0Rk+0lZBajQ1bPk3gVKJqwj9Ex1g3/0FF1UXL4XXjbXWWhjo/8wnbCxjzDSB6Ua2v
	 Q5+yvMs1BqeaPC7XiOB/hjxtGoobmqD7oIiI4b4cyf+aMhLhyx56LwSlTL2Ty3oHq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpdVahvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCFC606A323;
	Wed,  2 Dec 2026 12:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpdVahvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D227C1F00897;
	Wed,  2 Dec 2026 12:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214651;
	bh=1gzD+z4kj3rrJdd7FdN1zBidbSXv47I5l5lOtvarSjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kpdVahvpHRJS9jrrEfSeCRz0F+hDIrAuB+LMrji20djstwGaOhNqA2aifHo0rJmbd
	 GExcV7hN0ZILqGB5L7oSUoFpY0WvRPhbiBGjsqhLAagurhP3dxCRGc6K2kUdGEavuW
	 PrHRVqSGd9d5v5S2yuFsvsVUFdo0OATjWfbGEqC9Zzx1a1pQtGwM8GPNQeBo/bvlUo
	 EvJMJU8y5suHEBGOLemnTBx2h7J4gcyxKXuKlHdBSJbgzIqelvs3o1JiNW5qSRf6+Z
	 AOLKpOM8Tx/KNuZEPdNaUdU/YWtAprJq26+UNtqGZvcWlEObJa4XxuSWHA86ziQHyc
	 ouRO1+ycM9tPg==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	x86@kernel.org,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH RFC bpf-next 01/31] x86/ptrace: Add regs_get_dwarf_register function
Date: Wed,  2 Dec 2026 13:30:05 +0100
Message-ID: <20261202123035.10335-2-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202123035.10335-1-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org>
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

Add regs_get_dwarf_register function that returns value of the register
specified by its DWARF register number from pt_regs.

It will be used in following changes to read arguments of inlined
functions, where the argument location is described in inline BTF
with DWARF register numbers.

The x86_64 version maps the DWARF register numbers as defined by
psABI, other archs get the generic version that returns -EOPNOTSUPP.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 arch/x86/include/asm/ptrace.h |  8 +++++++
 arch/x86/kernel/ptrace.c      | 42 +++++++++++++++++++++++++++++++++++
 include/linux/ptrace.h        | 10 +++++++++
 3 files changed, 60 insertions(+)

diff --git a/arch/x86/include/asm/ptrace.h b/arch/x86/include/asm/ptrace.h
index 7bb7bd90355d..56e8aa589d35 100644
--- a/arch/x86/include/asm/ptrace.h
+++ b/arch/x86/include/asm/ptrace.h
@@ -317,6 +317,14 @@ static __always_inline bool regs_irqs_disabled(struct pt_regs *regs)
 /* Query offset/name of register from its name/offset */
 extern int regs_query_register_offset(const char *name);
 extern const char *regs_query_register_name(unsigned int offset);
+
+#ifdef CONFIG_X86_64
+/* Get value of the register specified by DWARF register number. */
+extern int regs_get_dwarf_register(struct pt_regs *regs, unsigned int regno,
+				   unsigned long *value);
+#define regs_get_dwarf_register regs_get_dwarf_register
+#endif
+
 #define MAX_REG_OFFSET (offsetof(struct pt_regs, ss))
 
 /**
diff --git a/arch/x86/kernel/ptrace.c b/arch/x86/kernel/ptrace.c
index 953d577ebadd..3c9f1dab294a 100644
--- a/arch/x86/kernel/ptrace.c
+++ b/arch/x86/kernel/ptrace.c
@@ -147,6 +147,48 @@ const char *regs_query_register_name(unsigned int offset)
 	return NULL;
 }
 
+#ifdef CONFIG_X86_64
+/* DWARF register numbers as defined by x86-64 psABI. */
+static const unsigned int dwarf_regs[] = {
+	offsetof(struct pt_regs, ax),
+	offsetof(struct pt_regs, dx),
+	offsetof(struct pt_regs, cx),
+	offsetof(struct pt_regs, bx),
+	offsetof(struct pt_regs, si),
+	offsetof(struct pt_regs, di),
+	offsetof(struct pt_regs, bp),
+	offsetof(struct pt_regs, sp),
+	offsetof(struct pt_regs, r8),
+	offsetof(struct pt_regs, r9),
+	offsetof(struct pt_regs, r10),
+	offsetof(struct pt_regs, r11),
+	offsetof(struct pt_regs, r12),
+	offsetof(struct pt_regs, r13),
+	offsetof(struct pt_regs, r14),
+	offsetof(struct pt_regs, r15),
+	offsetof(struct pt_regs, ip),
+};
+
+/**
+ * regs_get_dwarf_register() - get register value from its DWARF number
+ * @regs:	pt_regs from which register value is gotten.
+ * @regno:	DWARF register number.
+ * @value:	the register value is stored here.
+ *
+ * regs_get_dwarf_register() stores value of the register specified by its
+ * DWARF register number @regno in @value and returns 0. If there's no
+ * value for the register in @regs, this returns -EOPNOTSUPP;
+ */
+int regs_get_dwarf_register(struct pt_regs *regs, unsigned int regno,
+			    unsigned long *value)
+{
+	if (regno >= ARRAY_SIZE(dwarf_regs))
+		return -EOPNOTSUPP;
+	*value = regs_get_register(regs, dwarf_regs[regno]);
+	return 0;
+}
+#endif
+
 /*
  * does not yet catch signals sent when the child dies.
  * in exit.c or in signal.c.
diff --git a/include/linux/ptrace.h b/include/linux/ptrace.h
index 2839d5c8eaa0..04f6e0fa7447 100644
--- a/include/linux/ptrace.h
+++ b/include/linux/ptrace.h
@@ -398,6 +398,16 @@ static inline void user_single_step_report(struct pt_regs *regs)
 #define exception_ip(x) instruction_pointer(x)
 #endif
 
+#ifndef regs_get_dwarf_register
+/* Get value of the register specified by DWARF register number. */
+static inline int regs_get_dwarf_register(struct pt_regs *regs,
+					  unsigned int regno,
+					  unsigned long *value)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
 extern int task_current_syscall(struct task_struct *target, struct syscall_info *info);
 
 extern void sigaction_compat_abi(struct k_sigaction *act, struct k_sigaction *oact);
-- 
2.56.1

