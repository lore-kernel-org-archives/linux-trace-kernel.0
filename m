Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563316;
	b=WclBEbk3E2EdDuW/zz0w774tw85nbcbNT7+p64Nc2hpDwZjnTniAM3uD4b926GsK7Nke
	 5ImHbCSaMduw/4y1fanXvTZDCUZ+E5jSmI9aG8B2735naSZoJ+62z2qsr8KfMyREO38qV
	 uaKUGCqzqevEVADOsVbkSTAuB6AgqgyObnyylTVH+9+oebRQjD/ez2yBCXqum1rAxFeKP
	 d9jFfCfhGyAAhmD6+3p9kLS+kRbO21A3mTMXeK1X9KvF39cCIb75cSp/BNdp21+rFAcQu
	 v2Th7EtydEno9d5Q+t7ObDe3/zkUoXPSrGEUSrnoKPuna8INWa13wrDFSTq0Vnn39Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ozPUfbSET0iIJOYOfm+v7/I+RZ5UbQMgPFCGRePCAY0=;
	b=YSfbj/kEo5CFyHgf1tQvIUvgORrZdBuRTELkFg4wpy1VEJps6hRQm86EsEuDnoLZvBSo
	 yco+cPvk49EEmgTkO7XiPM0bgbxq2Pign+ieoSoz5fLFyx7Y7AbP56ZqCQqBc7iw4sdW4
	 hkGv+03xFZSoerzuGWuO0K7O62MtyrUnic+VCaZFmiyCXZmMZwRp3r2Ss8hhgBXR5rfeg
	 KrsTz/t51pcrnDc3ThTW9NjnieoeJW2Co2jY6E2HkeGSjEgzzYm3yTDIaJP5hd4VBvqcp
	 uyiuZUm1+0Cy/NrBcG+CsGEvAeCkl+X17MHdzlw9wa6yK6NrwuQOZxSVepdpCAWoiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiujkPie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD86606A696;
	Tue, 29 Dec 2026 16:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiujkPie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 073171F000DB;
	Tue, 29 Dec 2026 16:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563315;
	bh=ozPUfbSET0iIJOYOfm+v7/I+RZ5UbQMgPFCGRePCAY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NiujkPieoBsq1nMnXPl2W/Q1K7AQCrdEWsW5PhSwhoELrUTv5VlJIT7WNkJWCGqP2
	 C0A45fkjFA8zn3HUia1qRVCv1NTyojuBaRYbM2/Cdw73CcZgTAb1QxTw7Hm+iY5J79
	 FxIUP2oaUuPla2zOHYHaUtaA0rcU2o+UtiLlVQLzdWbYRCGn+4PwK8vXAJzQ0CF9mO
	 EgqsGrqaMdwOgJQqdRb3g1Rcsf6KQE7xGnLitvzuX183JDJBaEQwI4JANBet3jQV6+
	 IjI10pePjGEZXP4xHCa26LG0vGkqFlwei9treUuJabNqDkjJuEIji/17p00hs5mDjr
	 HxvdVYHyGV0vA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 01/26] fprobe: Guard __module_text_address() with RCU in filter_match_callback()
Date: Wed, 30 Dec 2026 01:55:11 +0900
Message-ID: <20261229155540.78182-2-mhiramat@kernel.org>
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

