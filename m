Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472866;
	b=IBHGbMpwa9OmpvEC5OrcZXdAQIgg/X6VpVQ0Neh++kfLSC0ozJtbdGiMiXAjKsuSmjAS
	 gOQt7JstB6S4rbnAQNaCdniY+WlzhYZJno4tCBc2EYgy4+iC9VjjDEHNdOgd6G84GX9/a
	 w9fR4wU75xOYJXE+JazYaK0ldTQ9DbEPmga/05zxHSisoA+mekPOnMT5lQzJrpQF1xH3s
	 SZdazG4FvNAk+lxO3kFvEN5bbh54syOIBkqxIJJ71EgzcyQqJrI1UfPxC9WN0AAx3G8G7
	 woCbD87NheWLjoj+vq5eePTaal721ayVpQZBm8vbj9uyvNWcUVqNbTmZruW/jMqBamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZZ2FXWQhTPw4BBdXEf2wEMy5O2gSNQE+WVkQAer0pP4=;
	b=E+1GorZ2rmSs99RmbabGVHFdPigihxCbzINtn86fuNKvJYFSeU1gihpE0SMhRkB3taks
	 qjDyuuc+QDxP3U44Q0u2tYSC4Tcb48bxRb8tSjcCOTC9PidpqYr/gaZSl6gK1uSjJxv5d
	 kj3GbMtETO0X0Dc2i7bNXjkd9Y+z+PxHJYJG/7qaErY/U2k1yQetLecpagjvaYbgIxOzK
	 QvfulOaseUOYdHHoYSxdey6zkR9698kzfl8jOuBiMIQqCaSkeBE0rwtK1USjNCNRpmAfi
	 R3bv3PwRkux2x5IAagIGD5J97UubrsCSRthBBbrEUHDv58U4rhu9U2ThIBBEX/UrQ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+hj2BpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AB4606A31D;
	Thu, 17 Dec 2026 02:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+hj2BpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538301F00936;
	Thu, 17 Dec 2026 02:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472865;
	bh=ZZ2FXWQhTPw4BBdXEf2wEMy5O2gSNQE+WVkQAer0pP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D+hj2BpLt251rIkM/1xlD11OHYuaiCFQqNoF3ndCB0jXy5a0yEe+iaOADwLOjQVJz
	 j1m6GhbzsI8Z90x1dsj+ge3JryM00Dp6odrfyCM5ms/YT9BlDUjVZ8Sp6ks7zCxEcO
	 mPdOjjOif7MEq0YXaiIC5KsrJPMtMgJVJOcQckgZ/4SEt1Va7uZN7WUC8aaY9Nw7a/
	 imRov1gftJJpLY1vvr3/UKhDeiOZ24lwAW+sEemRGsMv+al7zeCJOLq6dSMo1WlznP
	 /BUdu/7JYWho/Z3oABdJQo4rgV3nPRPzCeLZLqedNXw1b0NrK7+S8Pd40b1gQ0uUXy
	 ohaucYBrTdkcg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/6] tracing: Roll back soft-mode refs on register failure
Date: Thu, 17 Dec 2026 11:01:02 +0900
Message-ID: <20261217011654.75655-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261217011654.75655-1-mhiramat@kernel.org>
References: <20261217011654.75655-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

In __ftrace_event_enable_disable(), when enabling an event in soft mode
(soft_disable == 1), file->sm_ref is incremented,
trace_buffered_event_enable() is called, and
EVENT_FILE_FL_SOFT_DISABLED_BIT is set before calling
call->class->reg(call, TRACE_REG_REGISTER, file). If reg() fails, none of
these soft-mode updates are rolled back.

Leaking trace_buffered_event_ref permanently pins the per-CPU temporary
event pages, and leaking file->sm_ref allows a subsequent soft-mode enable
on the same file to bypass TRACE_REG_REGISTER via the refcount fast path
(sm_ref > 1). Moreover, if the event is later enabled and the trace
instance is removed, event_trace_del_tracer() sees a stale sm_ref > 0,
skips TRACE_REG_UNREGISTER, and frees trace_event_file while it is still
linked to the event, causing a use-after-free.

Deferring trace_buffered_event_enable() until after call->class->reg()
succeeds also avoids per-CPU page allocation and IPI/RCU teardown under
event_mutex on failure; trace_event_buffer_lock_reserve() safely falls
back to __trace_buffer_lock_reserve() when trace_buffered_event is NULL.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  mkdir instances/B
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger
  cat instances/B/events/fprobes/testfp/enable
  modprobe trace-events-sample
  echo 1 > instances/B/events/fprobes/testfp/enable
  rmdir instances/B
  sleep 2
  echo > dynamic_events

Before:
  1) After the failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0*
  2) `rmdir instances/B` skips TRACE_REG_UNREGISTER due to stale
     sm_ref == 1 and frees trace_event_file while it is still linked to
     testfp, causing a use-after-free when sample_timer_cb fires and
     leaving `echo > dynamic_events` failing with -EBUSY.

Expected:
  1) After the failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0
  2) `rmdir instances/B` cleanly unregisters testfp before freeing
     trace_event_file, and `echo > dynamic_events` succeeds with no
     warnings or use-after-free.

Defer trace_buffered_event_enable() until after registration succeeds,
and clear EVENT_FILE_FL_SOFT_DISABLED_BIT and decrement file->sm_ref on
registration failure.

Fixes: 1cf4c0732db3 ("tracing: Modify soft-mode only if there's no other referrer")
Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Split trace_events.c soft-mode rollback out of v3 [4/4] into a
   separate patch and update the commit description and reproducer.
Changes in v2:
 - Defer trace_buffered_event_enable() until after call->class->reg()
   succeeds to avoid per-CPU page and IPI/RCU teardown churn on error.

 kernel/trace/trace_events.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index f33fd00d2604..294f1688a8b1 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -884,12 +884,8 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 		 */
 		if (!soft_disable)
 			clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
-		else {
-			if (atomic_inc_return(&file->sm_ref) > 1)
-				break;
-			/* Enable use of trace_buffered_event */
-			trace_buffered_event_enable();
-		}
+		else if (atomic_inc_return(&file->sm_ref) > 1)
+			break;
 
 		if (!(file->flags & EVENT_FILE_FL_ENABLED)) {
 			bool cmd = false, tgid = false;
@@ -922,6 +918,11 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 						  &file->flags);
 					tracing_stop_tgid_record();
 				}
+				if (soft_disable) {
+					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+						  &file->flags);
+					atomic_dec(&file->sm_ref);
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
@@ -931,6 +932,9 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 			/* WAS_ENABLED gets set but never cleared. */
 			set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
 		}
+		if (soft_disable)
+			/* Enable use of trace_buffered_event */
+			trace_buffered_event_enable();
 		break;
 	}
 
-- 
2.43.0

