Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645067;
	b=1crhPRIPsQ8/TwIy8BR5WU96HaI2XpfHsR5mJ6FgAQlpIlx6XFcvoFbxPiYqwhnI5JLP
	 nq53RCv0Jkdvq4f7Hw6/gxZDw+/ravCJi8y1+NJgMXfix9udObbRP/pATpv07l5EGXodk
	 pnhaJbqhIkHB4U+p64Qt/qrxPkcGJvYpJKzLCRk/Nm3/Oqmxm/aGEaeELJnBHdX5dEPmx
	 9AxyuTbaF/6XsHqUOEIf0U1HfDrf4ywFkan7Qaw86BfUAWYrwKBNDoAiI4ZJCd+GBZ/J2
	 qTsW4qyjR76FCxlRIkAuROc52oWNYPgYE1aTzrESZW4SSIWt6FEJMBIIjx8YlMa/G9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfBfLKBqyWWPbDpfE8qs0KnMQZ7JI+/Z8atMPheN7OM=;
	b=0KAc7gpUIx8OnP2k1Ns2Rc34v3sIAdlQefOazGMpRFNrLbxZ5NxdQwa2HkrGNaOvzlig
	 3qSmBJCBN3i7CwiAs4NVm+u6JlvjrO3ABbgPYOJ6wZOl5NXtNYNT4b1ab5/m257Lk/6wY
	 vwOP2IsjuSHnDdUj0P8KeJMLo0RbdZdb4z/ZpAeriMlx4oEVmuFEIzUPFD9xYG3BpWigP
	 9eyf3Jq/HUn7c4BJm+qDbX8nrfuPg+D3oHZzSTWQNWYtMDdpWQSiKBBW3JN+VQg1EX4HV
	 FicNuauM2zkAD3624qPQJEyvF5RwugiXxB1ZFhnaBypaDMZ65srdoI5s68ZW/fsDUWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAPlPRSK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3664606A31F;
	Wed, 30 Dec 2026 15:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAPlPRSK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE63B1F000DA;
	Wed, 30 Dec 2026 15:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645066;
	bh=IfBfLKBqyWWPbDpfE8qs0KnMQZ7JI+/Z8atMPheN7OM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kAPlPRSKRbNrJuJMpW1YDqeviL6+rV2IWdEMxVYc4UH4QwdD+FI7QGbaQawqpRkym
	 5tlO3jb6X1E/0eBmrnwVibITO+TL9MQrtRV9FsLqvadamqVDx1GCeMtpPxLfnFrY9e
	 CkGv56teN2s+uOzfwS/M2s5rey88gTjYKh3ZVQYwEbskw6LPeqjdXLJC9CMoR85XCE
	 4UwYe5uqIXpF7Lvq8REZWEht7uOHZoWFOiKxn2Fe5JNbUVtE2e4VHuJxhspjBubtbN
	 bK77p+eGAl702XHitJoCuC4rOZCFhVDlgnL8PAxnNfx0zTPp0GkEIvkmjVxXABqWUm
	 YOBd4zJMTs69g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 26/26] fprobe: Add KUnit tests for duplicate IPs, entry_data_size, and kprobe-shared exit
Date: Thu, 31 Dec 2026 00:37:42 +0900
Message-ID: <20261230150245.82233-27-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261230150245.82233-1-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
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

Extend lib/tests/test_fprobe.c with KUnit test cases covering:

- Deduplication of duplicate IPs passed to register_fprobe_ips().
- Rejection of entry_data_size values exceeding MAX_FPROBE_DATA_SIZE,
  including 64-bit values that previously truncated to a small int,
  without modifying fp.entry_data_size on failure.
- FPROBE_FL_KPROBE_SHARED protection on both entry and exit paths,
  verifying that kprobe_running() skips both entry and exit on entry
  recursion and skips exit on return-time recursion.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 lib/tests/test_fprobe.c | 132 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 132 insertions(+)

