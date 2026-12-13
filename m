Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163432;
	b=URX8tKEucJ1MDtpYy4cOaS8KikC3Nl4LDku5KghDVtaJmuhloGRaNmn94bNr0MHVGdGI
	 mI9ZAA1HcX6faRHsvwxfEsxDYUHe2BJZHmNDUC83me98AvoCrc8CFmQU0c+yFj7m/UKzO
	 ddwISs2rzVUl9oGrB8st6Aau04qo1XZ9JiZFshN4N1MKY2cy23IXQgVhnOl5PEmIOVKUa
	 CmZoZxCD8FmJ5OLBIe7TnwsSC732adXkM57M//G7wFjRopdWWwYvFExkwVd8i24xB06Jh
	 GS+Mv2AmiOQxSAJU91d/Rib/xFxWBXJLgnTyQsPtLRkApOynC4SBgST+VTZJdFD4tOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163432;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qU0FsV+4r9P+mVGzwwRxGxxI3LdBgKSedPxoTm9pPJE=;
	b=oU6Y/RGgY5Fslnk7LfBj4q0gNUAoVcuWzr+W0zOWHbAYg9W1U2fTKc4TjhVebMeP8NGH
	 VGA4xOpaKNjgm+QQLjF1z7bEAV58zS/ziO4vdKlmeCZ2WGy+hU66I+V0xHam+P+Y+Y+1o
	 b7sDRQRNH3EQ+D/Pjk2ocl4uhWH+XvYU+pvgAt+u3gBdOD/Iaf8eklB0E+wgsIu2AfxvB
	 D2gdp8nRH82iBODc5juK6I5hvsDzK8wWEI2Ny0ClvN31V6I01OKMcruu/7dXeyVSMeDNl
	 TM8khOsjMoC8ClcwjDOn+UoQspl8T98ci70iUhKV1GPuH+41FgxQck0gAV3B129Boyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ciUdWpxa;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FTS+rWHN;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF00606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ciUdWpxa;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=FTS+rWHN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797163423;
	bh=92+Q6rK+JvYAs2eByWPcWeZhz+Kd7a+5skPiGCjMcZU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ciUdWpxaFq6CItxSfAn/uwdyz0IoJc7HSCDqEGqQ17CpNzaPbROI1E5/8JkeS/k56
	 e0qiGtCSkbgStzRjZgWxY5IybQphTVn7Bu1RFGq7r6E6Tr9rKyx5Va1+ZFgzzZqSNQ
	 /T58cDeF2W7IYpyJe1IH94f4Rqlrx9cQ0TFHYexMZ4Rq7TrwLS1lcLVNafUZthAMwW
	 BoC25VlrLTnZrvJ4KlkZLgAO+xP3tES2Vxlx6vYxaeRoY4Y1BDT7EAeD/H8OgEu7+E
	 jzHUpTipZQGFwNKKAOmI9Or9P+/GWz+57FrPe5KQA+d4WeyCnY12e6FTjqFn68hzk9
	 V1S7Z7pzY8MTg==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id MwQOqi0zTbOuzvf3kqXMkw
  for <linux-trace-kernel@vger.kernel.org>;
  Sun, 13 Dec 2026 12:03:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797163423; bh=92+Q6rK+JvYAs2eByWPcWeZhz+Kd7a+5skPiGCjMcZU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=FTS+rWHNAMiNvBGes85+FnI26VX42iyVM+LF+2i4FNeUNaeKB3cGooSSIjG+DaHK7
	 Wh3pamkW2Vujl7PjUA7cldpo6tsEEawBz96gGm4ozv+rMCDfPJSJQ4rHoti8hHySXR
	 BsbqsmXPfFlu6PqcYF6PybqAPVJPtbDHWTd43vLG/rCPc6vmC9BMvM51rOYMyzVsvQ
	 BurhXU3CQW/MUlk/F82W0gGAFOzQolYXzVXeOeUmLTiVMz9oma/GyYVVNfmJiY59Zf
	 EqtjoM6JlTmFndoPq1ZTqlNj3/zs0j9+OCCBdxQ/AWvagZ2DjDQ/FAwFOQWP2HPOZk
	 igKSKuKwpb3Kw==
X-Session-ID: PSuyTEWJStiezIlDItbBdw
X-Works-Send-Opt: wlnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA0YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YmbqKxblFqJZ+HmZKogw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id PSuyTEWJStiezIlDItbBdw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 13 Dec 2026 12:03:42 -0000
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
Subject: [PATCH v6 0/2] tracing: Compare named histogram expressions recursively
Date: Sun, 13 Dec 2026 21:03:39 +0900
Message-ID: <cover.1797148495.git.kyuwon.cho@skku.edu>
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

Patch 1 adds the missing property checks in place in
hist_trigger_match(): function, bucket size, operator, constant (for
constant fields only), type, name (except for folded constants), and
the system and event of variable references. It is a pure addition and
does not depend on patch 2, so it can be backported on its own.

Patch 2 moves the per-field checks, unchanged, into a new helper,
compatible_hist_field(), and has the helper compare the operands of
expression fields recursively with the depth limit from v4. This covers
expressions with the same text whose operands differ, for example in
the size of an event field they read.

Both patches carry the Fixes tag of the commit that introduced
expression fields. Patch 2 applies on top of patch 1.

Changes in v6:
- Compare the constant member only for constant fields, as identified
  by the Sashiko review. A variable reference used as a constant
  divisor caches the divisor there, and the reference is shared with
  the other uses of the same variable in the trigger. The printed
  trigger shows the folded division as a literal, so the reference
  parsed from it has no cached divisor, and removing the trigger with
  "!" and its printed text failed with v5. Patch 2 moves the updated
  check unchanged.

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

v5: https://lore.kernel.org/all/cover.1797036808.git.kyuwon.cho@skku.edu/
v4: https://lore.kernel.org/all/179654229702.483753.11725242665592417659@skku.edu/
v3: https://lore.kernel.org/all/179633347054.69950.8886355849048927258@skku.edu/
v2: https://lore.kernel.org/all/179632407670.3855722.5777623149223641405@skku.edu/
v1: https://lore.kernel.org/all/179620737571.2194197.15463715908322121429@skku.edu/
v5 review: https://lore.kernel.org/all/sashiko-outbox-265307@kernel.org/
v4 review: https://lore.kernel.org/all/20261211171504.3b8aa53f@gandalf.local.home/
v3 review: https://lore.kernel.org/all/20261204104049.1216a2b7@gandalf.local.home/
v3 review reply: https://lore.kernel.org/all/179643157816.1720715.5946320154470436468@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

Kyuwon Cho (2):
  tracing: Compare more hist field properties for named histograms
  tracing: Compare named histogram expressions recursively

 kernel/trace/trace_events_hist.c | 91 +++++++++++++++++++++++++-------
 1 file changed, 73 insertions(+), 18 deletions(-)

-- 
2.43.0

