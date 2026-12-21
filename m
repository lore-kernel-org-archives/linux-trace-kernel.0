Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857809;
	b=GUUeztlhFUq8yzYK9OJcFpB3eSTS1pmdctvOzyMrwCkohUmwiEnSpX0qPSm3t0XIaOvf
	 pnkXuTwIIkDCgwcrqa2OXpvNyv8CNlIeyCXF1KDgeBDU+X8Va3TNpFpyTn64eyOIF6mmt
	 E1BMwsqT6k4o6TfryDF3ZC95xAstqSDa1iZBJdDfyoYFpcJxhtuqtS6SIWiLpjkraf2xH
	 t0VD2rZstu9TRlLkZFnLjzBRp4yMkmPMrxpu2nOGHdin3lHDAp95Bmm7bG9Lz1OBijNRU
	 pTxdLOiGAkbRoJqT7HfticK++LSnsL2wsPU5TAXdzajgB1p+J1KLTl2EEo//6prYLsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857809;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VJd8JNrEGHU0Rx1SdHJDe9y4hq8Q9nBrgH3ujQgr/xs=;
	b=Cx3Zi0WvNJ1zlKHGvBepiKCozUSgJ4a7ukC3+HPIx4JMSOL+T4oZWtfg+MFKyDgki5Q7
	 f7lyVhxglGpfbUk4/w+VvuMVZYeZa+FLMOLcVXP2tutL6UanOZgbznQ4F6/PUiitKnO/m
	 qbe6/jsRTSPX4GROnlh3bbWWQ+Cih5Tl17itqfRx/6tfWNhNz5MGChHCj1uMVJZHDW9Bg
	 nA39cfS7rIf4PqPvXwXZozIs58ex6MgnXXk2jhf/Kc9Qz2RFNh1TUO4XlAgNnP6oYj0s7
	 BMRBEilDiGQ3I+DwrL5hc8UKC0TTPXF130rIiTku0KowZN7G9Z6riHpBu522tLqRseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fnUlH13s;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88A54606A31A;
	Mon, 21 Dec 2026 12:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fnUlH13s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=VJd8JNrEGHU0Rx1SdHJDe9y4hq8Q9nBrgH3ujQgr/xs=;
	b=fnUlH13sMCRyrBwnirQborrjkjYUjDJqK9ZpiwBzGrDR5Q/3DrGiRac7IQ6Vbz
	m7RxIYI50aDFj15BxJz5p406HDGmJ8FE2MAj/lGA9pcgr64M9drvk42R1vcaAtfc
	aItx1WHi+PonhkqUZI++4fsnLuvlbTejLcb2JDMftfzsk=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXzBcOIilrZzyLAA--.29041S2;
	Mon, 21 Dec 2026 20:56:46 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wD34OgMIilr4HMxAQ--.48157S2;
	Mon, 21 Dec 2026 20:56:44 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject:
 [PATCH] tracing: avoid cancelling autoremove_work synchronously under locks
Date: Mon, 21 Dec 2026 20:56:44 +0800
Message-ID: <179785780420.243262.3671591471270705077@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgDXzBcOIilrZzyLAA--.29041S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJw48tw48ZF1xtr15XFWxtFb_yoWrZF1fpr
	43J3ZxKw4UJF4SqFySga1kKF45GrWxGa9rGw13u34SvFn8Zr12qFW7CF9a9a4YvryDJFWa
	yr4Fvr4rC3yUZF7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGsn9bQ3YAAAse

__remove_instance() is called by trace_array_destroy() and
instance_rmdir() while holding both event_mutex and trace_types_lock,
and calls trace_array_cancel_autoremove() before freeing the trace_array.
trace_array_autoremove() calls trace_array_destroy(tr), which attempts to
acquire event_mutex and trace_types_lock.  If autoremove_work is
re-queued while trace_array_autoremove() is running or waiting on those
locks, work_pending(&tr->autoremove_work) is true and
cancel_work_sync(&tr->autoremove_work) deadlocks against
trace_array_autoremove().  Conversely, if autoremove_work is running and
not pending, skipping cancel_work_sync() lets __remove_instance() free
tr while trace_array_autoremove() is still active.

Move trace_array_cancel_autoremove() and kfree() out of
__remove_instance() to after event_mutex and trace_types_lock are
released in trace_array_destroy() and instance_rmdir(), and use
cancel_work() when called from inside autoremove_work itself instead of
relying on work_pending().

Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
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

 kernel/trace/trace.c | 51 +++++++++++++++++++++++++++++---------------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index fa65ef8d7fbe..d3479eb75318 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -593,9 +593,11 @@ static void trace_array_cancel_autoremove(struct trace_array *tr)
 {
 	/*
 	 * Since this can be called inside trace_array_autoremove(),
-	 * it has to avoid deadlock of the workqueue.
+	 * avoid self-deadlock while still cancelling any pending re-queue.
 	 */
-	if (work_pending(&tr->autoremove_work))
+	if (current_work() == &tr->autoremove_work)
+		cancel_work(&tr->autoremove_work);
+	else
 		cancel_work_sync(&tr->autoremove_work);
 }
 
@@ -8924,7 +8926,6 @@ static int __remove_instance(struct trace_array *tr)
 			set_tracer_flag(tr, 1ULL << i, 0);
 	}
 
-	trace_array_cancel_autoremove(tr);
 	tracing_set_nop(tr);
 	clear_ftrace_function_probes(tr);
 	event_trace_del_tracer(tr);
@@ -8949,7 +8950,6 @@ static int __remove_instance(struct trace_array *tr)
 	free_cpumask_var(tr->tracing_cpumask);
 	kfree_const(tr->system_names);
 	kfree(tr->name);
-	kfree(tr);
 
 	return 0;
 }
@@ -8957,36 +8957,53 @@ static int __remove_instance(struct trace_array *tr)
 int trace_array_destroy(struct trace_array *this_tr)
 {
 	struct trace_array *tr;
+	int ret = -ENODEV;
 
 	if (!this_tr)
 		return -EINVAL;
 
-	guard(mutex)(&event_mutex);
-	guard(mutex)(&trace_types_lock);
+	scoped_guard(mutex, &event_mutex) {
+		guard(mutex)(&trace_types_lock);
 
+		/* Making sure trace array exists before destroying it. */
+		list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+			if (tr == this_tr) {
+				ret = __remove_instance(tr);
+				break;
+			}
+		}
+	}
 
-	/* Making sure trace array exists before destroying it. */
-	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
-		if (tr == this_tr)
-			return __remove_instance(tr);
+	if (!ret) {
+		trace_array_cancel_autoremove(this_tr);
+		kfree(this_tr);
 	}
 
-	return -ENODEV;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(trace_array_destroy);
 
 static int instance_rmdir(const char *name)
 {
 	struct trace_array *tr;
+	int ret;
 
-	guard(mutex)(&event_mutex);
-	guard(mutex)(&trace_types_lock);
+	scoped_guard(mutex, &event_mutex) {
+		guard(mutex)(&trace_types_lock);
 
-	tr = trace_array_find(name);
-	if (!tr)
-		return -ENODEV;
+		tr = trace_array_find(name);
+		if (!tr)
+			return -ENODEV;
 
-	return __remove_instance(tr);
+		ret = __remove_instance(tr);
+	}
+
+	if (!ret) {
+		trace_array_cancel_autoremove(tr);
+		kfree(tr);
+	}
+
+	return ret;
 }
 
 static __init void create_trace_instances(struct dentry *d_tracer)

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

