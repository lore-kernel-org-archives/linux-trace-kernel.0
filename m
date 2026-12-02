Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217354;
	b=u+/QgoCS02SG9d8x6WQgaHUv3p1bQPRog35wc+a7Qrq3UhbDef73DSoLGD/Xdp3JkV16
	 kEx+YK4NUTf0nnheU2rV6c5JIxsW0WmjSshOCswTFccg+sg+Yo/iUWo90LYVDkWXadgIe
	 m0ps/xY34BhWkm3oh+vo/S5D+iqWUGBfxlyCbwTox4xs8KxanNfva4xgBNLimlM95F0eg
	 GPFz6ZonX1j00n0wgWgci4PYZR/sY4uQq/0GfMMgg2zgxMfijBEXUmsK9QnZcCWdrchVn
	 bu0GsUDjIkExgKPrKZoH99uXk80zAzWUTcbV2UEI4wSiPYz/9QtyZOGFHnjmxHAVO8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217354;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KeMkgD7hhQiujU5rO1nIcr6A7VhKKVMD9CV8lVbNZSA=;
	b=N5ZzFzJcXQlrHuZGe/2pYDeM+gWFOkdzVhMWAreQ7/2Je1D4MvlTRmYcgEcOKBTaTbAR
	 Rhps3Pd8qRUOmSdM0GtqcyyCTtjDGGbANxgpSh/Eky4Vl2/C1ZnEBdc12FLqRuoEIzgKN
	 RRveRtBH9iJMYeJv5ecZ9GUF+PGP9bDqT7o4tyadYI90d7vBV5NPinYpLuG1mP1x8Zo7H
	 9dMpB0HG/5SqbC4l0taSCc1c4E7eZfDKsUhjmigdJq5iKCFI7/lEQmYmBiB52s+EjhYHH
	 r8Wke2rOUrfGs7rK1GXkJClQUcHVScL9Y8qlifTCRMZQotMJE9WwSkA3KcI5lkvooFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i9h/8A2e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385A1606A32F;
	Wed,  2 Dec 2026 13:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9h/8A2e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796217353;
	b=PzCRGaAJH1jAnBEJZAjcDQUFGzDZePmn2UX2QjaKDSG1UERsgk1GJkjV5LdAsqilz3SF
	 oSbyYizpoQb4VqJmMcZR9kD86K4bbiD6iKMqavdlHveuaO3GuIbEAwCYInXCcaNilgxFS
	 8w7dhYj5bVYFJQE3FKcbIUGA6iyvEPMt1vftNgS127PQYRJX3d6Zo7VK0SJUQB3t5fhej
	 Snw4KUdMAx2LqNtzMJvlbsYHxrWoqRYGz8MmRSA9YANjLPKK4ymRZm0ErjCw0lJzZn4rK
	 xwq4mJfR9Ew2fGElLTpj7SlWwn6pv/afXmXHK1veMb1PQo5D/r6L3knkn2w6ha2xD8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796217353;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KeMkgD7hhQiujU5rO1nIcr6A7VhKKVMD9CV8lVbNZSA=;
	b=leB9dftaBFzBKfyypAE3noUaBp6YS0tuZyQpVp+kC2Ba41WZjEEGavCVqo7Vg/dxkwfA
	 w8vT73ozY/E7UnjWvToY35hYIZuBuLL4B3+AVPx2dgv581YMahbmRev3Gm4HsgiJYQzGz
	 ePqho8yNLPhF8qZZ7P20yyGA4mMOos2ix+OWd+ZVoWbSElzj+TkEMTYggcWOPzcykovkU
	 QY6lAs/S5+N9nJxQXvIle4EqqWUHhWhPbdFseOiYltsbn1SgDNq+EoBXeA7KC6PzyRC/n
	 1wpH7lh/R7FZIraxmZwIY4NZxAa6vgd7RQA+IT3UiZ3I7s//znI+DdG0cMvu4SPP2ag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88A6D1F00899;
	Wed,  2 Dec 2026 13:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217353;
	bh=KeMkgD7hhQiujU5rO1nIcr6A7VhKKVMD9CV8lVbNZSA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i9h/8A2e3fDXMGKlYJQ5NZFFBXf/3JVS4mMqZjubAeNJtjHpnGNziB7oo8JMsQzux
	 6YzTdc92mhXSUqJDQJu0Ypga3XoSCmBM4gr/j0qQB+lEogh6H4IO1wtIsSENA8PrGu
	 qSQgu6I+lfW6AthOAJMmy0nBYPaAb8MoqLdXskgKfVItkZjMiWbJDEEDheRtPCR9/D
	 +qklZB6hZdxZu0El/24dIn6iojyp4qW7d7NyDmCj5K/8KPd0DDzNoQ7FE8IzRRKURK
	 mAHfKLMAlpk2M7NSaxzey0E3kdWGmMt7Lt5m2ro19vaYTRmu+jZqKZBsPayhKMAFU/
	 M4an1pLE51yng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 159F34F408;
	Wed,  2 Dec 2026 13:15:46 +0000 (UTC)
From: Mike Bazov via B4 Relay <devnull+mike.bazov.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 15:15:15 +0200
Subject: [PATCH bpf-next 3/4] selftests/bpf: Test private-stack struct_ops
 progs in prog arrays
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
Message-Id: <20261202-followup-rt-stops-v1-3-22562be9ddb0@gmail.com>
References: <20261202-followup-rt-stops-v1-0-22562be9ddb0@gmail.com>
In-Reply-To: <20261202-followup-rt-stops-v1-0-22562be9ddb0@gmail.com>
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 JP Kobryn <jp.kobryn@linux.dev>, linux-trace-kernel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mike Bazov <mike.bazov@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796217344; l=4242;
 i=mike.bazov@gmail.com; s=gmail-20261116; h=from:subject:message-id;
 bh=OV0DAx9zI4jng0yZeAoZGlSyYQdcWr5kChjmBeNtIZA=;
 b=q7lYCgaC1yztpaPkS+zklMODkoft6BVx51hmyabvim1ehdapOOdHLGpW0K8fVxgDzwvBw5+Fk
 9G5JuuTSMGTCP31WINN9+q2RMX+xTrW1MiVzYOOKFlzJuZ6ROxnT+oZ
