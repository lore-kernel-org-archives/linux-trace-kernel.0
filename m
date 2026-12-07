Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678908;
	b=c6Gpz2kP7rXWyMKhDc9qBP3nkzpxHcEBx0Um7Jn/KKbpEDaBDS3x++hgJWeptQMxgUNQ
	 BCujiieAE4e8Q0WFu9YP/PPlpJHztdOS/IRMvQ5LlF/14wS0DKDbx8Rmp3YK0m4wZQzY7
	 yBtwwLMs4EuBVyu+NvVc66qqDtpDgWv6I7wYpOdLU8oa0ACIFqS6jJkiYYpRETFwfKXqx
	 Xsq7Kp1M49D84JnyblphhB1h+q0CSYEYkB89zLiOovTFF0InHWOthj12jYSv5DDcnLACH
	 xDVMBEGomRZU5Anp9UFYsh3YA3w6x6zwcG+DUXvV3XOIhCn0gUT4CvdlboRekJC2Zlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8G6Dib3rLBgp2mOTR50iPDTUy7P0kJ8ZJGgcE+7MUFM=;
	b=2WTAT1rlM2EfMoqVqO6V0aQjEbG9QMxQc3q1TF91sknz/xiBqvkMFcId2UMah3WX6EIE
	 HFrTjuvfBwQfzQLO/vFJmSDjjnutb7WkIqhOfVi23I5x2XlJVWEx5WUpjHtCSbj2M+b7l
	 dkXvVqicxih+0UGkVRBElPlYCM3kRVlmCFj38wgeZTG7+PvJqKZu9yh2hWzwEWkGZu2VT
	 EhC/RSXYnU1ZzzOaGEd5WkO/CY4IH3/6kP1GXEgImKNxkQYPk31SfMPSiupV1RSerix7L
	 oqrQgvjOes8/4xisUHlJt8Hzzkr2Dpjf6f9WseZC5RluTD64QRKnEukSGo6QIHHyvJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=avmk0yAu;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FF4606A697
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FF4606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=avmk0yAu
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso5265099c88.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678907; x=1797283707; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8G6Dib3rLBgp2mOTR50iPDTUy7P0kJ8ZJGgcE+7MUFM=;
        b=avmk0yAuX4lf73NBbZ3xQgMM01tI/gvxwCiLiNQiGQTYZdx0KBUriLh8y2yvwRjOuV
         ALlcB+EY17JjaR+K0A6v6rSz5DWTOya0El4RXjICoMo5Yrod8AOPAHKcxDVw1U/xW322
         GYhWH4sUzNw2tebfukEiJXQTi9HBgY9jU+JORPvXuYqw/LmPw6sWPbNJgNKfvWSE+8Vn
         IwFxlI7TiYJcrQbOKpVH1gKn75UnvpyjoSax7oejmol91wDPAgAAC4OYdRfM38FuRDjL
         +D8WZP67hmlxWevE55MlU2NkfUuGRvi1EM45VGR5CLZyWT8rUIy22a8nWGiAtF1L/6Ya
         72mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678907; x=1797283707;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8G6Dib3rLBgp2mOTR50iPDTUy7P0kJ8ZJGgcE+7MUFM=;
        b=OcYOp6DVzyuRBhxmUiNPlVsxF5AsMVF6RUu6+QoYlpQ88zzWc5i/qjoW/ScHR99PHb
         BUob53oO+igRFbLPm/kTTYRG6JyegQEo6chzWNpuEZapIuxqf8ghLkVb1ITRO/lpFkYB
         8T9203gC25bFc81EjDscq8/VKPwxJWhLkXBoFv4j5sjYDRuMH2JX14r9IgymyJkpmz9I
         Hmd9b5XuLCfYRyLxdL4WrVSh9LV3d7G5w3Sd5VwA6hHU5Q/8tB7guIAdC+JL4CuRrlNn
         uQrS6TZhxGrtmZljwZp4Y6WChi+doq++xixF0Tx3cmVQoWQCpy4RcVgYXZS+GUID1kKo
         ukwg==
X-Forwarded-Encrypted: i=1; AL+hErFNWaf3Df+8xM5o2FKyWWrBjJ4sqSOGUWpUTfG8MQwReiIpyF67zlUPeLhYQ96LZtGnr2xmy8InxXF3KQPmxJl8v6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z87igT3scD3BCl7LPM/8nSTAbf+fTluCHJVKwEyq8wu6ft5tEPf
	n+lWq1mxV2LC9pscbSAxxJLj8rcKvdI3D+TWg/ldjH2CoFCzdOzWcb7fveL2Q5JCQ59h/1WyqPQ
	eUSbnKcrczw==
X-Received: from dlbur8-n1.prod.google.com ([2002:a05:7022:ea48:10b0:1b2:3bdb:f218])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7
 with SMTP id a92af1059eb24-1b5d7114b22mr10561805c88.36.1796678906646; Mon, 07
 Dec 2026 13:28:26 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:09 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-3-irogers@google.com>
