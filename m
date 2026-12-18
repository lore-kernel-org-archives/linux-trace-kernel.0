Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620885;
	b=QfhutVr2DF+YCacO8+cG1OlOwUJSPhHUKOjoibPwDXq/2rMDOCVODJq79sSBtu/yu03M
	 vV/TULtXDMPncwpeQ2Z950S4TZRBfmwdPcHZd2oiCwJiBlf0mcVcVLmNTY/zDV6reziBC
	 OnaM4lj1E067PFbUpHRoSRLGXbPaiV5W7QF91AW2bEZDzJJCcxkjSZXX67pYKB8Vbogjh
	 tuKZ2IPoa8/l+oaOrO7R1GLAoY80jqhX/cLr38ZGd1AFcs9ok/pqNEwQOypW58KLhNWma
	 L/y8TX/UYVW7+R/YOuiqpZ+WotLJb4YGDsa6JhgzZl0cIdsQ3uW3fWfKdlg4zggsibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620885;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7xz8Q8ouJ5mcUEHrSmPHR7uLXIouXrS7xWvZ+CQM7H8=;
	b=ky/7oBOV7R5uflF2M9b5YzVpTU9nvsHo9dlvSnbaDxFTXrRc8ieECDLj5dJz1PkU+Xws
	 5NIa1IdXYOkFQKXywxG3mzpwxu3p5Z9q7PYzol1CN4VYz66tG/T59hsRmQcl4d6nX6+ET
	 1QEwp0f5GWbB+u5pZNKZi2GYj88JXSi1o7NGkG12qTiojKIjW0oHBWHBHeKDkXpVTCayy
	 A3Vm/nFPLpgEHZp/GCjAy8kFh0kwvC/uMgZ5dvH/jKmg1zjNomcRanGjDu6CIH7qsR+ev
	 BVCqAcdqV8ee68aw7t1eweWwJ6cBPwTblZldtkSVuE4bxR+XzwqWLl6hz+O8mCrwYjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HNEf5aVO;
	arc=none smtp.remote-ip=91.218.175.248
Received: from mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BB0606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BB0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HNEf5aVO
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/ia+y578tscPBYLTONPhIelvQriIwn01wS1TYUzpi/E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797620880; v=1; x=1798225680;
 b=HNEf5aVOMi1fu4OK3Etn99wQQg0br0K4uQjYMIo56cf3a6xjo8gRBYTmk8DO7fGMRDSO7ch2
 4mLpYnWpm98Gb8XrL0BFcrxVvAxiYpRlPMcxzj0abX4tddDphIxtXELwQHONphZxUrIMFCH1a5T
 VUx5OYvrkeqvU50jJzB5xr78=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 79ef43d4d42fd3e7;
	Fri, 18 Dec 2026 19:08:00 +0000
X-Mizu-Trace-ID: 79ef43d4d42fd3e7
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
Subject: [PATCH bpf-next 1/2] bpf: Reject a negative ctx offset in tracepoint programs
Date: Fri, 18 Dec 2026 11:07:36 -0800
Message-ID: <20261218190737.622110-2-vineet.gupta@linux.dev>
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

tp_prog_is_valid_access() checks the lower bound of a context access
with "off < sizeof(void *)". sizeof() is unsigned, so a negative off
becomes a large unsigned value and passes the check. The verifier then
accepts a load in front of the context:

  SEC("tracepoint")
  r0 = *(u64 *)(r1 - 8)

The load reads the memory next to the trace record. For a syscall
tracepoint the record is on the kernel stack, and Yalu Cai read a kernel
text address this way. Loading a tracepoint program needs CAP_BPF and
CAP_PERFMON. With lockdown, these do not give bpf_probe_read_kernel(),
but the load in front of the context still reads kernel memory.

The other program types reject a negative offset. For a tracepoint
program, a negative offset in the ctx pointer itself is rejected
earlier, in __check_ptr_off_reg(), but an offset in the load
instruction reaches only tp_prog_is_valid_access().

The selftest no_rewrite_tp_neg() in verifier_ctx.c is rejected only
because its offset, -612, is not a multiple of the 8-byte access size.
GCC with the patches for PR124419 narrows the load to 4 bytes, and then
the program loads.

Compare off as an int.

Fixes: 9fd82b610ba3 ("bpf: register BPF_PROG_TYPE_TRACEPOINT program type")
Reported-by: Yalu Cai <yc1795@scarletmail.rutgers.edu>
Closes: https://lore.kernel.org/bpf/CAPUfTJPd27eD4=CjG9-1oCnVCYrUXiRrrcpPFz2K86W1e+Ytmw@mail.gmail.com/
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 kernel/trace/bpf_trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 663f4077aaaf..348fdb7f6260 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -1536,7 +1536,7 @@ static bool tp_prog_is_valid_access(int off, int size, enum bpf_access_type type
 				    const struct bpf_prog *prog,
 				    struct bpf_insn_access_aux *info)
 {
-	if (off < sizeof(void *) || off >= PERF_MAX_TRACE_SIZE)
+	if (off < (int)sizeof(void *) || off >= PERF_MAX_TRACE_SIZE)
 		return false;
 	if (type != BPF_READ)
 		return false;

base-commit: 03ab752565f9db99be90d63cb07953581325226c
-- 
2.53.1-Meta

