Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596187;
	b=LDYpK9VUXWHKXCki4WI1jyEWy9uskHJ6hGkPGUxVbwJuzh3mya0ZCQjylg5A7yph25IE
	 3B6Ho9aewtyIFk774xrQmTXETp++m8XK827ALoaLLnIxzt7vkC6oVBOJOyjphitgOOU6v
	 6mFmo2cwPOJKstfmByZ9HjGH6mM9BhzDbaSTYZRb3MWtlO1IpY4srZ+LOUrBBknusE743
	 KdmTX8I4wihv3juV1Y4lhZ9jwW4sMDZHpW9RYMMEoBW1ACqmf5lw1mZwPuZ1+TFJpz8Mt
	 /lgwzbHi1WmRyaobxNz6SuTyyzyUrImUpopI2yMF0W70yihJQnnoBS7nhZsB4/MUhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lr04CUkSBCazWAe43qzJNfbD/B0SZFv0UlcIzYar9Uc=;
	b=f/zRPCVE2bcR8HSr37BQIwRFB8iX+95ccG3TbyXMGt+9//0KhUw4G2CiQ6ANAexCLXcR
	 vjwznjDRKFOnied0XrAaQwBSZFOSeyISiowQw3m4CTxCZIHKyG9WmTYiP57L1I9RSyY9k
	 wwNOe+R/TW2c7lrS4r85glLIRYXJbLRlC6CtPEaKTWbiJRjYJxIFEJmkSWocDMHdxMsHO
	 WEJp8trlQCoCZr96apc7PyLsaj7dpqG8rIb4S/AHI6odnh0zYNNutEkV+KHj9LxBJAyw0
	 x1B1VEeXFKTxMQvKH73xae178luQfstepbJvU8yzHUwc403yjjvuGv1z9fjbtIUPp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZoBXTYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653BE606A31F;
	Sun,  6 Dec 2026 22:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZoBXTYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4921F00A10;
	Sun,  6 Dec 2026 22:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596187;
	bh=lr04CUkSBCazWAe43qzJNfbD/B0SZFv0UlcIzYar9Uc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZoBXTYks7U4wyri8v2bQcVu49Ph4IuZp4AplszJBz7dxgCRLb0zhQokPm/KNeRqJ
	 LAFPc53J2DTqoFTWo3wB05krMvr1rP/mc0YOzTqHmhDgASpctYtb/iPwzxiiqkQUeb
	 cqpQUxjiCJ/TMJmps6PnOccg2+8CsB9wPKwTukX8QkLrVRXC7oUngeuZ4LOPKPVU0x
	 aHi7fvBj7qQ8YE7kcv+Bz7u3+iAGLmsm1UDldSx68xLiPf2TBEzU7e+vtI3E6efKvG
	 xlvuxJTOjnoL6O21SLvxhBBpefi7CQsXika1SXJdyc+1o1mPnmPIten8DcG/3EUs9d
	 5UsBr8fK5Ehhw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register failure
Date: Mon, 07 Dec 2026 07:29:43 +0900
Message-ID: <20261206215935.55714-2-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206215935.55714-1-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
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

