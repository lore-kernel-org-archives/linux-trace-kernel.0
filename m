Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291652;
	b=GchSYCTQuEKE0v2wnIKDYBSOO2gc674jibsi5MlFTq5nyxU+gdeRXwclo2RD+v7cQkmd
	 uKnNvRN/K+R5m3M5NioF0u/zJhtv0MQco6fHAYBCs3WvrBAu22Xy7Umj5Myj/6iG7eoxs
	 IL/5CsM1iHlScRR30UUqUeLsONaQEraw8WNApM7JHlRKahasdnbsS3ENS+O9xlvlHkRrw
	 oocDbP+zuu3m7ul6xtpQ1SbHCzoAfyMV201u627E9PMwgk2Pjp0fAiOhaSUpwItbf5baL
	 YOqtBRLalC/0XbrQFjYakpBaP5WN5/fz95nLFIN0mHUuNEBzOPA2SRyXnYEmVdkga4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mdJQDk1hIQ2fofawO7UXmKOad+KETg/zT37R9MYscII=;
	b=bZzg2zPU3nbH3EpskmUk7gDAhKOpEYsE8MFKROqmXjymGaKyfa89/QFZv6a/unQXkOg+
	 LDWC8zGJyulAJe1sxrfEqG46iwwPK/KYEadq3fPjkmrcT24JRHztiJZs3GvRPm1EFjFMM
	 n/vxuWHa3mwI+pm5xVpuixn5AS5pBjHoeslwasauTbsun8SkvaY1IxD/NFHsTirTe7k4N
	 o27wGHX7ZJi7si/vvfBZyYTfPsW4TMPX6/5u5twfsYVTDNMlPETS9M6RMBd7ezhcvebSM
	 UOfGcWpW9A544trcRoJ1+1KMucQuLZlSo6YgKl34c/RKULBl1XMeAKgnFDIlsOZo72A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUwq77rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E80606A32C;
	Thu,  3 Dec 2026 09:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUwq77rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F85D1F00893;
	Thu,  3 Dec 2026 09:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291652;
	bh=mdJQDk1hIQ2fofawO7UXmKOad+KETg/zT37R9MYscII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUwq77rx+6/LVlk/mcHaEtdRSDL4EHh010kYuUZOf4WyWIoy3X9cIXz8qB2FiDruY
	 G/AKWMPMEd+7mArf337pWHquzuBsUNu1V3KRzDQejBQ/DThIB0zjwII5AiutSsWyyF
	 HrybuDesmwcv4jQwFAlF2RYser0frK6PP7j6K6k+7Xmj1tEHdhfLpidCfi8XqImR3M
	 K3ItVEaP4oyGO02m5bv0xRiFT/+GaF4sqtg1wyg5AJB4Tuwxt7SQ3nsnn3wG6EoUuj
	 BL7nCJvAMgdI37s0YUG5SaniiTK+vGa4d2ooepgZBuL/R/FDUF2SmPVTWueZwS4y8t
	 FeDj2zEL6qoXA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] tracing: Reject backup instance opens only after autoremove is queued
Date: Thu,  3 Dec 2026 18:54:10 +0900
Message-ID:  <179629165008.2691692.7207309762826138652.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To:  <179629163198.2691692.6206990932650792224.stgit@mhiramat.c.googlers.com>
References:  <179629163198.2691692.6206990932650792224.stgit@mhiramat.c.googlers.com>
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

Commit eca33fdab47b ("tracing: Remove the backup instance automatically
after read") sets tr->free_on_close in update_last_data() once all
previous-boot data has been read out or cleared, and queues
autoremove_work in __trace_array_put() when the last user reference is
dropped (tr->ref == 1). However, __trace_array_get() rejects new
references with -ENODEV as soon as tr->free_on_close is set, even while
existing file descriptors still hold tr->ref > 1 and autoremove has not
yet been queued.

This breaks userspace consumers that keep multiple file descriptors open
on the backup instance while finishing a dump. For example, a reader
that keeps per_cpu/cpu*/trace_pipe_raw open across CPUs and drains them
via read() triggers update_last_data_if_empty() on the final empty read,
setting tr->free_on_close while those pipe file descriptors are still
open. Any subsequent open of another file in the same instance before
closing the pipes -- such as reading per_cpu/cpu*/stats or opening trace
with O_WRONLY | O_TRUNC to clear the buffer -- then fails with -ENODEV.

Introduce a tr->autoremove_queued flag set when autoremove_work is
queued, and check it in __trace_array_get() instead of tr->free_on_close.
This allows opening files while existing references remain, while still
blocking new opens once autoremove is queued.

Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace.c |   12 +++++++++---
 kernel/trace/trace.h |    4 ++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index b431606c6375..c50ffb3b4b19 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -585,8 +585,12 @@ static struct workqueue_struct *autoremove_wq;
 
 static void trace_array_kick_autoremove(struct trace_array *tr)
 {
-	if (autoremove_wq)
+	lockdep_assert_held(&trace_types_lock);
+
+	if (autoremove_wq && !tr->autoremove_queued) {
+		tr->autoremove_queued = true;
 		queue_work(autoremove_wq, &tr->autoremove_work);
+	}
 }
 
 static void trace_array_cancel_autoremove(struct trace_array *tr)
@@ -619,8 +623,10 @@ LIST_HEAD(ftrace_trace_arrays);
 
 static int __trace_array_get(struct trace_array *this_tr)
 {
-	/* When free_on_close is set, this is not available anymore. */
-	if (autoremove_wq && this_tr->free_on_close)
+	lockdep_assert_held(&trace_types_lock);
+
+	/* Once autoremove is queued, this is not available anymore. */
+	if (this_tr->autoremove_queued)
 		return -ENODEV;
 
 	this_tr->ref++;
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 32997b58a8a0..25c9be11c5a0 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -462,8 +462,12 @@ struct trace_array {
 	/*
 	 * If the ring buffer is a read only backup instance, it will be
 	 * removed after dumping all data via pipe, because no readable data.
+	 * @free_on_close is set once the buffer is drained or cleared, and
+	 * @autoremove_queued is set when the last reference is released and
+	 * @autoremove_work is queued.
 	 */
 	bool free_on_close;
+	bool autoremove_queued;
 	struct work_struct	autoremove_work;
 };
 