Subject: [RFC PATCH 2/9] tools headers: Add linux/nospec.h copy from the
 kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy include/linux/nospec.h to tools/include/linux/nospec.h (using the
standard /* ... */ header SPDX comment style), include
<asm-generic/bitsperlong.h> in tools/include/linux/kernel.h for
BITS_PER_LONG, and register linux/nospec.h in
tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kernel.h |  1 +
 tools/include/linux/nospec.h | 74 ++++++++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh  |  1 +
 3 files changed, 76 insertions(+)
 create mode 100644 tools/include/linux/nospec.h

diff --git a/tools/include/linux/kernel.h b/tools/include/linux/kernel.h
index c8c18d3908a9..e0108edc2251 100644
--- a/tools/include/linux/kernel.h
+++ b/tools/include/linux/kernel.h
@@ -11,6 +11,7 @@
 #include <linux/panic.h>
 #include <endian.h>
 #include <byteswap.h>
+#include <asm-generic/bitsperlong.h>
 #include <linux/container_of.h>
 
 #ifndef UINT_MAX
diff --git a/tools/include/linux/nospec.h b/tools/include/linux/nospec.h
new file mode 100644
index 000000000000..464a9a9e16ba
--- /dev/null
+++ b/tools/include/linux/nospec.h
@@ -0,0 +1,74 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+// Copyright(c) 2018 Linus Torvalds. All rights reserved.
+// Copyright(c) 2018 Alexei Starovoitov. All rights reserved.
+// Copyright(c) 2018 Intel Corporation. All rights reserved.
+
+#ifndef _LINUX_NOSPEC_H
+#define _LINUX_NOSPEC_H
+
+#include <linux/compiler.h>
+#include <asm/barrier.h>
+
+struct task_struct;
+
+#ifndef barrier_nospec
+# define barrier_nospec() do { } while (0)
+#endif
+
+/**
+ * array_index_mask_nospec() - generate a ~0 mask when index < size, 0 otherwise
+ * @index: array element index
+ * @size: number of elements in array
+ *
+ * When @index is out of bounds (@index >= @size), the sign bit will be
+ * set.  Extend the sign bit to all bits and invert, giving a result of
+ * zero for an out of bounds index, or ~0 if within bounds [0, @size).
+ */
+#ifndef array_index_mask_nospec
+static inline unsigned long array_index_mask_nospec(unsigned long index,
+						    unsigned long size)
+{
+	/*
+	 * Always calculate and emit the mask even if the compiler
+	 * thinks the mask is not needed. The compiler does not take
+	 * into account the value of @index under speculation.
+	 */
+	OPTIMIZER_HIDE_VAR(index);
+	return ~(long)(index | (size - 1UL - index)) >> (BITS_PER_LONG - 1);
+}
+#endif
+
+/*
+ * array_index_nospec - sanitize an array index after a bounds check
+ *
+ * For a code sequence like:
+ *
+ *     if (index < size) {
+ *         index = array_index_nospec(index, size);
+ *         val = array[index];
+ *     }
+ *
+ * ...if the CPU speculates past the bounds check then
+ * array_index_nospec() will clamp the index within the range of [0,
+ * size).
+ */
+#define array_index_nospec(index, size)					\
+({									\
+	typeof(index) _i = (index);					\
+	typeof(size) _s = (size);					\
+	unsigned long _mask = array_index_mask_nospec(_i, _s);		\
+									\
+	BUILD_BUG_ON(sizeof(_i) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(_s) > sizeof(long));			\
+									\
+	(typeof(_i)) (_i & _mask);					\
+})
+
+/* Speculation control prctl */
+int arch_prctl_spec_ctrl_get(struct task_struct *task, unsigned long which);
+int arch_prctl_spec_ctrl_set(struct task_struct *task, unsigned long which,
+			     unsigned long ctrl);
+/* Speculation control for seccomp enforced mitigation */
+void arch_seccomp_spec_mitigate(struct task_struct *task);
+
+#endif /* _LINUX_NOSPEC_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 76fc6e20096c..3e684c851a86 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -193,6 +193,7 @@ check include/uapi/asm-generic/mman.h '-I "^#include <\(uapi/\)*asm-generic/mman
 check include/uapi/linux/mman.h       '-I "^#include <\(uapi/\)*asm/mman.h>"'
 check include/linux/build_bug.h       '-I "^#\(ifndef\|endif\)\( \/\/\)* static_assert$"'
 check include/linux/ctype.h	      '-I "isdigit("'
+check include/linux/nospec.h	      '-I "^.*[S]PDX-License-Identifier:"'
 check lib/ctype.c		      '-I "^EXPORT_SYMBOL" -I "^#include <linux/export.h>" -B'
 
 # diff non-symmetric files
-- 
2.56.1.987.g2ec0ab4260-goog

