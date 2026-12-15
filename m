Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378441;
	b=3tfJEGVB8Zp3T1/VnG8072O9HCUictMiVVfsDzz+n9hJ5Mt/+c6U680etsQTLhfzGBk3
	 QyoujNfVgNUKU6yaM5qJSYjhcNc52bGQPbySO+YUvKiJbipSpB9gRlzPUCevSE+braLeJ
	 RZqAPXYh1uBAjCpsrTgDl03EIFipo1mwjMPSLOwzc29QgViLDgNPTrPSF3av9AspWrKQk
	 DRB6eVwqbR3qIV8tNrtM96FAXs+nz9z3nFom5dJ5mkpW3arzucXAQKfwdVY9NuFXes5n6
	 Q2wr43lUbwKUtexKJBjX5fw4UkC60go63HHj0+eKn2gtoG9K2N2JTGlf1dGPinvNocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
	b=QrPcRM98X0v3LBkkXyBHvdZlZTFzoU4HbESpOXTjQUII2KNqcHbdqDs4IA0GuosR3qQ2
	 xCC+qGbGg23PaBp4xUTCnLAiTjftGXqhHReIHG8F7xAdVE7UXemmpl2jY+kxq5Qqx+pNU
	 o/Yhr4CrLEAC5BcU1Uii/Zw4zmZ5yN5bmY+1nRcNZ3Xep2euFm4BFU7FVleEnicPXz32u
	 L54gjqZW6KrMGV+t29iOXTWcN7hRzYWw0dj5haMUeKzjg2V5LZ9h7ycGYZpZ0Klgph+9M
	 ZXyHPVxS3kU//A+ZFONJiqXR9WQsFlXLB/AijV40v06Reov/Yd7W0pQ1iY67jGR2ZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHV0N2xu;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB72606A324
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB72606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHV0N2xu
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55ece5e9717so14410891cf.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378440; x=1797983240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
        b=cHV0N2xuveuadD84RYPYB1uJDURnUyNTydKnvil3tijSIycMgmu8cbcnInwZ/AGjPv
         luumSd16wv1f65ofKo2pZpNQHjQqUKhFf8k9BPgvjEOPN0tuLm7zeGcmFTy89YgSEwCK
         m14yPXdw/YRROBpth4uwx3NvQ3C4U99S2vx+4S7Lr+whwdpccAZK+58BmuvEqr4L6b9t
         Wg6MA2QOFPliIqE8VFKALziRG/+VYppKgro1emaq84q2XnDmsTBJR5+jBzXlO+uuTo5c
         YKsxSZ5Ikemh9kCH779SI/26O35ujCpKeqrXzmzjNUOi8vYEf0TwbOWaNYBdgOCEz9y+
         mSow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378440; x=1797983240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=euuYPKRdJgJrHmIRVn27xP5AHV4OdvL7lyXVwrU9V0M=;
        b=TltMXNLX2Y+dp/8bRGOEgjpf13p1uprtUlVhO2ibG0W7/6tHF7FLkAALSDAfOdEEeG
         l/Ok2UwSISb7DZTohqCWaSjowkTkF57Xpa0N2IK72zVkYkjPUrFQ3qqR0b2GLU+20R4+
         O7q325oqRlthbnRdllhHWQPvU7n8n92NvyJUuN593yN8wZyCjGoEs/X1PsOBDQLWrJ2s
         mrHbxDwo/3jhhOLw4EkjolDSHVheuyg3SuKktXZqHoGpRG1b3HP/ZIUU3GpN9O23LR8+
         GH1fF1RLhGF8EZajqjzDJM0DQvHjooxJxTj4i+4/hXU0nDykP8RboiGVOsab+b4+BrXs
         XABA==
