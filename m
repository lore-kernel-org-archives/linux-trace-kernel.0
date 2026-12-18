Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621559;
	b=0pnixnt3MKcoSMxy0B1WmarBIQgDBbTpLQNl42ppvNUb5j4afHHUKHmnOz5zbG+SZmlB
	 eNkLTmSi01eU7x9eoGHN1ceEnQt5mp1Dp5gtePNbPhgFEyts2QrkmpfFvwqhoPbTWXawE
	 QqGMuTQ8hNmoKwHBbOKr8vRao0wyX3NrPuBT5U64tnw2xmkZ07ydlcl3pNguEChvTfx5k
	 tecJdZmTUWVeJ/UyVHQCZQ9gtv6NMyiuXPYVtKfUiO2bo2SRegTkMx5kE9aFYSOO0BNO9
	 xmhZ0mzvX1wJmHhMaxQXczw/AT59z10KCEBz7i/eniySJzgNvAOS/61oc7GaOprMYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/W6UQiB+T25u17Ap86+Feu6sTCN+9YvBpBEjc3AH75w=;
	b=U54sATVA7wSTC8dUfye63KEQ4oInhUpV3z0YnFErDHGwh6ctP6uzlyHW4YeNciGZAd2L
	 vEW/nj4yB6mk1o9U7M3xogzJZqmLTHQ5D93GmGTNz8Pl6lKuIZC7wj0WS/XetGzMuozwn
	 /OOU0XPhmh/KvEybGhNBow7/TeYtvYrTru8AhxtmhwTJdFKPzd2lWrjyOuswEU8ZDqkB+
	 GiPGrZUx1UYkO5Sv7UUtOD8Ea4L1aUjz8MIsq+gVeyoGhepIicT4dQT+PTBYeVfwct5gD
	 JaMOnSD1tHGXI4AetSMiLjsti9+LwuRazxCn5oyhHToJP3UCHH4Fm6eyRm9mVN85GNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMXUbFJP;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D30D606A6BC
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D30D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMXUbFJP
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so6610049eec.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621558; x=1798226358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/W6UQiB+T25u17Ap86+Feu6sTCN+9YvBpBEjc3AH75w=;
        b=pMXUbFJPJMOrcFcLk2qFMcjZPgBeVRkDRW4TX9GSM00n75d+CjmRj0jnfALX86WwTg
         UVOpaa+00tfZwRciWSZbVEd6QL8h+qRumgYj9bcuwekYL2TAnhWzoPDFLoxwJInudQKB
         9Xr4sb7zvCIZ+zOz10iCa/sbs6FcRMSXVl4HjKw5gE1eWCsHrfi2SmHcb7QOD4iWkoz4
         i3HB4rq23xwNFADiw0AOHe7TKKFyhSa1AVJPiVK31ZUbZU0UbzfEYNSltw8q0bvpxizn
         8FdM7QkhQ5Yn3bZebvNDSsG6VW+rKxzqxuH4iiYxa26zKUD7KSOxF12FiHRxVEfaMfVO
         uNOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621558; x=1798226358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/W6UQiB+T25u17Ap86+Feu6sTCN+9YvBpBEjc3AH75w=;
        b=gjO55DjzRJLlN5KoHGn6P51043QprO7olOVU1ne8zw1hFLSOhGY+e6+6qvL1Nk+YTV
         XbfZ7NCCKmQ7CC8hCjV9WANp8dK3jRERJRHsuL0t62JqnS6pE1kAzl45a4Y22svk4vBz
         Rba+4druHnY7I2VX/x5+rp9C5LuyhRPE3DdSN9AoYlw0Tnk9tMCpn7h9xsbZOLDS6U0q
         6PV8vNUoLcdLgPDo2AvhUk4Kmq2+M/x3bezJ3fvUO+rg8c2Y0MYqgunzjYlzVWF1G/tH
         2vcjSuU1QE5ppKSTAiOjI4vV6cEEKgjR2Lr8TxnvMf6fHMBP04r5gK0hlOprBtSiYODV
         q5aA==
X-Gm-Message-State: AB4q+uE5vaDgEE7l4h3/gdeKKuH6Js5AyQq2xsM48kpRPtzJtilzMRm7
	5cW2nN3GzwGCixQrN/z0yuQqFcZd4+rYUOMgjItT700feypmQe8dfiKz9TcjtAqaMhc=
