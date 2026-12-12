Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797116547;
	b=pWVaE+dA/YdxLOJFhpjGPmxTH0kkS3Oq6GFi/fM0V/n26VN2SuPqxtlmSJzVeviKqdld
	 06iudwWZEwVDTrzNJSzb2NL+JVXI2DuUueUratssflP4H91gcP4S92rBu8HJVzlv3oESV
	 MsNMd7dWm0TPjX63kWlBakZU3rGirbtY/1nUXD476Wbe5yIcN0jSJmvT/e9BnfPU4krju
	 lU2PiKDxCi7O3TU4UOcN9IfJ9nVPMZOydSZQnHvWYeJqDJk7Q5M1CvrYaVugShnyshHGW
	 nmzbm5b0mMcWyeqdfuB5zWzfo4ZuqClev9qz01kJBniDYF/JjMO6doRs5JM7Oa0A3Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116547;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jwhTLdaDwQOmjayd07L9xOGRBjCcuWCEHDDiAelTfGE=;
	b=qnrKremf28RiWN57ium3s6zJV+8RLVopVG/KtSbDt3nE+eoO/UJ5u1HzUwA+4rQ3CpUW
	 3Ag/OyfLWidrcfHv5NBELK6/7rcnnmUceTKvooZtYvQUjDFo7YFu7PZVutXdbP1rGfwYi
	 OaY7gRekS/WXMqfU8ompYo4VxglOCWs3Iy4Hplj8gwpMvVwu2bwtaXfxabmHTcBAU/KqZ
	 FgVOjqa98qCJkX/pCm1o3AsIGnu517pboFQ6e/Z5G16fT9HQcOrVNDEUyhXik98Y4RCqx
	 rtKc79ckz8mLiWUgugVOAS5ImsKhB1hrtQuIQOLeGIMD+KM8Aanhmpz2hV73DY8FV3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGPucWJK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF0F606A681;
	Sat, 12 Dec 2026 23:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGPucWJK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797116547;
	b=wBGfE0tKBUuGAsKL1Jp4feR48JE8STEShUQQL+GARLGDSYHKFz8IPzZghuEKcFymtJDc
	 zeAyE3tOJ+sQAFVf8xfdfulgKcgEMtWlJJYu3zJUd1bYEvaIIxrP5ougeV+jLNYNKHe6u
	 zwfmdinPrmNfOectzmG8Jukk51M3jfgIZwQVqSj65B1Zj+xYMCfHvqU7tiesCtfCVVxvk
	 sEjmnn4iEx1jbgj9uS97QhgSqTjT6x5k3Vi2onOFVMBAtDj8jiCBi5w4qnQODC0hdSzTn
	 L0+p03kOpxDi8Nfkvrod2eaS4cHv7JLQwnILtO7s7CiISoK8W53s6ee5iBLAKSjEa4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797116547;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jwhTLdaDwQOmjayd07L9xOGRBjCcuWCEHDDiAelTfGE=;
	b=YlE1pJ5TSF4jomLaR2k61t05Ms8obTmQzT48GWfDh69u8u0tro/R8tpig4hZ2xnYIcse
	 wKz1wk5FNGWOG3vlsyNYIxOESYUN/7Dc2h5ZmwKMTOxdvA3QSCxnhjqPj0vqLS41LZQei
	 mnRa48z0bSanDswWowS5bA+Fp3HhW4MG5Xq33ZYkIyrfaUf6S0yVwlwAkidWj2RqePhsA
	 wy9SfF6H96cOV3J32qbNEJLZeNxVcIpN5A5Vl8xwOcvZvAyDv5/pEifGp00mUofIKGTHA
	 ipgBAuXg1uopb/JOd1RVOUMEyYeOfB4pK4dKyT3FVlLZpn3+mw1WcDZx0wdu52FlCig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29C761F01562;
	Sat, 12 Dec 2026 23:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116547;
	bh=jwhTLdaDwQOmjayd07L9xOGRBjCcuWCEHDDiAelTfGE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hGPucWJKfPvpE+Xk7LMAm9z+C1JIk+qucSvKvhXH9okOb86FWjFt0vrhcy5kwLz87
	 lZ3Tc4SQlRx8cFXcxEHCFdzOmk5Wm+BNINDyDGH7OvgGAzueO5HtAuxxKbxNX6T+w+
	 T2CMIRWhGG4SgBxThy0Fh2Yzv3XTd8TxMCaeXbiYfKnaECPswV5CVecKe7yJnE95IQ
	 nkydIiYvIxELQgcKLmvCVFTCSJGAkySveuvsKbCZ/04LEhqJleCSLJRAA71i3prwyW
	 BZ80Mp8Le2pZ6pIOGhNvP1moJI5sa5tadUKFtcqaYboi+vUBm+VL21u0O2xb26jqA3
	 LvjFomkB4eGVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A96E853115;
	Sat, 12 Dec 2026 23:02:25 +0000 (UTC)
