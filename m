Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322370;
	b=3f68bKp4oLecPcPAZYsaAH4CAgJg1mk+pI8YiMfuKI90/nNOII/0w1WV6FiKq2QUWMu/
	 WGIBuhlIQk0YN+YohmPwyS2FaQn+2KHEzyFNcQAdn6SNCt8aCvcUfkYuPyJbyfM9ImS7j
	 ojx4KLwWS7vaod27Kc/o0B58Nvy/3DiMm8/rhLTWJTtfkYzzgZclU4L9go/ZIR2WxoHLs
	 HNqCwuw6Qb5YFPClJJBVv45RMrvnBi7mpLCx12oWSq9pgMF10Iv3wjN2z74PfFnvYojoX
	 +aDZQ1YZ9DZ4O+J41boqdO4Rj4IYgK+cbSs2tkmDkGeq9/fYlVrYUJuiHqca1H9AjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
	b=nHMrFQEAtmBibyI0pIqShLsKH8QMsyhj0ffkSs6Bp66pIwV5S0/rQ/SSYK1NfhF78lpP
	 UjtV4EyFbzxMBspuNIccNGutkBDaZEGwDfUK1J2suecwxb0esvTP+rnDCLkAkZNTSpmiw
	 VfhHFtHZolMxooY/unkyWE7Qb9HKWh3AgNob9qlgnqbuVZKMkJwwEtmhOEIYrFCYRQip0
	 B//NVNPBEk5vNgb2cLLVlyaXTEpj0499NB3f8d5VoO4YbPFfahMmJAMyzeXx3/+PtBsuV
	 ZP26tong8YqYzFA7rewXJFgk8M2S/nl6ehv3CHy2pnpAhjTEI7FbG9GvIkQ8PZL/5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27BB606A6B0
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27BB606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so95300eec.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322369; x=1797927169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=AKhYdWX9FchYIWQTPvMTwDXEbXPLEtOnf8rw5vnuYN+/lVdQvY8fR4JQphXh0aAhhf
         xQVAiZXCZZq8/Wx4JFnhqPBKrovJEVOlXYLV+du/fsWoU69y0uFXXCMMiOyqr3LUqetT
         SH1/1x4epU65WFXLmQ+BQEIg2oZPepuZQL4JO3badk9wteTsRB7MVqb0lHZ8VwgTPFBY
         hJNM70pJafKAHWl1w6TihQ4zYkSLVPPqJZBAxZbfsi+Pc9yZqL2B78OgRppH9scH5IUG
         mfi9e/M2p8vHZ/9/l+lRm5vahvTjF9D1t2F8jWEl6KcTH8FuorqU6dtdIfcjXk1k1ZzG
         mCEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322369; x=1797927169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=iNt8ixchy0k/yziIDRwx6GkxFD9nqNE5sBgQTT+dhj6AEkRtzpSQAubA+IhdJQDqLV
         uM0lUl4Q4Z5H+c/81dQruQnE3BJJs1o/CMCnRKJ4RAeDOmlWcoT5mcOA0lnKKilsyKsW
         WAQYNby4x68ylih5sXUaKWCK3lws5IxFAsodt7ggnPQDtbK54zuh+FuGq50alNHoGI+L
         FinoCdgASfnTsg+eqshJCvRWQvuzOROBjfJkEvNiZFjjtmqzOcNR5Lbf4Ckk86VjkX/2
         SD5aBQRt+5MUgrHKndgYYDTlggOqToljlPbnhf7ZLGZj2NUi9qkiXLT63LAzgzjUV/Te
         WzRw==
X-Forwarded-Encrypted: i=1; AL+hErGoTYy0vXFqQDDwORzejBm2eueHyBvn/ugsJE4msLpV1rhr58LZtx/PSfnZtdkMK2wxws8CIBBHP8AzEjheUjxccRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbllIF8OfyhBK/q2WXlO9X7H6laPDx/mD9GBn4SGk7ihVQNMof
	4K0RHL0zGWRsBl+BslBb1fXw8Uq7IBP9raHmY+XJarMZDY6tQCrJOTlS
X-Gm-Gg: AZFdTZfiN1yURgKw6t1MrpWrc7p94S/+Pm7x7i5cC5kl1XEjIKHaavOKs7LFaS7H0Yh
	Qzs/+sOrlnBl///VBIXZBjqcgrvoeWHCkzNQk9VqzM+PFdJEaGCrTZCbf66OT7PRy23oc/3caud
	i3judW0veRtyfa9cxyjgDwonYMQeVICkaV0jMRuNQfPGT7UWLT+/V1ioCJ03QLkAxrLrGAbV3k3
	0OL9LdaHFtgzpvlae8b5v5S49kFY5KZHuFlXtvieCqyeRiD2QeIpNETUXfVgeL5jZkPSb2IwG4R
	bJSzmMIXBR8jxNz9IzYA5a+P5Kcz9LaLubCuuH3rxxHpQfhVc9dx81zZInSD75aiHATC1CKSbgq
	lVYN3oAjNsgGBim3Vsq9SYJnE3V0s3oLaJvfEmzSQxM05TSXioAjiDqVTYW++8tJ+oKHAkkHyyp
	DlNh9bCoH3UoQN01cHmWz+Ae9TIJbm//3YpxNH5uLck1iGCO64nyifP6Wp3864tGU3dX0indo5s
	g47y7eI5jmnzMDs1hnyZ/OLf91ZF+0MeOrcuza/0/mPG94QEAXhdTbHvrfRRxC0yBITse5EqlWQ
	O4PwUtRQJ0vA1P4gzvomvjCqrq3QlcUvAYCutdNLi8iwf8qkP5g0zmA7cjHbrZyfgN2uXPylfzy
	dx6heZeGbqDOtgcdXtBp2nGMojf7bLfTlUfaGG+H+u2J4AlFyh0O6Oa9S9Vs=
X-Received: by 2002:a05:7301:5f06:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a40ba74b3mr2018892eec.28.1797322368955;
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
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
Subject: [PATCH v5 3/9] filelock: block new delegations after a recalled one is removed
Date: Tue, 15 Dec 2026 08:12:25 +0000
Message-ID: <20261215081231.96219-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

When a breaking delegation is removed, record its inode in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 3435f012195b..640117dad3ca 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1629,6 +1629,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(delegation_hash(file_inode(fl->c.flc_file)));
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2089,6 +2092,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out_setup;
 	}
 
+	if (is_deleg && delegation_blocked(inode))
+		goto out;
+
 	error = -EINVAL;
 	if (!leases_enable)
 		goto out;
-- 
2.43.0