diff --git a/lib/tests/test_fprobe.c b/lib/tests/test_fprobe.c
index 108c7aa33cb4..28f9f62f6cfa 100644
--- a/lib/tests/test_fprobe.c
+++ b/lib/tests/test_fprobe.c
@@ -5,6 +5,7 @@
 
 #include <linux/kernel.h>
 #include <linux/fprobe.h>
+#include <linux/kprobes.h>
 #include <linux/random.h>
 #include <kunit/test.h>
 
@@ -18,8 +19,10 @@ static u32 entry_only_count, entry_count, exit_count;
 /* Use indirect calls to avoid inlining the target functions */
 static u32 (*target)(u32 value);
 static u32 (*target2)(u32 value);
+static u32 (*kbusy_target)(u32 value);
 static unsigned long target_ip;
 static unsigned long target2_ip;
+static unsigned long kbusy_target_ip;
 static int entry_return_value;
 
 static noinline u32 fprobe_selftest_target(u32 value)
@@ -32,6 +35,12 @@ static noinline u32 fprobe_selftest_target2(u32 value)
 	return (value / div_factor) + 1;
 }
 
+static noinline u32 fprobe_selftest_kbusy_target(u32 value)
+{
+	kprobe_busy_begin();
+	return value / div_factor;
+}
+
 static notrace int fp_entry_handler(struct fprobe *fp, unsigned long ip,
 				    unsigned long ret_ip,
 				    struct ftrace_regs *fregs, void *data)
@@ -286,6 +295,124 @@ static void test_fprobe_multi(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, 0, unregister_fprobe(&fp2));
 }
 
