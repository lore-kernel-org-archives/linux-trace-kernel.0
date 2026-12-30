Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644997;
	b=exQYt8qzIAjMNyrMoEASskT/23qy3FvzHhIO+uIm9PwgNqYS7r2PxNHeI+XNi4HMQAxR
	 iDamyplBTuUJGl8lkWvJqPCRirA0Rh27phKotht6kGpsw3v7H7i0Hmhdm5tqOWssDmkEO
	 kL6a16AR+REF9DSr45oOWOeATzV4j7geaTB8CCfGQ4Gv2YcGNeqjsQQq3SRTC70YkwKj4
	 TAAelSdhKd+GmhAfCC1r7v+imeOCM+yx7egvvYX7xTVOuQ78JXMFwCt7/eYnBhh/IDdBb
	 QudbNFaQ4lu9SRt8xOMjqW8O7broxgANIRDfSYsmlNE8Peljsb4Z0c6a7jCae6+gxxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PCYy0vnzNhGPNYhd/RIiieVmy7oE3yfZoPGlw9247QM=;
	b=bwWW2kuFfFmItyl473XAPclU+tzBcv5OdkhUFrOZfLluQ7f/3I9aJi/1XvSEZIJgn9eJ
	 i9gH4ixf5bSa4c7cRN/WHamtGrZjK+UpBtCCt7J5PAyP7NbiWAdqeh6DVQH5MKyKFCwml
	 hiI+m7yjqPhApZMVTI8sZr/IrxTe/Ub+Z4m/aumSa/P++MdzJrLYoGEqUO9ytvIb3ac0u
	 v7hKJQh2rahfhS54zAgeWIVln1f+5kxMgPM85dZ+MIoDc4TRGHZSA5bV8oF1xAKJoc2b8
	 x4yM68e+hczf+ITPtAS4X84OXTzvqYzY4jJk913dI1aLKsS8bQCaTaO6Sr3Jyzr97jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fzBswL/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98825606A31F;
	Wed, 30 Dec 2026 15:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzBswL/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4391E1F000D9;
	Wed, 30 Dec 2026 15:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644997;
	bh=PCYy0vnzNhGPNYhd/RIiieVmy7oE3yfZoPGlw9247QM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzBswL/Ak8pOE48HbTLTPnVx/ZNKYtnlWkydBxtCseWyjNW/d5I9dXYfI3XQZijIq
	 0uCf5HuSBjYQqkOkcacJemHaqSp2Vl0AdJyO7r+0uwk18bRU+EzN22u5E8JxRGQYch
	 X3OGiZSSpUMNIdGrh5dW1ZwNwv3slqx9v2neIJbUaTAJebhY4wBoXaDNEHEaEXCBwK
	 vKyGr2r7cWo4Lmdo06+74HKBU2CjUTWHfiDbC9NPCbmq51KGTDTyp1CLLwWDTzTf97
	 WuDg9V1hwegnFkkgKkvKE6AiAcsJhxg+LPwBUMSdJItnZ4zM/ULc+mJ+4Fyr79UEo5
	 L2cXhqAYGMkVA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 16/26] tracing/fprobe: Reject bare %return target in parse_symbol_and_return()
Date: Thu, 31 Dec 2026 00:36:32 +0900
Message-ID: <20261230150245.82233-17-mhiramat@kernel.org>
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

parse_symbol_and_return() accepted a bare "%return" target without a
preceding symbol name, allocating an empty symbol string instead of
rejecting it at parse time.

Return -EINVAL with BAD_PROBE_ADDR when the symbol length before
"%return" is zero.

Fixes: 334e5519c375 ("tracing/probes: Add fprobe events for tracing function entry and exit.")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_fprobe.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 7faeaeecac43..10865f705c19 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -1247,6 +1247,10 @@ static int parse_symbol_and_return(int argc, const char *argv[],
 		int len = tmp - argv[1];
 
 		if (!is_tracepoint && !strcmp(tmp, "%return")) {
+			if (!len) {
+				trace_probe_log_err(0, BAD_PROBE_ADDR);
+				return -EINVAL;
+			}
 			*is_return = true;
 		} else {
 			trace_probe_log_err(len, BAD_ADDR_SUFFIX);
-- 
2.53.0

