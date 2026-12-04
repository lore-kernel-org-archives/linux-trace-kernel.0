Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352600;
	b=ZO5lEn64ASJSZHB6YqCEtcwrR+aPukLBhrGynPkNJpUXozxhB1u7N1DZorxfyPsAk1hF
	 ftoYTPEKRl/YBpYL7zvXDxPM1/A/hEDfG0Jf5h0RaDCcipOU17jZbrsHQsOIA6ArVWWNm
	 DfugidJ8+XrCx5Xu5P7UhD01Qq7RMDh6A8ZtnR2iBp7iAtZou6L67iXAB+/zE+KxfImvP
	 WU2cRnEKEjxu7BFsDC/Qx3ZvhixqhcIcro+IElypobAWWXYtsZS10VI9PmL7oD21QhH9Y
	 HLvjpMG01G0ahM46qv2mJ7Md1MpEIqo5l0Y7jqvLQUr1mrrE+yKj3qVvQutQhTPzCog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5W3Jx8g70+nQEEelFtmCy+QgdhfjRmtjaoIqYC2jeNc=;
	b=S0VRnZB5AT17BVzTG0R0qPjBlwqLSjWNSxa+LVsQkVhV1j41Z28DIgbKYwCSt+53s7s0
	 xPXx+zVwYCCnF2KrfK01e/csviHCM1ekyjkkui3j0UmyDLi5MI+P+RdPCsmW5Fibm8mkl
	 sxpxpp9oqqE0PJdh0QvnkcuvHJocrlHG0fQ0Y9XpVja2xOMQ/oqjNKlqD6PtGviC+iI6j
	 CFJP+O7q/NWpJ//UbXFmxp2qzkw7dRc4Fay5glO2IjswuJ+gvIigayveIQqgA9gDBIPrf
	 OFLODybhoaJCwAmhhP97Z7RD6dzoNrm8um3S5KiEYqWLnHJrkgkhyLA5Dg6+fISTj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMqop7tY;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4271F606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4271F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMqop7tY
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so179238eec.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352599; x=1796957399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5W3Jx8g70+nQEEelFtmCy+QgdhfjRmtjaoIqYC2jeNc=;
        b=TMqop7tYY4BsuRociprmxbmrM3LWH8CsCw7Z0w7wopPcLAxO5NHPoI9zZCKPobxo0L
         MOrfHOwLEsU6Zc0utZJMSWZkqoezem0l5n3kOmtMBLBakRfquid+sqRY+DxfmM6NKkGt
         PjjwxgzIdhe6KDZ2PGhlqY73ShsF8oKAor2yp2FZYglvvngyKMNuY8maKeXsz96T2KFt
         r7csEYMdjT6XovRbNvKnxgeGyxmAOga9bdNxDcCzPrFcpaN4ySH5u8TawISk+bqwKq7x
         Swfyanb8NqsHiufOVxqtjEuXZyjHuOkVe41rprtDMWjKQGX+6Y3HpJMeUdUypX8coSDQ
         j75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352599; x=1796957399;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W3Jx8g70+nQEEelFtmCy+QgdhfjRmtjaoIqYC2jeNc=;
        b=CdPeW+QKwDwRqnIiqVnVbQF9/jZWhMAQ1Z0zmMakfp+5D4YYyeWEdg4jGPHmJOcxcU
         jkZ6r3PvCcFfkc2Le/dCsRuYTfR7/FWrYPbkuvaa9SWJMmzcq6Pu5i5gw4Czf4zWCzYE
         2cBujEOcIVQ0TKS9GgEqee76LBzpmdQzyxYYdaGaYT3vsdZNfMWG9T44LmwTRWZVyjQ6
         Ir2oEFk7SV4kyGyu8pCcudDBuvk3Ujp9VyG/k3/8YCshUFgPe/heB80R1BwC60y5Tc91
         od2uyBPrLG1rJWjsAdsmL8e0Wc5aPK2oFUp5Fxb365H6Ur+UEEPTQWGhbj8xBgUdnHUr
         aeuw==
X-Forwarded-Encrypted: i=1; AL+hErHF9V27+gzQTfHF3P+4tKM2s75O6NF16eN1hKU6BcRQLKqPsGNd9hpnRBHhV1CQ9R+wMx81SyTZVUcIHSdoAVrRbgM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GAoiE/+pGviP7evp+EYDH0RcBxUKKoQ4lucCYiXnN1wS7hi9D
	SjVWTDLODuPntBCOOyczM/MMXiLTikZn9rkrwqPGBSOTh4aTw2X8/9B5
