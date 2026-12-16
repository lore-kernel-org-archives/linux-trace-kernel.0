Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=npq11ggMtZI45KnIqINjJ5h1qGdhFRX82NanH0J+o3xACWIflflUqjIbXORtp6rHeFOb
	 RTvGkdoMzRsNYgVOxbWXNFVwx7R5WBHFdiyccpZ1v31j1pEO4YraBDKFHUN1wfqwrKPj7
	 tPSwzObW/rKGmAzYr2V1Fgz9H8BVFDeA/E08P1Uyh7NLi6HKQl0rtOifczqNmBQraMRGn
	 jYbVaeNb2laMdf8MPta8hvf0oK0iL24fhQpbQelJ9x7tQkqaabaC6Vf8ac9i/znLxT02Q
	 LAd+HQpvwn9uFfLXJDTslEZLUb0haSfd5VyoweyGXrZutpo05Mb7arZpXY0NpjDebqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
	b=AOQOsSFI1UOjLtHl0XFQoydwsXIT5TKF7JLv1ctP4P5yWU0minmckIimzTW181LgTPj5
	 rhmdgvR2Cvf27zVuV6bWBy6X4xcbjp13pW7Q3Hlz9ly0XXpZHv8u5S54mj3y1qeA+YE71
	 H2aZtqcf1Pb46iBHVGjCKL0Ev1VBcY+4Xx+iINt6pZHmIuBJDKUoYMbQZiVu19VuAw74P
	 dzlXW2LTA6KkkpoF6FuQVy3dU67FoTextaERNS8Mzd4F3zn6PC5QB6NaVXGlulTfGStDa
	 2mSooT/enLX/cVKjixWlx/oMLwO8oFrc6h0RiwBfiFAZn8hpOpXdAIp+Uk0ULATKU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4Y9krtD;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F500606A695
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F500606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4Y9krtD
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2063936eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433668; x=1798038468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
        b=B4Y9krtDBm2PVY95V/STjAEvUA2zmHDp+i+fAF+VPEFzWaX81gpPNS0mPoCmuJkXx7
         XQwwUiGxbASU5DSe4AuQw23kRrEj4x0sf3YL9xuLCh4CNcRucG1G5QRoon8wVzB3AH9X
         WG/lhsq1k85RSTRy4mmcZ1tIzb29/Pt+kguu6V+12mMeEXqut6ZIwPnEaAQ2hfFX1ori
         rFTBmQ0kdjajMnzErM/YVDboaUxQA3J8X2Oe7z5zB2AxFVlzLVa+mBhsNFTLqYtSg2oB
         1/Rsv1SmTApNaPfAcIfhZ6cNGEP8ZycIsE/Hf3eAtQlku4XO9FjqPtpSc3ugiIb7ciI+
         sPSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433668; x=1798038468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
        b=iXiba30M2aXykQeA2YWhvHYgjX52f/OdHZfay6qj3b9nPoQZcmGIK3F9nZBvAVUrHy
         uizrh8Sy6pP3iFJmYhJMXKOcMuRoyL1dkYfqAm6pgemQ8YjKcBhycPe3VN+xFnY52NLn
         tZkz4J0L1BEDYeChMXMNEW7P+rLhhy+wXvMcqAYk8SPSx/6f208McPm/NJbjJNHEWK9k
         eY5VPj2TKOaqpYs4iYYJCzvWI3Gtj2L7EY7E1ly9M7iyvnN7OwaIM7EKNAlk2m7hrlhD
         k8tJPMj+8Ry+0kajx2nDBFqHaqKHHQXwcAgfti7ZFn3caGPaz6ch+jtXLEKe8bk6Qli/
         hfWw==
X-Forwarded-Encrypted: i=1; AL+hErGhbnc0k4y3cei8vdpoCrndToOlE/2YiBlu1T4nySSg3hEW5trNgrR5di4Cx6Vq7Yqr3QYsaz5wHIojQnouGJXouTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtuQY+Hnz/YEx2diuhkbFXbC+XODTlvcMo/uPK4JH63W5jG4wc
	Vz8nXdJZ3cyOsTBEfoCz/1lTmRPOq1zSaBZF7dBUz9K6T9Huu6UsEPLU