From: Zhengyi Zhang via B4 Relay <devnull+zhang.zhengyi.b1.s.mail.nagoya-u.ac.jp@kernel.org>
Date: Sun, 13 Dec 2026 08:02:20 +0900
Subject: [PATCH 2/2] selftests/bpf: Add uprobe trigger benchmarks on
 ENDBR64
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
Message-Id: <20261213-uprobe-endbr-v1-2-fc7927b91c41@s.mail.nagoya-u.ac.jp>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
In-Reply-To: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
To: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797116544; l=4421;
 i=zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp; s=20261213;
 h=from:subject:message-id;
 bh=+2LkvNw4qj/9FAdDGBkU2g2xeZM65TQMVhd3NAIkGZU=;
 b=f2UOw2CUxbSAm+36YSw1Fozf8ockEmNN5bwCYdU4fR9y6WxtKNcRF+6VzhihxZt7foXRZxgmu
 pnWh9cFG0m8ApoxGvemnZA++66tnsHSdnnUT0juPaahXekOTjHzJaZ6
X-Developer-Key: i=zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp; a=ed25519;
 pk=aKfDhjcFRLCdA0l1j8nexj59aNDwIexoZawys+SGsOM=
X-Endpoint-Received: by B4 Relay for
 zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp/20261213 with auth_id=1858
X-Original-From: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
Reply-To: zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp
Content-Transfer-Encoding: 7bit

From: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>

