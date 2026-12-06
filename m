Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559744;
	b=eKaCsYwzmGL0smRewAQOEvMx6eGv+F3t384dHZtu2ln9TmdbS8sVOyZjjdR4wg1OcY3S
	 nY+ithbjauJsS7C9wggcSH3DDmH9cMVG0dYi52Qq0JdnSsjlwL6a5JtjUa8VWgKykUEjo
	 GcWAykZXv7SxKtnaH0DxlRkNLui9Pe1g/C3eBjyw/qP8Y+TW/TLRXGY2kO7b0CWZh/HSE
	 e1oLsVo9X/QOH28Be0CFwt2oDqXnKJzqOlhBT/iXwCBjfZsuoibQRZetNSFIcCEbhvQGw
	 X1jtIsxZLdIIaTZ1V2NAa8reR56RbYqCq+lrpow0W/qA6fFWEecT4fDxTQFmZqCvswg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lr04CUkSBCazWAe43qzJNfbD/B0SZFv0UlcIzYar9Uc=;
	b=lLxdT9xvqIEmFpDAqN1KgdgFVeBTmHlCBqMsZH4o/xtZsmH5ZbOKGI8MVk3TU+NMR4db
	 r/tCxEouHbyp6vIl0yBevJPz4ekoG6B1A3kEjZzuDVJ6Wrnt0vahspSPzEOw0cWE7x5c0
	 mWaMcZoAO7zMdL2RliD/f5H/ZqIYJVJdcvcGtcCxUhRJ9yTf7K6E7sCFur/gAop5VNckL
	 Gbkt+irVtuLoKjC7PAXce9xtT1g92u8p/BU0/wrABE3zk2dnzs1sPi4utHOXM1E3UuwqT
	 cIvXF50/iPFxUUOJSdPmewpAlRxmJ0nVsqK1OzYYiveFhm+u33lMjH7mCyfmjPb8hHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os5rSRlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB431606A322;
	Sun,  6 Dec 2026 12:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os5rSRlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C239B1F0092B;
	Sun,  6 Dec 2026 12:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559744;
	bh=lr04CUkSBCazWAe43qzJNfbD/B0SZFv0UlcIzYar9Uc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Os5rSRlOqoRW0La3sh3MPOWsuJSsv851czJC0ZvBHlaHXaAKR9Hf9AqA15VhALIh0
	 DJlL5fTcBjjC7fpxjre6ySxh6klHe/4geX2EsIcUiWcbuhk79AcmhattJqsw4Ws2Bp
	 hAATcf10txRN/6nl+RuvVZeOIOpUTa5emJp1BJPviy9Q0babuMzA1elwlvfH1RQsi2
	 6D/4R/AxDpXE9zG8XxCou7hIURKa8L8t9T2o7hfGjwczRqio+5rUmdlFLpL2H5Vm5J
	 L8qa0qO7H3iKRysiAebezKIldKstbuKAjr9ipL97P4cU8UCwt2PkNYjDwz9hSWvGm2
	 Cp85/Q3x0wzdQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <tom.zanussi@linux.intel.com>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register failure
Date: Sun, 06 Dec 2026 21:22:21 +0900
Message-ID: <20261206115150.61594-2-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206115150.61594-1-mhiramat@kernel.org>
References: <20261206115150.61594-1-mhiramat@kernel.org>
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

