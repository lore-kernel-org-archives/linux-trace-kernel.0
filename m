Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908264;
	b=49aL7XBuLtsmN93qgAXjdaWq6BiuYCyikar+HmJMtg9JEsHITLNilkTPHVxbFA96Zco6
	 uA8CSATToMHIHqZ9IVMPV+SfXTi4bRJOshDIw6Z0c3aqPHIAOtKe+wJ6mYWD8aXPiJo+k
	 5e0kHa7iieZ+PQDFuJqll3tV36YBcSPoVIm8haU++7tfjbbGel1rEWc0aTRbMX7iVnyTK
	 uPDFct2jJoYQcS6VdEgM5TFy6zRnCD08XRdubPp7saA+Jhym3J7B46gw2etgmkw32JYoY
	 JdeLj+eK42jik3/BTBE1IjqRlDyjMbOMhHb4upqddAIhvulIbOAKt7D/ooXtxir9gkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908264;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=WTK9uMZaO6mMLzdH7Tbom4Fe0zPww0/IQGgOkX71c9s=;
	b=Ee8sXZDxtAf/ag+aChwfS6Uivi+RdCZN9zHECoG0IQOyRtGcIEZ06F/IyjBDZ7x8ah+8
	 SDrC3QQvedP/Ukb3X3Vq2TOFjuzJsq5usNOSdXwl+oa3Xobuj62KHyuqs0KvZWjwllTXW
	 2S2d2t575Jegxyis05a3Ef0R5Pf2t9VeUzCZwXw1phjFoRxn3grGjQNzggtyXPBNUNYdS
	 +yNmhrgmbRQYhnHWBl+UkDefMt0gEEjvwuVWc8uiyrrunelZ0NaW3P7bOlVhFr0JBikxz
	 W8S0SoiqAO+vKozWpUQXjkxjk1dZt6QdcBRKriM6eTQIQk3h4suNbOB5zoMz9+sdXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DD9606A693;
	Tue, 22 Dec 2026 02:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DD9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S10;
	Tue, 22 Dec 2026 10:57:37 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] tracing: fix non-RMW atomic barrier usage on nr_records
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806012.1290947.2771561486721334254@otcaix.iscas.ac.cn>
In-Reply-To: <179782992659.3852368.12015866900263678465@otcaix.iscas.ac.cn>
References: <179782992659.3852368.12015866900263678465@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S10
X-Coremail-Antispam: 1UD129KBjvJXoWxArWxAF4fZFWUury5Zr48Xrb_yoW5GF17pr
	Z7GrnFkF4DtF4vkwn5ur4rXrySqrWrt3yxWF4rG34xuws3KrW0vF92qF1jqF4rJFWrKFy8
	Z3WDZ3yYkr98AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
	vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUg7GO
	DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

trace_recursion_record.c pairs smp_mb__after_atomic() with non-RMW
atomic_read() and atomic_set() on nr_records. Those barriers do not
order non-RMW operations on weakly ordered architectures.

Use atomic_read_acquire() on entry to ftrace_record_recursion(), add
smp_mb() before re-reading nr_records after updating parent_ip, use
smp_mb() after setting nr_records to -1 when clearing, and use
atomic_set_release() when re-enabling recording after memset().

Found by static analysis and manual code review. Not triggered at
runtime and not tested on weakly ordered hardware.

Fixes: 773c16705058 ("ftrace: Add recording of functions that caused recursion")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Cover both ftrace_record_recursion() and recursed_function_open().
- Add Fixes tag and thread under v1.

diff --git a/kernel/trace/trace_recursion_record.c b/kernel/trace/trace_recursion_record.c
index 0452c9c4c..dbf2a3253 100644
--- a/kernel/trace/trace_recursion_record.c
+++ b/kernel/trace/trace_recursion_record.c
@@ -33,9 +33,8 @@ void ftrace_record_recursion(unsigned long ip, unsigned long parent_ip)
 	if (ip == cached_function)
 		return;
 
-	i = atomic_read(&nr_records);
-	/* nr_records is -1 when clearing records */
-	smp_mb__after_atomic();
+	/* Pair with the release that re-enables recording after a clear. */
+	i = atomic_read_acquire(&nr_records);
 	if (i < 0)
 		return;
 
@@ -107,8 +106,9 @@ void ftrace_record_recursion(unsigned long ip, unsigned long parent_ip)
 	 * the recursed_functions array, and it's likely that "func" will
 	 * be recorded again.
 	 */
+	/* Order the parent_ip store before checking for a concurrent clear. */
+	smp_mb();
 	i = atomic_read(&nr_records);
-	smp_mb__after_atomic();
 	if (i < 0)
 		cmpxchg(&recursed_functions[index].ip, ip, 0);
 	else if (i <= index)
@@ -187,11 +187,11 @@ static int recursed_function_open(struct inode *inode, struct file *file)
 	if ((file->f_mode & FMODE_WRITE) && (file->f_flags & O_TRUNC)) {
 		/* disable updating records */
 		atomic_set(&nr_records, -1);
-		smp_mb__after_atomic();
+		/* Publish the disabled state before clearing the slots. */
+		smp_mb();
 		memset(recursed_functions, 0, sizeof(recursed_functions));
-		smp_wmb();
-		/* enable them again */
-		atomic_set(&nr_records, 0);
+		/* Publish the cleared slots before re-enabling recording. */
+		atomic_set_release(&nr_records, 0);
 	}
 	if (file->f_mode & FMODE_READ)
 		return seq_open(file, &recursed_function_seq_ops);

