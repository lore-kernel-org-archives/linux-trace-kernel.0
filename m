Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039659;
	b=MZUfcqNkQbj2ZacqXBK/F3OYJ7nhDkFqqJfnUacTsHwCo860YFLbhggAI53smq+3j1z6
	 8kLnu3dVlNi9coz5MvCk6Rbu0ZPjR5pbkh7GE31vHcHH92yf13mIqKUtakWp7Qbpoka7e
	 frPCGkAVS3sJb9Jmw4FtT2g83Hstnr3RneOwhMspTELQjA2SY74yui04XaGEdrOdw2mtS
	 weiwoyNy5+LpzUBygFkCF6aEfSO3S0U3/1NC1keB6eXgsSY2cVRt7c1SjevQBlc1tvdcT
	 ngtnPzZhmzrb5dPAOcyciUgZEUCoNvwdBUu7BbW0vUTKbGozmC4MUpv7mxJ2lqw9rWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039659;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t8jTp9XDB4p8HQqg/X47RhMPwW7/ptvdcLWWN844ZPM=;
	b=3Hid0uYC63MYoALsYB8bZKcyOZOLT1PoUaQAV9TBTaKfvhIwnbbD60Ts3zNb9qDwpmMO
	 sjcQs2lgO7XBy82SWX6P64JpUoUgsyUTYODALXpWX3EmCPRpnHRrdcj1P/dMgrE9Wxgic
	 oMO0EohUqt0xX7U80Ci/5bsgg4ZlalN70Yg/8+a9U1sEu1yHPWE0NzRh4i4R8lhPzQX93
	 NyAzBGVUWAkyjj9Iqvay0Jzv6vlhL4RxNqY8yZC6vREIKHvKKqES0WJVxjnozSr3hMA4E
	 rpIYf2v3p4xSTD6FZVhzlUcRgTzHeaAAqTKu1l4qJKhPu/e8wJpLq+StdE87bqLpFKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBH77Nwv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC72606A333;
	Mon, 30 Nov 2026 11:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBH77Nwv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796039659;
	b=JWJRLmdiWNrJ2gwDFmFAjBPbZNt1KSOiTxAfdhnYV4q4j6u/ITKb/IoJ9zXWq1eNO2et
	 /FAL7CULdVaxGCRy16KvJ4eVMBuYtXBUArIxVVSFzEypsTuejt7qpllj5HK7s1pbdYHQE
	 A12rCJEPLQGIDgdF3QXQ+sN7z69pdjbXrYE6TGrYKkWBRSKZw0xCeZ1vgxV6Lyy8G/YoT
	 upSBdZdc2yds3r3XeR39omZrTj48cvJ6zhdn6cya1bAOFCSO/jEKHVsyday9IPvcflyL6
	 4XSrIgU5olepIIqhotmGIEAFLvvarFFig7L0Z+RU35/GJRJnK5fg47hkmTxbZeL2yEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t8jTp9XDB4p8HQqg/X47RhMPwW7/ptvdcLWWN844ZPM=;
	b=n0D5WoTFn4nti7AT/uvaOugCEfQ2CAEKhi24IrcGzhWFGelTvT5P2tI4IGukrksajI3E
	 fVDDOJCcVzU+43ag/7JaDLM5bROeri+5Ca94CB440R6z1DqCda2OVuCRTDU4qvJi5joMF
	 1bTuX/t0/kZc/fgY6hggrKvaApU161T3hAOoxH+U/JdWNOYg5USyFKKs30rqZ8wKsh7+c
	 M3rN0NyAEHfV2QHMcBbBkVcJaqh3laDg+R+Mf2d9fPZDz7JioRJ8+fBh6+1g1cBLAhZvY
	 UcykI4I9sMbdja5SPOgZrO/+p06QxkdJXn7eSh5G/yGJ7w2HMr68Ivmjd6/ke4mrNrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EFD41F0092F;
	Mon, 30 Nov 2026 11:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039658;
	bh=t8jTp9XDB4p8HQqg/X47RhMPwW7/ptvdcLWWN844ZPM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JBH77Nwvy0MveyPKI4owkj+3xM2Sw+jHDzjo5ci9GQatLnmAtmcn/02PxY5LWJ9OK
	 ii6Wg1WLJNORI2WYJDesp4MOYoGfZN785by+nC+o+ytPeheX5fzUDR1uAYq8J/RsEa
	 sRAe+pSbjZWI8ASsnt8eLAjN48Y0kzsFEBQU+0F52aqSWA6vdS2XNaqdXvPZ/dAzG2
	 2fvconA9MyKbxItL9szjBiRCJwy0LjlBBSkeC4SCpolpnW952SMmFyy+FGlrpZup3y
	 WdSUA9sxKVcPG+kMHuhGkUTHQMJ0mu0zWXd0Ks2WYDnQkGaYkqpfIwj7VU4eU9PRJ9
	 v9ydtLtmuS+sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE8954E804;
	Mon, 30 Nov 2026 11:54:05 +0000 (UTC)
