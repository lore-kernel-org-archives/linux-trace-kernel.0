Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067587;
	b=JavV84xYz6Ng9cmW/fFx9V0rQZWApd0tH3WXeoP++pL+HZegRw+bjkMb8KmCm/FDrU+2
	 P0HZ8UhINhONUUww3p42AJnMb0S4le25I3nvrnerUJQw1DnpGVhSUlqd1Mmm7qKcJq+s7
	 9LbttUGyg3/y4WswxMFg6WgD0zvVT9pM0OyurKwTwUDNmsbJgUzMFt1c2ikxql1QsQw7t
	 6I0AYzYoH1NiuxH0lI0et/slxrlijHhnn1YTOhPMv+MPN1PPvNEad6lmuYLhG5X+GsK6X
	 NzKDw9s7DH2Qi6mi93oS6tze21lI5lfC4/A4f48nl/FZtfoE8krl3KzCwHPrJTl7gLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067587;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QgGyz+9u1G2pwjw9qJ3TuYYElrIbYFYGwq01E/F+pik=;
	b=uSqA/GfDsb4rOLpemKjD/W6fvzkrc/cUeLWtq9oKrk0dE1bPcUQxNr8U/mpkUfI0ADJm
	 fiRdfM9y4o4RGEtbaWMjjkjemAzxQKku2WsyZvY/3ETpEZm8maa9tp3MybaYVGOIOmd4/
	 QgPHTO1lbzWiVqveNintbwpnD49dYy63it8lnJs+7wDaptm/o63LXya1rHjAdeoRR9GPu
	 nt925AZnZTbqJLTKLQOW692zSvY+h4Iz6D89Qxh1ChAlK9UjyEtF8cy1X8l24i/5qcM5C
	 K4iS6bKCf2DZzByHWzleDsyaByuYZfSr1AFAUo1oYFtvSxcQt0qDE6toDhmwfZWUdaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eCmkBywB;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=h4TYugO2;
	arc=none smtp.remote-ip=125.209.209.76
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEABA606A686
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEABA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eCmkBywB;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=h4TYugO2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067585;
	bh=+yAk93tnp0rV5+uSP91jxdLRmJ4imxq2lTxWEuSD/tk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=eCmkBywBMNSUTFKmHtfl/InJjIsVeJaDVKztYg0jFx8aPLc4OT6D2lYvtiP0U7/9h
	 84rWO3hC7yW4hREbw+kGjVAlZanRP8IpOFjNEyewXeBGmTWNk4BAlAcP+lbTQtCQhV
	 t7gWoN17fgdiC0FaWl3gTEbjMW8s2glRrzyAGO1kZFgzirtygHa5Quqv1cey0CLZ5r
	 Gjv+kLv+3OqTUzRTsLrxtlm4800qAj1EJQZYKljZzIM5Ayz73PwLwL4BCIc7WPt0JT
	 Q5TNHo5n3TRGqZRUsuDIfEfznMv6P3jDhi3iaGqC5Rwfq1svRAuw6/ZP5TCTf2ds8N
	 NS4uVCKacUBSA==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id knhSoj6rTFumH0wLQhe0gQ
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067585; bh=+yAk93tnp0rV5+uSP91jxdLRmJ4imxq2lTxWEuSD/tk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=h4TYugO2f+OAjvlMrxCYSTU8PexTx3mUCP/5jh7CMlp3OOWYpWfDtoDnHgEJaYf13
	 sST5vm+7qisNsKCYxLcvAMAv9V9aKtINXffi1VI/1jyodvD/0sUj0NEAiLz6yydzhx
	 6ZSPQsR84ZixWlrqjRInpIxqUU8G2PoEcf0X3QtxAewnjK4i7qOKkymirbdFDSMonC
	 +TVHOC9c/JNt7m2I23TOulF2S7ABqecB789cOsAUIhrOBP1eEz1LaGia5NLCP4sxxF
	 1sozn32mgLFCgsa+D6s6ZC9onk7Ig7k6iQq9gIqAnhANlaERtBljMjELqzrP4Cv17p
	 /8v0zzyV6w4yA==
X-Session-ID: 5SnrvQXVT5yvQVm-u0B4zA
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: sqnqKAblFqJZ+HmdaAu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 5SnrvQXVT5yvQVm-u0B4zA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:24 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Li Zefan <lizf@cn.fujitsu.com>,
	Joel Fernandes <joelaf@google.com>,
	"Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v4 4/5] tracing: Clear the recorded flags when an event fails to register
Date: Sat, 12 Dec 2026 18:26:20 +0900
Message-ID: <83e03d887ee04e7e191a42c114f063d91525ffba.1797036808.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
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

When __ftrace_event_enable_disable() cannot register an event, it stops
the cmdline and tgid recording that it started for the event, but it
leaves EVENT_FILE_FL_RECORDED_CMD and EVENT_FILE_FL_RECORDED_TGID set
on the event file.

If record-cmd or record-tgid is turned off before the event is later
enabled, the stale flag survives that enable, and disabling the event
then stops recording that the event never started. That drops a
reference that belongs to another event.

Clear each flag together with its stop call.

Fixes: e870e9a1240b ("tracing: Allow to disable cmdline recording")
Fixes: d914ba37d714 ("tracing: Add support for recording tgid of tasks")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index f0ea49de41f5..564e1e8ab562 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -912,10 +912,16 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 
 			ret = call->class->reg(call, TRACE_REG_REGISTER, file);
 			if (ret) {
-				if (cmd)
+				if (cmd) {
 					tracing_stop_cmdline_record();
-				if (tgid)
+					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT,
+						  &file->flags);
+				}
+				if (tgid) {
 					tracing_stop_tgid_record();
+					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT,
+						  &file->flags);
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
-- 
2.43.0

