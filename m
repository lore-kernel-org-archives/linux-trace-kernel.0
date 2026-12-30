Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645053;
	b=j25RNp5TqLvoUAXERbyfhI00WBqlcz/ucpeP95tiFPuR1LKXNNWrtNxYeKs6gMvO1WkU
	 xOHfYDKSUxiDku5hjt6Gmpa4kumP+j7uPHf+FXvMiYgOeV/Lj3tBigdbw0jxgEErheXoR
	 +dSZZ+cQHiLrcg9NRxwj9J9flrn3zKSp0fxK85klZzoo6cZu+ayicZi8mEoyCMOQEv5tT
	 tfi01CbsE/jrKGl/OPlyzF3oZ/ObgArM6MA0Y6xwo85tY/CB2xXCfitvQ5/Cri6ngsEQ9
	 SKjy859EK+fchMnPCDs6Vj2gJ6f0+/SEeXZABRXsBXptPfnypq0H+G1Lj6ID7sS18Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A4C0lMVqH+g7CpgOIDRQpom3FfV5TPkoUGlXRCaTILU=;
	b=fPNDjDbL8zkMpcJNSE3zGCBo5WMdyokC7m+RRDOYPjT/1ex3zIwjwqV6uZmiNDV7uv1x
	 jkmRLVqBkubHcQXlBbVJ2dcmpUmtCUYC7d/MlzquP+u/l6NCQnOCeVhOs4uQnNLSdueel
	 wTdA2cIqANeyo9gghxr9HVvdoez3KtzsPAe7ToGE47TIxeZwd2bcVDUx7VIu8EKT0BqST
	 4nRLmEMU5C5RuY5gOHev2a5cJ/AZBr7p5x3t5tlVWYLf6F+K2Tsu7kLxhDkr8IJGIBUvt
	 n8Wlc2anj8kwHL1bGkruwcTnOAIgv4RmMgeo/sepjfxl1WmTfOK//wegKEAAVoyvIkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5qLRNcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05FF606A31F;
	Wed, 30 Dec 2026 15:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5qLRNcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705471F000D9;
	Wed, 30 Dec 2026 15:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645053;
	bh=A4C0lMVqH+g7CpgOIDRQpom3FfV5TPkoUGlXRCaTILU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f5qLRNcOAY3Q9EzguMy+oqF5UOwd5goldRV37C0Z2zLnnQGiv0VdZaKbdzmHP2U+S
	 rH76f+j1ARgpwPI7bjn58oIqQpJZQmeFxX5rgBM3JcYiVG6CzKj/tmpwtdRdt10VaI
	 obu0mQqlbTtcp40b9FvsswMCjFib1/oWDbNakw0p2iqXHs3PqrgJ1qUjvaVw9m+lsk
	 li1+XXUDEBP8uzK90T8V8JnU0lV5S5xX/j3+zGlTCl0PN0FGuU6rp4eFkLDrTd7dSX
	 VLfY4yI2mSVbXokIoMrIKITpUf6nghI6hYkqpIwyZRYH4kfb4HhUUWI30YjmQZJ2Nb
	 AsB8jsZnSOJIQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 24/26] docs: fprobe: Update shadow stack header size and nmissed description
Date: Thu, 31 Dec 2026 00:37:29 +0900
Message-ID: <20261230150245.82233-25-mhiramat@kernel.org>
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

Update Documentation/trace/fprobe.rst to reflect the 64-bit shadow
stack header size and current nmissed semantics (shadow stack
reservation failure and FPROBE_FL_KPROBE_SHARED skips), dropping the
obsolete reference to fprobe::ops::flags.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 Documentation/trace/fprobe.rst | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/Documentation/trace/fprobe.rst b/Documentation/trace/fprobe.rst
index 72e0fd9e1808..acf96ad9e2e9 100644
--- a/Documentation/trace/fprobe.rst
+++ b/Documentation/trace/fprobe.rst
@@ -138,7 +138,7 @@ Since the entry data is passed via per-task stack and it has limited size,
 the entry data size per probe is limited to `15 * sizeof(long)`. You also need
 to take care that the different fprobes are probing on the same function, this
 limit becomes smaller. The entry data size is aligned to `sizeof(long)` and
-each fprobe which has exit handler uses a `sizeof(long)` space on the stack,
+each fprobe which has exit handler uses a `sizeof(u64)` header on the stack,
 you should keep the number of fprobes on the same function as small as
 possible.
 
@@ -179,20 +179,13 @@ The `fprobe` data structure has `fprobe::nmissed` counter field as same as
 kprobes.
 This counter counts up when;
 
- - fprobe fails to take ftrace_recursion lock. This usually means that a function
-   which is traced by other ftrace users is called from the entry_handler.
+ - fprobe fails to reserve or fit data on the per-task shadow stack for
+   the function exit.
 
- - fprobe fails to setup the function exit because of failing to allocate the
-   data buffer from the per-task shadow stack.
+ - fprobe with `FPROBE_FL_KPROBE_SHARED` skips entry or exit execution
+   because another kprobe handler is already running on the current CPU.
 
-The `fprobe::nmissed` field counts up in both cases. Therefore, the former
-skips both of entry and exit callback and the latter skips the exit
-callback, but in both case the counter will increase by 1.
-
-Note that if you set the FTRACE_OPS_FL_RECURSION and/or FTRACE_OPS_FL_RCU to
-`fprobe::ops::flags` (ftrace_ops::flags) when registering the fprobe, this
-counter may not work correctly, because ftrace skips the fprobe function which
-increase the counter.
+In both cases the counter increases by 1.
 
 
 Functions and structures
-- 
2.53.0

