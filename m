Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644895;
	b=SpfDUrPaus+7OUj9ifX+VUYfSBUecLqkELcZMMFWEgpchTKYu421yh7A4BQbYMZ3LUv/
	 QayHIgBYsvIKtQ6xhk8p8y8/vU2XFVdYpSZi5E29V8wihg1my5xVsvsNW0WULtXsrRiPC
	 Nk8k93H77cp0wuTgc/5L8RAlDaAYaVgx7qYJAzv+ewkzFHzN+WRShO0A74D2vMk/g/x3a
	 eXGPyQovRQQr3seBVDpTgxpX6zydZ84Py2twmriZ907fJSOVijZa6CJUIW94gDdwN93gF
	 1eYNNlj73ali47uNaIszmckPJPMe2aaSr/og3Qm37YTDJaozAr6Un75B9MHbNDMm/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ozPUfbSET0iIJOYOfm+v7/I+RZ5UbQMgPFCGRePCAY0=;
	b=Jkb4yPsXx4DSChTB35U6l50MTSwlV+eYd5R2nThYV11Ze7AnKHxpwhPJ848dvB87mX20
	 8+nXeaFv1ZhtQrNzFnkdU+ay/qTUgSiDR5vBThAhIfDrrqOQLZu7GjXyZQT3521YeI4Zy
	 BeK9b/Njun0p1Jt13sDR6wEnp/vQjANPicWHT3mxSeTrS7y39Ztms9OtW1s3S+MXDwLwb
	 6GF9W2QEOtYyRA0LEVCAVhYzyqutLWeqCiUtXSlqEqz425uZOo+NPhRxqM3Re8SP4Y3/C
	 nfsohVZI8zmYtkCtpjgLz3e9dPwv8A6XXK1RMsAP48xXfLL9R8EtQOQmC/Ox1UrG1FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maO4Qrup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04085606A31F;
	Wed, 30 Dec 2026 15:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maO4Qrup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4D91F000DA;
	Wed, 30 Dec 2026 15:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644894;
	bh=ozPUfbSET0iIJOYOfm+v7/I+RZ5UbQMgPFCGRePCAY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=maO4Qrup5EuOD12KUYGcTQeGrDbGLQy7HB8CHZe+JVUL2BD0UY4y7qGImpuWmM0kP
	 GgOS0eznwZlcEMHfj8psN0XHGuaHXCdktjo8YqCzSVpJtnBzc7ImPMBy4Qw39UHmuF
	 b3/UtcSLrzHlbxNdMWumLcurYlH3d0CqVY22RKvWMihMwLnl3lY9jkiecQOz8wVKzJ
	 8bAd29rmFcJEDiEgawrdIr6/pxcH8m3xjRWMDTtqSCcBnPQg8uWYg0AuM+Ue6hw+FT
	 PGUWuJqgyNO6XQqaWGrYnYvijESRhn065+6N53nX+rXt0ynWmIRokhOKAiNr+KgDXh
	 BHjkeLDd9uesQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 01/26] fprobe: Guard __module_text_address() with RCU in filter_match_callback()
Date: Thu, 31 Dec 2026 00:34:50 +0900
Message-ID: <20261230150245.82233-2-mhiramat@kernel.org>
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

filter_match_callback() calls __module_text_address() and
try_module_get() while invoked from kallsyms_on_each_symbol(), which
does not hold rcu_read_lock() or module_mutex. __module_text_address()
requires RCU read-side protection or preemption disabled to safely
traverse the module latch tree and keep the returned module pointer
valid until try_module_get() completes.

Guard the __module_text_address() lookup and try_module_get() call in
filter_match_callback() with guard(rcu)().

Fixes: d24fa977eec5 ("tracing: fprobe: Fix to lock module while registering fprobe")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 2bb1e34f6794..1e9827c65287 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -859,8 +859,10 @@ static int filter_match_callback(void *data, const char *name, unsigned long add
 		return 0;
 
 	if (match->addrs) {
-		struct module *mod = __module_text_address(addr);
+		struct module *mod;
 
+		guard(rcu)();
+		mod = __module_text_address(addr);
 		if (mod && !try_module_get(mod))
 			return 0;
 
-- 
2.53.0

