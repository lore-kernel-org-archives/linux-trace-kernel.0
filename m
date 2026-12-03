Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327516;
	b=dxBTi8h/81rfnYEcKhH1OW+od5cQGyluj9PpUJUHR5dL74ScI1i4K4B0vgEpeVdIFy77
	 QhN9Ls48r7MStPZqV6QfHpfJrCHXN1wusi2RzFQp89K/s7Mg8g2XrYBLw+Y1/wE9aj9x2
	 LrqlIvoIOoQ13sdKFxxp3dqsU4g0Eqip8LfI9at6KqtMl9nOwD7fyjaMmAtEnYdzceXuv
	 c/J+ktIdkCLAI+nw9DtZYTPQIF32t3Ln6GGB3+S/ZoclDiJFYP8PJF7xf5LIm78YO3iep
	 5niqHj7/v05cDM9z7Dy/HqFKPz6LjbMV6/omPXy4dNCOBBPtrDLVUZSz876KuYlSIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327516;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+WSlg9DrcrzGa27/kUI1bT/G78v19bZwgCtISyLjWz0=;
	b=x3z1CYthOz/mZVyK45EUSc/Q6MN9d0IgYZ+Sy2cAxLHpqUKg1JcFJ099V+lNcOpLNsOu
	 GvvdF7YlTDvRYtxbAiNYJgN25s6R3dHizo4WvmCtQZ4WG5RcQbKBb5iSX8mR+F+fLexrK
	 Zn42WwpkWBEAhFdPXT8Uqa8jIGTIdLiXYFqrzyg7afwfdoziELZaqDCkvHyEV1yJa5OVP
	 ldALdS/YKR+B39/is+o86heK2nbPNcx3QfXMqhx0iejo28nNi+K/5qufsIdyfJMsEzoT1
	 428wrvlw2fBL3cjzJovPji9QWElVczVqqDbx1K/tHLFA8PjM178X2jG8irjUL/Qv9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=xaif4gkp;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=vasS2Itt;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E40B606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E40B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=xaif4gkp;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=vasS2Itt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796327512;
	bh=cvwO0x+evwy8DkrDw5i5u/UnY28uBktjlayWdEh+lZM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=xaif4gkpTpgNMUUxdFn2w0JmgRsRQh8qor7XWTUxYW4vAUowaLviSlrxGDSTgJNax
	 ExuGgaDiI405N7waGIXaEBzq7cESoIjC+wKM8uQ89BRDIX0XZ9K3y1tsg/CAd/mTij
	 5AeqFc8AMeXu43A7sB7LwoOsgz7okvxLqeYopKbLCXDZ28Ff1NKgJCHRz3D4aiLJUo
	 BdJNtuW7+UcmMjrD4bx/ebpMTiH/mFZobvvR42GNbgK1Ohad8/kmmXypEO5bsLYAo5
	 8g9LAtBAfbe8Uv5nLggT1236m/F2TYCVTnFCuI85NM6c/QiS/Tww1lhfGBrN31d+cR
	 wA+reZBsRpKHA==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id UYCl6+TRS0ikILhy24lJEA
  for <linux-trace-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 19:51:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796327512; bh=cvwO0x+evwy8DkrDw5i5u/UnY28uBktjlayWdEh+lZM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=vasS2IttkBnr2BBSk6K/tNfr0pRkX0ecMQHC5PncVuZKHBe6toNNfu6Rx/K009XBZ
	 HyYppaYevIrOwAQl7nkq0v3YN0gZSXkOZGAdg2OTu1WbgJrMvmjUgBSNmUY36teuYG
	 GMaO1pnW1KkhHkXK7MvPFi2PLFROsHnoqzjvVMVm0SOY9SqrvJMbdqb7WOoOTnnwRH
	 IHstHviIeFUFSzqdgK61ekn5++M7XS5QgL+EaKcCekYGyagLdQQ93EIzsIcwHMek+l
	 I8bkv6jzGbHEPKzPtG0GGC757txNKVewNrE6CGoLW2G8noyuRSpHiXkKsGdzGAPo0Q
	 eVefE0pl432zQ==
