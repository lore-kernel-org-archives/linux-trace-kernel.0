Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291581;
	b=CWXPuo+bdgRVGuoRchcEIaqdTq5xu6U+0rGm8iLlApQTAXD0bhSP4n02oIIefqrpcGJ7
	 fcF1f9Y7755QhJTO8CafHisf8M7fUri1UdWG0FpYkVA/4MTX5VcsEWieYoRIBk/5PoYIc
	 PW7nYorO4BEWS1V0DEU/wCHy0pEt0QIgyKM/zjQD+4m31LyrW5qeLsaWVSNXPgwGlEcuP
	 fO+QTs9RSe58uEGasNl1wHI/STSvMGAeRMLY+RN6ggOZXN0uGrG45orL5TQFOmSY3OTQD
	 /3GrpMcQUblBw1a9puAsLZ3Uq7PmEy3l3/IZiTYVoLBWk+7NYDXPwcpMpm5Tn6cy0hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KdIKB7awqSb+yGX4BIUBxFKzGlPU2Tou8EgbhpZuqn4=;
	b=h1q/fhsu0/0HIuvaZH9tRMAlWlvfVqzIVNrRAFYJ386johYtW85vAQv754j3zIbaPspB
	 RQvmSh3gWEnFGbTaVe6GYnsCHfyEP1JIfw0ByCG4RIbSnd4DN6uaoTwAv2X0YzRNULuB1
	 /T5eUHUiWjJa+ZiR7o5u7B9PnPciYMyU04kIyDfVvmy530urYCb9KJo3us5l9qGWzGQJd
	 oOUBx9sxFDvofu1yGoyDiArM8L3FB7L61E8ybSyO+9dkrLMbYtQX05H66e4azPCjYQvod
	 c6TBh7JAut4zxmI0phljCNu1o/z6P6eJg40FDC4DyyeB9omfLAS16TzifYdHfL8MAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2WpntzI;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20567606A334
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20567606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2WpntzI
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso127516eec.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291580; x=1797896380; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdIKB7awqSb+yGX4BIUBxFKzGlPU2Tou8EgbhpZuqn4=;
        b=Z2WpntzIUiKhkQKdDshPt6iQlunyHJvrr0Tz7qdk1HPnyzwJK4pyl9pXAnCmV376cf
         psCFARr1ZE7Q/Ixs2N/agPvKQLjmpEJm1OapJgKZgMQs0TgRFIY44tiF+PoSQaGloFv2
         uywNAdVX52g+uQrGQy3Gm7KoqkDwiEzU55570wgw/q9OfmUxKy8d6s7OrO+YwSeqj1zU
         x6NMhahLKFfj4Wl2y/SeWsdP7lTFviAZTCGvWWvvAaYi9LriBJg+cm3/DAQhH0Y4jYBO
         KthrKIgfHPwnM4kr7p3dNxH8GJr7N7c97LoHdRvsFUYi3N/pgY6VFvio4lr9wcc2KI7R
         NVuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291580; x=1797896380;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdIKB7awqSb+yGX4BIUBxFKzGlPU2Tou8EgbhpZuqn4=;
        b=TICyfCaNPBZAviJwbB81qco7xcfYm8tTzkObgsMz7TTAhDXCShHM9LibO1Du5n11Gf
         2L9XUKKpQgRPz+XChgyNMREfFy+lnhphkTeZ4MSVdRYSA3NTTfWmdsJBjE/L+pT8vS7J
         nxt/PfUfL/df1s4Zdi+Y6LnDZV7sicL7wHCHinz3bxTRC7CABORLnNNYbkw6lZK3X5Xo
         NIMk2jXAxWHIBz0zJSqonWMaMX8zNgev+28axsWkOpAI9CsqZQcVSRXMR9hHFluNhDva
         JfNXacRqcplOC6+K9hgZfQpCLK3PVlsu6NgqpTUAbLhssxa2zhvrzpo2bZqexLDp5JIG
         p6rQ==
X-Forwarded-Encrypted: i=1; AL+hErG19uYVl682WEogB6K47ZnbKkPpnfAiAJ+auXOmrCDpJ47Zp23K2YAGNyUyb0xL9ve27oIGI3ymeYsYhmVRk52y8VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/VZowCaMKnIVkI5mrt2bbK1XYbn27G3Pgsmd1BqHD4iiX1AiZ
	sNw85kwGkAskDOahMp3Wvi79qu7vU3TNI7gD+vd9w71doKt0sYNgxTjKi2q/H78skyVd0CVDbcX
	cO5VSR/t/hg==
