Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765434;
	b=Mr+rgmx7a5OfcsFXJcPjMFTxy03QgrVKK5e0PJ6kXvROoOXAnxEYDLRZTYwTOuWaBxAI
	 mcyqztrWjAJqQ5VrNaqPKeOTr0+VxpjirzVDYrVLCgl4SG/krWX3I+Zq009oNg/NKw/D4
	 6SP0JFc2YP1CBiMnfoysDwD+18WcPKyjPcEVR4uHCNtjhtaptyCgOSkF6nIL/d/qYpfdp
	 5Fb1812VRF2x9Q+SKICEk0nu3vtmHijlDJC2Q8SEcGrG5fB9NZVlVglAW2O/6++UQ4a+d
	 BTKBeCG0FxlzPGC3tOfAiUx6dmnDiUPDuLHXpZhdJTgdVywebsEzz+UHlO/SBNbYy0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765434;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=Ksmz5phRNhHSKNcAMn6SJ6hCBdN9UcNFv+OO1OjarA0=;
	b=NYCIGvlIh7UznTVmgQw5z+koxKyqRjoiinNaDoJXATQsE0oyWhrrAXmv/zglV4S8l5Q4
	 ui2YKy01ySEGHpLYw+wA58C6LtDR0znEOljZpdq6/WCzOv7x4YKcjmB25BSusuIz74x6Y
	 fC44UakoiXnIsLq93lne4qAp3fCtya+qvyujlGavzzllB5K1IE4jqHfJgv5EeO1oLTYJu
	 qI8VzcPNz6/tcrCUj25ZG78Q+XZ52Uz+TidfnwOBbbWXy1+m+8XTtphN6AUWLq/q4THsW
	 GkPGf8B2PsLS64OV1tZ0SQaWP7gHdcyK8jKxHbMWLFVYvDX5CEG4oGUiD8sxh8YZz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QxP53lHm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E166606A69F
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E166606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QxP53lHm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796765434;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ksmz5phRNhHSKNcAMn6SJ6hCBdN9UcNFv+OO1OjarA0=;
	b=QxP53lHm1IrtCSnwkpiTS83Ukvgurmzu+227g8fMjBlFPPxiDtMmG/cEFceOyXsGg/MnmX
	mn3RBnpit8xxLYpkPi/N6L6xdCGzvozTmnGEGIl+wVSCAh7BM4qRebT4Ug75m3FnvlodGF
	jFQAASdcqW80097j6WUwXbVU2WccbCY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-493-zAfHgOAoMxq8Ovvm2rK22Q-1; Tue,
 8 Dec 2026 21:30:28 +0000
X-MC-Unique: zAfHgOAoMxq8Ovvm2rK22Q-1
X-Mimecast-MFC-AGG-ID: zAfHgOAoMxq8Ovvm2rK22Q_1796765425
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F1781188CD9A;
	Tue,  8 Dec 2026 21:30:24 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 2AED47D8;
	Tue,  8 Dec 2026 21:30:20 +0000 (UTC)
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
Subject: [RFC PATCH bpf-next 4/5] selftests/bpf: Test current user SIMD register access
Date: Tue,  8 Dec 2026 13:29:59 -0800
Message-ID: <20261208213000.2441599-5-deparker@redhat.com>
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
X-Mimecast-MFC-PROC-ID: eYLJ5PKF9lmb-V7UGDBvrDR1E4aJcJTq9dx3BSaD9IE_1796765425
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Check all eight SysV floating-point argument registers at uprobe entry
and XMM0 at return. A scalar parameter leaves the upper half of XMM
undefined, so load a known 128-bit value into XMM15 for the full-width
read. Check that a bad width and an out-of-range register give -EINVAL.

