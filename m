Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217364;
	b=Z4GxgZGmkoAVaMrq6e7J5XAPVIVpgKMn8OQC/JNUeuReh8EAfuFnyUdsa/fYe/GX6Vxm
	 QPaHKZd6cN5WXjYy5ZeBCAaHia7Jg8q6mwprucYLlgrunT62tVvr4KohpAi8/6y2I9z+8
	 8cN475LSSq9ogLjQxmeZCHXPSkfHeu1KIu+5h7aJiXln/3IHdl9IboXC8d/xq7Qg0hLxR
	 tCWow0Hxy+x7PHkHlk/ysXW2WGaqVfP01CuLHHlV4ArOWknnTnhAVsN3xG5IVbo3BeuNI
	 mu3hGMk2ZtXxJC7Md6gb1AYNyavHz17PeXjgjuBx6LUFRsmCoaBJnHKKv0VtbUuSYJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217364;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aU8p3AEAsjWUCvRGPNmx1FDVvzpA8qLo7557pUOFlWo=;
	b=CSwzQ1vLAOVmDXVUhF6DDzNJ+au8yiA6+a4QRiTJrE5bDWW+OqIJZxyN2g+m9C5XBiUI
	 6ZIJW27ut366RnfXh0dT1z8/RVTAn++/r3NErQOBKktXbt8g/cSAc+bw4Y5knVqZLOK8C
	 viNXrH7U1WEn4Cr7eZI2Xhmzv/KuKnor0C9qmdwM5URGjXXeiim3tv8QZFMIYfaRxACue
	 7bRbJS+Ntw+qb7wCeJJ14NQz8IL+kF13ojZtT/TnKnZlwj6Z1iotrejZcenf4LyaXOsdA
	 8JSMMewnwArBepH7YTkPai4TvAkDi90W8A6E8a1e8P16O7Hsi7E6/kuF7qmaj3zsASg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJZHiU4G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEC5606A323;
	Wed,  2 Dec 2026 13:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJZHiU4G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796217363;
	b=lgmZT7vgjLbny8RPg9l+PaoY61ugbhHu037M4KdcrgkuEtQksDlCE+ZELB+ttk+vF3nU
	 DLIvc0IyrQ+6GqkJP5r65mMILQrG1yXNC3MTcNb7Pp0wrVIQ7o6dbOQU0kB/jLjPfYJmV
	 IrbvyZJTCe2apATj62BOieCOfSWpQChsu1fE/9gaqC5jLPjghnHZdJqJK2OzDkosnt9Y6
	 7i8/15pINDurT/5fqbgLXDAG/xnKCzVnrzALcBTg/IXIKKQDjScX7VqMbcD0Qz7n9xm5E
	 Kc/7YjK74iEtUZiC034hnki9MXVpAJfkM4G8AObRiJr9Z6doS6APvjeGhpojRoie7Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796217363;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aU8p3AEAsjWUCvRGPNmx1FDVvzpA8qLo7557pUOFlWo=;
	b=buyHPrHXh3XjhuxUjhx6CJvoDFy+L+Xc0oWWQ88sPQBcTbzTT2f0gJtYP3EKPGD7z4V9
	 iEX0ddWePG46LiuC+KijrfBx0tgSyQhocSMcNmurzSHKrqgwKwHj3b0cwnfj3NCh/v8GP
	 j+FYgiYLPyCh27172kMxSGz5dQmXF4yCngJD1pg9tasDBdX0nJiMwA0KiHwNCxFMChTud
	 y9H1qw7Caq7ea8gH6AIfmSUQ0V5FGwU55+cyMsInHmmmbtoyUHYY/7Qxt1cbDv5VvnOAB
	 36yh0/twwN6w4qDm1YaAuekSTIlp+CuPvkK3qE4C5XZB2lQ8Fg0mMXKoKtOWUXMKZoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B08191F0089A;
	Wed,  2 Dec 2026 13:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217363;
	bh=aU8p3AEAsjWUCvRGPNmx1FDVvzpA8qLo7557pUOFlWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kJZHiU4GTcfhNbMXNRyj0nRdSik5t0kdD6fMmZGfzRRlJcOxWy0Sz+3ehYifeqKrL
	 7IoAaspvqopgPPkySVEKbleSAER0jAxHdab8v/7nfl1ZQLfMaELoCKX/j9f6G4kswi
	 EcrAsiVuTCge1zZXUbdeycwYIeSX22t1onFtIH/VN9MKIwRAJZV7NGw3EkaQ7kp7G/
	 hl2NG/DVxYzrrgLWMeEQvzCsOKUqIxCp35mkdY+e9dxwBOYl0hVXcuHJWrT3U18cVC
	 ssTc6508it4rR55+qz4W+MG+oEYNzDQTewbRpcHEhEE1EcDGLp7vYz+5udTjNTxKQK
	 Llf75fbPsg8AA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DB9C4F40C;
	Wed,  2 Dec 2026 13:15:46 +0000 (UTC)
From: Mike Bazov via B4 Relay <devnull+mike.bazov.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 15:15:16 +0200
Subject: [PATCH bpf-next 4/4] selftests/bpf: Expect marked programs to drop
 B on PREEMPT_RT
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
Message-Id: <20261202-followup-rt-stops-v1-4-22562be9ddb0@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796217344; l=3736;
 i=mike.bazov@gmail.com; s=gmail-20261116; h=from:subject:message-id;
 bh=a2D9SgQ63Hx41NxkazNXVVNX5pT9XqK9V/kPWElo2b8=;
 b=QqVrcFl7BARtvyzXWDbckl1QrZIW8q0Jwy5aZ3nd0Ulr4/roRoNxJqAHlHvVLaaWWF2C+9ZMi
 w0nSWXYrIOSB6I/3nKexeJA8LFWZOLzO9hUkOKQ733dqS4CXFQ2k7Ca
