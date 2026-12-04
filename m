Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364117;
	b=QSUhorY+kL+MvsVUdD3+pxkklqKftVbEV4eRrFSy9yISPIrsqk5RZFre4LY9Q6735WFd
	 9nH3HmziC2je2uRVVytJEln6UG8cZUWh9bYTYSQU2mQSB+akVP6ZbjDtZxCAalGmujenR
	 7+5tX6U0wJpx5pz1nHssAP4kIxr3Gppkd+MrIw7RO4cbzhrS2Ra0cnkgROyJhMGZM1VZm
	 hymdjIOgUNJvScecKM5ejGE/456RxJAd4eQnpws8YHd3ZrNkNu3CccNTM+PbLjElkR3CG
	 Vo+WjTrH8zRlSkM5jJtvUNX7MJ0jFU0j6yM5QZRjUXgDID1rgaZQGBhuNqTtWFKahCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P0ow+8u+cRv+uVzDT3SjZH7q2+U5F3huUgdOfB7+LzU=;
	b=qWbnBn8Idoxzllvlnpd6N18QzugVYJT1Xm5W+lNxMeAzswcvnvU+S6D4CjZ+V6QJ+R7F
	 QHAd9yhFjXsjP/Hw/JxPHxzsMzoJOUDq/4G7TZ/DMUa0VHZB1N5RTUefTTKwMrISIGaTO
	 7PkAiWXg7ZmeuTV+VL+Ba3lkzCN1Sty8r0DxSJA81U0PAu1AyRKdchttQVYO5Vf9wOcc6
	 ZWYBqf4kcCRfqRctkHClwNIzVQ1jrcl0Q6AugAJ2YskGODdza0kOU+KkzE9og20YwTW5o
	 xVpcQCOiZ542OmTsATpxw+q2E6u8ohLDyZMqLOJGLBcBAmqsPVXHnPZ045A6pIoPpUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7qhE2Cm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307C5606A322;
	Fri,  4 Dec 2026 06:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7qhE2Cm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85D291F000CE;
	Fri,  4 Dec 2026 06:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364116;
	bh=P0ow+8u+cRv+uVzDT3SjZH7q2+U5F3huUgdOfB7+LzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g7qhE2CmgyTaJ4gh6B0Kqvu1DiskMMRgs3wkh/06ohky7JMx00CHbbYwF4PMcb7ea
	 kqAn63Qe8HF/xwKl8w3vfbycJya77Fpe7/eIMPsAmpRcdgXqikMi0n0uUz05z3HKqn
	 q6LfgG/oUQ7z/RMok/lUxRuhif2WUIQSt7j8EOqIitssPqC0ASh6uVj5nFJrrdpqiA
	 fkP/Z+vUqeijMZBDag5R5P5JSLU/WZt3TaqvO9mucMBMhfr9w7aBk3poSGDnWMkd9Q
	 p5S8mtapm5wiZg5zUV74vjEm7KurJS4XJScnT9Ky4edeAnnAe/Ixhm0OJ8pRaLZ0ow
	 gyzs1IqHHs4Bw==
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
Subject: [PATCH v2 1/2] uprobes: Add missing read memory barrier in prepare_uprobe()
Date: Fri,  4 Dec 2026 15:01:53 +0900
Message-ID:  <179636411309.1272823.9341041910865477849.stgit@mhiramat.c.googlers.com>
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

prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN to
serialize concurrent callers (for example, register_for_each_vma() and
uprobe_mmap()). The writer populates uprobe->arch, issues a memory
barrier, and sets UPROBE_COPY_INSN in uprobe->flags.

However, the lockless fast path at the start of prepare_uprobe() tests
UPROBE_COPY_INSN and returns 0 without a paired read/acquire memory
barrier. On weakly-ordered architectures, a concurrent caller taking the
fast path can observe UPROBE_COPY_INSN set while subsequently reading
stale or uninitialized fields from uprobe->arch (for instance,
auprobe->bpinsn in ARM's set_swbp()).

Use test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) on the fast path
of prepare_uprobe() and switch the writer side from smp_wmb() to
smp_mb__before_atomic() before set_bit(UPROBE_COPY_INSN, &uprobe->flags)
to form a standard release/acquire pair. Also convert handle_swbp() from
test_bit() + smp_rmb() to test_bit_acquire() for consistency.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-68084e34-bdf9-4e4a-8740-e4208f044e15
Fixes: 4710f05fd146 ("uprobes: Fix prepare_uprobe() race with itself")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
---
Changes in v2:
 - Use test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) on the fast
   path of prepare_uprobe() and smp_mb__before_atomic() before
   set_bit(UPROBE_COPY_INSN, &uprobe->flags), as suggested by Oleg.
 - Convert handle_swbp() from test_bit() + smp_rmb() to
   test_bit_acquire() for consistency.
---
 kernel/events/uprobes.c |   24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index c47b1ee266d5..2c04fa96fcd0 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1101,7 +1101,11 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 {
 	int ret = 0;
 
-	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags))
+	/*
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * below so stores to &uprobe->arch are visible to callers.
+	 */
+	if (test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags))
 		return ret;
 
 	/* TODO: move this into _register, until then we abuse this sem. */
@@ -1121,7 +1125,11 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 	if (ret)
 		goto out;
 
-	smp_wmb(); /* pairs with the smp_rmb() in handle_swbp() */
+	/*
+	 * Pairs with test_bit_acquire(UPROBE_COPY_INSN, ...) in
+	 * prepare_uprobe() and handle_swbp().
+	 */
+	smp_mb__before_atomic();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
 
  out:
@@ -2754,18 +2762,14 @@ static void handle_swbp(struct pt_regs *regs)
 	 * TODO: move copy_insn/etc into _register and remove this hack.
 	 * After we hit the bp, _unregister + _register can install the
 	 * new and not-yet-analyzed uprobe at the same address, restart.
-	 */
-	if (unlikely(!test_bit(UPROBE_COPY_INSN, &uprobe->flags)))
-		goto out;
-
-	/*
-	 * Pairs with the smp_wmb() in prepare_uprobe().
 	 *
-	 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * in prepare_uprobe(). Guarantees that if we see UPROBE_COPY_INSN set,
 	 * we must also see the stores to &uprobe->arch performed by the
 	 * prepare_uprobe() call.
 	 */
-	smp_rmb();
+	if (unlikely(!test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags)))
+		goto out;
 
 	/* Tracing handlers use ->utask to communicate with fetch methods */
 	if (!get_utask())