X-Gm-Gg: AZFdTZfnIGrlDUcqbejadMJ3Dmj1IrU/jrgZHDyebj+U7Uu0AYmyztbsWjwiLbzXMQH
	nMJGLoXWU+65FAcnsB0Z0JxO7Hdo2kvt9yQjXh2bRHZo1QeFCnLatyt1elXQ7xS53qOyHzc0S5L
	KyAiph/0nj8ya5LB+OidoWeK89xVL6q7ODNhIXDt0vZBfCdxoJssj0v4xzOoM0w7EDib5r2JCrB
	zeTVfKZDNYnBZug27zM706WnwPLaiK1M9OnS4xXkuhGJ7eD/qQ98rnJ8sPulpIN41MBVSLAUvLK
	nCcHM6NUNBlkaaiuuqm/zFYzBrbe8fyFGrfJ0OpDCrD3iilX5VhKPO2I5dtY9q20NMLyqbY2cCu
	sehWHOsasxV+xvjOTFeCisQFgOtdN3msty+uF9GJUCk1HdH/jjCIYzA05Vg/YbqyZ1K8O2niOSA
	MZtc0qGW3WVZPAgjZsAEgBWkUvGz0PifhvAYdZxX6NWidaknYqQZ49SGfg7U5MCCS/KH+Fls6n4
	0rXVRt2jtVYtQrFQXqgX3v1we5MtReD7VhsbwHyVkm77tpYWN2jVBMoolT3gsRFXFlAo0OoAHht
	oWL0Odog3RcWwDmRjIRmMIogMTGcS3KoITyyXCh+DzvGxMGvBfTeaQlFau0++rt7qXInXPl12VD
	2VjZ5jhnndML+5oSPpzTyDWMUar0yqMVElbVdcFIn
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5d70c4758mr712378c88.9.1796352599105;
        Thu, 03 Dec 2026 18:49:59 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm2692876c88.9.2026.12.03.18.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:49:58 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	dai.ngo@oracle.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v2] filelock: don't hand out a delegation that is being recalled
Date: Fri,  4 Dec 2026 02:49:48 +0000
Message-ID: <20261204024948.26010-1-dennylin0707@gmail.com>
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

An operation that finds a conflicting delegation gets -EWOULDBLOCK from
try_break_deleg(), drops its locks, waits in break_deleg_wait() and then
retries. Nothing stops a new delegation from being set on the inode in
the meantime.

With F_SETDELEG the owner of a file can do that from userspace: remove
the delegation when it is recalled and request it again right away. The
waiter in __break_lease() then finds a delegation that was never asked
to be returned. It has no break time, so it never times out and its
holder is not signalled again, and the waiter keeps waiting for it.

As a result unlink(), rename(), chmod() and chown() of the file hang
until they are interrupted, no matter who calls them and what
lease-break-time is set to. A delegation on a directory does the same
to a create in that directory.

When __break_lease() wakes up and still finds a conflicting lease, go
back and break the ones that were set while it was waiting, the same
way as the ones it found on entry.

That alone is not enough, because the holder can keep returning the
delegation and requesting it again. So when a breaker that has already
waited once finds a new delegation, either on waking up or when its
caller retries after break_deleg_wait(), stop handing out userland
delegations on that inode for twice the lease break time. That leaves
the breaker enough time to get the last one back and to go through.

As long as no delegation is set while one is being recalled, nothing
changes: a delegation can be requested again as soon as the conflicting
operation went through. nfsd already keeps track of recalled delegations
by itself and is left alone.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- v1 lifted the block as soon as any non-blocking delegation break found
  nothing left to break. The holder could cause that itself, for example
  with futimens() on the file, and take the delegation again. The block
  is no longer lifted early. Instead it is only set once a breaker has
  to wait a second time.
- Break the leases that are set while __break_lease() is waiting.

v1: https://lore.kernel.org/all/20261116061502.44674-1-dennylin0707@gmail.com/

 fs/locks.c                      | 21 ++++++++++++++++++---
 include/linux/filelock.h        |  9 ++++++++-
 include/trace/events/filelock.h |  3 ++-
 3 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..2c7af1b7b9c6 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -190,6 +190,7 @@ locks_get_lock_context(struct inode *inode, int type)
 	INIT_LIST_HEAD(&ctx->flc_flock);
 	INIT_LIST_HEAD(&ctx->flc_posix);
 	INIT_LIST_HEAD(&ctx->flc_lease);