X-Developer-Key: i=mike.bazov@gmail.com; a=ed25519;
 pk=Rr9fagn0pNA+bs8tgc6DXZpRAhl/maU6BeqkttIR7DA=
X-Endpoint-Received: by B4 Relay for mike.bazov@gmail.com/gmail-20261116
 with auth_id=1544
X-Original-From: Mike Bazov <mike.bazov@gmail.com>
Reply-To: mike.bazov@gmail.com
Content-Transfer-Encoding: 7bit

From: Mike Bazov <mike.bazov@gmail.com>

Load two bpf_testmod test_1 programs, which request a private stack: one
with 400 bytes of stack, which gets it, and one under
BPF_PRIV_STACK_MIN_SIZE, which doesn't. The small one goes into a prog
array first, so that the big one is compatible with the array; the big
one is then refused with -EINVAL.

Signed-off-by: Mike Bazov <mike.bazov@gmail.com>
---
 .../bpf/prog_tests/struct_ops_private_stack.c      | 34 +++++++++++++++
 .../bpf/progs/struct_ops_private_stack_tail_call.c | 49 ++++++++++++++++++++++
 2 files changed, 83 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/struct_ops_private_stack.c b/tools/testing/selftests/bpf/prog_tests/struct_ops_private_stack.c
index 103179ff873..84ce5623467 100644
--- a/tools/testing/selftests/bpf/prog_tests/struct_ops_private_stack.c
+++ b/tools/testing/selftests/bpf/prog_tests/struct_ops_private_stack.c
@@ -5,6 +5,7 @@
 #include "struct_ops_private_stack_fail.skel.h"
 #include "struct_ops_private_stack_recur.skel.h"
 #include "struct_ops_private_stack_large.skel.h"
+#include "struct_ops_private_stack_tail_call.skel.h"
 
 #if defined(__x86_64__) || defined(__aarch64__) || defined(__powerpc64__) || \
 	(defined(__riscv) && __riscv_xlen == 64)
@@ -108,6 +109,37 @@ static void test_private_stack_large(void)
 	struct_ops_private_stack_large__destroy(skel);
 }
 
+/*
+ * A tail call enters its target past the trampoline, which keeps two runs of a
+ * prog off its private stack on a CPU, so a prog with a private stack can't be
+ * a tail call target. The small one has none and goes in first, so that the
+ * big one would be compatible with the prog array.
+ */
+static void test_private_stack_tail_call(void)
+{
+	struct struct_ops_private_stack_tail_call *skel;
+	int map_fd, fd, err;
+	__u32 key;
+
+	skel = struct_ops_private_stack_tail_call__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "struct_ops_private_stack_tail_call__open_and_load"))
+		return;
+
+	map_fd = bpf_map__fd(skel->maps.prog_array);
+
+	key = 0;
+	fd = bpf_program__fd(skel->progs.test_1_small_stack);
+	err = bpf_map_update_elem(map_fd, &key, &fd, BPF_ANY);
+	ASSERT_OK(err, "update_small_stack");
+
+	key = 1;
+	fd = bpf_program__fd(skel->progs.test_1_big_stack);
+	err = bpf_map_update_elem(map_fd, &key, &fd, BPF_ANY);
+	ASSERT_EQ(err, -EINVAL, "update_big_stack");
+
+	struct_ops_private_stack_tail_call__destroy(skel);
+}
+
 static void __test_struct_ops_private_stack(void)
 {
 	if (test__start_subtest("private_stack"))
@@ -118,6 +150,8 @@ static void __test_struct_ops_private_stack(void)
 		test_private_stack_recur();
 	if (test__start_subtest("private_stack_large"))
 		test_private_stack_large();
+	if (test__start_subtest("private_stack_tail_call"))
+		test_private_stack_tail_call();
 }
 #else
 static void __test_struct_ops_private_stack(void)
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_private_stack_tail_call.c b/tools/testing/selftests/bpf/progs/struct_ops_private_stack_tail_call.c
new file mode 100644
index 00000000000..69dc65090e3
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/struct_ops_private_stack_tail_call.c
@@ -0,0 +1,49 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "../test_kmods/bpf_testmod.h"
+
+char _license[] SEC("license") = "GPL";
+
+int val;
+
+/* 400 bytes of stack: test_1 requests a private stack, and this one gets it */
+SEC("struct_ops")
+int BPF_PROG(test_1_big_stack)
+{
+	volatile int a[100] = {};
+
+	a[10] = 1;
+	val = a[10];
+	return 0;
+}
+
+/* Under BPF_PRIV_STACK_MIN_SIZE: no private stack */
+SEC("struct_ops")
+int BPF_PROG(test_1_small_stack)
+{
+	volatile int a[4] = {};
+
+	a[1] = 2;
+	val = a[1];
+	return 0;
+}
+
+SEC(".struct_ops")
+struct bpf_testmod_ops3 testmod_big = {
+	.test_1 = (void *)test_1_big_stack,
+};
+
+SEC(".struct_ops")
+struct bpf_testmod_ops3 testmod_small = {
+	.test_1 = (void *)test_1_small_stack,
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 2);
+	__type(key, __u32);
+	__type(value, __u32);
+} prog_array SEC(".maps");

-- 
2.43.0


