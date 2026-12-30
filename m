Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645033;
	b=G1HeXJzAsmaOfQvT8QFDdXnVFUSqGYEHLpA98RrkfDTjGLbAXGk8jIbRBufFM4C1Qzlc
	 xH4DLEBIeZu4A6/ZoamBJ+NIXtMxijyAVSRC7nAzS+DuWf0yJLtO+j5/Qge0wuUjckqCK
	 PT4Td+D2VVH0oVEuQLZa4Yf3KsiEDqKNjY9EypY2jEs0z1gTl601dYnP+Te3W1SBhzMFv
	 oYs+07llW64u5jfQXPJZkRYP+cYGL+Q3BBmJdD2DjDa7BxztRLff/8T1LgTUhmVw3Jaki
	 pAtUImJ5mxsKkf6veTf1ItPwAKwOG60wWPc4jm73+EepjcWDVylgPHhYQp4NAl5jWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1JQS6+uzywTkCBABdwpjPZsigJMEGPDmZjrNq9g5Rz8=;
	b=IV8MBvSq5aBzluw8XVHFa2AKPqUjAxDKGQd/Krm9M6UQBNT8hb2Dqa/ufTDrL2SryRbX
	 Mwm4PUlyupOV2zX0mQ9PeXEfN4CHtHktMWbac1qZBCtLe33UDkfd9EvPZic+Mc99YquJB
	 EWhlbQZmbMQvSUqhJMKaX4aPTCk927/aftcjUMPKyioz97TS1LTTCYQHDUtCY4YQCpeaA
	 9bkkmBGGElvbu7OtlO16e0VOryXOBVko3GTqzSPwd7JXLu5Ya1OFZf6cyI7jj/Nm0l8IS
	 fbWHXGgvd+/EzyKmGgsBkhka0x0M/dM490jDMqfCisvGJkRiTRap0t1cBu5q4V5/HFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5W73rS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0C4606A31F;
	Wed, 30 Dec 2026 15:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5W73rS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270271F000E4;
	Wed, 30 Dec 2026 15:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645032;
	bh=1JQS6+uzywTkCBABdwpjPZsigJMEGPDmZjrNq9g5Rz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S5W73rS9QcZZAJzEsX5ePSnI5ex3NKQCxj4FbMsy3reKNTYWokMnc/GccNljndOEA
	 gXMDQKUypK+0fUeuiV/fySZ/GHb4bbWHozGCElcnJX7xCuRQfdQ2+bbkCMcexi9yvE
	 1n96vZslrJKVqzxKwwNNLftG9XWRBvTeO5wHbgzSJ4lMNnY8Pbeuk4LFUhrnY3BNNz
	 iNa/x9q9MM/yPyi6C5DaiVHQwQuXbmiiMQS73pSwf9N2CwPWkiAgn7qE6M0EGUo5c2
	 SfTLQu3ZQQ1mIttgeG3RWyDhJXqbdjogHFN7pHuIFXRdeKciVo8mJBPVTukTsWMERQ
	 xgnN5B5wvRL3w==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 21/26] fprobe: Use DIV_ROUND_UP() for SIZE_IN_LONG()
Date: Thu, 31 Dec 2026 00:37:07 +0900
Message-ID: <20261230150245.82233-22-mhiramat@kernel.org>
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

SIZE_IN_LONG(x) did not parenthesize its argument and open-coded the
word-size shift.

Replace SIZE_IN_LONG() with DIV_ROUND_UP(x, sizeof(long)) from
<linux/math.h>.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index a9b043126933..51a3e8dc5a42 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -10,6 +10,7 @@
 #include <linux/kallsyms.h>
 #include <linux/kprobes.h>
 #include <linux/list.h>
+#include <linux/math.h>
 #include <linux/mutex.h>
 #include <linux/rhashtable.h>
 #include <linux/slab.h>
@@ -22,7 +23,7 @@
 #define FPROBE_HASH_BITS 6
 #define FPROBE_TABLE_SIZE (1 << FPROBE_HASH_BITS)
 
-#define SIZE_IN_LONG(x) ((x + sizeof(long) - 1) >> (sizeof(long) == 8 ? 3 : 2))
+#define SIZE_IN_LONG(x) DIV_ROUND_UP(x, sizeof(long))
 
 /*
  * fprobe_table: hold 'fprobe_hlist::hlist' for checking the fprobe still
-- 
2.53.0

