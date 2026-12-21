Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829966;
	b=JsDo62pwtLiMHbTdpwM2BSOJ9WY52N02rdx7DvxkY1Zxk1BZ9fG5u2UMO32L9RpO+nEz
	 a3wbrCIscZE8sxripB40ldJEuFo5Dhdro1hKKWe2lJenzifJQv5ETfZO5PBHvi6br0DeW
	 6yioGJEfHM3gjvJ60XQfLiap4mNbsvQvZhApoIiKpc8EhGsLpbnzs+oKF+laCIkQcxfrO
	 P0RkA5dO6WwnxXxvxArm24p17jF/9thDE1SZnmzdO2WmnyMRHJ6QGkfosB9HGPaCEn/Sr
	 5nOT+zw6I4ivRZyGqKpm/nv8BgXNFb3IHLo/zg3Z5jd6FLAqyZxFNjiYAJFbTlEXh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829966;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NlWJINlc9snEGc8roNsKt8L/ug2LywqxqGHol6i2l7U=;
	b=PqC7J+xLds0n5shTSFbFaKOsFjwezpAZAMctP1U/VNZ3GzUjPoexRYimdBrTR7JvcU83
	 JdmlMbsoZZRYHa8pW8Lfu7WS46Ln85xti3yUZReKavyJbCHghIDMkjFwoMX+vwqu4kmi8
	 YnuySnfNRNTz8KaTREEus0sTlA/zBeosZcnYtaL9sP+13Xxpz8m1INYWy3SYyuPjiGR3S
	 VC0IagSTXqH7LJ/CYywiuxKckQU8OkYdKim0YMIvzjqrifmL1Ohh0e93n+NhPaVr8xC94
	 F76qkh5eqxpV4uQ2W78BhTVjc0wKUjhlio446AtmWWSJx4r8oiKDkn8xn5yFts7j2dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDAA606A334;
	Mon, 21 Dec 2026 05:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDAA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S15;
	Mon, 21 Dec 2026 13:12:39 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To:
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: replace smp_mb__after_atomic() with smp_rmb() after
 atomic_read() in trace_recursion_record.c
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992659.3852368.12015866900263678465@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S15
X-Coremail-Antispam: 1UD129KBjvJXoW7CF13Aw48uF4DGr15WFW7Arb_yoW8ZF4fpr
	s3GrnFkF4vqw4vyas5Cr4FvFyxurW0y34xWa1rJr1fX3s3trW0qryjqr1Yq3WrXFyYkF9Y
	v3WUA3yFgr45ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__after_atomic()` with `smp_mb()` after `atomic_set(&nr_records, -1)` and with `smp_rmb()` after `atomic_read(&nr_records)` in `kernel/trace/trace_recursion_record.c`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `kernel/trace/trace_recursion_record.c:189`

```c
	guard(mutex)(&recursed_function_lock);

	/* If this file was opened for write, then erase contents */
	if ((file->f_mode & FMODE_WRITE) && (file->f_flags & O_TRUNC)) {
		/* disable updating records */
		atomic_set(&nr_records, -1);
		smp_mb__after_atomic();
		memset(recursed_functions, 0, sizeof(recursed_functions));
		smp_wmb();
		/* enable them again */
		atomic_set(&nr_records, 0);
	}
	if (file->f_mode & FMODE_READ)
```

Analysis:
LKMM combinator misbinding across writer/reader paths in `kernel/trace/trace_recursion_record.c:38,110,189`.

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/kernel/trace/trace_recursion_record.c b/kernel/trace/trace_recursion_record.c
--- a/kernel/trace/trace_recursion_record.c
+++ b/kernel/trace/trace_recursion_record.c
@@ -35,7 +35,7 @@
 
 	i = atomic_read(&nr_records);
 	/* nr_records is -1 when clearing records */
-	smp_mb__after_atomic();
+	smp_rmb();
 	if (i < 0)
 		return;
 
@@ -107,7 +107,7 @@
 	 * be recorded again.
 	 */
 	i = atomic_read(&nr_records);
-	smp_mb__after_atomic();
+	smp_rmb();
 	if (i < 0)
 		cmpxchg(&recursed_functions[index].ip, ip, 0);
 	else if (i <= index)
@@ -186,7 +186,7 @@
 	if ((file->f_mode & FMODE_WRITE) && (file->f_flags & O_TRUNC)) {
 		/* disable updating records */
 		atomic_set(&nr_records, -1);
-		smp_mb__after_atomic();
+		smp_mb();
 		memset(recursed_functions, 0, sizeof(recursed_functions));
 		smp_wmb();
 		/* enable them again */

