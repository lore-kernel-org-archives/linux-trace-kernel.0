Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214937;
	b=FBsbIC7OWMi7HLPOZPgBO2kP1Ync6Vw3ztyhA6Oq0O0xmohf/2iGs4PloJ/1ALHeKzIz
	 HbIDs+LAa98S7/eutetrzacqPXKrEHkZJ1YvgldOunHpVgAeCuAgHRf/Lk3Xfiapfyyin
	 3k25TlWmwlANhrLGgjvA7Tjo3U5r0mrC21XV4WWAHfFuxlJ9Hz8FalBtyhTZ+uNxiG2ID
	 5yKxk32Uv7dyThO2LudTDzfjXWZ43OSdFK7Na1qZGLs2ytmT+GnPm23NSwDJuqeRUhEj8
	 ShZFEziUBBenT5BXv0Njb+VFBTQn22K3REQ752XW0cHSKNPNv4kqaGgXlwRyTwZ7DdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U5Sp7VS8Xn7vqsfgHCcLAxJ90FEqdnfrWydqQxNtvO8=;
	b=Geq6XVKDOfY33qq5DuUO4keto60SfBrKBK2YG40KFri14B83ECJCrd8W3GyUtc2LfZAu
	 C1TskN/2qzKn3ugJWgtZ9kcE9PQCyDRSDMJN2nB+e4fZa/G37pvPMnFEri6F7rAbC+sF1
	 ZNwxiD1PfVG/XInYoP7NqCGmBYHnbOL07ozzIAXJoUxF1D3g09AbMW8rlUhCs8c8L53NW
	 wfXZIPPJy161WzAigoLRnM/tgyXzPsKMOKU1hl+px6XGzEBFVcxRD+Az3whVDU+er7ZzA
	 lvF2TD02ckVJJSn5ZHpdIs3E43H4EFeCsu6hupoAI7r+s0/89YQ2P0fpBSyZxw0xgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFmR9zg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB4606A32D;
	Wed,  2 Dec 2026 12:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFmR9zg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19ECC1F00899;
	Wed,  2 Dec 2026 12:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214937;
	bh=U5Sp7VS8Xn7vqsfgHCcLAxJ90FEqdnfrWydqQxNtvO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kHFmR9zgU5evefb+4TOXnatU4XR/42tpwEhy6fur7ByDnBLSgC82Jjxz86o66Mws2
	 zsbO5wiUbH8XP2KePQRhwNiY/BlZYGSk3D9khUlYCOrDQgHVCbKYJP9TKC5K1+NAfO
	 BKdjqrlp6/6ABdAUXp+m4OqD7dBKPXMjuS+JMnayUj2ZJiW9CN8kSXbfvmPzAwu8bz
	 pTAsTXdQ3Urt6Hqc6XgRfAiyfo3AKn0tqWgHjxCVFwscdESj5zH+OLl/Ea8Jpnu44J
	 leRdzNyghqaQfC/B05Fd3s7BDC9Odv20RoJZlOtj94dqtJvAJ5CN0ewklb8eljlXyD
	 GBkFiIip2ds8Q==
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
Subject: [PATCH RFC bpf-next 29/31] selftests/bpf: Add kprobe multi inline args test
Date: Wed,  2 Dec 2026 13:30:33 +0100
Message-ID: <20261202123035.10335-30-jolsa@kernel.org>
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

Add inline_args and inline_args_module tests for bpf_get_func_arg
and bpf_get_func_arg_cnt helpers used in kprobe multi program, for
inlined function in kernel and module and for function with entry
probe.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 .../bpf/prog_tests/kprobe_multi_test.c        | 185 ++++++++++++++++++
 .../selftests/bpf/progs/kprobe_multi_inline.c |  32 +++
 2 files changed, 217 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c
index f3eb95261c7a..6ae5bfaa81ba 100644
--- a/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c
@@ -1160,6 +1160,187 @@ static void test_inline_module(void)
 	kprobe_multi_inline__destroy(skel);
 }
 
