Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067575;
	b=EGp5Z5g1E0In9t0NYz48x+Wo7x8wqvc4A7xpWstvsEyeZTGT8lU4eNBGOI5kOA/lHZ8a
	 Fjhb5OC5xDxZddlyplDi5gLJlmSqs0e1tobAngPPKC8CbnmHsd3GouUrFArkRgmG/SiU5
	 I82PwWk2Z0zbSjnkHrqOUfFyvrEkAAX9FwyMJw9K4xi/d9F93QTcwX/Xd96E/DNyVNPEN
	 e1qmS8NwF0gwxG4my5rWfyPIeiWCcho2x+zng7akOK9sPR10OC6vA6a6T1y+rWZGUnxZE
	 Tl+dxUmeAsOKe3o1a37EqXprBU1I9igueEYX5EpI+/rKkUghT8Wo0ck9XLKl0+TzogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067575;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lI2CqAZCKY2hss33fTGlr+0P/Zku/xUwctb03LMZ0Gw=;
	b=j6Ii5u85POUB6ibyefkaKLY59URHFD+QIkRhWbmJIQzEbV6xEfm8lylqNVs7XmB1FmGS
	 Scy3VskqS9klM+m6c47voQrZ8PsF7+uPj/Kboek101dt0JTdPPvGMQmZlwECZZ7gktOya
	 a7UfvKxy3c+Co2BrxBAXLlSQYGHZRHqj2JWsDo9zcIcIE+w7KAKdYZXNAqwpSaX5JoiFR
	 XZQS93qCvaxzDQSLqmNsa4BsBMzgR8BweZGUsCUCvuShP2RF2rtfgWNjb13iPgpj+wALG
	 oHYhz9OsD7JIk5co5hL3gs9kIrE/gIRnI+snWQXsuvmmr7U/NKo1PJfPfXMdSsyB2/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=S4pRQ4uj;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EWbrQ5pJ;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BA5606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=S4pRQ4uj;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EWbrQ5pJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067572;
	bh=uMFLtwa+oR69/nnbML1tqF2a/psxGX8J1fyc7QimsVY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=S4pRQ4ujF7+iUH7rWSMOdRR7l46mM8pg9+OzXqskKL/k9yepOomxqxiEqoi+G3uIn
	 /bnBGfB/ah1JyfabMPfb52OZWmzwRas+t/W9J0Fr2X/ZKAAqwlYLxlNWZZY1UcIlUI
	 jKVd2UztpDxijsg2YhE8HPHqXhaYAOIEmtbB8/4DmnSJVSguXMhfR10zuDmXb7yWbp
	 gxyJAcH1P3JrtywQcybr79ZgRb4FeTMptv6cD0PFovMyp5t0aJfbKw/9vOeg0L3pp5
	 sOb72FEaZKthXyAayTS/eLdhEwe5CE5+EBcsTvx/vDCx5pVO3yMabUec9R2ugY9NWg
	 oDVXsspNcj1CA==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id k5N75dqvRN6iv+vAi5y+pg
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067572; bh=uMFLtwa+oR69/nnbML1tqF2a/psxGX8J1fyc7QimsVY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=EWbrQ5pJqDlf+V2TOc2fMkgG1wR7i3cxuw/F2KlUXkVqjya7fiUiufMjmwN61ssCE
	 b2ffXFZWhPvwFFEy+XyUUPWPffysFsmYKjnusTgw1vWZIBz1dX6N/ZfPvjdlsMt1ZH
	 MoPCwpHSQBjDtKuL7y9g6lFcLc6RJdTWIJB7HWfm93u4JiJyMhkFNXF9qSUjD8b27f
	 78EBAHiRhW7T86tdC5nRU+XJBcHikSZQuUSbsRAxl21SAb6pITALHGlWpP257IjGv9
	 +V2P8YL/6KkZ/aXOfSLT/h3EMLe92k3bYtCFr/lNy8sbSMEF5mEH8tCoKhd+BTTJ0N
	 39ZYIZwcpN9Ng==
X-Session-ID: 4jV6oCSwQ-iuPvUOEcTa7Q
X-Works-Send-Opt: wlnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA0YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sZYqKAblFqJZ+HmZFqu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id 4jV6oCSwQ-iuPvUOEcTa7Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:12 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Fengguang Wu <fengguang.wu@intel.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] tracing: Compare named histogram expressions recursively
Date: Sat, 12 Dec 2026 18:26:09 +0900
Message-ID: <cover.1797036808.git.kyuwon.cho@skku.edu>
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

A named histogram trigger shares the histogram data of an earlier
trigger with the same name when hist_trigger_match() finds their keys
and values compatible. That check compares only part of each top-level
hist_field, so triggers with different expressions can share the data.
The second trigger then evaluates the first trigger's fields on the
records of its own event, which can read beyond the end of those
records.

As requested, v4 is split into two patches so that the move can be
reviewed on its own:

Patch 1 adds the missing property checks in place in
hist_trigger_match(): function, bucket size, operator, constant, type,
name (except for folded constants), and the system and event of
variable references. It is a pure addition and does not depend on
patch 2, so it can be backported on its own.

Patch 2 moves the per-field checks, unchanged, into a new helper,
compatible_hist_field(), and has the helper compare the operands of
expression fields recursively with the depth limit from v4. This covers
expressions with the same text whose operands differ, for example in
the size of an event field they read.

Both patches carry the Fixes tag of the commit that introduced
expression fields. Patch 2 applies on top of patch 1.

Changes in v5:
- Split the patch in two, as requested by Steven Rostedt: patch 1 adds
  the new conditionals in place, patch 2 moves the checks into
  compatible_hist_field() without changing them and adds the recursion.
- Capitalize the subject after the subsystem prefix.
- Rebase onto the current trace/for-next tip.

Changes in v4:
- Add the explicit recursion-depth limit requested by Steven Rostedt.
  The limit covers three parsed subexpressions plus one modifier or
  alias wrapper.
- Rebase onto the current trace/for-next tip.

Changes in v3:
- Ignore the presentation-only field name when comparing constant fields,
  as identified by the Sashiko review. A folded constant is printed as a
  literal and reparsed without a name.
- Rebase onto trace/for-next.

Changes in v2:
- Correct the Fixes trailer to 100719dcef44, which introduced recursive
  expression operands, as identified by Sashiko.

v4: https://lore.kernel.org/all/179654229702.483753.11725242665592417659@skku.edu/
v3: https://lore.kernel.org/all/179633347054.69950.8886355849048927258@skku.edu/
v2: https://lore.kernel.org/all/179632407670.3855722.5777623149223641405@skku.edu/
v1: https://lore.kernel.org/all/179620737571.2194197.15463715908322121429@skku.edu/
v4 review: https://lore.kernel.org/all/20261211171504.3b8aa53f@gandalf.local.home/
v3 review: https://lore.kernel.org/all/20261204104049.1216a2b7@gandalf.local.home/
v3 review reply: https://lore.kernel.org/all/179643157816.1720715.5946320154470436468@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

Kyuwon Cho (2):
  tracing: Compare more hist field properties for named histograms
  tracing: Compare named histogram expressions recursively

 kernel/trace/trace_events_hist.c | 90 +++++++++++++++++++++++++-------
 1 file changed, 72 insertions(+), 18 deletions(-)

-- 
2.43.0

