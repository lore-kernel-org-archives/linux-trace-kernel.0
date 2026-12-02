Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223945;
	b=006fj8/anP/8zt0IYlsxHv3RuSfTU1eVtW9HNS6dCKAB0fITtK+RfRp8ZuefGX+4MvN3
	 v0mSQsQQQIZ43t23D4npPNlLM85LqrM1K8+P8akiPq04J2ctDfOkJBw+eIvlz6O32g5sY
	 iu0DpVWMfAvYUcZKVN/gEIv3P0aQ/F7yMrgnFSw5qdtwYQoipRcjKt3Cyo4DiBDV54KH9
	 N1tDnRIjzivkHfm6O5ejGNatre3UEZmRItW/XoNE42MlHUdYXIF85x3SYJMRg5aWkXpYf
	 c8YqVd7n2nvl3WijgJDdgUHJoeZDpFQ3T+8LgLR/z8525XizmLAMsJs6sfmgg2jXBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8io9ukhIPNMOmHG+LBldFZz2RdMPPH6lnWMPLgWJuRs=;
	b=uco7gcul8bZA9iynkg0OvVjLngZcpA3Zc3cwHhIIJJQTHWi0qauSAeHDKjOKo8Ow80DA
	 dIcV4wr2CyVziBxONrAg2P7MGWHeKIRDrxobWbqHcq0cdyfloyAnK5wb0u9OpkNG5HlxN
	 CzB1vk7kXLH9t9u4woPpOwp9CZQYFEcU1cRgnNQi/3VMJlnHbHvhZ7hHL1XKuXxNPKWMb
	 U3uMF75lJNUb94ITR9K4Lghev9J/0C/xfJ71T/sMs1OaubDaNR7JY63Hydr5AgpgiRtZB
	 MwwJsWkzLqnrCuub+SUPMPcnwnwHs9PtRGb/usLGZNK8hRoYlP9/r5VOzmRsTP9hbdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGvPSUPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66A8606A330;
	Wed,  2 Dec 2026 15:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGvPSUPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD091F00896;
	Wed,  2 Dec 2026 15:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223944;
	bh=8io9ukhIPNMOmHG+LBldFZz2RdMPPH6lnWMPLgWJuRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kGvPSUPfHdidIwvFVf+zJuuc9SyPtjCNQzMxaz1833g9b/k7vyJ95U2w2beYK5zF0
	 VyrQrS3zHOcBfzzFZsra2ThPYiSy51R8oZHdG+PUChoIB/8JiHJWNU1vfqy46VK0PH
	 r/xe9/SEYIjQNnnZjh2RHek5a8si95OG+yG8DdmsP5XCb3FtvkBh8Lef9gZH1BggJN
	 5dYFl+8JgqcdSFV1jhy12jMLBIii7S6hjV0HKLaq3MkAPOT1aSCZGwoiJBREJ1v21l
	 7f/yfn7QbFgUNXXc/oXPGJcRJwMgD+KqwOaNVxfdpd/IaItOxqvE9dJsDFGqWAx6WC
	 I7L8xmmZpMRig==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH 3/3] tracing: Fix deadlock and UAF when rmdir races with backup autoremove
Date: Thu,  3 Dec 2026 00:05:42 +0900
Message-ID:  <179622394255.9100.293386091590852963.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To:  <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com>
References:  <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com>
User-Agent: StGit/0.19
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

__remove_instance() is called with event_mutex and trace_types_lock held
and calls trace_array_cancel_autoremove(), which invokes
cancel_work_sync(&tr->autoremove_work) when work_pending() is true.
However, trace_array_autoremove() calls trace_array_destroy(), which
acquires event_mutex and trace_types_lock.

When a manual rmdir (or trace_array_destroy()) races with a queued
autoremove_work, this creates two bugs:

1. ABBA deadlock: if the worker dequeues autoremove_work between
   work_pending() and cancel_work_sync() and blocks on event_mutex,
   instance_rmdir() blocks forever inside cancel_work_sync() while
   holding event_mutex and trace_types_lock. Lockdep also flags the
   circular dependency:

   WARNING: possible circular locking dependency detected
   repro_rmdir/89 is trying to acquire lock:
   ((work_completion)(&tr->autoremove_work)), at: __flush_work
   but task is already holding lock:
   (trace_types_lock), at: instance_rmdir

   Chain exists of:
     (work_completion)(&tr->autoremove_work)
     --> event_mutex --> trace_types_lock

2. Use-after-free / ABA race: if autoremove_work has already been
   dequeued (so work_pending() returns false) and is waiting on
   event_mutex, trace_array_cancel_autoremove() skips cancellation and
   __remove_instance() frees tr while the work item is still executing
   in the worker. If another trace_array is later allocated at the same
   address before the worker acquires event_mutex, trace_array_destroy()
   could also destroy the wrong instance.

