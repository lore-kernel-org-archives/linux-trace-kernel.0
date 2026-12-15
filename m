Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373008;
	b=CoB1falmU6VW3Vy4GntEXTdTttBusfI0PQbGsUUokTyRPbanwek+rG1bg/ZJBhmV8GS2
	 taUyi9y7bSMsayDl0EwxrQnC76UpqgRqM7dTagLVk/i/jzKQptUmW+foxog9pao86igGm
	 0cruCfIW7t0T/547je8VvExhKkSK30jgujlkMa2+RhQeXN2dNn1Jk4U7Y6T42i2YTwp71
	 JGfm0utNp1H30DPJD+NdtN3g3w6MiglcbOolUVnnrYMkeRzy7UGe6yiOMbA0fNZVTYDMv
	 sPtAUdE9Up2f4COzjeNO3/bXwHq+KW8JBSlrUXB/6DyJ15SojgZ7kKL+9U2QQS5bwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
	b=jm6CFSflbx7daG+iaYnwmoDgH8nbcrOMz3GWUAvGSXnqvKoOe4JiMVIFGcwi+VUCnuVb
	 TAKlKZKdLDftH1FNzP5W/aOygRoZZBeSe3f8TZjrY8PbXMfZbeV5ywXz4S5OXpbxlPCgy
	 cpEC5MARnJ6uqTbnbeghIWInHcCkAq3kLf0VP7Kf5nrGC3ZDvpkWK2uGgXpTK6hspRqZD
	 Y4kswWIBpo8i5OPfT50LRCJTe+XUsbg3F5h+3KxChIoLSulZagxv4bryILp7/PjTn9Z8f
	 R3PrP690amS6+lMtam6/95J01hIID3+AUkmR6/bYKEEdvfH3D/ba6kqwPQLY6rQRZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC4C606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5361e313e63so11849681cf.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373006; x=1797977806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=tpH+URkH5RW9nlPne0zo8TmStnfKa77M1+kIFUGc8FLl3L5gsf5yaMcl7PxS/BRR89
         VTNKWhI3eFzsghWF8Je968hx3d4V2S+WbuID+tdAhkDtzRVLZrimKa9ZvWbiqdf2fNrs
         HTr4DnV1zeZVoN+l+AXFMLLlDC4p1BiwDDbX/QM2GkrrTUfjyOdeOX5bH87DxLLi6Q20
         NNzhdTsYVwgqK7qbqYg5liA59GHCfW0zo7I9FfoD3HLHeJMKrFg3cs/kjcL36z0UnlHe
         IdvGKPMMhHOdCnb2aAAHH6UzVy8gu14bJaidsZmBEu2FLFaaMIADIBC58zFYoOVMoMS/
         ocTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373006; x=1797977806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=1ES/zg1cd7PRG+kuzrro8XYnnQOi/qx3NWkGUtOwgJgm0U/P6r3XfIJlbPLIyYYXWt
         uh5HevkZlFVOPAXF4RINC91bowMDOgKx/hhVdN4+xAI16TVcI29ogWLyniyy05v07yhC
         IdBgSZj1Msk+/sL+Bk5mgTbemapOOKGEbJOd+aVaKtZB6SQmweuchZvin8EJcSsIWWcn
         h2elHRiPSL04JHuTGcfYEUhP6rxXaoyLJd3NsEuKVHFOife5lLhQgjZafQJssDm9/faX
         /f37Rmpr0L9YkVart+c9UcG7XZpgnd+fq0/QiBZvT0McIHahGUaW5olUt7JpWWMM7tZB
         UVHg==
X-Forwarded-Encrypted: i=1; AL+hErEn44UPM5dW9X3A3fn0oulj0KZpaNehMMbQFBwHjpLs6fUvPFf9/u48rhEKArvi7ARXAt3h1SRu4TJLYUx9dr1WTK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz3n82+BacrmLj7gZ8u6nysFVZFDkXD+8Gzg5XEGLTB5NAYArS
	g8WsbiU6OBHo5d0m8qmePbiusQCBFyF6DtaP2hQ6cNyi2S6n8iWbnYY0
X-Gm-Gg: AZFdTZfE1pYOafpluqBcSpHBRUl6PFOXEEnRFx2fnKxlY5bAP4ZUBlNUm1kmCrMPNXF
	Y71n1J2C2VbNirsuQEzy4D4vII4daViPBbKKGXaMB3vdIr3nKHDCP7ZJlAaov+P1cIQUu3pRlA3
	FMt6g3VrAq2nncMpak/yUeRSbeMx3Ag4ZOEi2S+A8fb3nkH8/roAwwiuLeVSR5ylEMz6yeP5qX0
	lS8/j7bwGI9mLeqWos5+L7vNCvX9sU2VYHl1HpJHxpR0B3pqqukchiXx/Hj2sdN5852Rg08AD8g
	3yUcLnJ+c7r4UAAoMVfjx2vRB2btJv7TfXPpy3zU/pKBDm+k38D7HDFhFnSK9PQa4s7VzZZPo0R
	e17eXCWZyOS7SgM/yIhFmAHjgx/UYXBEefHhWQjVtaZ9Sken2YsenmG04xc0qWhWIB0YK1cGRG0
	biYGlZEajs16qWrNuut9YfeLFRYXmFsysLxmt/+SvTkfCW4iz3E+O8u1tjt2WGKR+bUu68uBsb/
	lTqSVHhBo8fC+CuLCIolnuS3xCzgHUoQrzTI1kDM4UtB60Uxkq7oIHAgVLfdIqK4vJwjarKM0NL
	nKhzVLDfzbeXY0AGk0OQeaqGAfXhdsxdtrisiUyzY8C3lK8HsbnGWy0EQiUPWz3ye31pjTnzlqY
	4o7z3w43Ashau0ZxKHMfgeqR+uIVtChrI0/BH18j/f0sWrgk=
X-Received: by 2002:ac8:6897:0:b0:560:2a64:ee7c with SMTP id d75a77b69052e-5603db20b2bmr13428371cf.7.1797373006198;
        Tue, 15 Dec 2026 14:16:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm4820591cf.7.2026.12.15.14.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:45 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
Date: Wed, 16 Dec 2026 01:16:43 +0300
Message-ID: <20261215221644.79-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

find_active_uprobe_speculative() computes the probed file offset as:

    offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
             (bp_vaddr - vma->vm_start);

The shift is performed in unsigned long before the cast to loff_t.  On
32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
lose their upper bits.  The speculative lookup then searches for a uprobe
at the truncated offset: if a uprobe exists there in the same inode,
handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
consumer, and emulates or single-steps the wrong saved instruction from
uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
uprobe).  If no uprobe exists at the truncated offset, a real high-offset
uprobe misses the speculative path and falls back to mmap_read_lock().

Use vaddr_to_offset(), which casts the page offset to loff_t before
shifting and matches find_active_uprobe_rcu().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
is registered at file offset 0 (on a nop instruction), the file is mapped
at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
Before the fix the offset-0 trace event fires and the int3 is skipped
(child exits 42); after the fix no event fires and the child is killed by
SIGTRAP.

Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-uprobe resolution")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/events/uprobes.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..5c089c3fc660 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;
-- 
2.43.0