The uprobe trigger targets are marked __nocf_check since commit
af8d27bf15c8 ("selftests/bpf: Mark uprobe trigger functions with
nocf_check attribute"), so that a distribution's default -fcf-protection
does not put ENDBR64 in front of the instruction under test. As a result,
none of them measures a function entry as distributions build it.

Add uprobe-endbr and uretprobe-endbr, whose target starts with ENDBR64,
and run them from run_bench_uprobes.sh.

Signed-off-by: Zhengyi Zhang <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>
---
 tools/testing/selftests/bpf/bench.c                |  4 +++
 tools/testing/selftests/bpf/benchs/bench_trigger.c | 30 ++++++++++++++++++++++
 .../selftests/bpf/benchs/run_bench_uprobes.sh      |  3 ++-
 3 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/bench.c b/tools/testing/selftests/bpf/bench.c
index d5f494184f9d173017ba6bf1e7bc9fca64948902..8b34c8a82f541315c43013258f5cc33269381dc4 100644
--- a/tools/testing/selftests/bpf/bench.c
+++ b/tools/testing/selftests/bpf/bench.c
@@ -549,6 +549,8 @@ extern const struct bench bench_trig_uprobe_multi_nop10;
 extern const struct bench bench_trig_uretprobe_multi_nop10;
 extern const struct bench bench_trig_usdt_nop;
 extern const struct bench bench_trig_usdt_nop10;
+extern const struct bench bench_trig_uprobe_endbr;
+extern const struct bench bench_trig_uretprobe_endbr;
 #endif
 
 extern const struct bench bench_rb_libbpf;
@@ -635,6 +637,8 @@ static const struct bench *benchs[] = {
 	&bench_trig_uretprobe_multi_nop10,
 	&bench_trig_usdt_nop,
 	&bench_trig_usdt_nop10,
+	&bench_trig_uprobe_endbr,
+	&bench_trig_uretprobe_endbr,
 #endif
 	/* ringbuf/perfbuf benchmarks */
 	&bench_rb_libbpf,
diff --git a/tools/testing/selftests/bpf/benchs/bench_trigger.c b/tools/testing/selftests/bpf/benchs/bench_trigger.c
index 61513efc167a3d0700b3af3e993fc960b2d85d95..a064beeba9b2a5aaa2d6851a5eab4a363f864739 100644
--- a/tools/testing/selftests/bpf/benchs/bench_trigger.c
+++ b/tools/testing/selftests/bpf/benchs/bench_trigger.c
@@ -396,6 +396,24 @@ static void *uprobe_producer_ret(void *input)
 }
 
 #ifdef __x86_64__
+/*
+ * Function entry as emitted with -fcf-protection: it starts with ENDBR64.
+ * Naked, so that no frame setup is placed in front of it, and nocf_check,
+ * so that the compiler does not add a second ENDBR64.
+ */
+__nocf_check __weak __naked void uprobe_target_endbr(void)
+{
+	asm volatile (".byte 0xf3, 0x0f, 0x1e, 0xfa\n\t"
+		      "ret");
+}
+
+static void *uprobe_producer_endbr(void *input)
+{
+	while (true)
+		uprobe_target_endbr();
+	return NULL;
+}
+
 __nocf_check __weak void uprobe_target_nop10(void)
 {
 	asm volatile (".byte 0x66, 0x2e, 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00");
@@ -562,6 +580,16 @@ static void uretprobe_multi_nop10_setup(void)
 	usetup(true, true /* use_multi */, &uprobe_target_nop10);
 }
 
+static void uprobe_endbr_setup(void)
+{
+	usetup(false, false /* !use_multi */, &uprobe_target_endbr);
+}
+
+static void uretprobe_endbr_setup(void)
+{
+	usetup(true, false /* !use_multi */, &uprobe_target_endbr);
+}
+
 static void usdt_setup(const char *name)
 {
 	struct bpf_link *link;
@@ -671,4 +699,6 @@ BENCH_TRIG_USERMODE(uprobe_multi_nop10, nop10, "uprobe-multi-nop10");
 BENCH_TRIG_USERMODE(uretprobe_multi_nop10, nop10, "uretprobe-multi-nop10");
 BENCH_TRIG_USERMODE(usdt_nop, usdt_nop, "usdt-nop");
 BENCH_TRIG_USERMODE(usdt_nop10, usdt_nop10, "usdt-nop10");
+BENCH_TRIG_USERMODE(uprobe_endbr, endbr, "uprobe-endbr");
+BENCH_TRIG_USERMODE(uretprobe_endbr, endbr, "uretprobe-endbr");
 #endif
diff --git a/tools/testing/selftests/bpf/benchs/run_bench_uprobes.sh b/tools/testing/selftests/bpf/benchs/run_bench_uprobes.sh
index e490b337e9600faaa538f652d913928dc54b0931..8fca6f18020c5a176e806ef6de0830f514a56d76 100755
--- a/tools/testing/selftests/bpf/benchs/run_bench_uprobes.sh
+++ b/tools/testing/selftests/bpf/benchs/run_bench_uprobes.sh
@@ -2,7 +2,8 @@
 
 set -eufo pipefail
 
-for i in usermode-count syscall-count {uprobe,uretprobe}-{nop,push,ret,nop10} usdt-nop usdt-nop10
+for i in usermode-count syscall-count \
+	 {uprobe,uretprobe}-{nop,push,ret,nop10,endbr} usdt-nop usdt-nop10
 do
 	summary=$(sudo ./bench -w2 -d5 -a trig-$i | tail -n1 | cut -d'(' -f1 | cut -d' ' -f3-)
 	printf "%-15s: %s\n" $i "$summary"

-- 
2.47.3


