Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834317;
	b=bnH5eolEhHs5zc5zhCKNeUsL65daOnLecqaaShnogkCCsJKS9QmyivqhEI8HOrhH84eG
	 SqKo5NODAIQ8BT8J5vFvw/pM2h8nOiDLRibIyqvESubjmW32BfYC7+Kx1CkfIpvRMOhdp
	 nlXS8V7fAyv3W8lEEW+UMa4kcM4uCre/T5rVTGsh893LfXkiepWpJhpZ6jB46iWGCUyzI
	 Ysxv28lMU+qr7Co2YjRkfMj+0pfnrWxzvDzD5LIImmKcTFgM3E0h5b0zTSHRUZy2B3dFF
	 ei9HfrcSwD14KDiQDhe2Po+jnwhwIiO7oBEeuG2R3qbuU93KnVzx3lZGPgGF7Hhu43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
	b=j6KyOAD/ziKdzpR9CJN3axmvny8CjFhu5DMxxjZJTLyjVz5L2pGPZiHXBV5RnOX5rW1B
	 5yWmiT3UFw7qFq098hCdBqEWLRE9nWpKvhDkE1dA1UtE1dfuQ+4wBp8usWgi7lHXm17+N
	 gkQuy7JoiT7BEtkAMFCNB20I+BT+G12Ebfa5+x5UvrulscV86QshTLvoQaiM3Ya15zweI
	 ZEfxAhQpdppIQOeeXsdMUztyTRPoS7DDOr7DKVhu55s2wzt4YGJFutgV4ve7EA3Md6spi
	 92fbvMdxFhZiKz9yznBTOU1NpApqmfu0AaOjf+kr1l14U4HPTGCTKlaTpDPv2dD8CWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQ60PeSB;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2E460A2604
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2E460A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQ60PeSB
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso16022205ad.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834316; x=1797439116; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=AQ60PeSBBJ6/CvURdnV1aAJUu0avJkz+WAZjGmwrvt1Pbk+jCFcURnVKc+dRvhy4jV
         iEPhwMCkMKA2/sxpB9LWY/kBNZ3zPWi0rBjhJJPUeFoWk/xI0EnOhO12zFC4V3SLJFiC
         lLxieX2FYsnub2MxanQFyAwYZdL8yALl9WncnYvHFiFXlSeJBK0Zpxzcc9p8JvLqUsFF
         3PGcCaZLV+1QPH/v7hEbSj04MieLN6oLWlWcSC4q/ce3H9KTjwRIVag7guGSSa0jbI5f
         IpR7rY9n9LsJpTkDaUIPOzkDt4XzXSrpXcshQyCfSsst2FV2iVomnCWnVhLP9oMyi9qV
         gPCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834316; x=1797439116;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=BqZiBtjs7yXJ3WeIwaEsgQVZW3gQ7JGDfCTkyeCsOb17kiK152/3uZWMZf2HHLP31q
         6tkZ1p2YXSRo4pKo8XCm+rbSXw0/uKmDtob84GxgA8+w8rT1kyhQo3rVstBS3tKUfyy3
         GecFmdTSqm3aG6Ivvmn/Pu7dYCT5i8sYfikgawvIXDgwJKuJcgVW3SF0DaTAotDYaotT
         f7n2LMnAFB7z5EHqNVbL+F0BGzsQWOSitgY4Cm7Eov6XWsCXpgFUpDg8JtGRLIK0r3mH
         nwIoR3msQe4QPK/cnClQbCi4JPnAiJAyYlw0k8FVyNOGun4cRaevmK851JAiTbvIKRTR
         tQjg==
X-Forwarded-Encrypted: i=1; AL+hErEnFJ16FbMa/RCd7P44cbP8G8MyuFYfRYq3EEQ0et0Wr0LzOzYaLNHiDFwNxH+nWluirAAMmvCHgqz/t7EjCrxYMDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4o74Ldd1Qw25cymLRAAA21E4JcfWpOxKQHYeTsptSovVqwSsj
	vZ0qOWU60Q9st61PR+JDruNmni8oUhZq8ooDpvT8+FGpVzGipLzoVSgoVIllHYiUZc1RzH8+n3v
	7yBB1DclWP4zFSx7SiW+COQ==
X-Received: from plpp17.prod.google.com ([2002:a17:902:c711:b0:2f0:2f04:d740])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:c12:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f42c42f50amr22729315ad.14.1796834316365;
 Wed, 09 Dec 2026 08:38:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:22 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-3-jthoughton@google.com>
Subject: [PATCH v3 2/9] btrfs: Don't copy encoded read data to user memory
 when canceled
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Cc: stable@vger.kernel.org
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

