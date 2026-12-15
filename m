Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353071;
	b=btbo3DDvdE6kEs/QQsa5qK0p4DQe874P4QUTrI9LOHaWPTKzHwjk8F7WuV0JjQJ0lESj
	 zEcgj0mjWQCX/sYw9bSldUnGB6Zhc6KLUbMw+TGgCIgf7JJQaQ38qZ5lNmCJNZlQ+0aVx
	 JD4Oo5gq35nBoZnYop2qsxakUhoxj8sesLpQ+nBpIqxVhPsn2YmThuR7meapj0DFwOFvB
	 RBi8ob+d5oSA3pvXIYGaH+Q00ZVab+Q08yBdHiRBALGz5FFm0t2MBBsrAt+Y1uiNfhpnp
	 mpYYbp5LGe25+0eEvFrGwRbF+1SQEKxKIhWxix6umPZ4mNAaAsd4P0VZWmc7kRZjg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EUvXQTkCub/6o8OwCHVY32AAPi2Keh2TKGLGgOX/ehM=;
	b=3Mx87n6PiqtIfE3FBZuN6nqVCqVVq1lxHY2AeXQuDNb8sN+cjWS6k66fAkCJ4yEY/lj6
	 PeUEnH7zakJmq6F0OHmuh6emmuxsi3kNpG3OsrcTkO9ifhc2jrAvsErara9zmA9f+pQ4M
	 7GR1LGArKWUuiegwbi5Hv/9y153k3O6q5JYtLu1c7rFqaz/Ym3fDIAmQI+iJihbCBeF2G
	 +Cr6nMmaBkI+A04d5ZYBz+FFEGhWaKkjbisi3p/6unQpCP5x/u6Lq+pLhwuxKHxxeYn8l
	 B3dxMcgNIgwyLVZgBH2t6YHJie+YZmABRAyecVhRbBSUmexe0InnB9f93vE+aul2+wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnLEORFs;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674EB606A321
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674EB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnLEORFs
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1424224eec.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353070; x=1797957870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EUvXQTkCub/6o8OwCHVY32AAPi2Keh2TKGLGgOX/ehM=;
        b=BnLEORFsoyNIA4B3EFw9xog4nTk0IBsIkC7BcvgDmoPTATBn0rLnsbTDLMnt7twUIw
         xp9pNLlqgCSjwpzmdT84TZ7jn58Fcx1W9pbpBay8hOUp0/TFVX0ibOR0LwAqkFJCrqnc
         Za+nzfHR15u3EGN7+e+62AxXguk/8VbczDlYciftaiU9cztJjzugyMQsZmQAn7mxNohR
         BqU2Zhxo0HjBHDOcZ76kYDRZIwECQFPpxGMT2j4GRfuf2vO+rj99nG6E8Q0pT22YUJnt
         BjYYLj7RmUac8FiUUqAEPUYhXNF6wulUs7435wIbbSbQERtlz4AxTAuNxUIs0LGdaS72
         nHkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353070; x=1797957870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUvXQTkCub/6o8OwCHVY32AAPi2Keh2TKGLGgOX/ehM=;
        b=faqpUnJ8u16hi2HBFP03ZGzyCPRFEejyO3KxHqyORheLBOufaWT5/KnjCFAeTb2oG9
         dUR8llEU7jUwFZOwTLkHXWd+7rQ1W8yv1BU2p1SpocDLYrQ5rIlGJeEkDWHvEU4No7Jh
         /sX1ontojk7YdSFEjZ9u15LzGtrBgJf942Usy6E5WQpjoaZbyKH2JqeUAcgd83j/cM/w
         maImrq3/mI4UABAiTl7fTe0hhjhA20DKoiPx9sqVbXD7t6/LyunOtR8XfaWuQCqu0Htn
         mZcOGcgSXNxhd4+sgba6PTcCzdkn+d788ZBAueiwiPoDmWZ4bvKwDpG26mnaNiI3w9G3
         wwTQ==
