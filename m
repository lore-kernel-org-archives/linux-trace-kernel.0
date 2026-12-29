Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563476;
	b=N3azwT4IWFd0Lw38qhLuHtdZ+PhEMCQtn6oceU/iHb3t7C/7V0xt3w77R3vb2xS+00gX
	 tjYaDfVWz4KQCjqdtL+BArwvxzc19XSxvdqaz8kTzSY7gJMVqswGdwRpPRnvLqnC8FFPQ
	 UKc7CkTSBpVxjMicseRpF7da5NzIuOGVaXOA2981grJJfeYjnJhoVG8nqUoaiKS2L6y9i
	 NsIlicEWaPcEVIbnZR/XAbdzPVDXGC9GHBY7Gv1E3reQCFoCqKPmUEm8p4zKLq3dfXwd6
	 SpW0Trgtq1ZgUz+7rUlW17JZnPSckipSNsl4QZ8FBfM0uMswLFdXGFiyIPOLT9henzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A4C0lMVqH+g7CpgOIDRQpom3FfV5TPkoUGlXRCaTILU=;
	b=49XS6LFjTzFqwPDEBBOwJwXI/ezQKtxPGa6U6uR/nV27zP34JiHbbNqk3TJ5AkzYnWuU
	 AbyosiNLAjIj+koWJgRx25JdGV31FxyeeFY+/E0hs3U0Gn5W+DseOKw7zKcRzj6co1W9y
	 q6IR+yd0TLKINu0miDgl1q7xsSk3X/7mJHBPn3P6KnKmXvR8Crc0n+q17aZIOjiw89NHb
	 Xn5cER+v2IKMDbJyIybK85a3+KJxjtrREggY/Sc7sbblBT+eqBwuRDX5VuceIHuWZcrU4
	 DL+qaNpYna1DQEGup53pgdk8+m1LTBCAbU3ylokNp6GBBsgGIVkMXXaaOQaeIlQtb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcYUzqi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4355F606A68C;
	Tue, 29 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcYUzqi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1CD1F000DC;
	Tue, 29 Dec 2026 16:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563476;
	bh=A4C0lMVqH+g7CpgOIDRQpom3FfV5TPkoUGlXRCaTILU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcYUzqi9An7AxXOCJsDMhWAkaXCi2Q1uv3bHhOtgRyK53DaotFY+0PqpgPle2LSom
	 X7OP/OQR9FUkiK+Pkspj/J0AYtrGNpteUlAFg1oVKnKYZrQhwOFD2BmRk3YjbCi/fM
	 8ClC/kafQz7yjx9qvRh82DTQiywOumKk1QkZUT7rzSnKNOoQANyXdOlUsvW7zftunE
	 Ii0KicVBh4WV1wz7TT1JERw25duG4s+9PYSXPcJmEWQnXdZVdo7/PpNbkrroUK2FIP
	 IJ2f+F7iAR3+igKyRumQJQq+O+64McBfU4Lu2Y+Xl74g7PVO/zF+2goI6lO2/0gyCt
	 +KX9oKloA8COQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 24/26] docs: fprobe: Update shadow stack header size and nmissed description
Date: Wed, 30 Dec 2026 01:57:51 +0900
Message-ID: <20261229155540.78182-25-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229155540.78182-1-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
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

