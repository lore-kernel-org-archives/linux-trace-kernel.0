Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563469;
	b=1OLB/SWbyXGR8ABQL5eSvxxG0NQMHEvNQQ5bvqInTYzdK4pgyVNzzGBawAX/BIJJgvMR
	 aBMqJOXgGpt0WSNrdTRurMh0OqXK3kxmrRnNPmSl1Vms69dpiyk8ak2j6BF5mAQQ5Z6tD
	 G3VtVlkxUQffPUJ0NzgTLzsHN8qFEfgv+N/iCHpSnJvbVOFNNlrXMSVx3wVXJZPTq06CX
	 GewnEuXs5eeE/aasoWATvTFFBEj/CrYQsABzZOvfXAvH2DMFJQeyb4SzAMi1bPSWiZTlZ
	 9M+OZ9L5V1VaDl6DWPQE5qcxuWKmPH/EEy7/HqSD/FqoaqNYrx85FXfdvEpW2IIsWMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0dAK/CeEtYaA58GCvFEXYlvFDthQfDQTTsMlbj5yIFM=;
	b=dMLzUm+i1nuQ4B1SuT+rfjPPlBt7fyUPVwMvFPmdmESo+OVHZAIpmLDK51oyuYv66cK1
	 0mkcvuUFcYGDI0yV8egnBQKkJCflqTQCn1V91JMqiBItwrxR4/QzTSnMpSfejKpm68eB0
	 yxMRLg8M67Xh4gkR2Dqg7zr3YDbseFRf3dUiNYd0tApoWm3Oc1r23TIOvrHE2faMPUcz3
	 Mlc+TtmryqH8ySUz/GpX5lhs78iiqMlwud2lXV8cKXnF1quEkLo7DHiB0aJoeC5y9GOUh
	 id4oXduLoMbRnsqRzRMhyWw2FKpO3HcKNw8LEMi1XP1r8Uyy89Y8lHSZOGYbORUJ6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJpm3MEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84DF606A683;
	Tue, 29 Dec 2026 16:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJpm3MEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7CC51F000D9;
	Tue, 29 Dec 2026 16:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563469;
	bh=0dAK/CeEtYaA58GCvFEXYlvFDthQfDQTTsMlbj5yIFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fJpm3MEeJyku146zsmq/HTfUQ/C8iKA+xoDAl8XSuThuQt50rcvjBPgdPkRzQ6CAi
	 EKq/N/1ek46bGHFnBpBPDY+LVnBkQ/T6OQsukz2V9Qns9pVjo1VIcrfSq8nL7+I/ac
	 QbHTk9ahVwgLEF3huhGpLEXfENxlHNlYOzCZQz5TrACf/susV10zvh+7OftzCvmIsl
	 2jFbYNF/hHHrf6YqtFukKf6OR8UhvuswtqRUv2R3u+o0QGakmz8abUmhRsY7V30KVf
	 C7sXdiG7gdYbArKWlHQ6TFAwfv3ubD+gywGAaOxb2kcaT6VAX2prHSEgOuOUCsed4g
	 XiaCkWkHt59Kg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 23/26] fprobe: Document in-place sorting of @syms in register_fprobe_syms()
Date: Wed, 30 Dec 2026 01:57:44 +0900
Message-ID: <20261229155540.78182-24-mhiramat@kernel.org>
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

get_ftrace_locations() sorts @syms in place because
ftrace_lookup_symbols() expects a sorted symbol array, but the
register_fprobe_syms() kerneldoc did not mention this behavior.

Document in the register_fprobe_syms() kerneldoc that @syms is sorted in
place and callers must pass a writable array without relying on its
original element order.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 96bfc11c8409..ee61837350c3 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -1117,12 +1117,15 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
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
+ * Note: @syms is sorted in place before symbol lookup, so callers must pass
+ * a writable array and must not rely on its element order being preserved.
+ *
  * Return 0 if @fp is registered successfully, -errno if not.
  */
 int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
-- 
2.53.0