X-Developer-Key: i=mike.bazov@gmail.com; a=ed25519;
 pk=Rr9fagn0pNA+bs8tgc6DXZpRAhl/maU6BeqkttIR7DA=
X-Endpoint-Received: by B4 Relay for mike.bazov@gmail.com/gmail-20261116
 with auth_id=1544
X-Original-From: Mike Bazov <mike.bazov@gmail.com>
Reply-To: mike.bazov@gmail.com
Content-Transfer-Encoding: 7bit

From: Mike Bazov <mike.bazov@gmail.com>

On PREEMPT_RT a program with per-CPU state stays preemptible, and its
per-CPU counter refuses B's run while A is preempted inside it. Expect B
to be dropped in the subtests of such programs there. In
two_dispatchers, B's own run of the first dispatcher is dropped too, and
B reaches the handler through the second one, which has a counter of its
own, and runs it inside A.

Signed-off-by: Mike Bazov <mike.bazov@gmail.com>
---
 .../selftests/bpf/prog_tests/trampoline_preempt.c  | 35 ++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/trampoline_preempt.c b/tools/testing/selftests/bpf/prog_tests/trampoline_preempt.c
index 8708239fed5..0234e5dec51 100644
--- a/tools/testing/selftests/bpf/prog_tests/trampoline_preempt.c
+++ b/tools/testing/selftests/bpf/prog_tests/trampoline_preempt.c
@@ -5,6 +5,7 @@
 #include <signal.h>
 #include <sys/prctl.h>
 #include <sys/syscall.h>
+#include <sys/utsname.h>
 #include <unistd.h>
 #include <test_progs.h>
 #include "trampoline_preempt.skel.h"
@@ -31,8 +32,21 @@ enum { NO_PERCPU, PERCPU_MAP, PERCPU_VAR, THIS_CPU_PTR, CPU_ID };
 enum expect {
 	B_RUNS,		/* B runs the program while A is preempted inside it */
 	B_AFTER,	/* B runs the program after A has left it */
+	B_DROPPED,	/* B can't run the program while A is inside it */
 };
 
+/*
+ * On PREEMPT_RT a program with per-CPU state stays preemptible, and a per-CPU
+ * counter refuses another run of it: B, which would run it after A, is dropped.
+ */
+static bool preempt_rt(void)
+{
+	struct utsname u;
+
+	/* The version of a PREEMPT_RT kernel says so, see init/Makefile */
+	return !uname(&u) && strstr(u.version, "PREEMPT_RT");
+}
+
 /* What threads A and B share */
 struct ctx {
 	struct trampoline_preempt *skel;
@@ -162,10 +176,21 @@ static void run_subtest(const struct subtest *t)
 {
 	struct bpf_prog_info info = {};
 	__u32 info_len = sizeof(info), zero = 0;
+	enum expect expect = t->expect;
 	struct ctx c = {};
 	sigset_t oldset;
 	pthread_t ta, tb;
-	int err, fd;
+	int err, fd, misses = 0;
+
+	/*
+	 * B's own run of A's program is dropped. In two_dispatchers B still reaches
+	 * the handler through the other dispatcher, which has a counter of its own,
+	 * and runs it inside A.
+	 */
+	if (expect == B_AFTER && preempt_rt()) {
+		expect = t->handler ? B_RUNS : B_DROPPED;
+		misses = NR_ROUNDS;
+	}
 
 	c.skel = load_progs(t->prog, t->prog_b, t->handler, t->percpu);
 	if (!c.skel)
@@ -203,21 +228,21 @@ static void run_subtest(const struct subtest *t)
 	ASSERT_OK(c.err_a, "worker_a");
 	ASSERT_OK(c.err_b, "worker_b");
 	ASSERT_EQ(c.skel->bss->sig_err, 0, "sig_err");
-	if (t->expect == B_RUNS && !c.overlaps) {
+	if (expect == B_RUNS && !c.overlaps) {
 		/* B never preempted A inside the program, so nothing was tested */
 		test__skip();
 		goto out;
 	}
-	ASSERT_EQ(c.overlaps, t->expect == B_RUNS ? NR_ROUNDS : 0, "overlaps");
+	ASSERT_EQ(c.overlaps, expect == B_AFTER ? 0 : NR_ROUNDS, "overlaps");
 	ASSERT_EQ(c.skel->bss->runs_a, NR_ROUNDS, "runs_a");
-	ASSERT_EQ(c.skel->bss->runs_b, NR_ROUNDS, "runs_b");
+	ASSERT_EQ(c.skel->bss->runs_b, expect == B_DROPPED ? 0 : NR_ROUNDS, "runs_b");
 	if (t->handler)
 		ASSERT_EQ(c.skel->bss->stack_corrupt, 0, "stack_corrupt");
 	fd = bpf_program__fd(bpf_object__find_program_by_name(c.skel->obj, t->prog));
 	err = bpf_prog_get_info_by_fd(fd, &info, &info_len);
 	if (!ASSERT_OK(err, "prog_info"))
 		goto out;
-	ASSERT_EQ(info.recursion_misses, 0, "recursion_misses");
+	ASSERT_EQ(info.recursion_misses, misses, "recursion_misses");
 out:
 	trampoline_preempt__destroy(c.skel);
 }

-- 
2.43.0