X-Session-ID: 0HaP6TvbRHy17IrfdpQ1ZA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VwblKoMlFqJZ+HmZKxu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id 0HaP6TvbRHy17IrfdpQ1ZA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 19:51:52 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Daniel Bristot de Oliveira <bristot@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2] tracing/osnoise: validate and safely print sample runtime
Date: Fri,  4 Dec 2026 04:51:51 +0900
Message-ID: <179632406628.3855633.16468487680690267787@skku.edu>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The osnoise runtime parameter accepts zero, allowing
trace_osnoise_print() to divide by a zero sample runtime. A
sub-microsecond sample produced while stopping the tracer can also be
truncated to zero.

The period is unbounded as well, so converting it to nanoseconds can
overflow. In addition, do_div() truncates its divisor to 32 bits, making
some nonzero runtimes act as zero while printing a sample.

Require a nonzero runtime, bound the period before its nanosecond
conversion, and discard zero-duration samples. Use
mul_u64_u64_div_u64() for the availability ratio and keep the trace
printer guarded against a zero record.

Fixes: bce29ac9ce0b ("trace: Add osnoise tracer")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Bound the period before its nanosecond conversion and replace the
  truncated do_div() divisor, as suggested by the Sashiko review.
- Drop zero-duration samples produced while stopping a tracer and guard
  trace output against an existing zero record.

v1: https://lore.kernel.org/all/179620722295.2187910.14090340832228644346@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 kernel/trace/trace_osnoise.c | 10 ++++++++--
 kernel/trace/trace_output.c  | 13 +++++++++----
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace_osnoise.c b/kernel/trace/trace_osnoise.c
index fbba42286747..7f8cbca7b9a7 100644
--- a/kernel/trace/trace_osnoise.c
+++ b/kernel/trace/trace_osnoise.c
@@ -17,6 +17,7 @@
  */
 
 #include <linux/kthread.h>
+#include <linux/limits.h>
 #include <linux/tracefs.h>
 #include <linux/uaccess.h>
 #include <linux/cpumask.h>
@@ -1608,6 +1609,8 @@ static int run_osnoise(void)
 	s.runtime = time_to_us(total);
 	s.max_sample = time_to_us(max_noise);
 	s.hw_count = hw_count;
+	if (!s.runtime)
+		return 0;
 
 	/* Save interference stats info */
 	diff_osn_sample_stats(osn_var, &s);
@@ -2648,11 +2651,14 @@ static int timerlat_fd_release(struct inode *inode, struct file *file)
 /*
  * osnoise/runtime_us: cannot be greater than the period.
  */
+static u64 osnoise_min_runtime = 1;
+static u64 osnoise_max_period = S64_MAX / NSEC_PER_USEC;
+
 static struct trace_min_max_param osnoise_runtime = {
 	.lock	= &interface_lock,
 	.val	= &osnoise_data.sample_runtime,
 	.max	= &osnoise_data.sample_period,
-	.min	= NULL,
+	.min	= &osnoise_min_runtime,
 };
 
 /*
@@ -2661,7 +2667,7 @@ static struct trace_min_max_param osnoise_runtime = {
 static struct trace_min_max_param osnoise_period = {
 	.lock	= &interface_lock,
 	.val	= &osnoise_data.sample_period,
-	.max	= NULL,
+	.max	= &osnoise_max_period,
 	.min	= &osnoise_data.sample_runtime,
 };
 
diff --git a/kernel/trace/trace_output.c b/kernel/trace/trace_output.c
index 0850b3ad5707..afc89f235a30 100644
--- a/kernel/trace/trace_output.c
+++ b/kernel/trace/trace_output.c
@@ -10,6 +10,7 @@
 #include <linux/mutex.h>
 #include <linux/ftrace.h>
 #include <linux/kprobes.h>
+#include <linux/math64.h>
 #include <linux/sched/clock.h>
 #include <linux/sched/mm.h>
 #include <linux/idr.h>
@@ -1642,10 +1643,14 @@ trace_osnoise_print(struct trace_iterator *iter, int flags,
 	/*
 	 * compute the available % of cpu time.
 	 */
-	net_runtime = field->runtime - field->noise;
-	ratio = net_runtime * 10000000;
-	do_div(ratio, field->runtime);
-	ratio_dec = do_div(ratio, 100000);
+	ratio = 0;
+	ratio_dec = 0;
+	if (field->runtime) {
+		net_runtime = field->runtime - field->noise;
+		ratio = mul_u64_u64_div_u64(net_runtime, 10000000,
+					    field->runtime);
+		ratio_dec = do_div(ratio, 100000);
+	}
 
 	trace_seq_printf(s, "%llu %10llu %3llu.%05llu %7llu",
 			 field->runtime,
-- 
2.43.0

