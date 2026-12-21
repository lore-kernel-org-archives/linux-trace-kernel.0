Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867806;
	b=kqjDhGRnXard5WVV3TFlMsmu9HWyn2boPPsm7Er840H+XRaS3W+YwHfs28TV3Ju9/8iy
	 SGOwsyvGMJib7kfHyJ3BIJGqhpErkBz1knKD7ECUsc0kpTwCG3GA+a6AAf+6R3gvhIDEc
	 lEY4wTsopUIlqKFCBZ9os1IUOQvKd44TmFSI4T166kLc1E34wHNEY9ixBkSMM52DF4Aqw
	 JOIFZe+ytGKyULbG9ZFkb9UiCUtqkE3z1cuDd1HQXlwc0j8PagTzYbzyWJG59PP1dGID6
	 lkLnCgssZv5wTzgSGQUVj9w4IyE8tUXRIsES+Zez56HPnXEMZQJew8uwQ+sxEkx6XUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867806;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Kl6XUiRceZSLYEdYpKLK3qjQW/wkuVNwdZaefTgwYtk=;
	b=IbCs5LqrwwhdOyasJIRjvzfvuPlbwEmHR7og1pgBK550SHtcMQIiZxyERyf+BExxDD5F
	 BFs1oMo68hZULDo9/OjOPh5EK1azk/qWpmhCoBDaekvCWBPuof1LKqr17RHUPs/W1Ff4F
	 Ixj48wePPRVRed51XdeN1yRmgUrrnNOWaSvd4Yh336GBfP24p0gDAsqFVkGd8OztENLNx
	 wga7/7Wvyqinn/t4AWGZA1PkebuhqUg/elzAbR1KXGCApTbDP6bRF0QEAFFS8W2eN86Gp
	 s4EpgALoigXfXbuPT5nH25LSAzM/2xxuV5J8BAqelf0lIt8gzVO0YbaplQPES6xQQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LtmzqUrQ;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8E24606A31A;
	Mon, 21 Dec 2026 15:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LtmzqUrQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=Kl6XUiRceZSLYEdYpKLK3qjQW/wkuVNwdZaefTgwYtk=;
	b=LtmzqUrQQHTL+BYISdiqQQdphiHkIWqc7aMsK0hOhL6OglO7KZs5G3s3or5Ngu
	JqfUbEoxs7Q1/TEQMAd5dyfDqb3eqLLMhEkoivOFIxJ3O9rQOYg6uzKCmoZWerby
	MrCapIWSMIYWf4Z1xq3aSnK8DKPObTatkMOJwC+UKqn5Q=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAH_BYZSSlrzXOLAA--.52730S2;
	Mon, 21 Dec 2026 23:43:21 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wBH9FkWSSlrFwwyAQ--.47154S2;
	Mon, 21 Dec 2026 23:43:20 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing/hwlat: fix lock order between cpus_read_lock and
 hwlat_data.lock
Date: Mon, 21 Dec 2026 23:43:18 +0800
Message-ID: <179786779898.243262.12154394729774985341@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAH_BYZSSlrzXOLAA--.52730S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7KrWxKF4UGF4xKFW3ZF1xGrg_yoW8ur45pr
	ZxKr9xKrs8GF40va48uayxu348G3yUWayUGFWkX3Z3ZF1jqr42vFZ7tF98X3WYvFyfZrZx
	WF45Z3sYv3yDXF7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBIb7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_Jr
	v_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02Av
	z4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwCFI7km07C267AKxVWUXVWUAwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUjjNt3UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcICGsn9OU-2AABs9

hwlat_hotplug_workfn() acquires hwlat_data.lock before cpus_read_lock().
However, stop_single_kthread() and stop_per_cpu_kthreads() hold
cpus_read_lock() while calling kthread_stop(), and hwlat_cpu_die() calls
stop_cpu_kthread() -> kthread_stop() under the CPU hotplug write lock,
waiting for kthread_fn() which acquires hwlat_data.lock.  This creates an
AB-BA lock inversion between cpu_hotplug_lock and hwlat_data.lock.

Acquire cpus_read_lock() before hwlat_data.lock in
hwlat_hotplug_workfn() so the lock order matches CPU hotplug teardown
and the stop_*_kthread() paths.

Fixes: ba998f7d9531 ("trace/hwlat: Support hotplug operations")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 kernel/trace/trace_hwlat.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_hwlat.c b/kernel/trace/trace_hwlat.c
index 5be9031f1ffe..07b7c39d7a9f 100644
--- a/kernel/trace/trace_hwlat.c
+++ b/kernel/trace/trace_hwlat.c
@@ -508,8 +508,8 @@ static void hwlat_hotplug_workfn(struct work_struct *dummy)
 	unsigned int cpu = smp_processor_id();
 
 	mutex_lock(&trace_types_lock);
-	mutex_lock(&hwlat_data.lock);
 	cpus_read_lock();
+	mutex_lock(&hwlat_data.lock);
 
 	if (!hwlat_busy || hwlat_data.thread_mode != MODE_PER_CPU)
 		goto out_unlock;
@@ -522,8 +522,8 @@ static void hwlat_hotplug_workfn(struct work_struct *dummy)
 	start_cpu_kthread(cpu);
 
 out_unlock:
-	cpus_read_unlock();
 	mutex_unlock(&hwlat_data.lock);
+	cpus_read_unlock();
 	mutex_unlock(&trace_types_lock);
 }
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

