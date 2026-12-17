Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472850;
	b=IApeixrSug4agD3VgWJLqHtE9Nw4h1/I57D+GmVyQ8PjV8MOR1su4+Dd2O3fkICL2QL4
	 q6h2R2rSdpXp8rUO79olpM1ejSgGrVAF4z8yFibVj4XdrIyZRdIXGudrTv9fLZ0NOEdIT
	 ySSvmGq82t4XBD39fKvGNO6UsjxVhh9cFSrBkZpt1ic2GIOhVjlAFIpQUWlp05uumF50L
	 cOon+4GmLEsVoiZ2w4gllEdoh2uC/0uEPSeZA4Hi2Bn1doZOdoVInnLSbAnWfuZrURWJH
	 8hWk/fmn9fGEbmsEjgTd5HolPq/5/mXRhXGJNoYb9p4yEoNYP7mkc011jdZeq5PFwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aZALwa8l32yjNxX84PGP0mYjbzJMdovlmVq9OlqOfoI=;
	b=0cXiQOjRsenyyEbuKOpeJFp9GKkshE2EoSFvwfqV7vWeHKs1ixmBiFfUM8qtp0rMSehY
	 Jkf/XLPLNjTqhL4qpSCCAiU9zHFGqn6pTS3EyCa7AwPsdGB0/ngSq/jy+Y2tiynbtuE/z
	 C2ngq7cGLRMVtie6Orizblwlo0OQCpj967oD85WsdtXrXfeSlISdD/mwnSYPw1T4LU+i1
	 Me22oHdPti3Z0THUB0Bq3mY8qhC4j2c6iUlBEqk/kvuV5g2+f+F+SqwmnBR+eMm7nh5MR
	 sGIeDGq0HgOjy0Iv3WwKrjOWHfm9O1nBIpbfsU36JzRj+dAsm5sNTfElOHLq/SjLucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zt/4MSCa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A02606A31D;
	Thu, 17 Dec 2026 02:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zt/4MSCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1511E1F00936;
	Thu, 17 Dec 2026 02:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472849;
	bh=aZALwa8l32yjNxX84PGP0mYjbzJMdovlmVq9OlqOfoI=;
	h=From:To:Cc:Subject:Date;
	b=Zt/4MSCamE271otMmkelS/2+sddcUlNME/8wsbtNBm0p3ZNw40HO45DTGEL/aavxv
	 M3ukeP8znzj7eJ5styh7zyu+rJfEuYceY4WiftHlvWH3nQzFpDBxY2wVskH9e67Opl
	 fESPT9q5DvEIvfkTAklvE3fkK7wrW3BbpTzsqb1QOzPwbpiY9yYesuyC2cfnxBhB8Z
	 QGS9vKj1a8nx1mVbh6eX8ozFkhpGehMOq5ZeMqS4D1lKckcGRDA93WPHoK8/byrqnV
	 FoSukzOQVkh7atKiCULXU+oU5E4Nq2DwB6unTUCFmupNXocIWkAkKruD1mvbiivedh
	 w6py0frvqmF/A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/6] tracing: Roll back event flags and soft/trigger-mode refs on register failure
Date: Thu, 17 Dec 2026 11:00:45 +0900
Message-ID: <20261217011654.75655-1-mhiramat@kernel.org>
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
 https://lore.kernel.org/all/20261216144524.46878-1-mhiramat@kernel.org/

Changes in v5:
- [2/6] Keep this_cpu_read(trace_buffered_event) on the comparison-only
  commit, discard, and timestamp paths, and use raw_cpu_ptr() in
  trace_event_buffer_lock_reserve().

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

 kernel/trace/trace.c                | 18 ++++++++++------
 kernel/trace/trace_eprobe.c         | 33 +++++++++++++++++++----------
 kernel/trace/trace_events.c         | 26 ++++++++++++++++-------
 kernel/trace/trace_events_hist.c    | 20 +++++++++--------
 kernel/trace/trace_events_trigger.c |  4 ++++
 5 files changed, 67 insertions(+), 34 deletions(-)


base-commit: f19be31878d4ad53a0ff709056a697109aec4bce
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

