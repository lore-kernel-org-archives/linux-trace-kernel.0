Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720693;
	b=Oz+fn3DBEApiPxrKxKxmyQcr5Fn15eOrtFQWup3trrhdSSw30mV2979xNzGe079Rn3s9
	 GpCjEQTlYj+td+SYHUrURkNSo0S+7UAENSXWUNFa1TCEC1TZfQefrYeq0peFFFBCaRwHm
	 084id+jLYWv+mttd/9eDHw4Gpd8TEmLotKTeyw7IdmUDbvwfIEES3g725uPpMhB481Eu3
	 yXipH7mqL24XWMu6L1eXJZxF6EG4McW+OMr4nfP09cdedMB5gHsll/r01mWbA18wwIjob
	 s2CYOXEbZtCi4j7B0aCP6xKghFX6ZyLQYCJp2A5LT9eftfes9Q6L9z/z9LmcVHIUZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ozPUfbSET0iIJOYOfm+v7/I+RZ5UbQMgPFCGRePCAY0=;
	b=eGwRZrKzsR2PImuMtttH+2UA9yFNkvTVVHEUZ2iHaiADpqePvWdOKxwihT4MmZqgUTXv
	 bHQIbtZ8W4Wu9Ux333gV/ON/Zhn70gFewM3X3kI9W2Y+CQN0HsE+xaTQcPPP1kuqIvW8+
	 GjW9dhm5Uq/4CwA9rCFpZArqu0IHPirhq7JZW4iA4xsQ614gwvgnGbVLDMuqu9znCxqyU
	 4TmUZjT6y+ezgfFb0gWwA3k8I4OEJH0kYBJFnJQ2yk9NwFQEbonFg6m65ix+8vbz9zZ9C
	 YGOsthX18T9bWMyn2NhudL19OwQxTVhOLtHTcTVwlUH1mxfjLM/R8Et6zIyXCKDt+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9VyzQet;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78B9606A683;
	Thu, 31 Dec 2026 12:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9VyzQet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8AFE1F000DB;
	Thu, 31 Dec 2026 12:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720693;
	bh=ozPUfbSET0iIJOYOfm+v7/I+RZ5UbQMgPFCGRePCAY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V9VyzQetcXvynfk200bcjMIqQn+bGS/SkHIba4ZbX5VP0PvZsjAiC9tuXrJaF/Nx9
	 oJns9IE6K/mOdMqrDHguOLV9OG5jnzaRLFzk58jROteXbihix7yANKffIwBE8iuZhZ
	 g+TtGmEwU2KtMiMk5eVORZbbnh5ciX1oEfrfA0Fpq8X+a4DNJRm1MQVmv8UFTTFS9g
	 f7xFa8n3hsQ9gnbJ+hd1csFW0YvJKi2JXivyGy3kMjpqPV4qmOb91+f9EHDi069m9x
	 YGH/Q9R0YE6hV6DOskNhuVnTM8j2VkYH9y8s+qQhVHCEJLVlp0FY1/Fv1B+zGNxdmI
	 gBf7kbrSrbObQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 01/26] fprobe: Guard __module_text_address() with RCU in filter_match_callback()
Date: Thu, 31 Dec 2026 21:38:08 +0900
Message-ID: <20261231121228.93954-2-mhiramat@kernel.org>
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

