Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590654;
	b=s1h/yz1Et1tneGWi8ii0JcnkiyRu48gCdVgueORXZVTae+orzyD440JysrUiAzd+qvxy
	 GfJqpYbk4fFs8kNJkQALfsdrbrWT8W1JFOPPjeXj9R3PUk3SwXmnlMohlySbLpvQK8NEq
	 zEGr5hQm27FhbAfnF52sD0WTYsQsXPY7JzxxUJ2ueZqJ5jZIQmrbNUQ4ZIvvvLNKWj1TC
	 JZvOHC8xEOijxfLb0jNcUIN1FTui8XkDe7VumO1ZMnK2hc0xv0bRJfwstimalPHDrIjMu
	 dxo79s2n9S//qD2By9r4c+U7JzpgygjBZk3lY6tfgIhuxui38KIx5FLORhyrt6T+txA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=GQeNN63l7rW4KnyQifAPxlZgyp1/YzlC/iwPXE52Ob332OzSM2n5EDUC08KKDPv7HTxp
	 qD7EzAF6XbBNhmSvvZOUbh/tkkP+KzcS2/ngtZrz28JRkBWbormTfLwyXqFBNV+/2fmwO
	 El2BReBiT8T+c5rIoHWm0mJfAvj2ZfaOcGsfGj046oKKl5GgSgLPjMiC3DpauZAUp9/jG
	 xSvRqjECbHPcdYendxoATGNuKkxxgK9foK+lWlLNm9BeMpzG1ITs78nG0sVMOE2btaiWi
	 +zdtyw80X1jLAD+TUxHjNLwOo1GAikNqr8DDkJkDcZ54jk+Cx8OvMbQ6fx4YS/u2BPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D799606A6B3
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D799606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472032eec.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590653; x=1798195453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=oFFxBuwfffRcK8NGR2C9pYHwfSL/uAzAwPI73UEtdZvcWuQUuBBI4cfFIy+lS0sxUS
         Ih4p5m+X2qnpS246moHOBmN3P25V/i9qanhRr6ifjALYHMIVIury6G8dz9VG/a8UTE5y
         w2cylheOTx+pzP84ILzV0NGcXj/y4n4+R/amil8Z9SCV5pZSrE3GJMotkIjMj0+sj7zr
         nIU4In6KvKWczTJ4VhUmHaI90npfZo0wd2G9fH/1d5bpk3vkwk48ZegUMKhgp6WkWme5
         53dhIeUxsf3yiOLh4RlIQsH7joVNQsOpCuSY0jyD1dYfJ1TlSgU07HvAsyChdJYgbIRw
         VjlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590653; x=1798195453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=dqVnv/Us6UFeOpBhQ9wjLkWVQFeVbwH674OFvWCDBdzn3/xTgXnMorpRXzqUDpFGJT
         61mY4lgS3neNGVvLLjQzed94IdNBKbzi6A3ukRTqr8RNw7kz8Ip7ktT6awCAEZpW19sA
         LVSH9qLUJjJ0wmENTNNZLuXwkV/Iz42qlIBFTovtbBsW8bvNKF+EXUGAGtI35NUTtIhu
         2ole82q0ti/FzLB17mwn/S3WllVCMZ68c6bmw2KtM+rzTz4Tula1kpnnib68hTQ4aj4I
         Y6NoxFPHxOeNL6/iK1AA9bW5robYn6No06OQrllbD0E005AjAP2MhxW9e41PHcZcnSDX
         a0Jw==
X-Forwarded-Encrypted: i=1; AL+hErFS3fiMY3ILYZXiSxOlhQ+8dU+VUp9+1/AbqNthRYRvjGjljMpHjvMXoE7qefU0iWlhBl0H3LrYoxAP9PkTmgSKgxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZmhH83uIwO3iwXmEkalwvuhsRZ7p5PwVk14SjV/qmdgDIHIpO
	GPCbQV8fRWP/sJNZRgpQY4ArwMFZTMNH/K+nGombql1SIo3qCKTSAGv9Rw2e/Ioc2Ug=
X-Gm-Gg: AZFdTZdLS+DpiseUNcNtJkDNIP/NBnQXHVtHZOFDX6/FvJV77relctemsKnyVt7HKjX
	nkEjSkw6p71bqvgg+3cQZs5RubnxBiJ/YZJ0JdA6aB2ay4XNMLk2dMiezI0b5oqz5z02y0OS1UB
	AITlTPao5otUw1+UgPnlelZc307PgNsQbF0bkaunZ7vljaIlgY2bPJhbqSJYByJnbMS/M7A5cGM
	V6vid9C0KOjTAoXa3hK7EpVf1rIJK2pLbTIWnotDDqBOX4P6zX8x1+egySTopqfM5C2mwnYpuOI
	PuABNbZctuOawZCgskor0tywEsHe6wlnxh0Gtb2ykNZqaKUEA88usEfjKhXuex+ifsuUR6AkxE0
	j0tv5i/OyMGVAe3JLPcfLB/83r5wVrVHlK2JNpNx27XUJ7I6bP6AXc1jEhejODEYwrETWy0a4ox
	4BbRQRxLU7C7ojztXuiJkXPXoH9PTncpsE8I8r9YbnuwlZrg9zqFeCSpC5b/Usfun26sCdo3Mrs
	oWTVO27KauTv+Zz87OrzuLb0uETbBUOpXSEPpbWX9YSphIw0FnOSIOxBPWMiRFpT15WaBq+1ZZe
	rFSRMaC9YAd4ILoPJc6S+oujEb6E76t+V4LzjzIGFYvQxFhsOrt5IqPNRxJQicu288+JR5B3ob8
	zZ6Fw6tLtcEXp67GCymZ+Ro3msrlZKw/BbqBilzifAiZJEG6xnYKMzGZ9cEs=
X-Received: by 2002:a05:7300:cd93:b0:389:9662:df38 with SMTP id 5a478bee46e88-38a725a0768mr6730100eec.5.1797590653293;
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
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
Subject: [PATCH v7 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:53 +0000
Message-ID: <20261218104355.47010-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