X-Gm-Gg: AZFdTZf4I8oxfHyFixjH1GKDTf9JEos34y3qRHflmyJxjyr/P+gPjkMimVgXNZ7GQEO
	UP1QK96wlQAkI8TvNLx9L97kqH9qlN9jhFcipWs6ysXG2hSodm7Wtpsa4T2iEC27ad/Y3Dd++s4
	xraWJur5i+U2loTVbEZ/F/T2zFYdct2CzRBH7EXHKNQEgT51R7XNszUWqdxEde2PhKXUHqPe7EG
	Ugh4j7erIdlAyKxVreHUU9UARtxswEVszpB1sXc+rAL0QD8iX+TxGm2JSsssl+akoJWbtaIZg3e
	JmksyEosgqLMBQ/KRxGiD1FPH4iMDMW4552Tqfd0+9WvFrlaFeb05uCrgvmU2pneoQfWlDhj+7b
	1IKyDoo6x+vD9KqNnmvT+LBHPhRYsRGmveLENfJZocjS0gYLiTzqZGJ6s9qCGsQmjWJPLYslA84
	UHKU1q+oDyo0TbAoFRUSrYWURh/HOph95IEgquedOpEiQHMd2ZNm6bWECXy9WbR8shLdaz2TYMv
	hbbKsTKlnzM0rrGZuxZ8eXQSJKYkwKLCcJxkLOHRnCeQSxR4QuA45Uys4AERmM+iymqOHataVGj
	CzRgIfVp9w1JD7XkHqeiiObYxfZFCZqBvtS1ppxBM2lfUNRLzXSCoBvQSoNZg3z0Yq+tJwoXBg5
	lAv1EtvKwO9Fd5fNh3yvDKL07tHENCatXRIZIcIPyAREkTB1LDZNQDC+k0cQ=
X-Received: by 2002:a05:7301:5f09:b0:387:464a:9778 with SMTP id 5a478bee46e88-38a5766a375mr3318703eec.13.1797433668414;
        Wed, 16 Dec 2026 07:07:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:48 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 06/10] filelock: add inode_set_generation() helper
Date: Wed, 16 Dec 2026 15:07:26 +0000
Message-ID: <20261216150730.96063-7-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

On ext2, and on ext4 without metadata_csum, a file owner can change
i_generation with FS_IOC_SETVERSION. The filehandle, and so the key in
the shared bloom filters, contains the generation, so changing it after
a recall lets the owner request a new delegation while a VFS operation
is still waiting.

Add inode_set_generation() for filesystems that let userspace set
i_generation. The callers hold i_rwsem, excluding a concurrent
delegation grant. The helper computes the key before and after the
change and gives the delegations on the inode the new key under
flc_lock, so that removing one later records the new key. It then adds
the new key if the old one is blocked; a removal that recorded the old
key before the update is seen by that lookup. A real generation change
starts the 30 to 60 seconds again for that inode; setting the same value
does not. ext2 and ext4 will use it for FS_IOC_SETVERSION.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 35 +++++++++++++++++++++++++++++++++++
 include/linux/filelock.h |  6 ++++++
 2 files changed, 41 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 0c905a340a93..1e7795a430d4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1631,6 +1631,41 @@ void block_delegations(u32 hash)
 }
 EXPORT_SYMBOL_GPL(block_delegations);
 
+/**
+ * inode_set_generation - change the generation of an inode
+ * @inode: inode to change
+ * @generation: new generation
+ *
+ * Filesystems that let userspace set i_generation should use this, so that
+ * an inode blocked from new delegations stays blocked under its new
+ * generation. The caller must hold the inode lock.
+ *
+ * Context: May sleep.
+ */
+void inode_set_generation(struct inode *inode, u32 generation)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	struct file_lease *fl;
+	u32 old_hash, new_hash;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (inode->i_generation == generation)
+		return;
+	old_hash = delegation_hash(inode);
+	inode->i_generation = generation;
+	new_hash = delegation_hash(inode);
+	if (ctx) {
+		spin_lock(&ctx->flc_lock);
+		list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
+			if (fl->c.flc_flags & FL_DELEG)
+				fl->fl_deleg_hash = new_hash;
+		spin_unlock(&ctx->flc_lock);
+	}
+	if (delegation_hash_blocked(old_hash))
+		block_delegations(new_hash);
+}
+EXPORT_SYMBOL_GPL(inode_set_generation);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 2bb0c489ddc3..77a9a032c441 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -238,6 +238,7 @@ int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode, u32 hash);
 void block_delegations(u32 hash);
+void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -454,6 +455,11 @@ static inline void block_delegations(u32 hash)
 {
 }
 
+static inline void inode_set_generation(struct inode *inode, u32 generation)
+{
+	inode->i_generation = generation;
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