X-Gm-Gg: AZFdTZeUk3TlEcHtdpbua2XqcySERPx8gkbnIY9Q6etRbBUuDc+up7LFUhSdACqg00p
	QXLweJjniupsy0xSw4xKPuijP93ZCdwnMIMEY1N4GIRUO4hoQk8TRl+IlT1UNYLCz/7G8YQKMmz
	MNqwshYG6Me8N66eZ/NFvD4zGOLxk+bymh7JNbZSqD97lHsuel+quoS6tT2/bZcsGIo8py+iHlT
	30woUq2u1PTDBgCJqCCZqmRkcFIiJHzq5X/aKETx//G7kzVtmV7HF/4GDW60+c6a2+iGA5RSxc/
	X2JOgs7pkKOGvz93hOCfXyyaOV2D6MW4I7HeBa+lm6MdB31DdApupU6hdyO8VDAxvYQn0tvoG11
	F5w8obfU2+e3MC3XJZvTgms3359uBnzbqAnctrLcx2oapkYcz6MvQJ4ZqbeYUi6lztOV6OmxuQf
	O3K+b2ZUz3BfHhbqm8ml1/7njumRSYf4c4v2B91UYBc2knFeHTMCD5GWj4+9Ay8iys59jc5bdVi
	eCbm72/QUaNsygjU2lGdlV0e4rH1ejdKk8kP39nXendvXV+S8PFL5to4v9YwXweYN1Y97lk/t9Y
	ce2G/fIG4XiT442IBDEq0Sm/izQ9F0vrtTUExwplATHm3wQaQDRxPtpnFokqLe6Ertqdh1Sk10S
	8Xm3dXcdUCwNdw6lz8vraYLepJj7B1sfRoEQb5YW8tv+w
X-Received: by 2002:a05:7300:3b2b:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38a725f4ea7mr8626852eec.22.1797621557390;
        Fri, 18 Dec 2026 11:19:17 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm29971925eec.14.2026.12.18.11.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:19:16 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+bba0c6b49150bef3@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH v7] ftrace: Finish removing subops after a hash update failure
Date: Fri, 18 Dec 2026 11:19:05 -0800
Message-ID: <20261218191904.1532531-2-bestswngs@gmail.com>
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
Changes in v7:
- Track pending fprobe graph cleanup with fprobe_graph_cleanup_pending
  and fprobe_graph_cleanup_seq under fprobe_mutex instead of work_busy(),
  and add a blank line before fprobe_graph_cleanup_workfn().
- Rebase 
- v6: https://lore.kernel.org/r/20261215164349.2472870-2-bestswngs@gmail.com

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

 kernel/trace/fgraph.c          | 33 ++++++++++++++++++++++------
 kernel/trace/fprobe.c          | 40 ++++++++++++++++++++++++++++++++--
 kernel/trace/ftrace.c          | 15 +++++--------
 kernel/trace/ftrace_internal.h |  2 ++
 4 files changed, 72 insertions(+), 18 deletions(-)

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
index 7b34a0fc8e6c..2bb1e34f6794 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -14,7 +14,9 @@
 #include <linux/rhashtable.h>
 #include <linux/slab.h>
 #include <linux/sort.h>
+#include <linux/workqueue.h>
 
+#include "ftrace_internal.h"
 #include "trace.h"
 
 #define FPROBE_IP_HASH_BITS 8
@@ -257,6 +259,32 @@ static int nr_fgraph_fprobes;
 /* Is fprobe_graph_ops registered? */
 static bool fprobe_graph_registered;
 
+static void fprobe_graph_cleanup_workfn(struct work_struct *work)
+{
+	unregister_ftrace_graph_finish(&fprobe_graph_ops);
+	ftrace_free_filter(&fprobe_graph_ops.ops);
+}
+
+static DECLARE_WORK(fprobe_graph_cleanup_work, fprobe_graph_cleanup_workfn);
+static bool fprobe_graph_cleanup_pending;
+static unsigned int fprobe_graph_cleanup_seq;
+
+/* May release and retake fprobe_mutex. */
+static void fprobe_graph_wait_cleanup(void)
+{
+	lockdep_assert_held(&fprobe_mutex);
+
+	while (fprobe_graph_cleanup_pending) {
+		unsigned int seq = fprobe_graph_cleanup_seq;
+
+		mutex_unlock(&fprobe_mutex);
+		flush_work(&fprobe_graph_cleanup_work);
+		mutex_lock(&fprobe_mutex);
+		if (seq == fprobe_graph_cleanup_seq)
+			fprobe_graph_cleanup_pending = false;
+	}
+}
+
 /* Add @addrs to the ftrace filter and register fgraph if needed. */
 static int fprobe_graph_add_ips(unsigned long *addrs, int num)
 {
@@ -282,8 +310,11 @@ static int fprobe_graph_add_ips(unsigned long *addrs, int num)
 static void __fprobe_graph_unregister(void)
 {
 	if (fprobe_graph_registered) {
-		unregister_ftrace_graph(&fprobe_graph_ops);
-		ftrace_free_filter(&fprobe_graph_ops.ops);
+		if (unregister_ftrace_graph_start(&fprobe_graph_ops)) {
+			fprobe_graph_cleanup_seq++;
+			fprobe_graph_cleanup_pending = true;
+			queue_work(system_dfl_wq, &fprobe_graph_cleanup_work);
+		}
 		fprobe_graph_registered = false;
 	}
 }
@@ -985,6 +1016,11 @@ int register_fprobe_ips(struct fprobe *fp, unsigned long *addrs, int num)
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

