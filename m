Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620874;
	b=4yjl237IDdX0OtuODqvN+g/RThLVWNISLtWTlKC9Mg2v8et+Rs/1qeqwSxNiSiCoEK+B
	 CXnxN4LKDX3SBJmW3EyWTaROtirO9G/HrXhEfiBKPUj3nsaWtLEbo/M8iOeGBinLMVI+c
	 QGGXHrRyod8hHHb5Jp3Yqq2aOJubBJHc3OeYaOXyvRjrdNzjtxtaopaJEkpVlq3fkjSP3
	 +/KktxvNi8IYInGG095ogNjafPh6ciYOK0/EuQuYp2Q1jnAP81UxP7tcFxzj3h4Mnfc/Q
	 HJL7M8HXohvPhaNHKkZs0PlxlRM9azHBwxedOjRCb6zu5DIfwE6f+yyoP7bkrdScQvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620874;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WgH/r0UWFktSq6pAHrKUensoUdL45Abq1lbP+2GBI0Q=;
	b=peCEflEzw3Eso/wNYT7lyqH2+zBYsZnAQcpcwiggwkWpT+x6i/HZptodUzHZ8Y2WC0qK
	 ianCDMOyA10oqF7pAkVOtHz5l3F5CPthXrsDF9ScTIU5JxZ0/e5QYaVepGqfYALIVl1p0
	 iXlmwPh64ScgreAfFehx9K8o8hp+hUMns3MqDzoTFtNm4uB2RuGFNCDOx/1doPPXxn0UD
	 6Ox6jdPOypY4GkA0RpfbL6ZFXc6M9DE/oj3DMdfBvZkXnyzdP/DI+Ga4kRxz36xCivlMf
	 It7ATBIHEqwjCbx+f4a+0wluFz4NdpjiQxBBUmXoTBcuZEld095dKoVzTd95k9R+cBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LPFGw5M4;
	arc=none smtp.remote-ip=95.215.58.75
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423C6606A687
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423C6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LPFGw5M4
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vWxcBJ26x9A6uIxTQtOHKKbkJ9RdQxqves2pOrMqufM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797620871; v=1; x=1798225671;
 b=LPFGw5M4JpkXpx+Fu383lpgy2HMVHeu/+jxOFnOWkDZt6xYQw1/FI/+G0DvOBXvF97aQVp1E
 1jEYV86VJR1ExnHztA8yMQa8SO+Bdg2GV7QkjHPZR/VeTfZQfWxbxwxHJuN+/07Rp48BM5jwIhB
 HPSti52ZOia/x20TSoFaHuZY=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 84b4392cea00e0de;
	Fri, 18 Dec 2026 19:07:51 +0000
X-Mizu-Trace-ID: 84b4392cea00e0de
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
Subject: [PATCH bpf-next 0/2] bpf: Reject a negative ctx offset in tracepoint programs
Date: Fri, 18 Dec 2026 11:07:35 -0800
Message-ID: <20261218190737.622110-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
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

In tools/testing/selftests/bpf/progs/verifier_ctx.c, the tracepoint
program reads a u64 in front of its context and returns it as an int
(expanded from no_rewrite_ctx_access()):

	int no_rewrite_tp_neg(void *ctx)
	{
		char *p = ctx;

		p -= 612;
		return *(u64 *)p;
	}

The test expects the verifier to reject the program.

Clang loads 8 bytes. GCC with the patches for PR124419 [1] extends an
int return value into r0 and folds the extension into the load, so it
loads only the low 4 bytes, which is all the function returns:

  clang:  r0 = *(u64 *)(r1 - 612)
  GCC:    r0 = *(s32 *)(r1 - 612)

Both are correct code for the source. The verifier rejects the first
(which is a PASS) and accepts the second (FAIL) for a GCC build.

The load should be rejected in both cases, for its negative offset.
tp_prog_is_valid_access() compares the offset with the unsigned
sizeof(void *), so -612 passes as a large unsigned value. The 8-byte
load is rejected only by the alignment check that follows, because -612
is not a multiple of 8. Yalu Cai reported the same bug with an 8-byte
read at -8 [2].

Patch 1 compares the offset as an int. Patch 2 adds the 4-byte read at
-612 and the 8-byte read at -8 as verifier tests.

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124419
[2] https://lore.kernel.org/bpf/CAPUfTJPd27eD4=CjG9-1oCnVCYrUXiRrrcpPFz2K86W1e+Ytmw@mail.gmail.com/

Vineet Gupta (2):
  bpf: Reject a negative ctx offset in tracepoint programs
  selftests/bpf: Test tracepoint ctx reads at a negative insn offset

 kernel/trace/bpf_trace.c                      |  2 +-
 .../selftests/bpf/progs/verifier_ctx.c        | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)


base-commit: 03ab752565f9db99be90d63cb07953581325226c
-- 
2.53.1-Meta