X-Received: from dybry7.prod.google.com ([2002:a05:7301:4d07:b0:389:e6cb:b515])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6404:b0:387:47d9:aa0e
 with SMTP id 5a478bee46e88-38a40bb3c7bmr373248eec.31.1797291579741; Mon, 14
 Dec 2026 15:39:39 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:20 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-3-irogers@google.com>
Subject: [RFC PATCH v2 02/11] tools headers: Add linux/nospec.h copy from the
 kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy include/linux/nospec.h to tools/include/linux/nospec.h (using the
standard /* ... */ header SPDX comment style), include
<asm-generic/bitsperlong.h> in tools/include/linux/kernel.h for
BITS_PER_LONG, and register linux/nospec.h in
tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kernel.h |   1 +
 tools/include/linux/nospec.h | 149 +++++++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh  |   1 +
 3 files changed, 151 insertions(+)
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
index 000000000000..a9a0bbf0538c
--- /dev/null
+++ b/tools/include/linux/nospec.h
@@ -0,0 +1,149 @@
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
+#define __nospec_ulong(x)	((__force unsigned long)(x))
+
+/*
+ * ternary_nospec - 'cond ? a : b' as a data dependency
+ *
+ * Unlike '?:', both @a and @b are always evaluated, and which one is
+ * returned does not depend on a branch the CPU could mispredict.
+ *
+ * @cond is tested for non-zero. It has to be a value, not a test the
+ * compiler can turn back into a branch: if it has seen the same test
+ * before (e.g. an earlier 'if'), it may fold @cond to a constant. Use
+ * ternary_nospec_eq() for equality tests.
+ *
+ * Architectures can provide __ternary_nospec() as a test and conditional
+ * move.
+ */
+#ifndef __ternary_nospec
+static __always_inline unsigned long __ternary_nospec(unsigned long cond,
+		unsigned long a, unsigned long b)
+{
+	/* ~0 if cond == 0, 0 otherwise */
+	unsigned long mask = array_index_mask_nospec(cond, 1);
+
+	return (a & ~mask) | (b & mask);
+}
+#endif
+
+#define ternary_nospec(cond, a, b) ({					\
+	BUILD_BUG_ON(sizeof(cond) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(a) > sizeof(long));				\
+	BUILD_BUG_ON(sizeof(b) > sizeof(long));				\
+	(__force typeof((cond) ? (a) : (b)))				\
+		__ternary_nospec(__nospec_ulong(cond),			\
+				 __nospec_ulong(a), __nospec_ulong(b)); })
+
+/*
+ * ternary_nospec_eq - '(x == y) ? eq : ne' as a data dependency
+ *
+ * @x and @y are anything '==' accepts, and are compared the same way. The
+ * main use is checking an object's type before treating it as such, e.g.:
+ *
+ *	return ternary_nospec_eq(file->f_op, &socket_file_ops,
+ *				 file->private_data, NULL);
+ *
+ * The caller then tests the returned value, never 'x == y' itself. If that
+ * test is mispredicted, the code that runs speculatively sees NULL rather
+ * than an object of some other type. An earlier 'x == y' test would also
+ * let the compiler use one for the other, losing the dependency.
+ *
+ * The generic version subtracts and uses __ternary_nospec(). Architectures
+ * can provide __ternary_nospec_eq() as a compare and conditional move,
+ * which needs no register for the difference.
+ */
+#ifndef __ternary_nospec_eq
+static __always_inline unsigned long __ternary_nospec_eq(unsigned long x,
+		unsigned long y, unsigned long eq, unsigned long ne)
+{
+	return __ternary_nospec(x - y, ne, eq);
+}
+#endif
+
+/* @v converted to the type 'x == y' compares in, then to unsigned long */
+#define __nospec_eq_arg(x, y, v) \
+	__nospec_ulong((__force typeof(1 ? (x) : (y)))(v))
+
+#define ternary_nospec_eq(x, y, eq, ne) ({				\
+	(void)sizeof((x) == (y));					\
+	BUILD_BUG_ON(sizeof(1 ? (x) : (y)) > sizeof(long));		\
+	BUILD_BUG_ON(sizeof(eq) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(ne) > sizeof(long));			\
+	(__force typeof(1 ? (eq) : (ne)))				\
+		__ternary_nospec_eq(__nospec_eq_arg(x, y, x),		\
+				    __nospec_eq_arg(x, y, y),		\
+				    __nospec_ulong(eq), __nospec_ulong(ne)); })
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

