Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472871;
	b=gEr9+9CbHzzd6mWK0zZNbAd87/v9HI+oUtD6/mQxl1Til3XwXDJsz+jTjFJzoFKCoaAp
	 UTJP3evkYFWpjOQGrpiRVPE/OKm6IZgPfbh9uI0msqof+q2vFElFBm+mBk3bmndJWYL/t
	 PD4Tf1JGFZovmrMo1VA25GXdpbfBAPsMNcqt0us/Rqs+d+lJDGElb7PMQOzsXX35ILeoP
	 hAkn8Urtf67WluiUeO6AJldYZ6f7iGdSpf2ju3way07iNChxmN1zy8/J+Wycv7a4MaICj
	 /E0OlMXAYalJgxyduwpo0ozzUuzemiAOpnybKsLjSu3KI/TTUrC9l0R2tMqyFU1bYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KLnKxVA+mh5sGpQX8LSTTEkffYnSdCCm+Ju1TsrBBGQ=;
	b=a3xhEh2aQHrz9Jk4u5Ymb5RHNU7/V5avieiMquqOvYpxZZfR/5ntBKegcnDf0C1Db8yw
	 ZS/0hBxSDqtd3fLZv3WGpH2QrAoz7awLaiSnUglqjhMt5q8uIct5WUSP0oBCJla9dJW05
	 bdLzo7BsKy9XXFt6crnOgIAQHp/NC59PJTPfkW4ihTeUbI9MJtNVHH3yl0xg2Dc+Dshbw
	 jxhF4H6PBpljaguZlqZWBQeFp+5tBawCT4z2H6/nKJ+HbhDwjWpB93TPYnP0g8VDmeF4p
	 tKoihBH1gQCTkwpyKC/xbVR2rjPgmOeTCtwH7waBO7FICTpkT2QfdLIe/B/KhiArl5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+fbM7SK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E62B606A321;
	Thu, 17 Dec 2026 02:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+fbM7SK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C819F1F01564;
	Thu, 17 Dec 2026 02:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472871;
	bh=KLnKxVA+mh5sGpQX8LSTTEkffYnSdCCm+Ju1TsrBBGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h+fbM7SKQQw6+QY0iL1OioUJkiqPfuhwGTLaMxyzIR2qIu1Cn2wRpE6ag4LyRUxmo
	 nJZhjLaKnd+laenXR0hRvWTzhJg70aQgImyA7H14+tU9csqhH8kq14qtly3kctGqVW
	 9iE9OBb9Pf0iYFLpTNyYnnqchhyBevC250vehTMUB+Ig4Rei8pQRKYZB+NwMN6P1CT
	 YnmzfmtBA0BIYcwKKjRZ3Rv4XlaypS318SbXs3toLnEKwQVQ4V0rQkxVSdz5mOt4//
	 IpXmDTXj1Jq446ja9U6FeVkul9DtfuB3ba/DXY8LFyqh5RABsj70NxMTwf6C+EMP63
	 w7xT8iA0vPsCA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/6] tracing/trigger: Roll back trigger-mode refs on register failure
Date: Thu, 17 Dec 2026 11:01:08 +0900
Message-ID: <20261217011654.75655-5-mhiramat@kernel.org>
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

