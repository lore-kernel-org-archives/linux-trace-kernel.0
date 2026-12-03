Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291940;
	b=lvhxXgLlhY4NW5GY4edGtPMXCS6TMlui/1kqL+ssQCTa5oz8y9HxKlPDOImcH2ZKt1Jt
	 XsErxAPnuvSVa4rjtDigtiZsH34NsoyiaT85Eoa/mqp2lOaH0RAqITQtInI0U6VQJGh1Z
	 g2bV4tzgS0xRd1jHaGWl/MEGk3YtLBr7LVe0MGSAHpaBLdXbq4E7s/DnQ+9KXJ2uxoWzO
	 wIbbqebIPgJOMJaWrv3MngTndGO+T/hZZs3YWB+NK4yGgotrBD/b7JLOL3dnZcxfww7Ae
	 qsRFNjoLn8gcubLjLuqsyDEPNbM9rNFNP1HGh/q9ii+/fRDJ0saBEKs7g2/rUmCvKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=40SLZi6RBSeth0r/OzNhfYoJ+uZVYD9UFhvz2aiYGEo=;
	b=gqAn1P9JTXJGUuhlIIxhhAXrnvcjdASBjGgorL6C6eOQn4itMkl74M1wXvMFaoVD0/VV
	 TLMpU5c3oSuxA72RnhyTd6toGaJiXY5dXTqVA5kiPykSYcuJ0uIcOh+x6PgLBYNh4agGV
	 sM2+OCUqMefa3NZNnS5ZIir+VoNIctZtDOO7+YKKUdWJYqKyW1Tzh3KQAB4hqn9dk+zGE
	 9ba9Yq45a+4AOrlnYzlyIqI7ELbcoDSwhnBCUlw/kkAYYUb6KkUALmI/4UQLmEh6AIW29
	 E/Aq2XkuuxxpSShu0n4sUqjzCPe3qdbOuaTDySyfIR1rVFcHEcVlEYQjU9Wd56BavWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zd/LMwrJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DD0606A32C;
	Thu,  3 Dec 2026 09:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd/LMwrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B911F000C1;
	Thu,  3 Dec 2026 09:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291940;
	bh=40SLZi6RBSeth0r/OzNhfYoJ+uZVYD9UFhvz2aiYGEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zd/LMwrJMbyYhgA2eF9VyqQqhSTSr+IxWUVdsjuptTwqwRKdmu3d5aH/UQGTQusKA
	 mBOB4gAwerF5iGqPzpQlNiaJvSiC32DGQn0IWVlPVorF8kV96uRqfI3lLK0Vex5RBo
	 0wXjEj08C+ujeDvQCAGFge/bTGKdmbYDluHj+Fyzd0fagkKFUJg4rhkNyJimWbqwyI
	 F2U7qHG5sYyaSKzAWMWPkpTm1KZ3Y2XkypMKSNNs0C8Leopzqk1MLWzvrURTGJQl7X
	 ljgz/+ifPBBPZgldYoTt85lh0DcB3/pFmrXHxdbPMyt8CA/WgKpo9Q14FEx+vkPluX
	 oQrJwa8rQbPuQ==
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
Subject: [PATCH 1/2] uprobes: Add missing read memory barrier in prepare_uprobe()
Date: Thu,  3 Dec 2026 18:58:56 +0900
Message-ID:  <179629193610.2709886.11297976479121076597.stgit@mhiramat.c.googlers.com>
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

prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN to
serialize concurrent callers (for example, register_for_each_vma() and
uprobe_mmap()). The writer populates uprobe->arch, executes smp_wmb(),
and sets UPROBE_COPY_INSN in uprobe->flags.

However, the lockless fast path at the start of prepare_uprobe() tests
UPROBE_COPY_INSN and returns 0 without a paired read memory barrier. On
weakly-ordered architectures, a concurrent caller taking the fast path
can observe UPROBE_COPY_INSN set while subsequently reading stale or
uninitialized fields from uprobe->arch (for instance, auprobe->bpinsn in
ARM's set_swbp()).

Add the missing smp_rmb() on the fast path of prepare_uprobe() to pair
with the smp_wmb() before set_bit(UPROBE_COPY_INSN, &uprobe->flags).

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-68084e34-bdf9-4e4a-8740-e4208f044e15
Fixes: 4710f05fd146 ("uprobes: Fix prepare_uprobe() race with itself")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/events/uprobes.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index c47b1ee266d5..e850865045b2 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1101,8 +1101,17 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 {
 	int ret = 0;
 
-	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags))
+	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags)) {
+		/*
+		 * Pairs with the smp_wmb() below.
+		 *
+		 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
+		 * we must also see the stores to &uprobe->arch performed by
+		 * prepare_uprobe().
+		 */
+		smp_rmb();
 		return ret;
+	}
 
 	/* TODO: move this into _register, until then we abuse this sem. */
 	down_write(&uprobe->consumer_rwsem);
@@ -1121,7 +1130,8 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
 	if (ret)
 		goto out;
 
-	smp_wmb(); /* pairs with the smp_rmb() in handle_swbp() */
+	/* Pairs with the smp_rmb() in prepare_uprobe() and handle_swbp() */
+	smp_wmb();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
 
  out:

