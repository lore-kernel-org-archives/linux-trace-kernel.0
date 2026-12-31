Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720926;
	b=BRxhnycriM+1PcI7O3NIW6c5KzqYdQ29EVZQ9Wj2RlJV36oiI2lkZ8UxNkHYa38zzbVx
	 zSHrPWsdMJp2eqkgoPzNXOH7edeZX6grNuDyWOS4PG7eJIrG26XIMaX9tc1N8NRTxkSvq
	 EOkjacoxc29lAW7B/z4cuGIQrkcHV5eQsU3F1M/aVxD8lzENWhMfyRh9pcUnbvCEAvCzB
	 JHdsklh3tyB/nNWxLDnXchcXuRGEqsX2gKcg1OfAGrTBpoHFRkc/h8vZe9xGADWmOAiwp
	 ld8gmyZ3mrI32Rh4vo4suBitQtdDBZJ6yOQTgSeO/zfywRgp/e4cFAVYj+GzDHIiU5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AuHlbjuY3nVdC210IIsqgHMqil/U+X+krkIaBEZ7JbU=;
	b=VXQfMiDnvguTJBzj2HY+bu5491DdtX1UL6nDhkcwSqAn+WAdYVIDWKHReJf+JyVlrLxU
	 /ZVUL5xhTmqxwDwf+/pboo+0IgxJ4YZsy2bGZM/lgOv4zRxOrrYoFoOPUCfzdRr9b66BI
	 ZHcHJRdXOeamFshxOXtD2pGk3EJ4Tuh57V7me8IodXKmXAwoQucfGaMLaXOaNWtBVAsx+
	 IqT6LAd31LAXPZEIcuuZcrI4ylneZ2nB6hnOTs/NXQg1BG/ycv/pCJUACFqh+Xq7zZnIw
	 DEr8SXn9BkPj0VJPVHyWP6Az9nCxNHEoGWsu5+EiJyjXT+ogYE7K3uQGPR4bUSskE9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOx5c4nc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C1A606A688;
	Thu, 31 Dec 2026 12:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOx5c4nc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F031F000DB;
	Thu, 31 Dec 2026 12:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720925;
	bh=AuHlbjuY3nVdC210IIsqgHMqil/U+X+krkIaBEZ7JbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hOx5c4ncremWs9e/sHg0KTustJZoaX/FZLXqBWFNBb57Zz6Gege2shELIrwsq18w7
	 Dv3e1Ao6xY4w9ufvJxC6Y5mb8LAbV9hSS+5BvrEVLVI8nW++lO4erWak55eslxpGHP
	 kGuW0NnC2DXM+HYsNeHcSWl3zY7gv0QWMeOiWeYUd+4g4USlU5GDjGNuZmHdI+VLzy
	 P4AJfXG5Z8k3RtBuugWsyRjeqtY5nyPia+f80lVexV2JHX/9zt1FE87+thwhwFzyRC
	 +i6PQtwUJbJO2UIJ3FzYFkQGHwjdCQ3oTywSEimvJH0INstwvijCu9UJfyNFCo1EXg
	 WzUc5aIWH3MSQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 23/26] fprobe: Document in-place sorting of @syms in register_fprobe_syms()
Date: Thu, 31 Dec 2026 21:41:57 +0900
Message-ID: <20261231121228.93954-24-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261231121228.93954-1-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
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

get_ftrace_locations() sorts @syms in place because
ftrace_lookup_symbols() expects a sorted symbol array, but the
register_fprobe_syms() kerneldoc did not mention this behavior.

Document in the register_fprobe_syms() kerneldoc that @syms is sorted in
place and callers must pass a writable array without relying on its
original element order.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Replace "Note:" with "Note that" and use "Return:" so kernel-doc
   does not pull the return description into a Note section.

 kernel/trace/fprobe.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 5b7d8cab4723..0eaf132145dc 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -1176,13 +1176,17 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
 /**
  * register_fprobe_syms() - Register fprobe to ftrace by symbols.
  * @fp: A fprobe data structure to be registered.
- * @syms: An array of target symbols.
+ * @syms: An array of target symbols. Note that this array is sorted in place.
  * @num: The number of entries of @syms.
  *
  * Register @fp to the symbols given by @syms array. This will be useful if
  * you are sure the symbols exist in the kernel.
  *
- * Return 0 if @fp is registered successfully, -errno if not.
+ * Note that @syms is sorted in place before symbol lookup, so callers must
+ * pass a writable array and must not rely on its element order being
+ * preserved.
+ *
+ * Return: 0 if @fp is registered successfully, -errno if not.
  */
 int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
 {
-- 
2.53.0

