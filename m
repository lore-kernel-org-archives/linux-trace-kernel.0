Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291949;
	b=EUCOV8xXcJiFXX8llhfRLPP/Gv7rXLMnwDVDw76kETrcj5XC/Cy692mL78m4gzU7176M
	 LGyTrVVTLWDNEbXxyuEa6aWIrw+eXIPCr+xNJLw+ygbckUo8BGwnXZ3SeYfYbR/cZHouA
	 AiSjl0SZZLl7geMwRPLj9rREpJanmhOmcOS+UNW1jfmkZokE0ajvZff2Wv/y+vJ+Tt1Yz
	 IIIV+3MmAmxgy9J352v0kz+/reqR4DmjJrEMkn5a4UMFlZMdAQLEiE9x0D04PpaXauTeH
	 FpkwQAmWu6bYvtIwZS5yLrlLGK1Fxta3/CPbORaGBdxGbdv4HCd+f0XXsJXn5dxKYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IOZ4nER8EXZvkZqlDXoUcu6LkyuO8FQOlG1XUUdmGFw=;
	b=YifsoRurJrpm9osQ3pe3GznP/1J3JHyuXE2nB8dGe6JZLB/7h1ytioQP1jGl7vyhNFs+
	 LOpHavc4jAEr8piZ6Geg7sOwhZ7TdbQpU4IqFgcjKYrwTGiBBQYZHsTHhDWKD20QBHKtd
	 2Qbkett6DPgaaWYejj/QaDBx66rsGkfLVyz8UqbDBthxV+Ld5HEBh2LHJCtWEgGy/K67x
	 osu99/YnZn7pXrdehHjKpo2wux0UzqsorVKkkgpu+RcjYX2owJPf/R+aJw3nL/sdgVfXl
	 yXJM4qxj0IdTIt1+/Hc/q++7rxJTYX+xMJ0KHKXlJ6qNIbpgirR0ddkiSuYJ/PMLGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8CKmZq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83812606A322;
	Thu,  3 Dec 2026 09:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8CKmZq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C851F000C1;
	Thu,  3 Dec 2026 09:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291949;
	bh=IOZ4nER8EXZvkZqlDXoUcu6LkyuO8FQOlG1XUUdmGFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q8CKmZq7WlDOcMstXCxuHnA8ntbvPPR/YRRPYGBFVlD34EhORjVr67ISNM3l/JXkq
	 986s//u2LP2ke8u8BsTvlxM146+sew989tGZ9o505UepXdeQkQWbpSOcc5YDVMprrx
	 UEdafTNx1vWVkS7woVQ4KPKMu1rnv8fcBRdwCd2uvuLojYUL1jI543wUWKShJ6pFeu
	 6LxmbgHj7sDtDgJzquBaiRNo28QC3hSLDOm1iavlFzBzgr9p2G1VhkmABKhMJRDFaC
	 paPSHqEwhdFGR+KFtQAullkgMSsXNeVDj+J3VoHcHpSSWFbF4DdBdwyxkliiOf6m9q
	 lw87cQBMfIwHQ==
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
Subject: [PATCH 2/2] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
Date: Thu,  3 Dec 2026 18:59:05 +0900
Message-ID:  <179629194562.2709886.5573348043761281153.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To:  <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
References:  <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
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
matching VMA was present at registration time), UPROBE_COPY_INSN stays
unset and uprobe->arch.insn remains zero-initialized or unvalidated.
During uprobe_register() error cleanup or unregistration,
register_for_each_vma() still calls remove_breakpoint() for any mm with
MMF_HAS_UPROBES set (such as when other uprobes are active in the same
process).

Because remove_breakpoint() calls set_orig_insn() without checking
UPROBE_COPY_INSN, if a third-party software breakpoint (such as GDB) is
present in an anonymous COW page at that address, verify_opcode() allows
the write and overwrites the process text with zeroes from
uprobe->arch.insn (and decrements ref_ctr if configured).

Check UPROBE_COPY_INSN in remove_breakpoint() and return 0 early if it
is not set. Pair the check with smp_rmb() so stores to uprobe->arch from
prepare_uprobe() are visible before set_orig_insn() reads them.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fd7eba34-a37f-4278-b0b4-f3d7e399dfbe
Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/events/uprobes.c |   18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index e850865045b2..7f0515c9dc32 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1130,7 +1130,10 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 	if (ret)
 		goto out;
 
-	/* Pairs with the smp_rmb() in prepare_uprobe() and handle_swbp() */
+	/*
+	 * Pairs with the smp_rmb() in prepare_uprobe(), remove_breakpoint(),
+	 * and handle_swbp().
+	 */
 	smp_wmb();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
 
@@ -1194,6 +1197,19 @@ static int remove_breakpoint(struct uprobe *uprobe, struct vm_area_struct *vma,
 {
 	struct mm_struct *mm = vma->vm_mm;
 
+	/* No breakpoint was ever installed if prepare_uprobe() never succeeded */
+	if (!test_bit(UPROBE_COPY_INSN, &uprobe->flags))
+		return 0;
+
+	/*
+	 * Pairs with the smp_wmb() in prepare_uprobe().
+	 *
+	 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
+	 * we must also see the stores to &uprobe->arch before
+	 * set_orig_insn() reads them.
+	 */
+	smp_rmb();
+
 	mm_flags_set(MMF_RECALC_UPROBES, mm);
 	return set_orig_insn(&uprobe->arch, vma, vaddr);
 }

