Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364108;
	b=b5LGzN3UW/M8JG5A7r9NHimnFHGaClCU+cfcbBMwNpEizX0Rvl+V70c+8T5Vl63y1r4Q
	 r8AJVAu4dxGhK7D/c7432egQPlpHeoOOq5ggqFITQglSI3aw6jo9npicwG/qFiCzqVyia
	 1e7Lxaw0CwA1SBm4wsGaPCGRLJ0/MPiRRWYcMm5aJZGtxXdG921qhYCZv6ko6WuK9bwhn
	 hMou7W4uh1sFWriGLR/gvJqsJl4Rn3GY+m6OEPOCjR5l3Qqdem6LSG+CPKCMpreupoaFq
	 gWEkCUAi1vAMdLJJFK/STLoC3psLroXCiDoM9YDVZzj76O74SNu+FjrkM6bp+8cBbSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m+5dWYoFGTBLN2TkXq44/5F0iSgcSJqHEC8Ikqn6URw=;
	b=gAqt+inazgCip/AzlvYWPdWLqKAwUvdjHbkZvmgsjopUw6dxHrr/bplN6UhXV+7Edw+Q
	 F99PIWCTxwzi4BgJCYGYlf7x+vPVxP5g3/qN/AQmlbeheBkAc6Uuf0KgR+jAZD4mHrVB4
	 2LqXNe44dKwBmH9h8ajKuM65yUwvXiDq5hLFAaUeJ9bq1KOnqke6iPJ2cevYmqFiqgrGX
	 OjMR6oFwlcvgX3CBn1O6qgawnDXn8OXTUVNsQdA6ocvGMkqZYhDo9/iefnT6LPslqrIpt
	 qojxdEU9bPraypRRfRHgvffeZC2HEeKSmqBLskpKzXOXKlmqiQysUO1U3zRuhvARu9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EISclFWk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3668C606A322;
	Fri,  4 Dec 2026 06:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EISclFWk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10481F000CE;
	Fri,  4 Dec 2026 06:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364107;
	bh=m+5dWYoFGTBLN2TkXq44/5F0iSgcSJqHEC8Ikqn6URw=;
	h=From:To:Cc:Subject:Date;
	b=EISclFWkp65ywsDcpsTV4l16vjw0wS4UQ8ztx8MDdimU2tdY5aiyHAWBe2znmx7Q+
	 1lBiWP9YB7pAqhl6no+1r4lZNcjxZIOjrwZ3luaXc5t0WgA44NGX3WsG2US3gZ4eN2
	 pjH5Bl+M7KpitRg+wHI+DyNr667HcYsOJ8z3QAD6vCpAnFW4RYdnX2Gx8zTFx0kWy0
	 JO7jbys+0J+aIn7r0T9eEnf8rhrlmVBlDeinGXzZAbMKSJ5qxVHm/fR10tJJT4bZVC
	 BDIB0Zji3tXgZUFdeUR6Ll85nTm90vinWe1R7yvDNbnws6WVQjV5NQaaTZvcfAUI02
	 d3y3uI/kDBBkg==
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
Subject: [PATCH v2 0/2] uprobes: Fix UPROBE_COPY_INSN ordering and breakpoint removal
Date: Fri,  4 Dec 2026 15:01:41 +0900
Message-ID:  <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

This is v2 of the series fixing two bugs around UPROBE_COPY_INSN handling
in kernel/events/uprobes.c (both reported by Sashiko).

The previous version is here:
 https://lore.kernel.org/all/179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com/

Changes in v2:
 - [1/2] Switch from test_bit() + smp_rmb() / smp_wmb() to
   test_bit_acquire() paired with smp_mb__before_atomic() + set_bit()
   in prepare_uprobe() and handle_swbp(), as suggested by Oleg.
 - [2/2] Keep mm_flags_set(MMF_RECALC_UPROBES, mm) before checking
   UPROBE_COPY_INSN so filtered-out uprobes do not leave MMF_HAS_UPROBES
   stuck on mm (reported by Sashiko AI review), and use
   test_bit_acquire() as suggested by Oleg.

1. prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN,
   with a memory barrier before set_bit(UPROBE_COPY_INSN, &uprobe->flags),
   but the lockless fast path returns 0 without a paired acquire barrier.
   On weakly-ordered architectures, a concurrent caller can observe
   UPROBE_COPY_INSN set while reading stale uprobe->arch fields (such as
   auprobe->bpinsn in ARM's set_swbp()). Patch 1 uses test_bit_acquire()
   paired with smp_mb__before_atomic() + set_bit() in prepare_uprobe()
   and converts handle_swbp() for consistency.

2. remove_breakpoint() unconditionally calls set_orig_insn(&uprobe->arch,
   ...) without checking UPROBE_COPY_INSN. If prepare_uprobe() previously
   failed or never ran, uprobe->arch.insn remains zero-initialized or
   unvalidated, and error cleanup, unregistration, or
   uprobe_apply(..., false) can overwrite an existing third-party
   software breakpoint (such as GDB) with zeroes. Patch 2 sets
   MMF_RECALC_UPROBES first and then returns early if
   test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) is false.

Both patches are based on v7.4-rc5.

Thank you,

Masami Hiramatsu (Google) (2):
  uprobes: Add missing read memory barrier in prepare_uprobe()
  uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set

 kernel/events/uprobes.c | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
