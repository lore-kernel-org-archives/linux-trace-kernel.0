Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437223;
	b=myu2WFyRTyHW4f2SGXcDpIh8tpcxunK69nF8JdlK76KsXu4Ira0r0HHbr5j+xgXxDeBe
	 mjMQA0UnbDC9nrkdZ+dw6Ap8Rj7QFbRBwGzJVOmchbf09F3s5yue5Qdwg7RX+cDZGKNbu
	 H13XJ5w4NCgIGkkI5eS1jFdPEXRfi0icXaQmBN8aCjE6U5pUxNuWx/UpAXGQMlFIwH9rn
	 gvgODhXowObbZ4ea7amaZXi7sufueeCnrZWSBlH7X5uT8r8arGBG+7IeqR8/oxIpN7a03
	 PrkLMjURAR19mRl26Nju77MlYWTPc0bYMvqfzDTbWp2lkInGDs8yjjtqnWIqb/LkFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C8A7QguLwELniq+Zz5iYTzYfEXDd6abpcUtyZ8b56u0=;
	b=PehcRfVFVDS+PVq4YxLpxjJXDCVnGtzZf6jBiDby4xaeR+7DhUThZon46WDxBmPTLD0r
	 RCG8Wjf/B9899hju+5AeDwWvlZKQ57FHb8YX4SrXRty28tboA0SiJDn8sonlRj/ebqxuC
	 4d0BeQP6xm9xncgBaLbsShkly8B/k5YIIFUxu/SAsFD7fmu4g2AooNcA8uIeqh1a5dldH
	 w4xTq4iDKIn65wanV+NiBpuKB1dHM8eIIO9SC0yv7LHtj/+6U7IZHf2m0U+/IjjsM7jUE
	 82kLqX2GxOLESpkysrQEgfvYGliv5pMhSu333ek0OydjMJHwME3YpXrrIV0NznE+QCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KCNUGx/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8710606A33B;
	Wed, 16 Dec 2026 16:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCNUGx/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8F21F00936;
	Wed, 16 Dec 2026 16:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437223;
	bh=C8A7QguLwELniq+Zz5iYTzYfEXDd6abpcUtyZ8b56u0=;
	h=From:To:Cc:Subject:Date;
	b=KCNUGx/FQ3eIyo6tDItNjpoPb/yOs0DZXa/r5dC+QXJaq+mFC382bl+cLuojUpS31
	 rcKW+Gin35Lc3F16meKabJsd3FiZq4uHWjjIr9xzGEYh5dZt8tKDpxUvyvIk2UOsFQ
	 jUU7zCuFWGdc1CURrMNr+0DjC1cBptgBJgiQm0O3Z+fTjXUWXSABDsjkuJe3GCrWH5
	 nq20n4VszCiwEhljR0rzShC0LCLncV2AfE+Ye8QppXrXErDJ4AEZCX7Sjz+cVTpw/1
	 +Ejfhwlx54Tb6gHnoJniAMqx9cATLNMQ3GKYUXyXCkVGBH8Ym9b4423zPaV8+qr+8W
	 84PcgAxFE+XpQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/6] tracing: Roll back event flags and soft/trigger-mode refs on register failure
Date: Thu, 17 Dec 2026 01:06:59 +0900
Message-ID: <20261216144524.46878-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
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

Hi,

This series fixes flag and reference-count leaks in the event enable and
trigger registration error paths when call->class->reg(call,
TRACE_REG_REGISTER, file) fails, along with a missing release barrier
when publishing trace_buffered_event to remote CPUs.

Note: [1/6] was already accepted for the next merge window and is kept
here only so the remaining patches apply cleanly on top of it.

Here is the previous version:
 https://lore.kernel.org/all/20261206215935.55714-1-mhiramat@kernel.org/

Changes in v4:
- [1/6] Keep unchanged as base context for the following patches.
- [2/6] Allocate trace_buffered_event pages with __GFP_ZERO, drop the
  redundant memset(), and tighten the commit description.
- [3/6]-[5/6] Split v3 [4/4] into per-file patches (trace_events.c,
  trace_events_trigger.c, trace_events_hist.c) and keep the
  `goto out_unreg;` label in event_hist_trigger_parse().
- [6/6] Move after the rollback patches, drop the temporary disable call
  on error, and factor cleanup into free_eprobe_trigger().

This is required for wprobe series.

This series is based on trace-v7.4-rc5 (f19be31878d4).

Thank you,

Masami Hiramatsu (Google) (6):
  tracing: Clear RECORDED_CMD and RECORDED_TGID flags on register
    failure
  tracing: Publish trace_buffered_event with release barrier
  tracing: Roll back soft-mode refs on register failure
  tracing/trigger: Roll back trigger-mode refs on register failure
  tracing/hist: Do not call event_trigger_unregister() on
    hist_trigger_enable() failure
  tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in
    enable_eprobe()

 kernel/trace/trace.c                | 20 +++++++++++------
 kernel/trace/trace.h                |  4 ++--
 kernel/trace/trace_eprobe.c         | 33 +++++++++++++++++++----------
 kernel/trace/trace_events.c         | 26 ++++++++++++++++-------
 kernel/trace/trace_events_hist.c    | 20 +++++++++--------
 kernel/trace/trace_events_trigger.c |  4 ++++
 6 files changed, 70 insertions(+), 37 deletions(-)


base-commit: f19be31878d4ad53a0ff709056a697109aec4bce
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

