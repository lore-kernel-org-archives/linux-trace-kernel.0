Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960681;
	b=J8iwh7x4WGgkZuvMEv5EFexp5ytVP8rWYLMISXmm6oK+KAHHFC9FfUUsfP8KT5KMDSkW
	 V/D0/AmfK2N0Xw1BkwqIGrTEOimK0rlWFdZm2oL4cuRBZ3/C/pncfC8YiFLhsoufZid9C
	 9dc53gs0OzlzNLJ+fSY/lowI8505PRy5YhA33+Z1mQsS1Tsg3Zp9pjEH+OQovOQb/zDZv
	 tFH63Ap2ghSpciLH2H3m0x2ALWdtEK/QepeRX9nw3753NA1WizOmjHJfzBDTu2bqwXPXN
	 hLuVcnCqamZYZGfV5pirIQmnxihA1226WvR++PHQni5U8IiiMyQ3GIOjPNVWNWZjQ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
	b=oZvOEwsKtP0VmTTEU2UBiTEjpfwVqpfQAkeTC4sf0SmglKEVzAq1btnC/v0JEC1ydDYb
	 kaWIs/DcMtufxqkhgR9AfX4HrCqN+N1M9sj/dHc1cKKELybJiJty4GHA/bRKdNzJABXhP
	 Fyj5JEuyJskFBq/i8rBqni29E8YQfeaYTn+mYsHK3uAypd4apzGDo3ZWvsBuRyQdqKBN1
	 2r85XGyRJtsAaAdVA9nb7H/DQfFHbw/6WIOFJl03EiFZ6UGdVf//Wqc1v7bD/4DBXgoRU
	 Jljh/w1Vd6d8vHzO78qRoReCL+NEMWQQYvU0z3O21PnPfsIREwMzMtp5r+KQjuSL4uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632F6606A339
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632F6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso657931f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960679; x=1798565479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=UAYJ8CpdRU1Vs5lyOvzO+R/gniD39STf6T9uP2+xKi3pArRVeLhTRCNONu2XQ+59Gr
         BW2T0yCvKE5Cw/6TCgILKDWe0sEX31KQ61Q1GtVL16i+ATv3BvxDMat3sSTWZnh2BiBY
         gehn4PXzlzWc4A0ODbP2YQX7Li9w+t7ia3m+s6yIxL64oaC0wC0u5BaXkmTQXaAXZzOm
         iFgsLwZjVR3dZ0eQ/FCexIu/RWGZz3q7AQET5ZKdoJo6a86FgwmFUCnJiq3WRLCvfLOP
         ZNu74jpfsHJGhHLvbOPm/bRdk39rs286bCmsmxC4uihKiOh6YVMKI4jtQcj4fBInrh6K
         DXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960679; x=1798565479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=n/YfqpXB097Tr4Mfm1KsBBWhiN2yir44mKjDW7tESUMSf/JOzEd+VLZWuouFK+6cHE
         TkUBaaZ6MH3vfGr87uw5aLPEH948qKUsDK1aOgxa1wokn6RCfDw2v4OSHtX99CE2tccF
         fM5wG8IT4Li4WOqOruysarT5XqUx25v1CEbpIYg6pnDA9zUuYKUYYfq6p2rxOlDJBKw3
         +FYO8efIWPNkrpYjorp110927uRT9KyXLQl3FNmAKM4YJW2BryA22g6xs8YqcQAFabLX
         8t0ay2eGfznrGLVaGcMfesdt29TB9R+7gDmzPdlstzZR20mDBQ0Jaid1dd2asYMrCug7
         ROQg==
X-Forwarded-Encrypted: i=1; AL+hErFp9BdwfHnQVFTJOFPHxH6QibYcnttHi/8OzZnfoOe9auVNO3CihLe94Z7Ux9RSuOlLlb+ZlmAVtD9v4+AXuQiYSEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uExRePO+rud8xnDZTogtWHeTOhPNsA4M06QkMKa8LcdCL5+eJ4J
	xUWMcG7MbiNfn4emzRfwLNqJeCPBRoBDw5fLE/VnGWJZOBuNihYb2RyN
