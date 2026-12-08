Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765430;
	b=0rEnqPAtbs6B8XwxlmU6J92Uhg06q0YKsN3qwUMeAq75NPTAB7OC+R7gjwEcIP3Uk96B
	 /X6vb3VDXjFWNQEFCIsa1YysaEUDZm6boYmtyNtfbQW5cQtar5oxHugugs9KR96sJ9d79
	 fXyECKBUXUkMgP5w6diqhe9XQZDK14DpPfZbkV7lGoRctxznws8djntxJ7zx2yeCM2yoB
	 QrY01dSFIyE2nU9uYDp7CMOAV5+5wFWwiMDFIlS/2IK02G+xcCLOEgoMoCDWz76g0jK5c
	 L4p+hdYtMtnIxHVHcFhEUD68vRBI2fmOVJTfJ3beHs3gN5GVbBAlt2ZOOqxYu45nqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765430;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=f7EYoxbCZ2BbqjjwhxsAMHTfmdUWRk2VC2NKID4xDdM=;
	b=CUjQsnc+OEWRYhxszo3IlxgG9TWp54DHDC4Hs0jPH77slVlPHfIy/cCF92dBLUkkPW2s
	 ps927onRv4NZ56lphWecX+sOPksxgWQuIMW3yYlNC21zeK7GwX1EprxHEXqG/zGqWMVQ+
	 FIJ7bpp2clb1rfd176+dxNvBf7K/tDj06AGDDZuYtgUpIQvfASpvxeH35VJj+2w4gJGX3
	 SEgNRnv6oKsFcI81ozc+4AEBTkBr+CWHQfg87yNCopGKCQaemgFujD777RI6aHg4xmhy7
	 bQQABd+dat2834qB4wDXWnBkDE21PO4JLOSC7KHOstC2kmj+S8bCPM1VTIkIQnbEXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="YUQfo/3f";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD5E606A682
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD5E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YUQfo/3f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796765429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f7EYoxbCZ2BbqjjwhxsAMHTfmdUWRk2VC2NKID4xDdM=;
	b=YUQfo/3frF/xK6p+ifl6ghnl5qHBxvlMwX96T8Yz9wiDwJpAzNjSSNv6T00ln0WGeq/LhN
	R/Eqj4j6WjsyVMF3+WnxtR7tnXdu+x98BldsITtM84GSuj3U3AEk4tqoNvt5dqvD6serzM
	F45o1hsgu/MJ4GPQSYshGhHINEQ92co=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-581-lgPtEE6POOiDQfuPpyYw1w-1; Tue,
 8 Dec 2026 21:30:24 +0000
X-MC-Unique: lgPtEE6POOiDQfuPpyYw1w-1
X-Mimecast-MFC-AGG-ID: lgPtEE6POOiDQfuPpyYw1w_1796765422
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CC2341800549;
	Tue,  8 Dec 2026 21:30:20 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9EFA72F8;
	Tue,  8 Dec 2026 21:30:16 +0000 (UTC)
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
Subject: [RFC PATCH bpf-next 3/5] bpf: Add kfunc to read current user SIMD registers
Date: Tue,  8 Dec 2026 13:29:58 -0800
Message-ID: <20261208213000.2441599-4-deparker@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 7LX11WPSqgyfr3QkzvhRSHjV8GaT1_D8Qcc56sEojO4_1796765422
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

A floating-point parameter passed in a register may never reach the
stack. Add bpf_get_user_simd_reg() so a uprobe can read it. Use dst__sz
to bound the write and select the register width.

Legacy perf-event uprobes and kprobes both load as KPROBE programs.
Record the BPF frame while dispatching a uprobe program. Check that the
current frame matches before reading the register. A kernel probe on the
same task can have uprobe task state, but it runs in a different frame.
The same check covers multi and session uprobes without casting between
run-context layouts. Keep the task and interrupt checks and KF_PERFMON.

Keep register numbering and FPU handling in architecture code, as
requested in the earlier discussions below. Document the x86 widths
and the weak kfunc declaration for use on older kernels.

Link: https://lore.kernel.org/bpf/20220512074321.2090073-1-davemarchevsky@fb.com/
Link: https://lore.kernel.org/bpf/CAO658oXvAN12PFQhAQR2UXs78K-1vF3tAefd6-ToEzzQucNM=Q@mail.gmail.com/
Signed-off-by: Derek Parker <deparker@redhat.com>
---
 Documentation/bpf/kfuncs.rst | 39 ++++++++++++++++++++
 include/linux/bpf.h          |  2 ++
 include/linux/uprobes.h      |  3 ++
 kernel/trace/bpf_trace.c     | 69 +++++++++++++++++++++++++++++++++++-
 kernel/trace/trace_uprobe.c  |  2 +-
 5 files changed, 113 insertions(+), 2 deletions(-)

diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
index ab29552..7200190 100644
--- a/Documentation/bpf/kfuncs.rst
+++ b/Documentation/bpf/kfuncs.rst
@@ -995,3 +995,42 @@ mapping performed by these kfuncs.
 
 .. kernel-doc:: kernel/bpf/helpers.c
    :identifiers: bpf_copy_to_user bpf_user_anon_mmap bpf_user_munmap
+
+5. Tracing kfuncs
+=================
+
+5.1 Current user SIMD register kfuncs
+-------------------------------------
+
+A uprobe sees the general-purpose registers in ``struct pt_regs``. To read a
+floating-point parameter or return value that was passed in a SIMD register,
+use ``bpf_get_user_simd_reg()``:
+
+.. kernel-doc:: kernel/trace/bpf_trace.c
+   :identifiers: bpf_get_user_simd_reg
+
+On x86-64, register numbers 0 through 15 select XMM0 through XMM15.
+An 8- or 16-byte read returns the low bytes of the selected register,
+even for AVX or AVX-512 code. There is no vector-length query.
+
+The kfunc requires ``CAP_PERFMON``. It accepts legacy perf-event uprobes,
+uprobe multi and session attachments, including return probes. Kernel
+probes get ``-EAGAIN``. Drop the sample on ``-EAGAIN``.
+To load on kernels without this kfunc, declare it weak and guard the call
+with ``bpf_ksym_exists()``.
+
+.. code-block:: c
+
+	extern int bpf_get_user_simd_reg(void *dst, u32 dst__sz, u32 regno) __weak __ksym;
+
+	SEC("uprobe")
+	int BPF_UPROBE(read_xmm0)
+	{
+		u64 xmm0;
+
+		if (bpf_ksym_exists(bpf_get_user_simd_reg) &&
+		    bpf_get_user_simd_reg(&xmm0, sizeof(xmm0), 0) == sizeof(xmm0))
+			bpf_printk("xmm0 = %llx", xmm0);
+
+		return 0;
+	}
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 0e21ecb..8d10074 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2951,6 +2951,8 @@ static __always_inline void bpf_prog_exit_run_ctx(struct bpf_prog *prog,
 
 typedef u32 (*bpf_prog_run_fn)(const struct bpf_prog *prog, const void *ctx);
 
+u32 bpf_prog_run_uprobe(const struct bpf_prog *prog, const void *ctx);
+
 static __always_inline u32
 bpf_prog_run_array(const struct bpf_prog_array *array,
 		   const void *ctx, bpf_prog_run_fn run_prog)
diff --git a/include/linux/uprobes.h b/include/linux/uprobes.h
index 43b250b..6364fce 100644
--- a/include/linux/uprobes.h
+++ b/include/linux/uprobes.h
@@ -124,6 +124,9 @@ struct hprobe {
  * uprobe_task: Metadata of a task while it singlesteps.
  */
 struct uprobe_task {
+#ifdef CONFIG_BPF_EVENTS
+	struct bpf_run_ctx *bpf_run_ctx;
+#endif
 	enum uprobe_task_state		state;
 
 	unsigned int			depth;
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c37..e50d104 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -24,6 +24,7 @@
 #include <linux/key.h>
 #include <linux/namei.h>
 #include <linux/file.h>
+#include <linux/simd_regs.h>
 
 #include <net/bpf_sk_storage.h>
 
@@ -2975,6 +2976,26 @@ static u64 bpf_kprobe_multi_entry_ip(struct bpf_run_ctx *ctx)
 #endif
 
 #ifdef CONFIG_UPROBES
+/* Match the active BPF frame, not just the presence of uprobe task state. */
+static bool bpf_running_uprobe(void)
+{
+	struct bpf_run_ctx *ctx = READ_ONCE(current->bpf_ctx);
+
+	return ctx && current->utask && READ_ONCE(current->utask->bpf_run_ctx) == ctx;
+}
+
+u32 bpf_prog_run_uprobe(const struct bpf_prog *prog, const void *ctx)
+{
+	struct uprobe_task *utask = current->utask;
+	struct bpf_run_ctx *saved = READ_ONCE(utask->bpf_run_ctx);
+	u32 ret;
+
+	WRITE_ONCE(utask->bpf_run_ctx, current->bpf_ctx);
+	ret = bpf_prog_run(prog, ctx);
+	WRITE_ONCE(utask->bpf_run_ctx, saved);
+	return ret;
+}
+
 struct bpf_uprobe_multi_link;
 
 struct bpf_uprobe {
@@ -3179,7 +3200,7 @@ static int uprobe_prog_run(struct bpf_uprobe *uprobe,
 	migrate_disable();
 
 	old_run_ctx = bpf_set_run_ctx(&run_ctx.session_ctx.run_ctx);
-	err = bpf_prog_run(link->link.prog, regs);
+	err = bpf_prog_run_uprobe(link->link.prog, regs);
 	bpf_reset_run_ctx(old_run_ctx);
 
 	migrate_enable();
@@ -3427,6 +3448,11 @@ int bpf_uprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 	return err;
 }
 #else /* !CONFIG_UPROBES */
+static bool bpf_running_uprobe(void)
+{
+	return false;
+}
+
 int bpf_uprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog)
 {
 	return -EOPNOTSUPP;
@@ -3459,6 +3485,37 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)
 	return session_ctx->data;
 }
 
+/**
+ * bpf_get_user_simd_reg - Read a user-space SIMD register of the current task
+ * @dst__uninit: destination buffer; its previous contents are not read
+ * @dst__sz: size of @dst__uninit, which also selects the width read;
+ *           supported widths and their byte representation are
+ *           architecture-defined
+ * @regno: architecture-defined SIMD register number; on x86-64, 0-15
+ *         selects XMM0-XMM15
+ *
+ * At uprobe entry, read a floating-point parameter. At return, read the
+ * return value. A kernel probe cannot read user registers with this kfunc.
+ *
+ * Call from task context with interrupts enabled. The architecture also
+ * checks that the user register state is safe to read.
+ *
+ * Return: @dst__sz on success, -EINVAL when the architecture rejects
+ * @regno or @dst__sz, -EAGAIN if user state cannot be read on this
+ * call, or -EOPNOTSUPP when the architecture has no implementation.
+ */
+__bpf_kfunc int bpf_get_user_simd_reg(void *dst__uninit, u32 dst__sz, u32 regno)
+{
+	if (!in_task() || irqs_disabled() || !bpf_running_uprobe())
+		return -EAGAIN;
+
+	/* Only user tasks have user SIMD state; the architecture checks too. */
+	if (!is_user_task(current))
+		return -EAGAIN;
+
+	return arch_read_user_simd_reg(regno, dst__uninit, dst__sz);
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(session_kfunc_set_ids)
@@ -3483,12 +3540,22 @@ static const struct btf_kfunc_id_set bpf_session_kfunc_set = {
 	.filter = bpf_session_filter,
 };
 
+BTF_KFUNCS_START(user_simd_kfunc_set_ids)
+BTF_ID_FLAGS(func, bpf_get_user_simd_reg, KF_PERFMON)
+BTF_KFUNCS_END(user_simd_kfunc_set_ids)
+
+static const struct btf_kfunc_id_set bpf_user_simd_kfunc_set = {
+	.owner = THIS_MODULE,
+	.set = &user_simd_kfunc_set_ids,
+};
+
 static int __init bpf_trace_kfuncs_init(void)
 {
 	int err = 0;
 
 	err = err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_KPROBE, &bpf_session_kfunc_set);
 	err = err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_TRACING, &bpf_session_kfunc_set);
+	err = err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_KPROBE, &bpf_user_simd_kfunc_set);
 
 	return err;
 }
diff --git a/kernel/trace/trace_uprobe.c b/kernel/trace/trace_uprobe.c
index fb79915..ecf2754 100644
--- a/kernel/trace/trace_uprobe.c
+++ b/kernel/trace/trace_uprobe.c
@@ -1427,7 +1427,7 @@ static void __uprobe_perf_func(struct trace_uprobe *tu,
 
 		rcu_read_lock_trace();
 		array = rcu_dereference_check(call->prog_array, rcu_read_lock_trace_held());
-		ret = bpf_prog_run_array_uprobe(array, regs, bpf_prog_run);
+		ret = bpf_prog_run_array_uprobe(array, regs, bpf_prog_run_uprobe);
 		rcu_read_unlock_trace();
 		if (!ret)
 			return;
-- 
2.56.1

