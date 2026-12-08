Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765425;
	b=wm4skUHG6eVCT60RxlFvkkZ4XEDBWzu+CSZI3wwfnoVmVLJ4yHUOtD2ycCBGyA/g+4jQ
	 ekfdviGOvcNK+LlkvH80vBixrlk04ibimbGtWItyUGNUVwiVMJVSXZmOcHcqTBmuF0OqC
	 MSOfXJm1Bwp0MKNhkFItF2ko69/ExIZWjo7xiFFweaDI+GJwp26dQCvXp3tHvYLbWYhiJ
	 F4TvMncxIkd82UMcByXfBvstlzw8jOA0MJDS0HJTn99s6HkkQyq/R7aCtPNzQMFMzzsgT
	 3dQR6oDHIFswoTMnJ+IUbVV1iDv9gJVWy1ijTTe3Bwsehdsy4rYNCMuOUZNonARLOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765425;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=li+BWCre99fdugIbPbygYgXQtXC6y4sccfGjkBTaSa4=;
	b=OBrJOqdPUNCCcUtC7l5ZkCAyFtRMp2sKrzZySc48UNyVhX/753bw/62YOnkT3vUI8lCk
	 oRA9AhbTEM/1VPlWiWq3YgCoq3kOJlu0fRtEd61UIkwxeZluY61XCNcJlwKzmTbyjX87k
	 5PDyxj0qXKbLILkHVtT9ujw59wtcYMFWem9vXjBUnWR2hLknQD6acN7KpIXh2nuO2Hk2F
	 W4k95t6Qflleazy7TF3PLOK1YPwqkiq0kTnV1ZLYE4Ezpv42wfwJDH+7IjF4J500CJ32y
	 pbUm+EBjwlvx+ho4OCo2vhiYGc2K8tDgqbMXt9gVDlvpeEoZ+xqEliNsFvl2xCxaYYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G9tb4Qs8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B54D606A33B
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B54D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G9tb4Qs8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796765425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=li+BWCre99fdugIbPbygYgXQtXC6y4sccfGjkBTaSa4=;
	b=G9tb4Qs8zMRWapkkcm4EQHDl2AkXvmkAiP6+DxOWAS17hRzHsb9seV7d5CLY2ZAjz6b5wl
	2DF3KXkMCKkxo+EuwEWIJoG3rv2CGGm2u823vrKnQucaWuxKR3atIwFJTIKvdWtqxqcSFe
	q891CEXqLCFW5BcTeAxcxReDr+1CDMw=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-680-fKvFX6m5ONS5Fm-nHixYjw-1; Tue,
 8 Dec 2026 21:30:18 +0000
X-MC-Unique: fKvFX6m5ONS5Fm-nHixYjw-1
X-Mimecast-MFC-AGG-ID: fKvFX6m5ONS5Fm-nHixYjw_1796765416
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4E62C188EEC7;
	Tue,  8 Dec 2026 21:30:16 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 2BFD62F8;
	Tue,  8 Dec 2026 21:30:12 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	mhiramat@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register access
Date: Tue,  8 Dec 2026 13:29:57 -0800
Message-ID: <20261208213000.2441599-3-deparker@redhat.com>
In-Reply-To: <20261208213000.2441599-1-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: ELN9vEEKiqhcT0t68mufWzDx-8ujEMoIpsGfZ_Fcotc_1796765416
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

On x86-64, register numbers 0-15 select XMM0-XMM15. Copy the low 8 or
16 bytes even if the task uses AVX or AVX-512. The upper YMM/ZMM bits
are not returned. Return -EINVAL for register numbers outside 0-15 or
any other length, including 32 and 64 bytes.

Read from the task's fpstate. Save live registers first, without setting
TIF_NEED_FPU_LOAD. Sampling should not force a restore on return to
user space. Return zeroes for an SSE component in XSAVE init state.

