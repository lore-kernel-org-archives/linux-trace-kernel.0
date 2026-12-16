Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433666;
	b=kDZFAxXeJhb2mCoKShytUFyccAotoj6usao53EGec3RayjoWZ86ijmvLEUOKNwM33x2c
	 QPth8LFUvLHcUmXYuGQMZCLISbTuZDlm0vUYhptozvi9WQ958oiZ24IN3nbcarAVdTeLb
	 ktrPLUyvw+cdH0za74HhjyB8bsTLclbiKuFJ4azUL41ZzBZIdNyY3fAWri/7pFCDRL+mv
	 e8yi6xjjbjvRCKnew4DsoElnqZpCeLZyillIxD9eLSuIuQVnZoD0Dnqq3NHn9qwHXMujQ
	 u5wxnGpqygf6ZwjwikFv4tft1cu5L9QLer1MoegBKhfQ5ACJWFPvWZ/TwxZd7QxdGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
	b=ygqCC6P8IGKU9W7OWxAq84byOdTk0ZlGy3Tjq3CG3wCCBGwMgiSHWmX2kXXz5WgvQBjQ
	 EbFbnBBi9zs1tf/dFQz83WiLkFV30JrnD3iIKD3lO6UYaSUlxf1SusnSXKuigpTMrsdul
	 K2jQTt+cuinE5tzWI6QM8sWtrn9lhV9e74k8ey3As/TXflbLWh6LEVHt+1Z2Mbf/IldrR
	 1PLylRrj0RUJXRcOSP4hAahCx0y4iWsElbOxGP0vhBdzbIK0JhXYdecZ2BOHXRN9CGXXD
	 U5LO6EpFCgAjQKMckBSYuaH/sTW3sdEDjea1+HvvJIoVoal/SjkfWudgknnbQMbpW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA15A606A691
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA15A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so492808eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433665; x=1798038465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=Mind26rj1KJba5727Gnda6A5PHPi6BNvANsfnH1jf91KBVXK3jWaNpxoLMvIfk7R+Q
         Hh+86Xo5rRhMs2XWB3D6GNMcVouUBE+Q+OrozJG4Yv22cOgoO3hw+RNKLGUqKTOnQmXB
         oBEPos9UMorLMhy+XtMKZKlrC8K5GAf5X2yZ/rkS5+EAY+h2iQiZOiBolBoD2BK2Lc1G
         Hriu6lqqUhqbeKH35EnbUgSpSydJa+0O43ZCsuTiWRhLv7dPBADwFPf/Jh8Il/EnNR03
         RIRk7iFuyDk4BW6dgeYaMAWe/R/AAxLWypCTlXMVy04OzStqNghK+fH/ATntewkDJ7aD
         6MEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433665; x=1798038465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=EfjP81g4g4QRx/f0a2fOXb6q7VRF5QopIfhIFYFz6u4QMJeBkf3xgFRkux0j1umbvu
         OzkcKtQGLOWwJcs7imrULCzs+X79jnrExcnhONd0TQMIF8BlcNCwifH5y1D6Vf/jMv7N
         r47SQnRtg5miUmSH/UfC9OCOxqPVUHwnlrEYA4d5+kg5xqHwrFC+ANh1WKXshJSV5TcC
         N6Qm+JYrbj+LiB623a96lpiHifBANfNFVU76dh26VcfVMUzNZluJi3Xex8ozmDiSLoLn
         j8GuX/u71DQBezJFsSzYPSt1KzdX5cnpO2VehBcQttJ2QFSW1zUoxasuybgzFNydNAcv
         nbDQ==
X-Forwarded-Encrypted: i=1; AL+hErHRoVbP/xcc0hDp6Ac322TB6GFniuYJFjCPDMMMaFmvK8OTLeLQCq3qN7rOzWnP/iprHL//bn1tYGVBNO7O2WaneG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnOVZm0KMzi7sILwR70NZ/F97YfvsYrHmWlN15hLeigkxur7bX
	ipuBTbWm9YFxH7TPVG59CtT+ZvN7vUTnZsHAACukYvHk/HlSvBboJ/R0