X-Forwarded-Encrypted: i=1; AL+hErEcYWacIRqJlfcCM7pWly2L1Q4z4QjYXIOFRsRNvLulMRYOIi6TGlO9bvGL8r5lyQexcgFaGmfZVmrc18ViltaACJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAeKkF2qByUMhJ67ZnBJTgwrg+4Am5KZWhjcUAtGQQsXp9YNVN
	snpw7UjPxydLWnbw1LUMX+j4DZeX48MP56/g8t1vph+Si2zhmMXQskHe
X-Gm-Gg: AZFdTZfF9wNSLbtG67jXdK7rTYpGJoblXdp4V8aDjM8Z1mVBUcru6AYeBvdNwxuwmXh
	5ZyS2Y/b16Au4Fu2AOKDfRYwSVaOt4SaYwsU3xQpKeQLg/eerQtGV+AHCP2pp9jIZLRgchfTQAd
	ptDgX3BwY4sbxlI+wPeJwU1/fVOwC6hzopvThTPGH4loxMb96yxCQ7Aqca0tLGcieriPKI69sMG
	d2OoR+ajKJMyrkN1SNeJUB4zGeGLAdsipIup6RiwnVN9L1nOHnAze/YOnKJG7g9B4fXdDnqNlH1
	SlQE1mC7thKQXckq4VouO/hjBUNm2wNTtWrswlsCZzqtNJxXYQAYgQzfN/ke98uZO8jXZllGaip
	Oxbf4hkDFy+21B6KSrZ6LOrW2/Dk+vJS30LdbQ5dqzwK4htmgNHUhMpEvJyM2MC057FsZL/4ug1
	JRKZlneHSckxLegWPznDZoPm3fv0idqtDfQ+y8WVK8rbIUSylOzxtqcC3kecKRcn2aouDNRdBOw
	CqK3Ciw6YS0hLO/8U1gRPdEa+3r1CtARJ0bprwWKSiMTwvap5Du8LwMA/y8FRwGQ11AGI6RbU/6
	MzMJuQHG29psdZjXlnOjIIF6zr7VBpjcoQok/mdVJPelwlyQO32fNNky2PDkmEtD0fpOBwMGmhd
	tww1Y0V89x+92/+oWdrL85C0ICGJ18K5+Y3VyNg5ZhSjU
X-Received: by 2002:a05:7300:80ca:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389fc92e35dmr12254126eec.13.1797353070206;
        Tue, 15 Dec 2026 08:44:30 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm5446952eec.3.2026.12.15.08.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:44:29 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	co+bba0c6b49150bef3@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH v6] ftrace: Finish removing subops after a hash update failure
Date: Tue, 15 Dec 2026 08:43:50 -0800
Message-ID: <20261215164349.2472870-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

An allocation failure during graph unregistration can leave a removed
subop marked FTRACE_OPS_FL_ENABLED. For fprobe, this blocks filter
cleanup and can crash a later registration.

When another graph user remains, unregister_ftrace_graph() removes the
subop from fgraph_array[] and calls ftrace_shutdown_subops() to rebuild
the manager hashes. If rebuild_hashes() fails, the subop stays off the
manager list. If ftrace_update_ops() fails, it is added back. Either way,
FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed pointer stay
set.

ftrace_free_filter() then warns and keeps the filter allocated. After the
last graph user is removed, enabling the fprobe again follows the stale
FTRACE_OPS_FL_SUBOP state and rebuilds the manager hashes for an empty
list. rebuild_hashes() leaves both output pointers uninitialized for an
empty list, so ops_equal() dereferences one of them and crashes.

Using failslab to fail an allocation in ftrace_shutdown_subops():

  cd /sys/kernel/tracing
  echo tcp_v4_connect > set_ftrace_filter
  echo function_graph > current_tracer
  echo 'f:poc udp_sendmsg%return' >> dynamic_events
  echo 1 > events/fprobes/poc/enable

  echo 0 > events/fprobes/poc/enable   # failslab injects -ENOMEM

  echo udp_sendmsg > set_ftrace_filter
  echo 1 > events/fprobes/poc/enable   # fails with -EBUSY
  echo nop > current_tracer
  echo 1 > events/fprobes/poc/enable   # crashes in ops_equal()