X-Forwarded-Encrypted: i=1; AL+hErF49PkTNPJ5utdxdfT4Zcwg4uRveamsy2DVyuAWoO990tj3E7I9D+RcUEZ3ygvjRg1Y1+XQoe68laDbjm4Z8nuO6RQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoRJMuXZB+3ONIz4mt3yvADUHUpIKqMAjvyfeG3HUFeoFUnWlu
	0bByXSagUYOptJQczAODhOYxKGOz19nBWLVTih2hdcjlY/yXLIIcfuZA
X-Gm-Gg: AZFdTZcRwPc/QmfjA0GRaGsPGhYwPkP0vGgQ8JktEg3eKtBFGxL2DGSo+/CqkUq8XSz
	sQgVsY8kpOskHfQ/7swfuDjvfyiMCXlQ58t6M1qdODnnjweOqAI70j0fb3QjmuZ6ytoeCjdvqrI
	W/mlcWh5gBwDDQYd9Z2ZAOMnm3XwR6ozebWn+LPQoCSX1LEofJvQ1mxGCnSPE9vCQPRG2GftZhF
	NGERYsbZXXDxMXY9DDvk3gZEGwhzE4Q1OkZKkIpu9CHj2c02WcjBnbkZNp8bnwr+GKRxaF27ZT5
	8g/AP4pOPuc++spC3v0zVxE+mvUoyQw7Tq/v8tbLDGcmOiUY6OpsszqtWNjbDFDcagnj46lAUnl
	KnmzOVKTuDlntr3V4Gkwj4hd9bpebFRY1qZDSXxHosIqdj2szb0G4HYe76iCytmRTBoDmNS4/rP
	qEJcM9zSY+dDT6ek3dx6C+V4jRqtTxSzcNgcrwbOJ3K7ILg/dLTkLxSEDkgs0HbXcmmRDBjs9l1
	HX3H3iGEj6wfxIaaAkLd/4h+HIAhCKY8+QPwnTqCI22zxKTziyY20IXeOEwyW5BOHf//yqFWR97
	JA+yFPtYN0MeQTJgg9fLmQGtjl+2TbNsSKej3lgWjE0ENsmOLdqUBAhxM+YhkAG+rv3M3YYAw2a
	aiRZuvZIa/VyDhCjzL5UcwDbE7ZvnH0AbAUEFoDxyR2HWNYg=
X-Received: by 2002:a05:622a:a05:b0:535:a5f7:d598 with SMTP id d75a77b69052e-5603fe26f86mr5064781cf.39.1797378439666;
        Tue, 15 Dec 2026 15:47:19 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm6250101cf.7.2026.12.15.15.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:47:19 -0800 (PST)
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
Subject: [PATCH v2] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Wed, 16 Dec 2026 02:47:16 +0300
Message-ID: <20261215234716.26-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215221652.95-1-ndokutovich@gmail.com>
References: <20261215221652.95-1-ndokutovich@gmail.com>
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

Compare the page offset of ref_ctr_offset against the VMA page-offset
range instead of forming a byte address.  Shifting vma_start_pgoff() into
loff_t can overflow on 64-bit: a high-pgoff VMA can be created with
mmap(), grown with mremap() and split with munmap() so that vm_pgoff
reaches 2^51, wrapping the shift to LLONG_MIN.  Reject non-positive
ref_ctr_offset values and compare u64 page offsets, which avoids both the
32-bit truncation and the 64-bit overflow.

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Also tested on x86-64 with CONFIG_UPROBE_EVENTS=y: a private writable VMA
moved to pgoff 2^51 via mmap(), mremap() and munmap() is not matched and
enabling the event succeeds.

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
v2: Reject non-positive ref_ctr_offset values and compare page offsets in
    u64 instead of forming a byte address, avoiding the 64-bit shift
    overflow reported by Sashiko.

 kernel/events/uprobes.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..ee544089842f 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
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
+	u64 ref_pgoff, pgoff;
+
+	if (uprobe->ref_ctr_offset <= 0 || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	/*
+	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
+	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
+	 */
+	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
+	pgoff = vma_start_pgoff(vma);
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *
-- 
2.43.0

