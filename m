Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437245;
	b=PX1R6c8aboKVkQZhL5J9Jm8krX6UPALRSlOSeHbfNhzrodqY4gNlbAuH82O3OUiAT6D/
	 JRRCtrSNgVY5giQ5GLh//03yHyLs5dVm7SYmPfnqnMviRqf5KQ6AtU2eRwbv1y4FHQIHM
	 7zeevAqU6fC7SMXU88tcWwKHZiAdUAUcGoLvAAmccssxwO0xwRMx7pp6E8rfk70GMGDqL
	 GIcOXO1dR/Gn/N3sG7g2meoFWS9D4ZzOKbbJU5b+PaPaUSJ5VoOtLXS8aUh+MJ0b0PvwQ
	 hqGX+qF/qj7slwqQFJc/ITYQ4M4Okntfmn91e888gxLa3Vik+flwmsgF1rlf1fV9+YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KLnKxVA+mh5sGpQX8LSTTEkffYnSdCCm+Ju1TsrBBGQ=;
	b=N0atwUHIQLvywouTcrgytR3DF6VLIf2ANTGk58/9I7JelIhFX86XdCdCITxjLK3hDMMo
	 Roj6SLS6kf6jve6axSb/lz+GO3PFrx/N6wT4n3tn7Siug8Zv6LC9hK902sR7Fx8oj5Tcq
	 jFaaXalLrKUJOVOSiNjzG+S/a0U24FpImTVdsXyOYXnee4ERQ9Lr17izSxD1rdoxMvQAX
	 CdqLGAAiZcilkcddGiRtn8vfTt7LWSFsDfwOLgcFdrQ0uJtpxTK1uwhSi04A+YPpGwwj2
	 j7S2X4hVS9TnHFQ6L0J+EyVcfC2o93jcjdcnxvGGxLOcdyI1DcU3GKtjPGl02UIYorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U41RH9db;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9725606A688;
	Wed, 16 Dec 2026 16:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U41RH9db
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C5C1F00936;
	Wed, 16 Dec 2026 16:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437244;
	bh=KLnKxVA+mh5sGpQX8LSTTEkffYnSdCCm+Ju1TsrBBGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U41RH9db0a1JsBW2oZqGlSf5q4RNar2h+YHjYns6TzFXvnXF8Sl+MxSl8alixzO8/
	 gGVdgCh/g18kzNXPHFzMn3Xt9pR1ZAvII04po7z8JuxpiIgizL/Z9XdgR0dcSFtPNg
	 rHynHqXcWrxKxQDD9HtClqSjDEZ8vXzFKCFWIBtNCPwRYWk/slQFfB+1W+nHardTP2
	 RQFXMZOILF9j7ltRImhGUCI3hBdEus0mNdHgaNWJrdWxa/PA8c//BwsKPqyngOAe5g
	 nLigWVYHmeaJytMml60SLr7yLNF1AN+j1TsmFskXyQyYtIb1nERL5tOmLNEQNfJpZ7
	 G8+x1wrAFAPZQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/6] tracing/trigger: Roll back trigger-mode refs on register failure
Date: Thu, 17 Dec 2026 01:07:21 +0900
Message-ID: <20261216144524.46878-5-mhiramat@kernel.org>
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

In trace_event_trigger_enable_disable(), when enabling trigger mode,
file->tm_ref is incremented and EVENT_FILE_FL_TRIGGER_MODE_BIT is set
before calling trace_event_enable_disable(file, 1, 1). If that call
fails, file->tm_ref and EVENT_FILE_FL_TRIGGER_MODE_BIT are left leaked.

This leak allows a subsequent trigger registration on the same file to
bypass trace_event_enable_disable() (and TRACE_REG_REGISTER) via the
refcount fast path (tm_ref > 1), leaving a trigger attached to an
unregistered event.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  mkdir instances/B
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger

Before:
  After the first failed trigger write (-ENOENT), the second
  `echo 'traceon' > .../trigger` bypasses TRACE_REG_REGISTER via
  tm_ref > 1 and erroneously succeeds (exit status 0).

Expected:
  Both `echo 'traceon' > .../trigger` writes fail with -ENOENT.

Clear EVENT_FILE_FL_TRIGGER_MODE_BIT and decrement file->tm_ref when
trace_event_enable_disable(file, 1, 1) returns an error.

Note that until the following hist and eprobe patches are applied,
event_hist_trigger_parse() (see commit 92383cef6679 ("tracing: Undo the
registration when enabling the histogram trigger fails")) calls
event_trigger_unregister() on failure and enable_eprobe() ignores
registration failure, both of which can underflow file->tm_ref and
file->sm_ref.

Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Split trace_events_trigger.c trigger-mode rollback out of v3 [4/4]
   into a separate patch and update the reproducer and description.

 kernel/trace/trace_events_trigger.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 96203ba72ab9..34943c648fa8 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
 			return ret;
 		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
 		ret = trace_event_enable_disable(file, 1, 1);
+		if (ret < 0) {
+			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
+			atomic_dec(&file->tm_ref);
+		}
 	} else {
 		if (atomic_dec_return(&file->tm_ref) > 0)
 			return ret;
-- 
2.43.0

