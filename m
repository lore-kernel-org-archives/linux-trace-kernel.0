Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437229;
	b=1vfOcp7U4StDigrf3c5oJGkSH9VESmWrYy/0MUmTbHZ+/I4Q8eSsUus5+5UP8z5kCFEd
	 qI2/cwrlAeJsRMg/FLx2GZ0KRR8rP/QXLL536hDJHRoUmpo1WkGXAcooiHPPeVT3F+RkK
	 FEd2ea+SDHTFuzHR9+YWM/3XL6HbBcntia/RvmC1k1U56CbUEXEKh0b7htik5qD+Xapgx
	 IqqSyDo08cwGr6vltvl++YauGDoNt+NVSkq/M9arAN/leBQ6Vrg0GJrQCsnBkrO80pKlP
	 6YFOgDsON18cMlELDWqEF64pDzbNVpZ+/uvSOWzsDkuXq4g9DgFo92jwUryZVHYFSXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8eYydCvjtj/+3c2Bde9U5+MlgNyv0BerwjXNODLp58I=;
	b=Kth1n2OOFknA/v+vFThHLuX4Yj3373ms28mXNZ0dkPLuYFqfg3EShI7fBP9su+3FaCHu
	 jW65UEJsg7BTIaKc+zcodfUkr8eYmAJOpJRl28ARDJL9Ne7Py3f97XvWlX//SlBeVUFSV
	 olqXt73lxiEqKGUJzTk8/GJ4+nt35cn2NgfYYWAg0mDnFg0sgQj2MlTHncekdJDidFVLO
	 m5qFLL8cYVb9phx90vT/DonvfPVGVb3hLwuwbZc0RGFdXkc96SV68B1esGG+JCA81WerV
	 +jlIuAN0MrJf6g0rvonKf8wA9/UfiBVZ6oilnncaDQXLA/fEMKpvLRbnHivLJr7v58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzi9W+aU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9C760A2631;
	Wed, 16 Dec 2026 16:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzi9W+aU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5BC1F01567;
	Wed, 16 Dec 2026 16:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437228;
	bh=8eYydCvjtj/+3c2Bde9U5+MlgNyv0BerwjXNODLp58I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mzi9W+aUQol590XiSEBkoHkgRoXtKR0HTnMxz13LWbCFwfAzbOrhPnj81zVKGqaiS
	 5+hD2Y2/QFBv3shfinf+KkYX9rpYsBzT/ux8X6aX7myTL5sDTCp7Y1rN8Lsuzn/kaL
	 6hcr3Lzrg2DZVv5w/w9cjCt7gS3TlAjHNH8LHWrM/NTPihQVYrnOk41sazuq9KQumE
	 J1PWndVu0xYK7SOkN+l1obcgSnraKbyfm+orxfU8zqpj+s6ISE7rUuzi6sl3g+AlUh
	 Q1LQlKac8wDuTkEdcvwTG0/fvR6Q5avyZWvJGu+PjyaI0+5pn6MTZlmEOyBUfh3dnT
	 miqpWP+3ZwtiA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/6] tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register failure
Date: Thu, 17 Dec 2026 01:07:05 +0900
Message-ID: <20261216144524.46878-2-mhiramat@kernel.org>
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

In __ftrace_event_enable_disable(), when RECORD_CMD or RECORD_TGID is
enabled, tracing_start_cmdline_record() / tracing_start_tgid_record() is
called and EVENT_FILE_FL_RECORDED_CMD_BIT / EVENT_FILE_FL_RECORDED_TGID_BIT
is set before calling call->class->reg(call, TRACE_REG_REGISTER, file).
If reg() fails, tracing_stop_cmdline_record() and
tracing_stop_tgid_record() are called, but the corresponding flag bits
remain set on file->flags.

If record-cmd or record-tgid is later turned off and the event is
subsequently enabled and disabled, the stale flag bit triggers an extra
stop call and underflows the global cmdline/tgid recording refcount
(sched_cmdline_ref / sched_tgid_ref drops from 0 to -1), preventing
tracing_sched_register() from running on the next enable.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  echo 0 > options/record-cmd
  echo 0 > options/record-tgid
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  echo 1 > options/record-tgid
  echo 1 > events/fprobes/testfp/enable   # fails with -ENOENT
  echo 0 > options/record-tgid
  modprobe trace-events-sample
  echo 1 > events/fprobes/testfp/enable
  echo 0 > events/fprobes/testfp/enable   # underflows sched_tgid_ref
  echo 1 > options/record-tgid
  echo 1 > events/fprobes/testfp/enable
  sleep 1
  cat saved_tgids

Before:
  `cat saved_tgids` prints nothing (empty), because sched_tgid_ref only
  increments from -1 to 0 and tracing_sched_register() is never called.

Expected:
  `cat saved_tgids` prints recorded "<pid> <tgid>" entries (non-empty).

Clear EVENT_FILE_FL_RECORDED_CMD_BIT and EVENT_FILE_FL_RECORDED_TGID_BIT
in the registration error path alongside the stop calls.

Fixes: e870e9a1240b ("tracing: Allow to disable cmdline recording")
Fixes: d914ba37d714 ("tracing: Add support for recording tgid of tasks")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Kept unchanged as base context (already accepted for the next merge
   window).

 kernel/trace/trace_events.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..f33fd00d2604 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -912,10 +912,16 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 
 			ret = call->class->reg(call, TRACE_REG_REGISTER, file);
 			if (ret) {
-				if (cmd)
+				if (cmd) {
+					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT,
+						  &file->flags);
 					tracing_stop_cmdline_record();
-				if (tgid)
+				}
+				if (tgid) {
+					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT,
+						  &file->flags);
 					tracing_stop_tgid_record();
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
-- 
2.43.0