Oops: general protection fault, probably for non-canonical address 0xdffffc0000000802: 0000 [#1] SMP KASAN NOPTI
KASAN: probably user-memory-access in range [0x0000000000004010-0x0000000000004017]
RIP: 0010:ops_equal (kernel/trace/trace.h:1011 kernel/trace/ftrace.c:3416)
Call Trace:
 ftrace_update_ops (kernel/trace/ftrace.c:3464)
 ftrace_hash_move_and_update_subops.isra.0 (kernel/trace/ftrace.c:3795)
 ftrace_hash_move_and_update_ops (kernel/trace/ftrace.c:5096)
 ftrace_set_hash (kernel/trace/ftrace.c:6007)
 ftrace_set_filter_ips (kernel/trace/ftrace.c:6021 kernel/trace/ftrace.c:6770)
 register_fprobe_ips (kernel/trace/fprobe.c:290 kernel/trace/fprobe.c:1020)
 register_fprobe (kernel/trace/fprobe.c:979)
 ...
Kernel panic - not syncing: Fatal exception

ftrace_shutdown_subops() now detaches the subop on both failures and
clears FTRACE_OPS_FL_ENABLED, FTRACE_OPS_FL_SUBOP, and the managed
pointer. rebuild_hashes() initializes both output pointers to EMPTY_HASH,
so an empty list is safe. A failed manager update may leave old or
partially updated hashes, but they still cover the remaining subops.
Direct graph calls stay disabled until a removal succeeds and leaves one
user or a new first user registers.

Clearing FTRACE_OPS_FL_ENABLED lets callers free the filter. Graph
callbacks access the operation and filter with preemption disabled, so
callers must wait with synchronize_rcu() before clearing saved_func or
freeing the filter.

unregister_ftrace_graph() is split into start and finish helpers and
still calls both synchronously. unregister_fprobe_async() cannot wait for
the grace period, so fprobe detaches under fprobe_mutex and queues the
finish step and filter cleanup on system_dfl_wq. Graph-backed
registration flushes that work outside fprobe_mutex before reusing the
shared operation.

Fixes: 0ae6b8ce200d ("ftrace: Fix accounting of subop hashes")
Reported-by: <co+bba0c6b49150bef3@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Changes in v6:
- Keep guard(mutex)(&fprobe_mutex) in register_fprobe_ips() and add
  comments noting that fprobe_graph_wait_cleanup() may release
  fprobe_mutex.
- Drop the extra ftrace_shutdown_subops() comment and simplify its
  non-final hash update.
- Rebase onto 09a36f3815fa.
- v5: https://lore.kernel.org/r/20261206113738.2307040-5-bestswngs@gmail.com

Changes in v5:
- Flush fprobe_graph_cleanup_work outside fprobe_mutex in
  register_fprobe_ips() and queue it on system_dfl_wq instead of
  system_percpu_wq.
- v4: https://lore.kernel.org/r/20261203103722.3018885-3-bestswngs@gmail.com

Changes in v4:
- Rewrite the commit message for clarity and show the reproducer
  commands directly.
- Rebase onto 0df89587a56e.
- v3: https://lore.kernel.org/r/20261201042523.444837-2-bestswngs@gmail.com

Changes in v3:
- Replace the Tasks RCU waits and "RCU not watching" comment in
  unregister_ftrace_graph_finish() with synchronize_rcu().
- Drop the fprobe_graph_registered check in fprobe_return() and the
  WRITE_ONCE()/READ_ONCE() wrappers on fprobe_graph_registered.
- State in the changelog that the hash update failure only occurs on
  -ENOMEM (triggered with failslab) and drop Cc: stable.
- Rebase onto 4dce97c6c265 and refresh the decoded trace.
- v2: https://lore.kernel.org/r/20261122155620.319722-1-bestswngs@gmail.com
- v2 reproducer: https://lore.kernel.org/r/20261122155620.319722-2-bestswngs@gmail.com

Changes in v2:
- Merge the dependent teardown and graph-reader fixes.
- Defer the fprobe callback wait and filter release to a worker.
- v1: https://lore.kernel.org/r/20261103175832.3374540-2-bestswngs@gmail.com

 kernel/trace/fgraph.c          | 33 ++++++++++++++++++++++++++-------
 kernel/trace/fprobe.c          | 30 ++++++++++++++++++++++++++++--
 kernel/trace/ftrace.c          | 15 ++++++---------
 kernel/trace/ftrace_internal.h |  2 ++
 4 files changed, 62 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/fgraph.c b/kernel/trace/fgraph.c
index d1f79a85ed2e..843dd4023354 100644
--- a/kernel/trace/fgraph.c
+++ b/kernel/trace/fgraph.c
@@ -1407,8 +1407,11 @@ int register_ftrace_graph(struct fgraph_ops *gops)
 	gops->ops.flags |= FTRACE_OPS_FL_GRAPH;
 
 	ret = ftrace_startup_subops(&graph_ops, &gops->ops, command);
-	if (!ret)
+	if (!ret) {
 		fgraph_array[i] = gops;
+		if (ftrace_graph_active == 1)
+			ftrace_graph_enable_direct(true, gops);
+	}
 
 error:
 	if (ret) {
@@ -1421,13 +1424,16 @@ int register_ftrace_graph(struct fgraph_ops *gops)
 	return ret;
 }
 
-void unregister_ftrace_graph(struct fgraph_ops *gops)
+/* Caller must call unregister_ftrace_graph_finish() if this returns true. */
+bool unregister_ftrace_graph_start(struct fgraph_ops *gops)
 {
 	int command = 0;
+	int ret = -EINVAL;
+	bool removed = false;
 
 	if (WARN_ONCE(!(gops->ops.flags & FTRACE_OPS_FL_GRAPH),
 		      "function graph ops unregistered without registering"))
-		return;
+		return false;
 
 	guard(mutex)(&ftrace_lock);
 
@@ -1441,16 +1447,17 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
 	if (fgraph_lru_release_index(gops->idx) < 0)
 		goto out;
 
-	fgraph_array[gops->idx] = &fgraph_stub;
+	WRITE_ONCE(fgraph_array[gops->idx], &fgraph_stub);
+	removed = true;
 
 	ftrace_graph_active--;
 
 	if (!ftrace_graph_active)
 		command = FTRACE_STOP_FUNC_RET;
 
-	ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
+	ret = ftrace_shutdown_subops(&graph_ops, &gops->ops, command);
 
-	if (ftrace_graph_active == 1)
+	if (ftrace_graph_active == 1 && !ret)
 		ftrace_graph_enable_direct(true, NULL);
 	else if (!ftrace_graph_active)
 		ftrace_graph_disable_direct(false);
@@ -1461,7 +1468,19 @@ void unregister_ftrace_graph(struct fgraph_ops *gops)
 		unregister_pm_notifier(&ftrace_suspend_notifier);
 		unregister_trace_sched_switch(ftrace_graph_probe_sched_switch, NULL);
 	}
-	gops->saved_func = NULL;
  out:
 	gops->ops.flags &= ~FTRACE_OPS_FL_GRAPH;
+	return removed;
+}
+
+void unregister_ftrace_graph_finish(struct fgraph_ops *gops)
+{
+	synchronize_rcu();
+	gops->saved_func = NULL;
+}
+
+void unregister_ftrace_graph(struct fgraph_ops *gops)
+{
+	if (unregister_ftrace_graph_start(gops))
+		unregister_ftrace_graph_finish(gops);
 }
diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 47d565a1e2c5..4db21e740265 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -14,9 +14,11 @@
 #include <linux/rhashtable.h>
 #include <linux/slab.h>
 #include <linux/sort.h>
+#include <linux/workqueue.h>
 
 #include <asm/fprobe.h>
 
+#include "ftrace_internal.h"
 #include "trace.h"
 
 #define FPROBE_IP_HASH_BITS 8
@@ -279,6 +281,25 @@ static struct fgraph_ops fprobe_graph_ops = {
 static int nr_fgraph_fprobes;
 /* Is fprobe_graph_ops registered? */
 static bool fprobe_graph_registered;
+static void fprobe_graph_cleanup_workfn(struct work_struct *work)
+{
+	unregister_ftrace_graph_finish(&fprobe_graph_ops);
+	ftrace_free_filter(&fprobe_graph_ops.ops);
+}
+
+static DECLARE_WORK(fprobe_graph_cleanup_work, fprobe_graph_cleanup_workfn);
+
+/* May release and retake fprobe_mutex. */
+static void fprobe_graph_wait_cleanup(void)
+{
+	lockdep_assert_held(&fprobe_mutex);
+
+	while (work_busy(&fprobe_graph_cleanup_work)) {
+		mutex_unlock(&fprobe_mutex);
+		flush_work(&fprobe_graph_cleanup_work);
+		mutex_lock(&fprobe_mutex);
+	}
+}
 
 /* Add @addrs to the ftrace filter and register fgraph if needed. */
 static int fprobe_graph_add_ips(unsigned long *addrs, int num)
@@ -305,8 +326,8 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
 static void __fprobe_graph_unregister(void)
 {
 	if (fprobe_graph_registered) {
-		unregister_ftrace_graph(&fprobe_graph_ops);
-		ftrace_free_filter(&fprobe_graph_ops.ops);
+		if (unregister_ftrace_graph_start(&fprobe_graph_ops))
+			queue_work(system_dfl_wq, &fprobe_graph_cleanup_work);
 		fprobe_graph_registered = false;
 	}
 }
@@ -1007,6 +1028,11 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
 	int ret, i;
 
 	guard(mutex)(&fprobe_mutex);
+
+	/* fprobe_graph_wait_cleanup() may release fprobe_mutex. */
+	if (fp && !fprobe_is_ftrace(fp) && !fprobe_registered(fp))
+		fprobe_graph_wait_cleanup();
+
 	if (fprobe_registered(fp))
 		return -EEXIST;
 
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 5b161959e701..d9cb11981954 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -3672,6 +3672,8 @@ static int rebuild_hashes(struct ftrace_hash **filter_hash, struct ftrace_hash *
 	bool first = true;
 	int ret;
 
+	*filter_hash = EMPTY_HASH;
+	*notrace_hash = EMPTY_HASH;
 	temp_hash.filter_hash = EMPTY_HASH;
 	temp_hash.notrace_hash = EMPTY_HASH;
 
@@ -3752,16 +3754,11 @@ int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_ops *subops, in
 
 	/* Rebuild the hashes without subops */
 	ret = rebuild_hashes(&filter_hash, &notrace_hash, ops);
-	if (ret < 0)
-		return ret;
+	if (!ret)
+		ret = ftrace_update_ops(ops, filter_hash, notrace_hash);
 
-	ret = ftrace_update_ops(ops, filter_hash, notrace_hash);
-	if (ret < 0) {
-		list_add(&subops->list, &ops->subop_list);
-	} else {
-		subops->flags &= ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP);
-		subops->managed = NULL;
-	}
+	subops->flags &= ~(FTRACE_OPS_FL_ENABLED | FTRACE_OPS_FL_SUBOP);
+	subops->managed = NULL;
 	free_ftrace_hash(filter_hash);
 	free_ftrace_hash(notrace_hash);
 	return ret;
diff --git a/kernel/trace/ftrace_internal.h b/kernel/trace/ftrace_internal.h
index 3235470e61b3..abb7776a247f 100644
--- a/kernel/trace/ftrace_internal.h
+++ b/kernel/trace/ftrace_internal.h
@@ -52,6 +52,8 @@ static inline int ftrace_shutdown_subops(struct ftrace_ops *ops, struct ftrace_o
 
 #ifdef CONFIG_FUNCTION_GRAPH_TRACER
 extern int ftrace_graph_active;
+bool unregister_ftrace_graph_start(struct fgraph_ops *gops);
+void unregister_ftrace_graph_finish(struct fgraph_ops *gops);
 # ifdef CONFIG_DYNAMIC_FTRACE
 extern void fgraph_update_pid_func(void);
 # else
-- 
2.56.1