+static void test_fprobe_duplicate_ips(struct kunit *test)
+{
+	unsigned long ips[] = { target_ip, target_ip };
+	struct fprobe fp = {
+		.entry_handler = fprobe_entry_multi_handler,
+		.exit_handler = fprobe_exit_multi_handler,
+	};
+
+	current_test = test;
+	entry_count = exit_count = 0;
+
+	KUNIT_EXPECT_EQ(test, 0, register_fprobe_ips(&fp, ips, ARRAY_SIZE(ips)));
+	target(rand1);
+	KUNIT_EXPECT_EQ(test, 1, entry_count);
+	KUNIT_EXPECT_EQ(test, 1, exit_count);
+	KUNIT_EXPECT_EQ(test, 0, unregister_fprobe(&fp));
+}
+
+static void test_fprobe_data_size_overflow(struct kunit *test)
+{
+	struct fprobe fp = {
+		.entry_handler = fp_entry_handler,
+		.exit_handler = fp_exit_handler,
+		.entry_data_size = MAX_FPROBE_DATA_SIZE + 1,
+	};
+	int ret;
+
+	current_test = test;
+	ret = register_fprobe_ips(&fp, &target_ip, 1);
+	KUNIT_EXPECT_EQ(test, -E2BIG, ret);
+	if (!ret)
+		unregister_fprobe(&fp);
+	KUNIT_EXPECT_EQ(test, MAX_FPROBE_DATA_SIZE + 1, fp.entry_data_size);
+
+#if BITS_PER_LONG > 32
+	{
+		size_t huge = ((size_t)1 << 32) + sizeof(long);
+
+		fp.entry_data_size = huge;
+		ret = register_fprobe_ips(&fp, &target_ip, 1);
+		KUNIT_EXPECT_EQ(test, -E2BIG, ret);
+		if (!ret)
+			unregister_fprobe(&fp);
+		KUNIT_EXPECT_EQ(test, huge, fp.entry_data_size);
+	}
+#endif
+}
+
+static bool entry_kprobe_running, exit_kprobe_running;
+
+static notrace int kprobe_shared_entry_handler(struct fprobe *fp, unsigned long ip,
+					       unsigned long ret_ip,
+					       struct ftrace_regs *fregs, void *data)
+{
+	entry_kprobe_running = !!kprobe_running();
+	entry_count++;
+	return 0;
+}
+
+static notrace void kprobe_shared_exit_handler(struct fprobe *fp, unsigned long ip,
+					       unsigned long ret_ip,
+					       struct ftrace_regs *fregs, void *data)
+{
+	exit_kprobe_running = !!kprobe_running();
+	exit_count++;
+}
+
+static void test_fprobe_kprobe_shared(struct kunit *test)
+{
+	struct fprobe fp = {
+		.flags = FPROBE_FL_KPROBE_SHARED,
+		.entry_handler = kprobe_shared_entry_handler,
+		.exit_handler = kprobe_shared_exit_handler,
+	};
+
+	if (!IS_ENABLED(CONFIG_KPROBES))
+		kunit_skip(test, "CONFIG_KPROBES is not enabled");
+
+	current_test = test;
+
+	KUNIT_EXPECT_EQ(test, 0, register_fprobe_ips(&fp, &target_ip, 1));
+
+	/* Normal call runs both entry and exit under kprobe_busy. */
+	entry_count = exit_count = 0;
+	entry_kprobe_running = exit_kprobe_running = false;
+	target(rand1);
+	KUNIT_EXPECT_TRUE(test, entry_kprobe_running);
+	KUNIT_EXPECT_TRUE(test, exit_kprobe_running);
+	KUNIT_EXPECT_EQ(test, 1, entry_count);
+	KUNIT_EXPECT_EQ(test, 1, exit_count);
+	KUNIT_EXPECT_EQ(test, 0, fp.nmissed);
+
+	/* Calling while kprobe_running() must skip both entry and exit. */
+	entry_count = exit_count = 0;
+	kprobe_busy_begin();
+	target(rand1);
+	kprobe_busy_end();
+	KUNIT_EXPECT_EQ(test, 0, entry_count);
+	KUNIT_EXPECT_EQ(test, 0, exit_count);
+	KUNIT_EXPECT_EQ(test, 1, fp.nmissed);
+
+	KUNIT_EXPECT_EQ(test, 0, unregister_fprobe(&fp));
+
+	/* If kprobe becomes active before return, exit must be skipped. */
+	KUNIT_EXPECT_EQ(test, 0, register_fprobe_ips(&fp, &kbusy_target_ip, 1));
+	entry_count = exit_count = 0;
+	entry_kprobe_running = exit_kprobe_running = false;
+	kbusy_target(rand1);
+	kprobe_busy_end();
+	KUNIT_EXPECT_TRUE(test, entry_kprobe_running);
+	KUNIT_EXPECT_FALSE(test, exit_kprobe_running);
+	KUNIT_EXPECT_EQ(test, 1, entry_count);
+	KUNIT_EXPECT_EQ(test, 0, exit_count);
+	KUNIT_EXPECT_EQ(test, 1, fp.nmissed);
+
+	KUNIT_EXPECT_EQ(test, 0, unregister_fprobe(&fp));
+}
+
 static unsigned long get_ftrace_location(void *func)
 {
 	unsigned long size, addr = (unsigned long)func;
@@ -301,8 +428,10 @@ static int fprobe_test_init(struct kunit *test)
 	rand1 = get_random_u32_above(div_factor);
 	target = fprobe_selftest_target;
 	target2 = fprobe_selftest_target2;
+	kbusy_target = fprobe_selftest_kbusy_target;
 	target_ip = get_ftrace_location(target);
 	target2_ip = get_ftrace_location(target2);
+	kbusy_target_ip = get_ftrace_location(kbusy_target);
 
 	return 0;
 }
@@ -314,6 +443,9 @@ static struct kunit_case fprobe_testcases[] = {
 	KUNIT_CASE(test_fprobe_data),
 	KUNIT_CASE(test_fprobe_skip),
 	KUNIT_CASE(test_fprobe_multi),
+	KUNIT_CASE(test_fprobe_duplicate_ips),
+	KUNIT_CASE(test_fprobe_data_size_overflow),
+	KUNIT_CASE(test_fprobe_kprobe_shared),
 	{}
 };
 
-- 
2.53.0