+#define INLINE_ARGS_CNT		3
+
+/*
+ * The probe on @ip must be hit just once and see @exp arguments,
+ * anything above that needs to fail.
+ */
+static void inline_check_args(struct kprobe_multi_inline *skel, unsigned long ip,
+			      const __u64 *exp)
+{
+	int i, idx = -1;
+
+	if (!ASSERT_EQ(inline_hits(skel, ip, 0), 1, "args_hit"))
+		return;
+
+	for (i = 0; i < skel->bss->hits_cnt; i++) {
+		if (skel->bss->hits_ip[i] == ip)
+			idx = i;
+	}
+
+	ASSERT_EQ(skel->bss->args_cnt[idx], INLINE_ARGS_CNT, "args_cnt");
+
+	for (i = 0; i < INLINE_ARGS_CNT; i++) {
+		ASSERT_OK(skel->bss->args_err[idx][i], "args_err");
+		/* The arguments have different sizes, check the lower part. */
+		ASSERT_EQ((__u32)skel->bss->args_val[idx][i], (__u32)exp[i], "args_val");
+	}
+
+	ASSERT_EQ(skel->bss->args_err[idx][i], -EINVAL, "args_err_last");
+}
+
+/*
+ * Get arguments of inlined function and of function with entry probe
+ * in single link. The arguments of function with entry probe work also
+ * for link without inline flag, but not for return probe.
+ */
+static void test_inline_args(void)
+{
+	const char *syms[2] = { "bpf_kprobe_multi_inline_args", "bpf_fentry_test3" };
+	LIBBPF_OPTS(bpf_kprobe_multi_opts, opts);
+	struct kprobe_multi_inline *skel = NULL;
+	__u64 exp_entry[INLINE_ARGS_CNT] = { 4, 5, 6 };
+	__u64 exp[INLINE_ARGS_CNT] = { 1, 2, 3 };
+	unsigned long sites[INLINE_MAX], addr;
+	int cnt, i;
+
+	cnt = get_inline_sites(syms[0], sites, INLINE_MAX);
+	if (cnt == -ENOENT) {
+		test__skip();
+		return;
+	}
+	if (!ASSERT_EQ(cnt, 1, "sites_cnt"))
+		return;
+
+	addr = ksym_get_addr("bpf_fentry_test3");
+	if (!ASSERT_NEQ(addr, 0, "bpf_fentry_test3_addr"))
+		return;
+
+	skel = kprobe_multi_inline__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "kprobe_multi_inline__open_and_load"))
+		return;
+
+	skel->bss->pid = getpid();
+
+	opts.syms = syms;
+	opts.cnt = ARRAY_SIZE(syms);
+	opts.inlined = true;
+
+	skel->links.test_kprobe_inline_args =
+		bpf_program__attach_kprobe_multi_opts(skel->progs.test_kprobe_inline_args,
+						      NULL, &opts);
+	if (!ASSERT_OK_PTR(skel->links.test_kprobe_inline_args, "attach_kprobe_multi_opts"))
+		goto cleanup;
+
+	inline_trigger(skel);
+
+	ASSERT_EQ(skel->bss->hits_cnt, 2, "hits_cnt");
+	inline_check_args(skel, sites[0], exp);
+	inline_check_args(skel, addr, exp_entry);
+
+	kprobe_multi_inline__detach(skel);
+
+	/* Function with entry probe has arguments also without inline flag. */
+	opts.syms = &syms[1];
+	opts.cnt = 1;
+	opts.inlined = false;
+
+	skel->links.test_kprobe_inline_args =
+		bpf_program__attach_kprobe_multi_opts(skel->progs.test_kprobe_inline_args,
+						      NULL, &opts);
+	if (!ASSERT_OK_PTR(skel->links.test_kprobe_inline_args, "attach_kprobe_multi_opts"))
+		goto cleanup;
+
+	inline_trigger(skel);
+
+	ASSERT_EQ(skel->bss->hits_cnt, 1, "hits_cnt");
+	inline_check_args(skel, addr, exp_entry);
+
+	kprobe_multi_inline__detach(skel);
+
+	/* The same for function specified by address. */
+	opts.syms = NULL;
+	opts.addrs = &addr;
+
+	skel->links.test_kprobe_inline_args =
+		bpf_program__attach_kprobe_multi_opts(skel->progs.test_kprobe_inline_args,
+						      NULL, &opts);
+	if (!ASSERT_OK_PTR(skel->links.test_kprobe_inline_args, "attach_kprobe_multi_opts"))
+		goto cleanup;
+
+	inline_trigger(skel);
+
+	ASSERT_EQ(skel->bss->hits_cnt, 1, "hits_cnt");
+	inline_check_args(skel, addr, exp_entry);
+
+	kprobe_multi_inline__detach(skel);
+
+	/* There are no arguments in return probe. */
+	opts.retprobe = true;
+
+	skel->links.test_kprobe_inline_args =
+		bpf_program__attach_kprobe_multi_opts(skel->progs.test_kprobe_inline_args,
+						      NULL, &opts);
+	if (!ASSERT_OK_PTR(skel->links.test_kprobe_inline_args, "attach_kprobe_multi_opts"))
+		goto cleanup;
+
+	inline_trigger(skel);
+
+	if (!ASSERT_EQ(skel->bss->hits_cnt, 1, "hits_cnt"))
+		goto cleanup;
+	ASSERT_EQ(skel->bss->args_cnt[0], 0, "args_cnt");
+	for (i = 0; i < INLINE_ARGS_CNT; i++)
+		ASSERT_EQ(skel->bss->args_err[0][i], -EOPNOTSUPP, "args_err");
+
+cleanup:
+	kprobe_multi_inline__destroy(skel);
+}
+
+/* Get arguments of function inlined in module. */
+static void test_inline_args_module(void)
+{
+	LIBBPF_OPTS(bpf_kprobe_multi_opts, opts);
+	const char *syms[1] = { "bpf_testmod_kprobe_multi_inline_args" };
+	struct kprobe_multi_inline *skel = NULL;
+	__u64 exp[INLINE_ARGS_CNT] = { 1, 2, 3 };
+	unsigned long sites[INLINE_MAX];
+	int cnt;
+
+	cnt = get_testmod_inline_sites(syms[0], sites, INLINE_MAX);
+	if (cnt == -ENOENT) {
+		test__skip();
+		return;
+	}
+	if (!ASSERT_EQ(cnt, 1, "sites_cnt"))
+		return;
+
+	skel = kprobe_multi_inline__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "kprobe_multi_inline__open_and_load"))
+		return;
+
+	skel->bss->pid = getpid();
+
+	opts.syms = syms;
+	opts.cnt = ARRAY_SIZE(syms);
+	opts.inlined = true;
+
+	skel->links.test_kprobe_inline_args =
+		bpf_program__attach_kprobe_multi_opts(skel->progs.test_kprobe_inline_args,
+						      NULL, &opts);
+	if (!ASSERT_OK_PTR(skel->links.test_kprobe_inline_args, "attach_kprobe_multi_opts"))
+		goto cleanup;
+
+	skel->bss->hits_cnt = 0;
+	ASSERT_OK(trigger_module_test_read(1), "trigger_read");
+
+	ASSERT_EQ(skel->bss->hits_cnt, 1, "hits_cnt");
+	inline_check_args(skel, sites[0], exp);
+
+cleanup:
+	kprobe_multi_inline__destroy(skel);
+}
+
 /*
  * Make sure the link create fails with @error and kernel explains
  * the failure with @msg in the log.
@@ -1426,6 +1607,10 @@ static void test_inline_subtests(void)
 		test_inline_module();
 	if (test__start_subtest("inline_strict"))
 		test_inline_strict();
+	if (test__start_subtest("inline_args"))
+		test_inline_args();
+	if (test__start_subtest("inline_args_module"))
+		test_inline_args_module();
 
 	free_inline_btf();
 }
diff --git a/tools/testing/selftests/bpf/progs/kprobe_multi_inline.c b/tools/testing/selftests/bpf/progs/kprobe_multi_inline.c
index f2b428292544..a57e79f7c640 100644
--- a/tools/testing/selftests/bpf/progs/kprobe_multi_inline.c
+++ b/tools/testing/selftests/bpf/progs/kprobe_multi_inline.c
@@ -6,6 +6,7 @@
 char _license[] SEC("license") = "GPL";
 
 #define MAX_HITS 16
+#define MAX_ARGS 4
 
 int pid = 0;
 
@@ -13,6 +14,10 @@ __u64 hits_ip[MAX_HITS];
 __u64 hits_cookie[MAX_HITS];
 __u32 hits_cnt = 0;
 
+__u64 args_cnt[MAX_HITS];
+__u64 args_val[MAX_HITS][MAX_ARGS];
+long args_err[MAX_HITS][MAX_ARGS];
+
 /*
  * No tests in here, just to trigger 'bpf_kprobe_multi_inline_test*'
  * through tracing test_run
@@ -40,6 +45,33 @@ int test_kprobe_inline(struct pt_regs *ctx)
 	return 0;
 }
 
+SEC("kprobe.multi")
+int test_kprobe_inline_args(struct pt_regs *ctx)
+{
+	__u32 idx = hits_cnt;
+	__u64 val;
+	int i;
+
+	if (bpf_get_current_pid_tgid() >> 32 != pid)
+		return 0;
+
+	if (idx >= MAX_HITS)
+		return 0;
+
+	hits_ip[idx] = bpf_get_func_ip(ctx);
+	hits_cookie[idx] = bpf_get_attach_cookie(ctx);
+	args_cnt[idx] = bpf_get_func_arg_cnt(ctx);
+
+	for (i = 0; i < MAX_ARGS; i++) {
+		val = 0;
+		args_err[idx][i] = bpf_get_func_arg(ctx, i, &val);
+		args_val[idx][i] = val;
+	}
+
+	hits_cnt = idx + 1;
+	return 0;
+}
+
 SEC("kprobe.session")
 int test_session_inline(struct pt_regs *ctx)
 {
-- 
2.56.1

