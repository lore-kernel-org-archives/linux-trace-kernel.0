Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317009;
	b=tS3qMzzmQISIcHAM9/Z7BtokZwGlqAAyTp0K4OMmuMeUdahV8UO08m0NW05TM66MF8D1
	 p7EuQPc8OCKL8nP8WGbTWiIZdCB7LaQTg41qMK/QRqGEdJoHqOqWtXpnfDInGDDcvbp1Y
	 njhZ1m02y9IsOG5HjnsY29MqmCxM2Lw3iMRxsBRRHVmwMYUgf5gbmyb/8gAALXzGrsnIm
	 FZqDuVeJaYPr2OUOi6PY4odNNpnNykg+LsZHJfbSSkiiKkTdFDpvKD0djzy6gnPFNAA3g
	 AZ+MBdo7c0/FhHAm22P1RTbFkTIC6/65AjtYO+VK8n3dh7xX6Keq4RmI5L8fRCrf6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317009;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SKkapTYAqxOxlAck9eikTZrbTjhLOcEYxxQDkaJ39Ck=;
	b=bzGfjM+vmbWjB3lMTzp9jKrZ2uTaWq0x+3XBac9jrmLNFKSIb4sf1YsdAC5WvCk008GR
	 kRhcoKFtSRUizE+WU9k4SHCICIJXzVRD+/O6p6YsMzXXccfCNCOFnU2nH9gqRxJIIApwL
	 bYqX4YwarVL0BAQ/J8rf/6RTplS67zUV05cx1EK3YxfSmbQA1bBPK3ycUvVWsa+Opx6aV
	 suVXU9Ejr22zscoefE0dU8Z/nt4Shgyl+T7b986RgSKAt/9O+SX3gphTOViinP5wJTUnq
	 OG6gtvukwOT5SqODzkNUtcwTgpnE5YrxCd7UaBRVb4WHjEbrQfbhaXJ9Epc/s5sfpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=iIhQwqwR;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=jD8sOj3y;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14EC606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=iIhQwqwR;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=jD8sOj3y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796317007;
	bh=aKDPMxVXSkSbwwH/57TLwCqJHRbqKnVApoU3CbnT9fI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=iIhQwqwR8GZBOZMiBLz7wfY1DtnU/klygKUS1mgrJ3y/usa2dPOlenKScJrDneaYD
	 a6gq1/hRWLsCEkyqTd75h8kwtOUDrspZdacc1kdiq0hD5Wa3V1qfTUWLHQu3pe+RVH
	 RCG7IgwLoNiiPj5J8DlzlK1Nvd3BaaNFxI1JyG+1GPLOWAlHUmEJknnZ+qB8XeMHwd
	 iKTjZAC4/UUybj2RtetT9SMoPjmT2mAJIfb1apAiOUnH538AUJPsRxkeoObkx295zC
	 yJPd791nJZjHwcqpuh9HDcjLs584o2k+3YE3SNJZl4XlSXywKIM+pike8ac/CTXFDt
	 LnzJM1ooHSSaw==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id oplz7PNQQ-uHNtIwLoCuwg
  for <linux-trace-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:56:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796317007; bh=aKDPMxVXSkSbwwH/57TLwCqJHRbqKnVApoU3CbnT9fI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=jD8sOj3yhwUhOJAmjYw4DXLulI5Dt+2DS1DToEB9C1gWNSIRCeux2eF5f4OpM1li4
	 YZhGngth7Zh4kDUrXqjjUovGp80jFIRbJvnsOd6Ef0BEe9dtw738KKXukBW7/aa2me
	 O+Vm3uDOkbib5xuVZCc637uINsH8Lgj76G/0r4JscdCliKKQuMOc/wee4i25cKZcDn
	 2ix/MFen0zKzBh/gvBDebYTNwt2xk5DYDTFWtAic6rlgPelwDMuAC+p/iBtf6XJyl7
	 1xFPcvMnL2w0sUfHnJm9futSsq74lDWkZt+NyWAPZvAzXEtIfP2tn+oxn98g+3Tk0A
	 2fAfx5ylQqm+g==
X-Session-ID: -R-45Xe4QMG8C-uvjE2cXg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqK/KoMlFqJZ+HmrKAMd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id -R-45Xe4QMG8C-uvjE2cXg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:56:46 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: unwind trigger state when event enable fails
Date: Fri,  4 Dec 2026 01:56:46 +0900
Message-ID: <179620737571.2194197.8563884881260690416@skku.edu>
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

trace_event_trigger_enable_disable() increments the trigger and soft-mode
references before enabling the event. If event registration fails, it
returns the error while leaving those references and the corresponding
flags set.

Trigger registration callers remove the failed trigger from their lists,
so later cleanup cannot balance the leaked state. A callback can remain
registered after its trace instance and event file are freed.

Undo the soft enable, clear the recorded and trigger-mode flags, and drop
the trigger reference before returning an enable error.

Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducers use fault injection or an invalid uprobe offset to make
event callback registration fail after the trigger references have been
taken. They then remove the trace instance and invoke the affected
tracepoint or uprobe. Access to tracefs and fault injection requires root
in the initial namespace.

Two representative decoded traces are:

  BUG: KASAN: slab-use-after-free in __uprobe_trace_func
  Read of size 8
  __uprobe_trace_func (kernel/trace/trace_uprobe.c:1045)
  uprobe_dispatcher (kernel/trace/trace_uprobe.c:1084
                     kernel/trace/trace_uprobe.c:1574)
  handler_chain (kernel/events/uprobes.c:2562)

  BUG: KASAN: slab-use-after-free in trace_event_raw_event_task_rename
  Read of size 8
  trace_event_raw_event_task_rename (include/linux/trace_events.h:767
                                     include/trace/events/task.h:34)
  __set_task_comm (include/trace/events/task.h:34 fs/exec.c:1102)
  __do_sys_prctl (kernel/sys.c:2611)

The same leaked callback also reproduced in
trace_event_raw_event_sched_process_fork(). The patch was tested on
v7.4-rc5 and rebased onto tracing commit 175e5f3eddc6 ("tracing: Use
test_bit() in event_enable_count_probe()").

 kernel/trace/trace_events_trigger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index a2487ad7fef8..f6ad7e5caf30 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -610,6 +610,13 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
 			return ret;
 		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
 		ret = trace_event_enable_disable(file, 1, 1);
+		if (ret) {
+			trace_event_enable_disable(file, 0, 1);
+			clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
+			clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
+			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
+			atomic_dec(&file->tm_ref);
+		}
 	} else {
 		if (atomic_dec_return(&file->tm_ref) > 0)
 			return ret;
-- 
2.43.0

