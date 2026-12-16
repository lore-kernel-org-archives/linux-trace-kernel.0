Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437239;
	b=ch2R343eaDc9cUKiWOnWjqWe4QrbSOK2JfpY79hW4Ef4ug6saf9j/UppjlfHezD8QhdC
	 Ev/40rRig49iYheqtdE2QbQ/ss92Nqd+OPpREwAX53ASuBQxBgSNxIvRtUbr5DlZS4VLC
	 j3ncp2/5mhQkl8XK0d3n0JChJuJ+2RLehnyksHqOruEsoFinAyCikQJqCHk3tuU0NOtUf
	 wTSdDyC6j26/MYwoNLDNZuklaHVSuoavdOzXDuJEMkjw4xMcCzXqnDOk0lphcnLrvXcuc
	 G1ETG5vfwPezaV3oFgluMMHFJmBGoceKmgN4CXZwu1Za0Kl9I4+16nd4fZIEzT2azLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZZ2FXWQhTPw4BBdXEf2wEMy5O2gSNQE+WVkQAer0pP4=;
	b=s4hJgaS3xJ/G7JXxAxmRdE+Q+1Djumsr2Tc5T+968/GWS4HalQAWBeZGXlKedTMs9YKV
	 o02ewH7abAY4VldoQm+c7qhoq2RkDex4M2XT6P/A/oeKlYv9HN3TGUck/IkoeEwORL99c
	 9dPuQPXBydsgRrlAlSIAOwE/rn2FFXNl7c6gTVDlWLKz8qL9NfVZw6I8858tUIBAAlTJW
	 RVVAKX1YXFjMrxqEyVUVmYqZ/wYfBfwTxrK8cWCqfa+xOK6m6xhLu0Foe6use079d8W7y
	 eWgnchd8X8HR8NDkXkb/LlVIbIeI3WJdIFMolfK3jkB+1QKfy48EQBzsk6YrG11jz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEtZMVVm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CEF606A6A2;
	Wed, 16 Dec 2026 16:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEtZMVVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9AD51F00936;
	Wed, 16 Dec 2026 16:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437239;
	bh=ZZ2FXWQhTPw4BBdXEf2wEMy5O2gSNQE+WVkQAer0pP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MEtZMVVmx2/6d5DYsMPgiUanxhOGvrfOpc+C/SAAlRpWHFrQaXB5hXEui5tvIqdv/
	 pMGX2B4AoDDlD+liG8vaF6v5ER0pPypnJadgP2djN943BesJisbFMjn1ei1QkMvzQg
	 wGpjidegQdGOQE8+cxX7O8zqMJYBlc7sK5tfqoDluTFaxLvGxePLtWeJTKp625x/uo
	 4Zg5mVQjWr9QjzpfZPA4jHh+YVem33h12y71B6Zf1CqlG3/hOUulLeHgXiCHLkfOmp
	 9LuFsLvMPzvGyambtkACMYDbUlIpBXjUmMjIdVLt+BuD2hbhc5uYDt/4DabReqPQv2
	 PLRRQGmNwShLw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/6] tracing: Roll back soft-mode refs on register failure
Date: Thu, 17 Dec 2026 01:07:16 +0900
Message-ID: <20261216144524.46878-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261216144524.46878-1-mhiramat@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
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

