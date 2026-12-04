Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360694;
	b=XBxp698KomB06K+R5waisTgyiAXcUWiQGrM48OFFrNLTh1HFjFcryVbHgT9nIGdm+ceT
	 Hl46PVZZ75Nm/Wt8SaLx6xkvF6BoMVPZ3rcTEfOLLGLdgOhvv9fbWhXwENfWmjuPSZI2I
	 /vIBl458VyWf370IYQlg15il963M4hYF0yK+j6kJQ5CHCbCuJf4S468NGqqU3ePmKzdWU
	 wRvbNctNHPoSEOmf7+ho5VNtgByvtOJDBXfCLtP9Jiqy3nvRRyo18hLugpFf2vdmXpu6S
	 oGFxVvC0rweN/9wJ2rT2SMigIQhIbcRngiclLdco0Zc+piynYUqiCCAf8fGCueTJYfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360694;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=INoSdR0OhV/ZzGqyFKq11G53yEdbwD4hsl9NoR/GyNM=;
	b=LTWT2z+nZEJ++m88oyra7ifh5+bBHd3HbHp/jXz3MNi8wV+wie4P1tRZErq9iDLS8xFD
	 gStu6QDwL7mqQ43KnI+djwLVTdQkYRkm22dHYRcD0waK1wDmfuuKi/tOwG3fkKOJK0rZv
	 +6iq+1sHbAfhAc4ISIbCwdTKKJ67tfrJQDK6m/IDFvRNMxem5enfSKKPdgThveWEygACf
	 kmfPmpm7n3kTZcTFn5aEbV5xBTRIvgUUe+XXl4pmRdm1CwmZzYKsBrJ3KJFD7Kk2R+xQ+
	 vZTzB3bOrv6+SZntsIkdCTa2OXLWTbsJVqNWhlsrW9TIoZsLO19mXbyGZaMu2Dh6Q+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=gTC8zXUN;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="W2fQJW/o";
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE5E606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=gTC8zXUN;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W2fQJW/o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360691;
	bh=/DNiyAxIq9wSzVaOdkljrOJWnB0feby9hICPE0uS7sA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=gTC8zXUNeQDUVBuNnL0OJnffCN8FB5MaVK5OfvlxHzDAxndG8CcCBmX3PDEJ07c3E
	 sWAesXuLsAaw3FrePPf9z3sdZCbjVdK8aTgsZzmqXjcPDmp9BpfRPw96moswW7zexX
	 uT2nG2JZZSJUNHliKaXqe4GZeiqLCuAZJAcbYwj0+h1ZG6kq7CI4NgPucFcVMDw1RK
	 OFwhHUguu3Uqu5VGBZROFNsaMGSZNUL+YloNoJ/urDgsc0dV3dhjEr1FZKSXxkwnxd
	 rDPGjO6BY1pvmnHgEAwk0Q17Ds3f5OrnWjqplk4QRR6031+bTiqKr8AJnUApILqjjY
	 1k4wp54/dVinQ==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id OjYK4-sXQuu+tiyPRux7Og
  for <linux-trace-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 05:04:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360691; bh=/DNiyAxIq9wSzVaOdkljrOJWnB0feby9hICPE0uS7sA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=W2fQJW/ocz2QzWAHHCFXepqJ7DtieA6+AK+hGxj4VeuiL2OwXhlhYd3D6kamaw5C+
	 0U1W10HzoABte9ylFMMC7fWTHilc2oIVM+dP/1buwDs6HV18LQW8U9HXNnFp89nwNG
	 lVusuz+R7HGVgI1wHF8vUd4qoUsMjmnqs1P0UtSyOam10VM4WL240VeSNRkvLJETit
	 CyEaiNPf42Tkyv8MvMyfQ5uMipVLyJRuRDV+oYlOYpfO7wdS3s3cp3y5oKwVhnYHsH
	 pfzi5ccySy3z08uXUIdbsIyUx48C4gDFB5hpCUReXRrzh9TYKL6aK84ccZMXquvibn
	 TmYh2YmeCtNeQ==
X-Session-ID: 0FCEql9-RnCLj96liPIs4A
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YdKZKqMlFqJZ+HmwaxU/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id 0FCEql9-RnCLj96liPIs4A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:04:51 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Daniel Bristot de Oliveira <bristot@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v3] tracing/osnoise: validate and safely print sample runtime
Date: Fri,  4 Dec 2026 14:04:50 +0900
Message-ID: <179633331752.64245.15271121236897350387@skku.edu>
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

osnoise accepts a zero sample runtime.  run_osnoise() then records a
zero-duration sample, and trace_osnoise_print() divides by that runtime
while formatting the trace.

Reject a zero runtime and cap the period so its microsecond-to-nanosecond
conversion fits in ktime_t.  Use ktime_add_safe() when forming the
absolute sleep deadline because adding ktime_get() can still overflow at
the conversion limit.

Also drop any zero-duration sample that races with configuration and use
mul_u64_u64_div_u64() to scale the availability ratio without overflowing
its multiplication.

Fixes: bce29ac9ce0b ("trace: Add osnoise tracer")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Form the absolute deadline with ktime_add_safe(), as identified by the
  Sashiko review, because ktime_get() plus the maximum period can overflow.
- Keep the availability subtraction unchanged: run_osnoise() rejects a
  negative interval and accumulates disjoint noise intervals within the
  measured runtime.
- Rebase onto trace/for-next.

v2: https://lore.kernel.org/all/179632406628.3855633.16468487680690267787@skku.edu/
v1: https://lore.kernel.org/all/179620722295.2187910.14090340832228644346@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 kernel/trace/trace_osnoise.c | 13 ++++++++++---
 kernel/trace/trace_output.c  | 13 +++++++++----
 2 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace_osnoise.c b/kernel/trace/trace_osnoise.c
index fbba42286747..6eef4dc431e7 100644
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
@@ -1654,7 +1657,8 @@ static void osnoise_sleep(bool skip_period)
 		return;
 	}
 
-	wake_time = ktime_add_us(ktime_get(), interval);
+	wake_time = ktime_add_safe(ktime_get(),
+				   ns_to_ktime(interval * NSEC_PER_USEC));
 	__set_current_state(TASK_INTERRUPTIBLE);
 
 	while (schedule_hrtimeout(&wake_time, HRTIMER_MODE_ABS)) {
@@ -2648,11 +2652,14 @@ static int timerlat_fd_release(struct inode *inode, struct file *file)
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
@@ -2661,7 +2668,7 @@ static struct trace_min_max_param osnoise_runtime = {
 static struct trace_min_max_param osnoise_period = {
 	.lock	= &interface_lock,
 	.val	= &osnoise_data.sample_period,
-	.max	= NULL,
+	.max	= &osnoise_max_period,
 	.min	= &osnoise_data.sample_runtime,
 };
 
diff --git a/kernel/trace/trace_output.c b/kernel/trace/trace_output.c
index 0850b3ad5707..adf03e8222a1 100644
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