Test destination bounds separately in the verifier. Accept an uninitialized
buffer or a read into a larger buffer. Reject writes past the stack or a
map value, and reject calls from a tc program.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 .../bpf/prog_tests/uprobe_user_simd.c         | 105 ++++++++++++++++++
 .../selftests/bpf/prog_tests/verifier.c       |   2 +
 .../selftests/bpf/progs/uprobe_user_simd.c    |  53 +++++++++
 .../selftests/bpf/progs/verifier_user_simd.c  |  90 +++++++++++++++
 4 files changed, 250 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_user_simd.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_user_simd.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_user_simd.c

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_user_simd.c b/tools/testing/selftests/bpf/prog_tests/uprobe_user_simd.c
new file mode 100644
index 0000000..9d7b8ad
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_user_simd.c
@@ -0,0 +1,105 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <errno.h>
+#include <test_progs.h>
+#include "uprobe_user_simd.skel.h"
+
+#ifdef __x86_64__
+/* All eight floating-point argument registers, XMM0-XMM7. */
+static noinline double trigger_fp8(double a, double b, double c, double d,
+				   double e, double f, double g, double h)
+{
+	asm volatile ("");
+	return a + b + c + d + e + f + g + h;
+}
+
+void trigger_xmm15(void);
+void trigger_xmm15_probe(void);
+
+/*
+ * Load a known 128-bit pattern into XMM15, the highest register the x86-64
+ * implementation exposes, and provide a probe point where it is live.
+ */
+asm(".pushsection .rodata\n"
+	".balign 16\n"
+	".Lxmm15_pattern:\n"
+	".quad 0x0123456789abcdef, 0xfedcba9876543210\n"
+	".popsection\n"
+	".pushsection .text\n"
+	".globl trigger_xmm15\n"
+	".hidden trigger_xmm15\n"
+	".type trigger_xmm15,@function\n"
+	"trigger_xmm15:\n"
+	"movdqu .Lxmm15_pattern(%rip), %xmm15\n"
+	".globl trigger_xmm15_probe\n"
+	".hidden trigger_xmm15_probe\n"
+	".type trigger_xmm15_probe,@function\n"
+	"trigger_xmm15_probe:\n"
+	"ret\n"
+	".size trigger_xmm15_probe, .-trigger_xmm15_probe\n"
+	".size trigger_xmm15, .-trigger_xmm15\n"
+	".popsection\n");
+
+static __u64 as_u64(double d)
+{
+	union { double d; __u64 u; } v = { .d = d };
+
+	return v.u;
+}
+#endif
+
+void test_uprobe_user_simd(void)
+{
+#ifdef __x86_64__
+	static const double in[] = { 1, 2, 4, 8, 16, 32, 64, 128 };
+	struct uprobe_user_simd *skel;
+	ssize_t off;
+	double sum;
+	int i;
+
+	skel = uprobe_user_simd__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	off = get_uprobe_offset(&trigger_fp8);
+	if (!ASSERT_GE(off, 0, "offset"))
+		goto cleanup;
+	skel->links.handle_entry8 = bpf_program__attach_uprobe(skel->progs.handle_entry8,
+				false, getpid(), "/proc/self/exe", off);
+	if (!ASSERT_OK_PTR(skel->links.handle_entry8, "attach_entry"))
+		goto cleanup;
+	skel->links.handle_ret = bpf_program__attach_uprobe(skel->progs.handle_ret,
+				true, getpid(), "/proc/self/exe", off);
+	if (!ASSERT_OK_PTR(skel->links.handle_ret, "attach_ret"))
+		goto cleanup;
+
+	sum = trigger_fp8(in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7]);
+	ASSERT_EQ(as_u64(sum), as_u64(255.0), "sum");
+	ASSERT_EQ(skel->bss->ret_rc, 8, "ret_rc");
+	ASSERT_EQ(skel->bss->ret0, as_u64(sum), "return_value");
+	for (i = 0; i < ARRAY_SIZE(in); i++) {
+		char name[32];
+
+		snprintf(name, sizeof(name), "xmm%d", i);
+		ASSERT_EQ(skel->bss->args8[i], as_u64(in[i]), name);
+	}
+	ASSERT_EQ(skel->bss->bad_size_rc, -EINVAL, "bad_size");
+	ASSERT_EQ(skel->bss->bad_regno_rc, -EINVAL, "bad_regno");
+
+	off = get_uprobe_offset(&trigger_xmm15_probe);
+	if (!ASSERT_GE(off, 0, "xmm15_offset"))
+		goto cleanup;
+	skel->links.handle_xmm15 = bpf_program__attach_uprobe(skel->progs.handle_xmm15,
+				false, getpid(), "/proc/self/exe", off);
+	if (!ASSERT_OK_PTR(skel->links.handle_xmm15, "attach_xmm15"))
+		goto cleanup;
+	trigger_xmm15();
+	ASSERT_EQ(skel->bss->xmm15_rc, 16, "xmm15_rc");
+	ASSERT_EQ(skel->bss->xmm15[0], 0x0123456789abcdefULL, "xmm15_low");
+	ASSERT_EQ(skel->bss->xmm15[1], 0xfedcba9876543210ULL, "xmm15_high");
+
+cleanup:
+	uprobe_user_simd__destroy(skel);
+#else
+	test__skip();
+#endif
+}
diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index 816ab3c..9125c58 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -156,6 +156,7 @@
 #include "verifier_unwind.skel.h"
 #include "verifier_unpriv_perf.skel.h"
 #include "verifier_uprobe_write_ctx.skel.h"
+#include "verifier_user_simd.skel.h"
 #include "verifier_value_adj_spill.skel.h"
 #include "verifier_value.skel.h"
 #include "verifier_value_illegal_alu.skel.h"
@@ -384,6 +385,7 @@ void test_verifier_unpriv(void)               { RUN(verifier_unpriv); }
 void test_verifier_unwind(void)               { RUN(verifier_unwind); }
 void test_verifier_unpriv_perf(void)          { RUN(verifier_unpriv_perf); }
 void test_verifier_uprobe_write_ctx(void)     { RUN(verifier_uprobe_write_ctx); }
