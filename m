Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373017;
	b=1rLVN2qqwLiKDMXxRehPhxtE3egDp+vcfam0xLZMLt5psqjjciO7iXo3M/y4rfN3t90g
	 4hhuSSbmvkU9qguHTpuwUrOoKBKuN+XFXOTHHYUmkUC2NbeJaav+5NfF065ZTvcrNBtN5
	 udT8R1hUgejTEqTPglcAd5JhmPcqXoQYrFbQaShEl7hFqYygu41Q1IyV9UozSXIGXrijK
	 PLsaJc1//8k3v+F/rKL8y1iYQPUA5yn90pX1NbnfsCxp44puEBBzRL5HMWriIZ0kmwYBs
	 aT1QN87RLqtvD2TJFpjONxJScOqD+7LXjlYdpm/mln1/oycnUt2hOCY2/h3vv5tb8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
	b=eMsQmq1QdXXGbsS4dRsz6enUQBI9kjmbbAu1kMDHUI2u7PbgjhPVebhkIOtGKc7MdXKN
	 rQv3rDlWZFSBcZnXdFzKAflZiZeDvebCp7JgLDD2fTpu4SM0H414TsrrYke5osaEfbtLI
	 UKfag+uGsNEJvEnCxyMmuf7fsefAVCUy6arAmPG92j5SHvIuGzbG4/VqtrTydhtDtb75T
	 Mjlnn/6IypM1wXtVMf71h0M/Oxj5/ym3N8irqPgSxet8+lF44fnPW3aifDHZOgo9jUjEp
	 cGxd3VcJMdvpzY2khp/TCI4Br6jTSuBdzFba+Nlux5VGP8i65EgE3j4bw4JOXSnSSEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3E1606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56026665960so15924831cf.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373015; x=1797977815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=WhmP13wJAvM/sd+uicK4DQwsUJvJbAnvFmsD8UenzC3zDnsgQIVLrDM719W8yKlrTt
         vdbwh7w1oQwKQJD/mro9GRdiSaRiyMR4mzJfjT114ide8IKVPSryF2Ck2tFVq4B50ycq
         MH9R6YjsCuGTtOTO64j8Zv3lRXde2sgCgz5ec7eFsqTgEFnuG2ra5R/51SApEJvq9mJa
         LT9gW+ZKnhpZ7TscrDTHIXmWQuIN7vcO+dZtgeWtQOQEDYzE9uGJqCDCa8uNpH0kgjMW
         ugGk69Y6YvDJd2eaLY/5qmnhyiCCsqTTMyETfZRWzwp/aDfF544/iSzrevee5FCScOTh
         X3FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373015; x=1797977815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=CGz1A6uWg/x3ClssuJZLv07YUvt+QWOQnN/QElaQYl7eTTGvk1zx5PmQbeoRAeTtn6
         E+Nz0UiAYojMLfhqsg9wr98JzTIUugV5l40FXubMKIxr5+iDlE0hMIUcjK5tbL8hLyTh
         WmHTwLKQt57bWNqB/VN6WpkMfL/R+nMYmRQnGQtYHLrCAlRA7BTxDT8pVqXsBesC3SOz
         8OGNfqtyrpzqaeup9Wa9e4Wz5CrjcVdEzFo75ay1vaThQ1x439gU04pff0sXt457qBwp
         YCSkDf5IhByBFMYJgudOtbame9vQTlCgVDCItOYsXIlwDVpR0n3EckkHdAA3TOnu/EMb
         I2hw==
X-Forwarded-Encrypted: i=1; AL+hErFYp3BJRW+qlW/fzUqGJvZWfAe1m28/fUT5r7/bGkukuFH9nle/M6STq4MF7utB/GSJXDKKNvbLYzV907a2RXY6KX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELlsjkCKKdNgn4ertf4ajpuMHjwfOpehrOi2BA9AuvTcWCSpol
	osid2FwDmtBYgVfxZ727rj+yAzwm0mG73qNlsKAeTTjeDNVy1izp/Tfx
X-Gm-Gg: AZFdTZeCGDtZ7EF1v9jsHK7d4LDtb0EYlBMap2PI4mGXt+M0VwW4KqEt0ovEoR9YtB5
	nCFPPip2QflEFcijtFa1mPdP05GTFiU+KHidR4o9MPpMCtSAlZJQalQ7kmR+kZRD0h91qwpm/F+
	hi3wX2LyFFetI8Cl/XBDwWS7Mbu+SQQlGk33iLSogYCdYy2d3wRjNKml63RgPMdB04D8L92ddCi
	dT3NyZAyNpxREdLGz9vDDqb7rSl+B+PpXjBKXVoSwubWl3BNSomw4KadKDUWwpUJE7Kv7aSc9I6
	b8fRd/Hcm/1KdqZuBM9fjIbRaoSOZHF9/fN5m43ibBKECactS8ancZED/2JEroeByWUa9oK4JDC
	UEN3Gx2eINRXsg4+QlKoparVbPbgQ+5UI4iVFkTTUATmyC/TzmJ0mRO9LFhFv7hLyqkFl8QNv5v
	lupJwJB9QLzTY/HTlbZzPosJz/OcqvFdJC7cWHSyb80+KQt4J0L1fLYrOPRr5zNlmtpsczEoyX9
	VNNS4H3k0PhP6oTnrFddarNm+BHQMh7FCmX7Mtq3cMeS//dXxYpgf62b6QS+K/oihkA9dgGnC/m
	1/YVLAGJ5WkHvq+4uaAb2XUWraMW5mjYWXFskIcp8K0h/RXt2Hi8eXKVUBufWT4m02Xl/z3vYhH
	NntSZfEG9T33frW3TIgEt2INAdw==
X-Received: by 2002:a05:622a:606:b0:55f:77ed:ea9a with SMTP id d75a77b69052e-5603fe01a3fmr1690051cf.27.1797373014910;
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b0e35sm4864301cf.17.2026.12.15.14.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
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
	Ravi Bangoria <ravi.bangoria@linux.ibm.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Wed, 16 Dec 2026 01:16:52 +0300
Message-ID: <20261215221652.95-1-ndokutovich@gmail.com>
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

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Check that ref_ctr_offset lies in the VMA file-offset range using 64-bit
arithmetic before accepting the VMA, matching unapply_uprobe().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..02d532265e19 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,16 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
-
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	loff_t start;
+
+	if (!uprobe->ref_ctr_offset || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	start = (loff_t)vma_start_pgoff(vma) << PAGE_SHIFT;
+	return uprobe->ref_ctr_offset >= start &&
+	       uprobe->ref_ctr_offset < start + (vma->vm_end - vma->vm_start);
 }
 
 static struct vm_area_struct *
-- 
2.43.0

