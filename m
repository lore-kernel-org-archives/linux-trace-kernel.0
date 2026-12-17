Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472855;
	b=H+T+m/IeKlqd+QhujLm+g0tYidhZKUuFC4aoIbIqfAz8no6m4sif+thMLuVDyVkIdR0F
	 IvsKwUxxZFAmVoHN2nRbFx9OE4LhSK1T1W0XE/NUGnQYr+cn0kEpJEeVTI57NyvgLqQHJ
	 s92yOFPHQu0Q4l/yqb/rCI8jb7CA6c3T4YmMIEEfhlSKnhrd5h1bHFYMetYCY+gZo22ft
	 hpSMBrBdFoyqhZAMJnm1Qfm/yo+tXa6FoTTNI5Mxcb5EB24WICINkrpIYBla03xrcyKS5
	 KdPtQPqSc69JLc0e2P/PoHSkXg4kPGKoAul/ebjgTVAAHzPVSTWufaBWiK/dsbhcb7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8eYydCvjtj/+3c2Bde9U5+MlgNyv0BerwjXNODLp58I=;
	b=bP1eR3MhT8GHh2U5F9MZvTmjOhZ+WkPgXNyXQoW4qIH11uHolPeDmUSa4cAd2FQJCOyY
	 307bH2V9YhTTZav3I4/qiylAgGHjRVegqjCvymaPtC+ec6ONbAAC+hj434rhVXr0WLLgl
	 Mv3043L8CLLsdBHjbJgQHO53Ho3fsDuPrzyRmegl+uNpq4sRNW88QCbeWzSCxSvwzXBK9
	 mOvU+6pWknp4M+VaK4BHPd/Nxb+gMAlj+cvNdr4Bud4byVOD2SbOx2M0NMsl3BQTBEXOY
	 NIvpKJAHkGMO4T9eEmc8cqtQVuOjNYAut0S2SRIm4Dr9qOd3WrnA1ZKCZIekN6r0QZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxTuSMaw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5102C606A31D;
	Thu, 17 Dec 2026 02:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxTuSMaw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B8631F01565;
	Thu, 17 Dec 2026 02:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472854;
	bh=8eYydCvjtj/+3c2Bde9U5+MlgNyv0BerwjXNODLp58I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QxTuSMawkb25gxm5XZCsZygV+/0nrLZkhKxQ97pid02aZZqf3VIx5BplWTxJXwH+M
	 yZhmPp0hm6KXIZKbn4ULIr9vTGfZU3/H5M251uCUH0ch8Nnr4oELDm4WWVGnaiuA61
	 6v6boHPh+xx8mvT6btEhZhOyAs76b3Ok+jiv+2JygzGIr4kKl+zWuiYm5ntbRsATBM
	 7UoXzbpOQRP5GxWbgdtjDJIy2TxEd+57zivjH41JHTuJ/ZPDdBRXj415J2bbRgog+Z
	 nnETnEnp0ZvdrCdj73+6262Tugzr0sd7NFnp+oufnngmgZmBZYDLO2IWx/peDkgDQz
	 qffoujJVvQxmA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/6] tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register failure
Date: Thu, 17 Dec 2026 11:00:51 +0900
Message-ID: <20261217011654.75655-2-mhiramat@kernel.org>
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