+	ctx->flc_deleg_blocked_until = 0;
 
 	/*
 	 * Assign the pointer if it's not already assigned. If it is, then
@@ -1681,6 +1682,7 @@ int __break_lease(struct inode *inode, unsigned int flags)
 	unsigned int type;
 	LIST_HEAD(dispose);
 	bool want_write = !(flags & LEASE_BREAK_OPEN_RDONLY);
+	bool retry = flags & LEASE_BREAK_RETRY;
 	int error = 0;
 
 	trace_break_lease(inode, flags);
@@ -1708,6 +1710,7 @@ int __break_lease(struct inode *inode, unsigned int flags)
 	if (!first_visible_lease(inode, new_fl, flags))
 		goto out;
 
+restart:
 	break_time = 0;
 	if (lease_break_time > 0) {
 		break_time = jiffies + lease_break_time * HZ;
@@ -1731,6 +1734,9 @@ int __break_lease(struct inode *inode, unsigned int flags)
 			fl->c.flc_flags |= FL_DOWNGRADE_PENDING;
 			fl->fl_downgrade_time = break_time;
 		}
+		if (retry && type == FL_DELEG && lease_break_time > 0)
+			ctx->flc_deleg_blocked_until = get_jiffies_64() +
+				2 * (u64)lease_break_time * HZ;
 		if (fl->fl_lmops->lm_break(fl))
 			locks_delete_lock_ctx(&fl->c, &dispose);
 	}
@@ -1745,7 +1751,6 @@ int __break_lease(struct inode *inode, unsigned int flags)
 		goto out;
 	}
 
-restart:
 	break_time = fl->fl_break_time;
 	if (break_time != 0) {
 		if (time_after(jiffies, break_time)) {
@@ -1776,9 +1781,10 @@ int __break_lease(struct inode *inode, unsigned int flags)
 		 */
 		if (error == 0)
 			time_out_leases(inode, &dispose);
-		fl = first_visible_lease(inode, new_fl, flags);
-		if (fl)
+		if (first_visible_lease(inode, new_fl, flags)) {
+			retry = true;
 			goto restart;
+		}
 		error = 0;
 	}
 out:
@@ -1968,6 +1974,15 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!leases_enable)
 		goto out;
 
+	/*
+	 * Don't hand out a new delegation while __break_lease() is having
+	 * trouble getting the previous ones returned.
+	 */
+	error = -EAGAIN;
+	if (is_deleg && lease->fl_lmops == &lease_manager_ops &&
+	    time_before64(get_jiffies_64(), ctx->flc_deleg_blocked_until))
+		goto out;
+
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
 	/*
 	 * The check in break_lease() is lockless. It's possible for another
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index e909db319067..6b5ec34c9b6e 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -37,6 +37,7 @@
 #define LEASE_BREAK_DIR_CREATE		BIT(5)  // dir deleg create event
 #define LEASE_BREAK_DIR_DELETE		BIT(6)  // dir deleg delete event
 #define LEASE_BREAK_DIR_RENAME		BIT(7)  // dir deleg rename event
+#define LEASE_BREAK_RETRY		BIT(8)	// retry after waiting for a break
 
 struct file_lock;
 struct file_lease;
@@ -158,6 +159,7 @@ struct file_lock_context {
 	struct list_head	flc_flock;
 	struct list_head	flc_posix;
 	struct list_head	flc_lease;
+	u64			flc_deleg_blocked_until;
 };
 
 #ifdef CONFIG_FILE_LOCKING
@@ -515,6 +517,7 @@ static inline int break_deleg(struct inode *inode, unsigned int flags)
 
 struct delegated_inode {
 	struct inode *di_inode;
+	bool di_waited;
 };
 
 static inline bool is_delegated(struct delegated_inode *di)
@@ -541,7 +544,10 @@ static inline int try_break_deleg(struct inode *inode, unsigned int flags,
 {
 	int ret;
 
-	ret = break_deleg(inode, flags | LEASE_BREAK_NONBLOCK);
+	flags |= LEASE_BREAK_NONBLOCK;
+	if (di && di->di_waited)
+		flags |= LEASE_BREAK_RETRY;
+	ret = break_deleg(inode, flags);
 	if (ret == -EWOULDBLOCK && di) {
 		di->di_inode = inode;
 		ihold(inode);
@@ -561,6 +567,7 @@ static inline int break_deleg_wait(struct delegated_inode *di)
 	iput(inode);
 	deactivate_super(sb);
 	di->di_inode = NULL;
+	di->di_waited = true;
 	return ret;
 }
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..02b0f0687afc 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -129,7 +129,8 @@ DEFINE_EVENT(filelock_lock, flock_lock_inode,
 		{ LEASE_BREAK_OPEN_RDONLY,	"OPEN_RDONLY" },	\
 		{ LEASE_BREAK_DIR_CREATE,	"DIR_CREATE" },		\
 		{ LEASE_BREAK_DIR_DELETE,	"DIR_DELETE" },		\
-		{ LEASE_BREAK_DIR_RENAME,	"DIR_RENAME" })
+		{ LEASE_BREAK_DIR_RENAME,	"DIR_RENAME" },		\
+		{ LEASE_BREAK_RETRY,		"RETRY" })
 
 TRACE_EVENT(break_lease,
 	TP_PROTO(struct inode *inode, unsigned int flags),

base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