+void test_verifier_user_simd(void)            { RUN(verifier_user_simd); }
 void test_verifier_value_adj_spill(void)      { RUN(verifier_value_adj_spill); }
 void test_verifier_value(void)                { RUN(verifier_value); }
 void test_verifier_value_illegal_alu(void)    { RUN(verifier_value_illegal_alu); }
diff --git a/tools/testing/selftests/bpf/progs/uprobe_user_simd.c b/tools/testing/selftests/bpf/progs/uprobe_user_simd.c
new file mode 100644
index 0000000..c1bf2b8
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/uprobe_user_simd.c
@@ -0,0 +1,53 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <errno.h>
+
+char _license[] SEC("license") = "GPL";
+
+/* Allow this object to load on kernels without the kfunc. */
+extern int bpf_get_user_simd_reg(void *dst, __u32 dst__sz, __u32 regno) __weak __ksym;
+
+static __always_inline int get_simd_reg(void *dst, __u32 len, __u32 regno)
+{
+	if (!bpf_ksym_exists(bpf_get_user_simd_reg))
+		return -EOPNOTSUPP;
+	return bpf_get_user_simd_reg(dst, len, regno);
+}
+
+__u64 ret0 = 0;
+int ret_rc = 0;
+
+SEC("uretprobe")
+int BPF_URETPROBE(handle_ret)
+{
+	ret_rc = get_simd_reg(&ret0, sizeof(ret0), 0);
+	return 0;
+}
+
+__u64 args8[8] = {};
+int bad_size_rc;
+int bad_regno_rc;
+__u64 xmm15[2] = {};
+int xmm15_rc = 0;
+
+SEC("uprobe")
+int BPF_UPROBE(handle_entry8)
+{
+	__u64 buf;
+	int i;
+
+	for (i = 0; i < 8; i++)
+		get_simd_reg(&args8[i], sizeof(args8[i]), i);
+	bad_size_rc = get_simd_reg(&buf, 4, 0);
+	bad_regno_rc = get_simd_reg(&buf, sizeof(buf), 16);
+	return 0;
+}
+
+SEC("uprobe")
+int BPF_UPROBE(handle_xmm15)
+{
+	xmm15_rc = get_simd_reg(xmm15, sizeof(xmm15), 15);
+	return 0;
+}
diff --git a/tools/testing/selftests/bpf/progs/verifier_user_simd.c b/tools/testing/selftests/bpf/progs/verifier_user_simd.c
new file mode 100644
index 0000000..d10c664
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_user_simd.c
@@ -0,0 +1,90 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+extern int bpf_get_user_simd_reg(void *dst, __u32 dst__sz, __u32 regno) __ksym;
+
+SEC("uprobe")
+__description("bpf_get_user_simd_reg: 16-byte read into 16-byte buffer")
+__success
+int user_simd_ok16(void *ctx)
+{
+	__u64 v[2] = {};
+
+	bpf_get_user_simd_reg(&v[0], sizeof(v), 0);
+	return 0;
+}
+
+SEC("uprobe")
+__description("bpf_get_user_simd_reg: 8-byte read into the prefix of a 16-byte buffer")
+__success
+int user_simd_prefix(void *ctx)
+{
+	__u64 v[2] = {};
+
+	/* dst__sz names only the part of the buffer that is written */
+	bpf_get_user_simd_reg(&v[0], 8, 0);
+	return 0;
+}
+
+SEC("uprobe")
+__description("bpf_get_user_simd_reg: destination need not be initialized")
+__success
+int user_simd_uninit(void *ctx)
+{
+	__u64 v;
+
+	/* dst is declared __uninit: an output-only buffer */
+	bpf_get_user_simd_reg(&v, sizeof(v), 0);
+	return 0;
+}
+
+SEC("uprobe")
+__description("bpf_get_user_simd_reg: dst__sz past the end of the stack is rejected")
+__failure __msg("R1 and R2 memory, len pair leads to invalid memory access")
+int user_simd_overflow(void *ctx)
+{
+	__u64 v = 0;
+
+	/* claims 16 bytes from the top 8 bytes of the stack frame */
+	bpf_get_user_simd_reg(&v, 16, 0);
+	return 0;
+}
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} map_8b SEC(".maps");
+
+SEC("uprobe")
+__description("bpf_get_user_simd_reg: dst__sz larger than a map value is rejected")
+__failure __msg("invalid access to map value, value_size=8 off=0 size=16")
+int user_simd_map_overflow(void *ctx)
+{
+	__u32 key = 0;
+	__u64 *v;
+
+	v = bpf_map_lookup_elem(&map_8b, &key);
+	if (!v)
+		return 0;
+
+	/* the verifier knows the exact size of a map value */
+	bpf_get_user_simd_reg(v, 16, 0);
+	return 0;
+}
+
+SEC("tc")
+__description("bpf_get_user_simd_reg: not available to non-kprobe program types")
+__failure __msg("calling kernel function bpf_get_user_simd_reg is not allowed")
+int user_simd_wrong_prog_type(void *ctx)
+{
+	__u64 v = 0;
+
+	bpf_get_user_simd_reg(&v, sizeof(v), 0);
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.56.1