Remove trace_array_cancel_autoremove() and let trace_array_autoremove()
exclusively destroy tr once tr->autoremove_queued is set. If
trace_array_destroy() or instance_rmdir() sees tr->autoremove_queued,
release the locks, wait for autoremove_wq to flush, and return -ENODEV
(avoiding double dentry removal in vfs_rmdir()).

Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace.c |   78 +++++++++++++++++++++++++++++++++-----------------
 1 file changed, 51 insertions(+), 27 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 5914b970b34e..f4aa6c06ee8a 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -574,11 +574,14 @@ void trace_set_ring_buffer_expanded(struct trace_array *tr)
 	tr->ring_buffer_expanded = true;
 }
 
+static int __trace_array_destroy(struct trace_array *this_tr,
+				 bool from_autoremove);
+
 static void trace_array_autoremove(struct work_struct *work)
 {
 	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
 
-	trace_array_destroy(tr);
+	__trace_array_destroy(tr, true);
 }
 
 static struct workqueue_struct *autoremove_wq;
@@ -593,16 +596,6 @@ static void trace_array_kick_autoremove(struct trace_array *tr)
 	}
 }
 
-static void trace_array_cancel_autoremove(struct trace_array *tr)
-{
-	/*
-	 * Since this can be called inside trace_array_autoremove(),
-	 * it has to avoid deadlock of the workqueue.
-	 */
-	if (work_pending(&tr->autoremove_work))
-		cancel_work_sync(&tr->autoremove_work);
-}
-
 static void trace_array_init_autoremove(struct trace_array *tr)
 {
 	INIT_WORK(&tr->autoremove_work, trace_array_autoremove);
@@ -8942,7 +8935,6 @@ static int __remove_instance(struct trace_array *tr)
 			set_tracer_flag(tr, 1ULL << i, 0);
 	}
 
-	trace_array_cancel_autoremove(tr);
 	tracing_set_nop(tr);
 	clear_ftrace_function_probes(tr);
 	event_trace_del_tracer(tr);
@@ -8972,39 +8964,71 @@ static int __remove_instance(struct trace_array *tr)
 	return 0;
 }
 
-int trace_array_destroy(struct trace_array *this_tr)
+static int __trace_array_destroy(struct trace_array *this_tr,
+				 bool from_autoremove)
 {
 	struct trace_array *tr;
+	bool wait_autoremove = false;
+	int ret = -ENODEV;
 
 	if (!this_tr)
 		return -EINVAL;
 
-	guard(mutex)(&event_mutex);
-	guard(mutex)(&trace_types_lock);
-
+	scoped_guard(mutex, &event_mutex) {
+		scoped_guard(mutex, &trace_types_lock) {
+			/* Making sure trace array exists before destroying it. */
+			list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+				if (tr != this_tr)
+					continue;
+				if (!from_autoremove && tr->autoremove_queued)
+					wait_autoremove = true;
+				else
+					ret = __remove_instance(tr);
+				break;
+			}
+		}
+	}
 
-	/* Making sure trace array exists before destroying it. */
-	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
-		if (tr == this_tr)
-			return __remove_instance(tr);
+	if (wait_autoremove) {
+		/*
+		 * Wait outside event_mutex and trace_types_lock for
+		 * trace_array_autoremove() to finish destroying this instance.
+		 */
+		flush_workqueue(autoremove_wq);
 	}
 
-	return -ENODEV;
+	return ret;
+}
+
+int trace_array_destroy(struct trace_array *this_tr)
+{
+	return __trace_array_destroy(this_tr, false);
 }
 EXPORT_SYMBOL_GPL(trace_array_destroy);
 
 static int instance_rmdir(const char *name)
 {
 	struct trace_array *tr;
+	bool wait_autoremove = false;
+	int ret = -ENODEV;
 
-	guard(mutex)(&event_mutex);
-	guard(mutex)(&trace_types_lock);
+	scoped_guard(mutex, &event_mutex) {
+		scoped_guard(mutex, &trace_types_lock) {
+			tr = trace_array_find(name);
+			if (!tr)
+				return -ENODEV;
 
-	tr = trace_array_find(name);
-	if (!tr)
-		return -ENODEV;
+			if (tr->autoremove_queued)
+				wait_autoremove = true;
+			else
+				ret = __remove_instance(tr);
+		}
+	}
 
-	return __remove_instance(tr);
+	if (wait_autoremove)
+		flush_workqueue(autoremove_wq);
+
+	return ret;
 }
 
 static __init void create_trace_instances(struct dentry *d_tracer)

