Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214888;
	b=UrlLmi0n4kXKEXEIusZRfNM7I4EQm7qhRQ2isV6UeUbcYwm27teaIdQEQMRugGLxIlCL
	 r1RqgI1aZvyIQtw5zR4b7aXgfCdsmMIXnGCdML9VFGLRvV+wf9ZMRAALJ1cSp94bv0pa1
	 V7sX51KvJA1bWFQPhgV0iKPi+jQDqvtuGJ5Sq8WkV12oP3zOEPX+1C2SMsx0uMA2Qkx0j
	 PhYywcyJOTd1ZlT+1IwO3LvcxK5FecqGz9e66iNP2dTOJy5F5AfgYgm0TvfZpYO1JF7Sg
	 VvBzPKv5c1d8rQC9F7aH7ohf6cvuO00MJ7OUCq7LL3uNxVwbeHgwbd6Km3Y6QbGsp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4e7HIeepsrHr9PIk8CZty5Fs7UHbtLHCbv4S6PR448E=;
	b=jeoC0HUSFA0l7ouk/PS7GlQxrTWIH+nhcdGmoMd56tb1VKQUNxZcmvyljqqyLyF3cfzT
	 2XQEAROWvn/STQYiA5MaLySUjCIoyB2NsRRPfJiETojWHYsTi9975IX0A+s5V1rZ7c7uj
	 788AuWdf2rVq9swTugjTxj4GB/NPGKSMc1SXL5isl+KxfvDzkZ0k57BOTq/wow7t7w+Bg
	 SR49VrZUVXxdhB6iywVM5H7xCD7ATFE/04aq2Vg8cCKvuq1WggtIYeLjervzgTNg7zB/F
	 w/RSsIQbd2RbQNX0IUP/eqr+eA5snH83R0InBvd0AGSs3aKg2Bd+5m01ehASYAjUpVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECpMSJQu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763E5606A323;
	Wed,  2 Dec 2026 12:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECpMSJQu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51C791F00897;
	Wed,  2 Dec 2026 12:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214888;
	bh=4e7HIeepsrHr9PIk8CZty5Fs7UHbtLHCbv4S6PR448E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ECpMSJQumI3yCtb0bJWkXlakw4/qZeV5B2RvZoVqAWt+5gPAgsPS25P74AEjlxB1T
	 5qLbRs2A68ISES3DepLziZx97+fdSDKXtCotj9Pqt9JcbLIsfS3stg41QlbDpXPDWa
	 vWxFm40Lbg8j+jw+q9oOhFcE7lVPvzO2+OX0ox6potsFCZ6elt5LqMMO1TunPKYxV1
	 IUvrl7j8+h0kEpL4/c8wT+8N9uh8aRDyqm4F+K2ayAWeexwx/It4BaOhq86ZqPnPt1
	 y3Yr55z3rsSuwrlYV0vQ5g4Pv12YIjVYj9A0FbRLLNSW//Svat9mUsBdFTAziLNttD
	 Z4oMcLyX9KQBg==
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
Subject: [PATCH RFC bpf-next 24/31] selftests/bpf: Add kprobe multi inline mixed test
Date: Wed,  2 Dec 2026 13:30:28 +0100
Message-ID: <20261202123035.10335-25-jolsa@kernel.org>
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

Add inline_mixed test that attaches function with entry probe and
inlined function in single kprobe multi link, and checks that both
the function entry and the inlined instances are hit once with
their cookies.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 .../bpf/prog_tests/kprobe_multi_test.c        | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c b/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c
index e54db60427c3..1ff918dd100f 100644
--- a/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c
+++ b/tools/testing/selftests/bpf/prog_tests/kprobe_multi_test.c
@@ -901,6 +901,54 @@ static void test_inline_attach(void)
 	kprobe_multi_inline__destroy(skel);
 }
 
+/* Attach function with entry probe and inlined function in single link. */
+static void test_inline_mixed(void)
+{
+	const char *syms[2] = { "bpf_kprobe_multi_inline_inner", "bpf_fentry_test1" };
+	LIBBPF_OPTS(bpf_kprobe_multi_opts, opts);
+	struct kprobe_multi_inline *skel = NULL;
+	unsigned long inner[INLINE_MAX], addr;
+	__u64 cookies[2] = { 6, 5 };
+	int inner_cnt;
+
+	inner_cnt = get_inline_sites(syms[0], inner, INLINE_MAX);
+	if (inner_cnt == -ENOENT) {
+		test__skip();
+		return;
+	}
+	if (!ASSERT_EQ(inner_cnt, 2, "inner_cnt"))
+		return;
+
+	addr = ksym_get_addr("bpf_fentry_test1");
+	if (!ASSERT_NEQ(addr, 0, "bpf_fentry_test1_addr"))
+		return;
+
+	skel = kprobe_multi_inline__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "kprobe_multi_inline__open_and_load"))
+		return;
+
+	skel->bss->pid = getpid();
+
+	opts.syms = syms;
+	opts.cookies = cookies;
+	opts.cnt = ARRAY_SIZE(syms);
+	opts.inlined = true;
+
+	skel->links.test_kprobe_inline =
+		bpf_program__attach_kprobe_multi_opts(skel->progs.test_kprobe_inline, NULL, &opts);
+	if (!ASSERT_OK_PTR(skel->links.test_kprobe_inline, "attach_kprobe_multi_opts"))
+		goto cleanup;
+
+	inline_trigger(skel);
+
+	ASSERT_EQ(skel->bss->hits_cnt, inner_cnt + 1, "hits_cnt");
+	ASSERT_EQ(inline_hits(skel, addr, 5), 1, "entry_hit");
+	inline_check_sites(skel, inner, inner_cnt, 6);
+
+cleanup:
+	kprobe_multi_inline__destroy(skel);
+}
+
 /* Run all the tests for attaching to inlined functions. */
 static void test_inline_subtests(void)
 {
@@ -911,6 +959,8 @@ static void test_inline_subtests(void)
 
 	if (test__start_subtest("inline_attach"))
 		test_inline_attach();
+	if (test__start_subtest("inline_mixed"))
+		test_inline_mixed();
 
 	free_inline_btf();
 }
-- 
2.56.1

