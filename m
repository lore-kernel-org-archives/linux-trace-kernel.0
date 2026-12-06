Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567503;
	b=Yg3gReDlcBG3V7E9RAkHE/wmjVyX+kmL8EFLy7Krt6ozndHXBpyScO73Qum6n3ZJCohT
	 7EyQlTRQ9aOPoM8BvdRMFZcxJxq6r9CImFH84t15YcgFXuyJoErSbYGHWHkolUZr5JF7U
	 P2YmmJY7ItwC71pqK4QauW4zZ6ExZD1CbC9Yc/87KsVGTJH47GzqD91Upr+eEZpt9f2Re
	 PsLXwCvAFR1OZDz+HuEvyK5W4qEsgW6cFHtwZgH4UyPq2xjWBSKFZLiQmqLaExv5r9Z+7
	 KbJCjTC45Y9qHbvuWeGv02r3fXzjc7eHnTPY6JYahZATqyX1/Q4gA81nEFoT+RmHwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lr04CUkSBCazWAe43qzJNfbD/B0SZFv0UlcIzYar9Uc=;
	b=0XWi859vtZAdSxHcimA2G75awKGfR9IygYRFvNYZgqVdNrKdR2qsUXxX8dS4EzwAeDxA
	 K6TMPSComIek6Yw+XRPWx3mSG91AgubSAdHej8cxbIRuJaAt8UK6nIuToE81tHOexX8lN
	 zRIlv37mc/JPjqPilwC6+D2n2bNmczLULEk3IQUSvA90nFIbqb2zFqlwU2oLxUuGAgUJp
	 fFVF3vZUv5khv/YdOVZkA8ZOWEvT5YVrMIFp+Iis6JuJR1nGVNHS4wwuqcFuGEwKc1Evs
	 IK7V4P/ygZnZvcEiEiShobTAOT/F0F//a2ODAqGBWr1I2MZJAAiiypZFLXQhRi+g34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpMsPEdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371F5606A31F;
	Sun,  6 Dec 2026 14:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpMsPEdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564B61F0092B;
	Sun,  6 Dec 2026 14:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567502;
	bh=lr04CUkSBCazWAe43qzJNfbD/B0SZFv0UlcIzYar9Uc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NpMsPEddYY6WW+r28Tv/IXGImYxHHtivAlmj3MRkAW6ixHlYce2hTQisXSK0MYfU/
	 7eGOowagBAnWrTMfNFcd4sK41Q0ILJFw+pB7D+YNBQ4W81pOsZ86umKV5c3IxM7FdI
	 bhEAAoBL7h+0PBpRS87N/CDBGEz1T+FKmIpfPsj+31M0P0rEbi6zCcVV9oCdys8nlA
	 PF67UJ8VGIhqAsnR0LpXLB6IOhotC8EpDzWm3P5imRKMtGZJM+vU7RBvgKE8t9QgbA
	 lX7WEdtD8quXrQMojXKMHFX4dvPkX5sqhBmbKGOuCmWm0B1KlH/V2o61JPizjCzS7W
	 Pu3Zrj1ChleYw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register failure
Date: Sun, 06 Dec 2026 23:31:39 +0900
Message-ID: <20261206142805.70891-2-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206142805.70891-1-mhiramat@kernel.org>
References: <20261206142805.70891-1-mhiramat@kernel.org>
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

