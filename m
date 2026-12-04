Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364126;
	b=CGYQSyqgCcVbxqAiHWoMUfjTErTRa7PFJULzShhXMm1QWAZFbeH2vqP+RtIyawl8A4wy
	 E7FvM7wWe/pjNUBQT+O8ouzOFi0MJl9lCc3b5HMexcFvC2tnoSHBlJ1MX2c6r/dtZNGwp
	 mA6qVKMG18lSpmFRSBCjijbpwWnY5yClzGO0e6gVeydnawdfAJ5d4ASrdHLCxFbt2dR5V
	 y5ZCTZa2eqhN0fIJhoat+UV580dbxwOBpe0X4UyCuEMxXWVUxvVJ7ENW8Qj0DKq1CVriQ
	 WQ9sV1CNiCZYIqO7PWUY5o60fae+iOh5B7B0Lr6SSPgq8iktMoz4Ljt+iegy0YFreRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/8TYeGWpwPvUS3LOLJNJLOGpnvPEVcjkt87eYjLSeOQ=;
	b=XnYJtMNtofIJfSBW7xNLOmZhdf8Dk1KMSbcw0tDpnFMf0PHfoQRvdnWXlQKTpuiLCnh8
	 C3ru2IdQUXWt04VgU9+UQWijQ636UPV1w9Rfmbxn3N7/jmMgy8flPSGiMToIwB5sLDV4q
	 7m0K7MuK8EbrTvyWTNQBERIX98DztTKNaiP2jNjm8gAQ3MruJuxEjXXiFHdT1jDHZa10+
	 SfEYib5FJ6KGYdMhjFWKPtxrLMacZ2ck3VQaJ41+xOBDNEJLlUgjOQgAqS/kHVhIKFbKa
	 4VMIhqyz68ppxhOAIDdVoun+PgDTpVZKvgh4WDOH7irdYlcpiJ6C2qqNm3PqIVj9qJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiY7MOpJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CB6606A322;
	Fri,  4 Dec 2026 06:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiY7MOpJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E021F00897;
	Fri,  4 Dec 2026 06:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364125;
	bh=/8TYeGWpwPvUS3LOLJNJLOGpnvPEVcjkt87eYjLSeOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XiY7MOpJjvDx3MqcXy69d2XvwAVaoKXnM6/uqH8SUfJvuGAG77DAZLkaYjLuz/y4M
	 4p94do7roZjOZkZUhSGBm0lzJ7XkuxF9YsBVRrcpPkchZ7Kb7XwCSdcgbQBMFGyZ5w
	 b/aV1Z4EQl8IjFBztJaarzsDjihbTz1wTx77cOQD9/DhLqNBAPaId/stp12puhB6+l
	 kqQ6bgOdPdOKMz/9cs2HgUQpZp5mZKNUQ0dcqm+pEV8oPQNg3fLeqnklshD1P7pscU
	 2esgaThLNWpIaP+Slb51wjmZfW14ytu8b3YUugicdlQ5OLqk7qW0A+BKumCh8KuNLU
	 OE+qmladkxvuw==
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
Subject: [PATCH v2 2/2] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
Date: Fri,  4 Dec 2026 15:02:02 +0900
Message-ID:  <179636412203.1272823.12091423498924657399.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To:  <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>
References:  <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

install_breakpoint() only inserts a breakpoint via set_swbp() after
prepare_uprobe() populates uprobe->arch and sets UPROBE_COPY_INSN in
uprobe->flags.

If prepare_uprobe() fails (for example in copy_insn() or
arch_uprobe_analyze_insn()) or was never called (for example when no
matching VMA was present at registration time or consumers were filtered
out), UPROBE_COPY_INSN stays unset and uprobe->arch.insn remains
zero-initialized or unvalidated. During uprobe_register() error cleanup,
unregistration, or uprobe_apply(..., false), register_for_each_vma()
still calls remove_breakpoint() for any mm with MMF_HAS_UPROBES set
(such as when other uprobes are active in the same process).

Because remove_breakpoint() calls set_orig_insn() without checking
UPROBE_COPY_INSN, if a third-party software breakpoint (such as GDB) is
present in an anonymous COW page at that address, verify_opcode() allows
the write and overwrites the process text with zeroes from
uprobe->arch.insn (and decrements ref_ctr if configured).

Check UPROBE_COPY_INSN with test_bit_acquire() in remove_breakpoint()
and return 0 early if it is not set, so stores to uprobe->arch from
prepare_uprobe() are visible before set_orig_insn() reads them. Keep
mm_flags_set(MMF_RECALC_UPROBES, mm) before the early return because a
filtered-out uprobe in uprobes_tree can keep MMF_HAS_UPROBES set across
an earlier mmf_recalc_uprobes(), and still needs to trigger
recalculation when unregistered. Keep the check in remove_breakpoint()
under mmap_write_lock(mm) so it serializes against concurrent
uprobe_mmap() and covers uprobe_apply(..., false).

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fd7eba34-a37f-4278-b0b4-f3d7e399dfbe
Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
---
Changes in v2:
 - Keep mm_flags_set(MMF_RECALC_UPROBES, mm) before checking
   UPROBE_COPY_INSN so filtered-out uprobes do not leave
   MMF_HAS_UPROBES stuck on mm (reported by Sashiko AI review).
 - Switch from test_bit() + smp_rmb() to test_bit_acquire(), as
   suggested by Oleg.
---
 kernel/events/uprobes.c |   12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 2c04fa96fcd0..afbd21a8bc39 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1127,7 +1127,7 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 
 	/*
 	 * Pairs with test_bit_acquire(UPROBE_COPY_INSN, ...) in
-	 * prepare_uprobe() and handle_swbp().
+	 * prepare_uprobe(), remove_breakpoint(), and handle_swbp().
 	 */
 	smp_mb__before_atomic();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
@@ -1193,6 +1193,16 @@ static int remove_breakpoint(struct uprobe *uprobe, struct vm_area_struct *vma,
 	struct mm_struct *mm = vma->vm_mm;
 
 	mm_flags_set(MMF_RECALC_UPROBES, mm);
+
+	/*
+	 * No breakpoint was ever installed if prepare_uprobe() never succeeded.
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * in prepare_uprobe() so stores to &uprobe->arch are visible before
+	 * set_orig_insn() reads them.
+	 */
+	if (!test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags))
+		return 0;
+
 	return set_orig_insn(&uprobe->arch, vma, vaddr);
 }
 

