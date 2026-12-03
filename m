Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291931;
	b=ZeaVY6MdPeOJW+wHPLYn8lI2SUl6fs+7NnsibWI9lCgBMLsoa9MYnKmaeM6YcGNX5GJQ
	 XQYpimHgHdwnZKy0uUQhqzPOQZA2mStyank2mS+5ViURoaen/qcOTa2YB3ARslrr+q0RW
	 lnqUqZE68GS9BOrR2qnKunx6RKIpNdjWMcKnR/iGX/1LAaki7ScE4T917cbDEE9kyw0w1
	 41zMXzcb8erBGr7G/recg232EeYuW9DUnCkHkgj1R8Y1z06ijqNDRtXW3Q5uB8xcVtuhP
	 ep6e1QPzzStxjgJmuTapz7afu4vNjyVJTcdst+bOjV/qpnWPVkUhKEATvLz7aifaf+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6nKQmF191TxxjrkQ9hlH//0r5tRGiAGRLo3S4mji2SE=;
	b=RJscEdNZNlxnQt1/HZW1TRz0UrEnMJg7l26aMMEwjDjhp12xAaxp0Vpxaqfp0sglq+G6
	 PHbXsba8AdZsgbYhcsW195P9aW+KghKylkJWclHn5W77BT0JEawAT1EDN0LzdnmLEUAcF
	 w94pMsDJnbeyAC+Z6VsFIZR/ew4vlL1uGRouj5Bl6SuYeMJ+QgfNStguMDMYsyVyu5t+e
	 HBGRA+G0jJU+/4srFrRjS93P1qYBhR8qZ/b3QWShR0Y3iH/BzJ/OZ1xHNt5kvCuL2PD2H
	 QXL3NkErARggwaP3tI8DwoGqCT70wvQNaYNKOA7+NQpC1Ey//kgO0zIvZT9X58YtbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WKK/5CQx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5ED606A322;
	Thu,  3 Dec 2026 09:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKK/5CQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F361F00893;
	Thu,  3 Dec 2026 09:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291930;
	bh=6nKQmF191TxxjrkQ9hlH//0r5tRGiAGRLo3S4mji2SE=;
	h=From:To:Cc:Subject:Date;
	b=WKK/5CQxoZim9zWI9ymIhCiPFcR/mCQ7trcaBysbK/DqUVOlAiR9vHZqDAfUapIxl
	 NOzvPLpOrUZ97z2zd+42yNK7i7i+x3m5s/2YNOjXscU0fA5GnLxzmGJTHm3kJiUWuC
	 qedQRBJasv9hkp/ubfPLLdisVv6RYXYs49Q7rnTR2DcKnndn9nt44PEO9F+ZrTJPfP
	 BppFQL8Mv4WgPnwG/MLtEEltBPSc/wZP6au+s5LYnYMfRlqeJ0FJsXNX4Ocd4eL5ve
	 UUWUNGsIofDOBOObKhoorq0Vtm/TXWH8MfCyqiQvvH4jrCiyIR6nck7g+cfqcGNi0v
	 d9DVjTmZVouzw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH 0/2] uprobes: Fix UPROBE_COPY_INSN ordering and breakpoint removal
Date: Thu,  3 Dec 2026 18:58:45 +0900
Message-ID:  <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
User-Agent: StGit/0.19
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hi,

This series fixes two bugs around UPROBE_COPY_INSN handling in
kernel/events/uprobes.c (both reported by Sashiko):

1. prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN,
   with smp_wmb() before set_bit(UPROBE_COPY_INSN, &uprobe->flags), but
   the lockless fast path returns 0 without a paired smp_rmb(). On
   weakly-ordered architectures, a concurrent caller can observe
   UPROBE_COPY_INSN set while reading stale uprobe->arch fields (such as
   auprobe->bpinsn in ARM's set_swbp()). Patch 1 adds the missing
   smp_rmb().

2. remove_breakpoint() unconditionally calls set_orig_insn(&uprobe->arch,
   ...) without checking UPROBE_COPY_INSN. If prepare_uprobe() previously
   failed or never ran, uprobe->arch.insn remains zero-initialized or
   unvalidated, and error cleanup or unregistration can overwrite an
   existing third-party software breakpoint (such as GDB) with zeroes.
   Patch 2 returns early if UPROBE_COPY_INSN is not set, paired with
   smp_rmb() before reading uprobe->arch.

Both patches are based on v7.4-rc5.

Thank you,

Masami Hiramatsu (Google) (2):
  uprobes: Add missing read memory barrier in prepare_uprobe()
  uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set

 kernel/events/uprobes.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
