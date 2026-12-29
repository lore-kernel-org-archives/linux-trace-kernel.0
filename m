Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563455;
	b=pKJAYodviFsgiVjFnFN3JUrLK6aXvROhpwxDoztJOZJgjq+3UQK5YS+S5xJwZkoFoG9x
	 /UL/dUEDToOJZKC1gHyoe09/HtWEjBs0BLbrSPecyijQT/vFVDwHzpFBKEysEzN1R9EjC
	 q1p4MRZE7E5TeNdz1R9fPWcCCynHvz9s8bqNrBLr2fzpk3SN4za44XTD+u2cuDIC7k4gs
	 SZ+YkucD+4HR/7Wlh6V2rEDnuurGZF993B3dWOmZea68XRzZqf4+fGxCu0p/Wo1MiBYf3
	 7iBbBJh9w/nuuKy8wDlh1+HwE2t1XJWuKtZUJY54oosa9lAU81XFWlqiYLZugnnIFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MJ9RDM5qP+eXPgpcI9VMoTi8+5EW+h5LiVQGmqqZFd4=;
	b=TFzMcrBisQImIeOyv/WFaPkkt6WNpnYx+3SA7z8GVCeWWbSAS7moFHDXMwKcGkfk1vLU
	 k/6cnN09UHrZlJKVGJW6wQlkRzeoHftxsc+uimcP2O1/Br1ZCEtcVNYoFL7p+9NhjSpk+
	 S6+GtFrsvnyfjNbonfcmosIl7dAEhm5lyN+Y8yJX68hXfoivCjuOiqOwzJPeOHLVCP9rm
	 61VpfmhTfq7SYPd09MEd/8TWyCZPGBVTFMBsAXRdS10ViszIMESf9qVujRsoUOqncMQ06
	 XQK6gxJMApWqSNko/ZKMHBmj2j+8qRHR87PXPnCIG3xusAcYfuzWC1LFL63UsHHW6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=By4636Fa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98C2606A68C;
	Tue, 29 Dec 2026 16:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=By4636Fa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0F81F000D9;
	Tue, 29 Dec 2026 16:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563455;
	bh=MJ9RDM5qP+eXPgpcI9VMoTi8+5EW+h5LiVQGmqqZFd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=By4636FaXiAizMfCArTfu2yccMJ+dJXmVHV1LPEq+z3RNopUT2Nr3pBevhF7p+4z/
	 J+nFgnoTxIe8KsbyL5H9CZdL/Q162i4A4WiIf7rgbdpSE7YhqUfdV0YmsSPfyOK/Cm
	 JdWklpLYnzHDPGxmAkemFZA0vnWgIKNw9MJ3jqSOSwipkkLGMdMquTzfJjBJ+xw8M1
	 cbdMfVOvcfcMiQZP3wP709I/vxF14L9w1MU1uqXZNZVlLME9opthpOC/n5J3BdrlNk
	 jgU9pUHM8rA5oCi6Jf3d3Y5ZFhw4YGXW8mHD52+Q/SMnCZyEcJNM1mYAqju+3iagMu
	 F8ZpNiSfTJblA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 21/26] fprobe: Use DIV_ROUND_UP() for SIZE_IN_LONG()
Date: Wed, 30 Dec 2026 01:57:30 +0900
Message-ID: <20261229155540.78182-22-mhiramat@kernel.org>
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

SIZE_IN_LONG(x) did not parenthesize its argument and open-coded the
word-size shift.

Replace SIZE_IN_LONG() with DIV_ROUND_UP(x, sizeof(long)) from
<linux/math.h>.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index bfd332bfbefd..96bfc11c8409 100644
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
@@ -23,7 +24,7 @@
 #define FPROBE_HASH_BITS 6
 #define FPROBE_TABLE_SIZE (1 << FPROBE_HASH_BITS)
 
-#define SIZE_IN_LONG(x) ((x + sizeof(long) - 1) >> (sizeof(long) == 8 ? 3 : 2))
+#define SIZE_IN_LONG(x) DIV_ROUND_UP(x, sizeof(long))
 
 /*
  * fprobe_table: hold 'fprobe_hlist::hlist' for checking the fprobe still
-- 
2.53.0