X-Gm-Gg: AZFdTZc3J8lQHRLr57Ytfhnd25dIMs6X9iXfPeMW22rVUMRH7CbC2e6qpnEFwgN/Xv/
	HNTFu1DTHAsKfRdanTA+zePTZYnTd3x2qnzgCvX1wfGy0W6ZH+89Eo7095Km6epAeKlQXtTEXFO
	tg2/Qux4vZOEK2l26Uh5yElfry4mpTEbM+u0x2yMONk7MbgqMxYOVIm1HGhID9v5d6pTETCtJP3
	aNRqyuFc5Vr+cPuhvF5jiTEPFIfbK7jRp9K6CfE9ySC0HT3QhU1UZ1SRho6vgutPH55ipOWE8qd
	es0NzasW/kHVpOPCyDYug+Os959kBf/dkVH0NftrBKMmvQNRhohU8VRitoTpVznZNoFb9SQ5aU6
	ch7GOFfCpQyrmpu0s1hLSdS1iYh40FNbhF3VEZOSD9p3CMQv6+InmWvuN6q06iTvZeSJ7s0n4mS
	1+cZcvD3Nj9JU4Pc/IgWMxxhHrfeDXPj6cxwOaRR62b+p7bRdIUALgFfiPuIARN10Y1ngDmdr0X
	ngPxRRQhXJOkRisZZYrVkon9B3jCJkuvQFB4zo5yy0SSuXjfSy5ezDLpauENt0EHY2cFjmOJCjJ
	KGcJV1H6zotkkZggR1ooa4B/cDRGUGePRDdEF1ASQoi5Vu/7QGGF61bOZK+bTZ6J9juFe3YIjul
	MzxNe2TtFMwMPluEOIllmqp4wFUt3jUje+8YbDx8tXtEmHsjbzpIymY3xiQ==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr52940205e9.16.1797960678720;
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
Date: Tue, 22 Dec 2026 19:30:18 +0200
Message-ID: <20261222173018.679096-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173018.679096-1-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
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

fail_function is a kprobe with a post_handler, so it is an IPMODIFY
ftrace_ops even when it injects nothing. With a fexit program on the same
function the trampoline has to reach regs->ip itself
(BPF_TRAMP_F_ORIG_STACK). Test the two addresses it can find there,
neither of which has an ENDBR:

 - resume: nothing is injected, so the function continues right after its
   __fentry__ call;
 - redirect: an error is injected, so the call goes to just_return_func.

Without the previous patch, on an IBT kernel (IBT-capable CPU,
CONFIG_X86_KERNEL_IBT=y) each subtest takes a #CP: by default the kernel
BUGs, with ibt=warn the test passes but the kernel warns. Elsewhere it
still exercises the ORIG_STACK return sequence.

The injected value is not checked: it does not survive the trampoline,
before or after the previous patch, which is a separate issue. What the
caller gets instead is arbitrary, so use a system call, whose return
value only goes back to user space. The error is injected through
fail-nth, which affects only the calling task. The test is serial because
fail_function is global and other tests attach to nanosleep. It is
limited to x86, the only architecture it was run on.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..84601cf4b51a
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (write_sysctl(FAIL_FUNC_INJECT, SYS_NANOSLEEP_KPROBE_NAME))
+		goto out;
+	if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
+		goto disarm;
+
+	/* EFAULT, unless the call is redirected */
+	errno = 0;
+	syscall(__NR_nanosleep, NULL, NULL);
+	if (inject)
+		ASSERT_NEQ(errno, EFAULT, "redirected");
+	else
+		ASSERT_EQ(errno, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+disarm:
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("resume"))
+		test_fail_function(false);
+	if (test__start_subtest("redirect"))
+		test_fail_function(true);
+}
-- 
2.53.0

