Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720904;
	b=nN27EveCpvKeutnq2AteCojGc7nk1uY9FtvMdn6p6i5knFsB2CMTqVbY6w8Y9GZh+Jg4
	 Yc2K8j75+MpNzJEyFhbAUAXU5OY4jISJryzI+KGrnu1o5zBlcqBcME/s8uPZSe2E7K0GO
	 p8wM9wtirqODgbdIyfOiPobDRAyNdb5S+DRzikCBheN+Q/lP/9DcigwJNTC17a2Yjjpk4
	 8/D5t2B7X/Aw3rcYDQxKDHtwZIwbsK5zQc+sD0cCABLmtGfEQYQ9x/HBpKC1xBhqec98K
	 Um7yPbEAqMZItQkvKE3GxFhnZ+VgEhYIjqF9yilEZEN70o0qi3Pt5S28FZ9n8FtsJcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rLnKhi5jMSvvKdDdzTPGITRi+OQKCaImhI7jDkl8OXA=;
	b=C0lXhxHpx1Vx1EYjBDejzJLaf2ARfiVRvYQl/nvKoMM3oT5ExOPek0IkYAwA6bZx4hez
	 XTGxrTIKLe+93dksEQJf1Qu6pqWtOks+ywrG4pzlPlnXdDWjzltbgzs8plvTgFZceVX36
	 GJfv5qmNgDv3hU8h3bW8aBCaICgZ/OUgu4diUcN7r02FBzgONovpGbwGpRR0paq6ObxNz
	 EL9//fCEBIGxhGifqdv4IEIaFFQAxhVsaM2iL+lY4GLzP/O6MorlC2oKZhoXST9BobrC+
	 e/AbJbEYLbobiri0AWrCJ5IldBuFvGzkj/jvgb5eGY6+KMgDxhuZGA+yz1fmdAOGzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEOwmRTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9757A606A31F;
	Thu, 31 Dec 2026 12:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEOwmRTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3052F1F000DA;
	Thu, 31 Dec 2026 12:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720904;
	bh=rLnKhi5jMSvvKdDdzTPGITRi+OQKCaImhI7jDkl8OXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cEOwmRTVZ5uWtRoTWh0chz2Up/Feg4mY+IdMO/R856u4hANL7x1bl9UqSjHV3jHiF
	 MLdJjREDud6v43AdO6l+UZ0iDf40CiWq3dPfbUPDn+WvLjgI9MFEV9SO10y3e1yPek
	 SXaY4EHIY7llonp/jKcqIQYyUa/SLI85ixqYqH49c9T6y7VUczpTbb+RFApbfxZnuT
	 Rtn3xxKo6pQ0RrRNRO3qJk1imJuNjc+1LyoD+vXn8RMBDAtQNR357sxVnZ2ChRG13b
	 j/4zkIWA0Z1zAUY/ywFoaU7+1inanxvzPLo3AkNaEFiVCx9K6Ob1a0WyoqAPTS95Ib
	 17JwmFzi8KDTw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 21/26] fprobe: Use DIV_ROUND_UP() for SIZE_IN_LONG()
Date: Thu, 31 Dec 2026 21:41:29 +0900
Message-ID: <20261231121228.93954-22-mhiramat@kernel.org>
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

SIZE_IN_LONG(x) did not parenthesize its argument and open-coded the
word-size shift.

Replace SIZE_IN_LONG() with DIV_ROUND_UP(x, sizeof(long)) from
<linux/math.h>.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index ecc02696a2a6..5b7d8cab4723 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -11,6 +11,7 @@
 #include <linux/kallsyms.h>
 #include <linux/kprobes.h>
 #include <linux/list.h>
+#include <linux/math.h>
 #include <linux/mutex.h>
 #include <linux/rhashtable.h>
 #include <linux/slab.h>
@@ -23,7 +24,7 @@
 #define FPROBE_HASH_BITS 6
 #define FPROBE_TABLE_SIZE (1 << FPROBE_HASH_BITS)
 
-#define SIZE_IN_LONG(x) ((x + sizeof(long) - 1) >> (sizeof(long) == 8 ? 3 : 2))
+#define SIZE_IN_LONG(x) DIV_ROUND_UP(x, sizeof(long))
 
 /*
  * fprobe_table: hold 'fprobe_hlist::hlist' for checking the fprobe still
-- 
2.53.0