Check for an active fpregs_lock() section before taking the lock. On
KVM guest exit the fpstate pointer can already refer to the task while
the hardware still holds guest registers. Checking ownership under the
lock alone would miss that case. Once locked, reject kernel FPU use
and guest fpstate before copying the register.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 arch/x86/Kconfig           |  1 +
 arch/x86/kernel/fpu/core.c | 74 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 75 insertions(+)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 23889c2..765fb0f 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -303,6 +303,7 @@ config X86
 	select HAVE_UNSTABLE_SCHED_CLOCK
 	select HAVE_UNWIND_USER_FP		if X86_64
 	select HAVE_USER_RETURN_NOTIFIER
+	select HAVE_USER_SIMD_REG_ACCESS	if X86_64
 	select VDSO_GETRANDOM			if X86_64
 	select HOTPLUG_PARALLEL			if SMP && X86_64
 	select HOTPLUG_SMT			if SMP
diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 80a7f41..07062cf 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -20,6 +20,7 @@
 #include <linux/hardirq.h>
 #include <linux/kvm_types.h>
 #include <linux/pkeys.h>
+#include <linux/simd_regs.h>
 #include <linux/vmalloc.h>
 
 #include "context.h"
@@ -492,6 +493,79 @@ int fpu_copy_uabi_to_guest_fpstate(struct fpu_guest *gfpu, const void *buf,
 EXPORT_SYMBOL_FOR_KVM(fpu_copy_uabi_to_guest_fpstate);
 #endif /* CONFIG_KVM */
 
+#ifdef CONFIG_HAVE_USER_SIMD_REG_ACCESS
+/*
+ * fpregs_lock() disables bottom halves, or preemption on RT. Check the
+ * corresponding nesting count before taking it. An unrelated critical
+ * section can set the same count. In that case we drop a sample.
+ */
+static bool fpregs_lock_active(void)
+{
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		return preempt_count() & PREEMPT_MASK;
+	return softirq_count();
+}
+
+/*
+ * Read 8 or 16 bytes of one of the current task's user XMM registers.
+ *
+ * Save live user registers to fpstate as fpu_sync_fpstate() does, without
+ * changing TIF_NEED_FPU_LOAD or forcing a restore on return to user space.
+ *
+ * A kprobe can run in the middle of an FPU state change. For example, on
+ * guest exit fpu_swap_kvm_fpstate() switches the fpstate pointer back to
+ * the task before restoring its registers. Reject nested fpregs_lock()
+ * sections before taking a snapshot. Under the lock, kernel_fpu_allowed
+ * and is_guest tell us whether the kernel or a guest owns the registers.
+ */
+int arch_read_user_simd_reg(u32 regno, void *dst, u32 len)
+{
+	struct fpstate *fps;
+	struct fpu *fpu;
+	void *xmm;
+	int ret = len;
+
+	if (regno >= 16 || (len != 8 && len != 16))
+		return -EINVAL;
+
+	if (current->flags & (PF_KTHREAD | PF_USER_WORKER))
+		return -EAGAIN;
+
+	if (fpregs_lock_active())
+		return -EAGAIN;
+
+	fpu = x86_task_fpu(current);
+
+	fpregs_lock();
+
+	fps = fpu->fpstate;
+	if (!this_cpu_read(kernel_fpu_allowed) || fps->is_guest) {
+		ret = -EAGAIN;
+		goto out_unlock;
+	}
+
+	if (!test_thread_flag(TIF_NEED_FPU_LOAD))
+		save_fpregs_to_fpstate(fpu);
+
+	if (use_xsave()) {
+		/* An absent init-state SSE component represents all zeroes. */
+		xmm = get_xsave_addr(&fps->regs.xsave, XFEATURE_SSE);
+		if (!xmm) {
+			memset(dst, 0, len);
+			goto out_unlock;
+		}
+	} else {
+		xmm = &fps->regs.fxsave.xmm_space[0];
+	}
+
+	memcpy(dst, xmm + regno * 16, len);
+
+out_unlock:
+	fpregs_unlock();
+	return ret;
+}
+#endif /* CONFIG_HAVE_USER_SIMD_REG_ACCESS */
+
 void kernel_fpu_begin_mask(unsigned int kfpu_mask)
 {
 	if (!irqs_disabled())
-- 
2.56.1