X-Gm-Gg: AZFdTZcA1GY3xHX27UbfPpGF985qUUNkYU7cjK2WTgZWz8vcQ9Vxg6J9cAVqZw+R063
	iWO6gfnhXZaDAn3x/W8AHXFB8cFIfz2Ii34f1KPtHF7YImQAwHdZ1o9HDy/gPYA8koemEZ3q4b1
	IAzIhQDUCvZuSOLfAa3xnQQ+KYtgVsaZ1xnJcyKk5fPqb58Su2F3+VfomydtGTXXPbhBigV92BL
	S4xRjnJxFQxRC4hu6nrOTcb+w/Rpb5SSIVBAZi4/Z+2LSoZC147G8/UYtoNAcfa0d6V9DSK8/YM
	ZNvvQwRQT78YiDMRXu2wmtr694wVJtNkUu2fF4SrxDgXNASTg9OjqLC7gRrYTXNRQC4AgcRHEFK
	hXuzn3SYbBNAjzkSsDdaF06qojdz7ymRodkDSmftD/eEIWC2nC1+7VQXVwLfv0JHoPw+3nww6o7
	Zrfl+XWITr/fwKkJPy+0vx+2m8d1Gvg0CmYKF4XTfqhVau7e/9UO4HQoUTuqPI+CbBQ+OWVIWSM
	GX/BLjRvVGIgBoR9MoW6elTA/QCo2HNIMhiW9rfFOx1teGSTXxGHYONlQJWY0YZ7QItQhU6/UjU
	oOzcqRgqpvhpzp6VckNaFnKTXfnGYsEw0IZFfIqAFgIA6zwHX0WP4yU4ec7trE610Y4gHSroq5L
	OOwfHpJPn55gS19kBjknzazJ4yRW+ZmBs88/Tg7VNbCLZhjmxXwPE981ExyNuDME8Ea4P6auRm1
	PNITsC
X-Received: by 2002:a05:7300:8b86:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38a5769f9b5mr3490038eec.20.1797433664714;
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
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
Subject: [PATCH v6 03/10] filelock: block new delegations after a recalled one is removed
Date: Wed, 16 Dec 2026 15:07:23 +0000
Message-ID: <20261216150730.96063-4-dennylin0707@gmail.com>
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

A VFS operation waiting for a delegation can see it returned and
restart, while the owner obtains a new F_SETDELEG delegation on the same
inode. The new delegation was not recalled, so the operation can keep
waiting for it.

When a breaking delegation is removed, record its key in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Computing the key may sleep, so generic_add_lease() computes it before
taking flc_lock and keeps it in a new file_lease field, fl_deleg_hash,
for when the delegation is removed.

After a recall, F_SETDELEG on the file now fails with -EAGAIN for 30 to
60 seconds, also for a holder that returned its delegation at once. As
in nfsd, an unrelated file can share a key, and a user who causes many
recalls can fill the filters, so that F_SETDELEG fails with -EAGAIN on
other files too until the entries age out. With leases disabled it
still fails with -EINVAL.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 10 ++++++++++
 include/linux/filelock.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 61f33e70c873..1ea8a3809004 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1640,6 +1640,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(fl->fl_deleg_hash);
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2055,6 +2058,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (is_deleg && !inode_trylock(inode))
 		return -EAGAIN;
 
+	if (is_deleg)
+		lease->fl_deleg_hash = delegation_hash(inode);
+
 	percpu_down_read(&file_rwsem);
 	spin_lock(&ctx->flc_lock);
 	time_out_leases(inode, &dispose);
@@ -2104,6 +2110,10 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!leases_enable)
 		goto out;
 
+	error = -EAGAIN;
+	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+		goto out;
+
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
 	/*
 	 * The check in break_lease() is lockless. It's possible for another
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4131599a14cb..ed07ede323df 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -150,6 +150,7 @@ struct file_lease {
 	/* for lease breaks: */
 	unsigned long fl_break_time;
 	unsigned long fl_downgrade_time;
+	u32 fl_deleg_hash;
 	const struct lease_manager_operations *fl_lmops; /* Callbacks for lease managers */
 } __randomize_layout;
 
-- 
2.43.0

