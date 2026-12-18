Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620893;
	b=vFVssF3t6bc/AqkjAR7fGlUaL2L81kzf2b84nO8eKmZrBX7tCvZ6+1hERC6Tq2j7tdjx
	 WECJE5vLAvAZiFA0hm706xpoROqIxU3plynwSgzFjmcwDJzy1isJkfI3sSFbH7LrB4N1/
	 8zez3NqI14t3r9tnbY1UEx1hmC8m/Jp06r/pbY65BiO+BXoRae5aVnKH06s8sheJLb1U0
	 v7eGVc7KJQSXSO3oyvDK4r1xKAkAyBxCJhKtNEYZSB4EITuJTGOC7TDtslzs+ist4to0G
	 bUIkm8ZoVHSFfYiNcMCarTBWhomiuLwQmdR7GAD5MAFGlUfAID3R4eLDOsIskfjOMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620893;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RLNNMnHGnGUr74NEBfXPS98dE2t5fUoBY0QAszcdNY0=;
	b=zG/1RarO+7lwclXFiKLjP/7cazM9Epm4FlV6pUiDEOK9rFHBujD0BkZ+ygznpxLA1hjR
	 cn3nFb8My3T11/q7YyD/k7lzlr411LCgfc2h/nk0s5z2lRCVXtQBWI+caJ8zhB3qDpAlF
	 YQOdo04TYcQ9tbqWLtKnED94j4TwZjp04MrIbw4fZYk8sLspuDJSIb1Dpe+ySWqXo1sNY
	 Ut5Mq+C+3TUYNRvg98UOv2w7+VPEz2gZOFQKvy6V/rKcBwYu0uPpQoEq6vvYP7egA/tQD
	 JEiePtbQfvlq0W4NJtSnwFN0Kr9OR1BQu8Ogwd3IM70n1g6weAtETEHqZ9x9nSLFm0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="da9/kpmg";
	arc=none smtp.remote-ip=95.215.58.87
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC1E606A684
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC1E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=da9/kpmg
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8GwO1NU9vgXFxlhwQl84epdY7JfT+THKGjRULSsNE/s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797620890; v=1; x=1798225690;
 b=da9/kpmgHlvy55YM5gsD6CAZk8Kun+pTBXJscdF72DCbTzctBBD/4rnLyqWt7QJqr/vE9yoI
 WHGDJ+Z6hctnR5XtwDhuiQuNkmNYIcbUM0BNLXTBGHbx4ITo0U6pIY1FHORiBosds4YtQaSnz1w
 sPhpcvLMcdCl9k8vbG19ty7M=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ae7f2ddd5c9a95bc;
	Fri, 18 Dec 2026 19:08:10 +0000
X-Mizu-Trace-ID: ae7f2ddd5c9a95bc
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	yonghong.song@linux.dev,
	song@kernel.org,
	jolsa@kernel.org,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	yc1795@scarletmail.rutgers.edu,
	santosh.nagarakatte@cs.rutgers.edu,
	jemarch@gnu.org,
	david.faust@oss.qualcomm.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test tracepoint ctx reads at a negative insn offset
Date: Fri, 18 Dec 2026 11:07:37 -0800
Message-ID: <20261218190737.622110-3-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218190737.622110-1-vineet.gupta@linux.dev>
References: <20261218190737.622110-1-vineet.gupta@linux.dev>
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

Add two tests where the negative offset is in the load instruction and
not in the ctx pointer: the 8-byte read at -8 from the report, and a
4-byte read at -612. The second one is no_rewrite_tp_neg() with its
load narrowed to 4 bytes, as GCC with the patches for PR124419 does
(there as a sign-extending load). Without the previous patch both
programs load.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 .../selftests/bpf/progs/verifier_ctx.c        | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_ctx.c b/tools/testing/selftests/bpf/progs/verifier_ctx.c
index 9d42ba824408..7fc6e29fd796 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ctx.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ctx.c
@@ -859,4 +859,33 @@ no_rewrite_ctx_access("fentry/bpf_modify_return_test", fentry, 8, u64);
 no_rewrite_ctx_access("cgroup/dev", cgroup_dev, 4, u32);
 no_rewrite_ctx_access("netfilter", netfilter, offsetof(struct bpf_nf_ctx, skb), u64);
 
+/*
+ * The offset is in the load insn, not in r1, so __check_ptr_off_reg()
+ * does not check it. Both offsets are multiples of the access size, so
+ * only tp_prog_is_valid_access() can reject the load.
+ */
+SEC("?tracepoint")
+__description("tracepoint: reject 8-byte ctx read at a negative insn offset")
+__failure __msg("invalid bpf_context access off=-8 size=8")
+__naked void tp_ctx_neg_insn_off_u64(void)
+{
+	asm volatile ("					\
+	r0 = *(u64 *)(r1 - 8);				\
+	r0 = 0;						\
+	exit;						\
+"	::: __clobber_all);
+}
+
+SEC("?tracepoint")
+__description("tracepoint: reject 4-byte ctx read at a negative insn offset")
+__failure __msg("invalid bpf_context access off=-612 size=4")
+__naked void tp_ctx_neg_insn_off_u32(void)
+{
+	asm volatile ("					\
+	r0 = *(u32 *)(r1 - 612);			\
+	r0 = 0;						\
+	exit;						\
+"	::: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.1-Meta