From: Mike Bazov via B4 Relay <devnull+mikeba.sentinelone.com@kernel.org>
Date: Mon, 30 Nov 2026 13:54:03 +0200
Subject: [PATCH bpf-next v4 3/6] bpf: Link the async run context without
 writing to it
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
Message-Id: <20261130-bpf-preempt-v2-r2-v4-3-bd28389dfd64@sentinelone.com>
References: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
In-Reply-To: <20261130-bpf-preempt-v2-r2-v4-0-bd28389dfd64@sentinelone.com>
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
 linux-kernel@vger.kernel.org, Mike Bazov <mikeba@sentinelone.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796039644; l=1426;
 i=mikeba@sentinelone.com; s=20261022; h=from:subject:message-id;
 bh=T6Po/AtnA73BLYv9gb2p8BR7Wr1612Ois/WK41tPGTA=;
 b=52+c66DqeZ2OU6ciTVbgsmM1P+RkqiRbStBQuKjpz7soDb3KHcuIwId8W2CW1WqcCWL5CDfvM
 Rr85luNbBEmCH7n4FWZD2c3IpsEoh6fKpJoPVxRrne4qNNawiurT0W3
X-Developer-Key: i=mikeba@sentinelone.com; a=ed25519;
 pk=DBXcQ0qoCkgacRsRwT1JU7oOWpWSYuTyLiXMfNLcP+A=
X-Endpoint-Received: by B4 Relay for mikeba@sentinelone.com/20261022 with
 auth_id=1284
X-Original-From: Mike Bazov <mikeba@sentinelone.com>
Reply-To: mikeba@sentinelone.com
Content-Transfer-Encoding: 7bit

From: Mike Bazov <mikeba@sentinelone.com>

bpf_run_async_cb() links bpf_async_run_ctx with bpf_set_run_ctx(). All
CPUs share that one frame. The next patch makes bpf_set_run_ctx() write
the outer frame into the frame it links, so callbacks that run on two
CPUs at once would overwrite each other's link, and a program that runs
inside a callback would follow it into another task's stack.

Set current->bpf_ctx directly instead, so that the frame is never
written. No functional change.

Signed-off-by: Mike Bazov <mikeba@sentinelone.com>
---
 kernel/bpf/helpers.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index f7ff82548f38..7156b4f41f43 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1228,9 +1228,11 @@ struct bpf_run_ctx bpf_async_run_ctx;
 static void bpf_run_async_cb(struct bpf_prog *prog, bpf_callback_t callback_fn,
 			     struct bpf_map *map, void *key, void *value)
 {
-	struct bpf_run_ctx *old_ctx = bpf_set_run_ctx(&bpf_async_run_ctx);
+	struct bpf_run_ctx *old_ctx = READ_ONCE(current->bpf_ctx);
 	struct bpf_timed_may_goto saved;
 
+	/* All CPUs share bpf_async_run_ctx, so link it without writing to it */
+	WRITE_ONCE(current->bpf_ctx, &bpf_async_run_ctx);
 	bpf_timed_may_goto_save(prog, &saved);
 	callback_fn((u64)(long)map, (u64)(long)key, (u64)(long)value, 0, 0);
 	bpf_timed_may_goto_restore(prog, &saved);

-- 
2.43.0


