Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322375;
	b=F/t64UPQZUZ0XGqrPnb7RD6fxOhDyCAFsdusce1R2IcsDMItgVcytb6I921CjQd2+quq
	 ZrdUZ62RjjCxWnBeXrYBlzJ5wu37V3zMlVQPjVii+WA/TJaAQHJ8osqvDTQTVfLBfIS+G
	 M9T2i+8rA9HRdhCGAuBoRT02SMQYrzJprOxl2FzYSwi6qvLhewUX29npNbYmBYxULCIRQ
	 czzqZWggHkwFxzqLwldR5oagFLwEngcztw7k+RDMRAN6JrUu1dAOjb4SSWNPTDlnzNwg6
	 ipzRotW6pPZiOtNfbWyite/Zw5zTEj8EHAn/WBJ2jAhhhFKhRgKWq9IgzVt7PJuj9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=2h0W/NbTO2B5/N99Rx22GJOQsHg6UEycJETNB2LII/mimhbOqSqIckQy28JkEfboVbbD
	 5R6PfAWE0KHuW1a9FFRG3l1fpeGSKETN91HAiAku+zhSqofpivGD3UgYJtszHHJ/ouYKs
	 83Or3RbfVDPA9xUSHaY1TVGnIlVVo5DlJSNLEmjsd0BMp8Ko/ob131n7LgY6w73MtWb1k
	 GGRSbv+ixEDPQTitJn4NnegQ1VOklBbCMkV8uaP/3VlwpQXiK6akJrRDDbrT3JFlfex2z
	 qFgX+Ki6jgvpM479g0lYRbveV4CmyKDxW8xEyKcuZS4RsKoqCM1B+oZxsm6aAZuz1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B105C60A262C
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B105C60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389adbf7965so16865eec.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322374; x=1797927174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=G3Ie06miD8Bc9OdwsJ3OsoBbOTXw4wB5rbIDr223Xz6O6OVhDDttbXcidqMEq/6F3Y
         CGVDoEdgUaPqVkjwc7Y325wJPjofssWD1PS0Ri0ypKEgPcjcAnsXZjy6ZmonycylFxoy
         covjaVJe+WSZmJNQxAvaQFoKWYMzkMYv8NLzPhSrcqJrpeTb+ib5xd0Udo44OYPzQmIJ
         j4L3nohrctB38exEw3sVUp/dJNXWExI4RX9JlvTtFZ81ZDH8q41WQDn6Xq2f23sI7Mt9
         XBXeKExgqGN1kGuCUCJQgPlUVfy0JXppibUf+hiVgI2UkAu9V/UtsXP383+PCo70Ar35
         Sk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322374; x=1797927174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=HpF/CxcXQFb3ZywmjMnQjLldCYmBzm6NtrDvwL4ofhWu30GVrtn/aO2VzRMmfV8rka
         Xz1JUyve3Fh1DKh4dSlWcdAr07oB5zlN/rr6Lz3KxmDcR2lu3xNoQSi8RoBgEb2MOuF/
         AIpMcFjCBxYweck/ABCU4nBoPtClrmKXMBqe17Xg1TeL5YQiEJv0RjDUEfAxUL3036zO
         erskonaKBg3HPGFvcGfqsIZN4YJBwM96oTc7ZE4Sg7sAQ0JmeabnNZK8ga5oToYNmz78
         zDlNWg6ENNidHpdtnRrfvN+yEKDCxBU6t3QI3GGpMiSPbZ/xyJYSKFQUm81nY0mckVxg
         m5qQ==
X-Forwarded-Encrypted: i=1; AL+hErHRadfhZ6EmwcBIUWAQ8s/NsLDgY/ZljtD/eAZNR79FCxaI7y/kILUVN4ZJZxFCyTD+xN3Cx+DFLnu+lveRSB484nQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0970v44Bk84i6tNWCjSvq8+VLAUFnT916pQfw+aSdcZMThyff
	aw6u5M6y1F6S2qYVuYca9wHRBFxVr5jY8r2sXMDPEhW2C4vHCfC7Qx+S
X-Gm-Gg: AZFdTZe/TDpR9Wq7Jrzx0CQY1kNn7l2V1sWs4IejTMLWBjjAG9JvBKJ0Qctoh2ODoQf
	8xgD1//P4Yd7ZkpMrlvuALA797xPPuvtUAjJJeBiV18WQV1kfuPftbPY6WY398BZ/yBDFJe2u7k
	GnkhLyrQ7ODk2ivZLWGmhWRcBg+ptfG93Ej7+b8rCQa6AnUF+P3hMUdyu1Z+VelFdYiQPNZVto5
	bKLaeLQLJFqx9mIeJp/k+yajXyCso2Bbgl8IP/7gpRc41P4ebVxW+H8Rqf1r9gkRsnohtbCcDq4
	LtatFjOnTqFCbrGm8OYOfsvgmFQQ1JfeSne97ZPtSbACi8Tt6ASqUu+dcwPgwPq0zFeVvikA9oV
	ods77HV6hDf2c2JozgvmfsUhlXXBtV/4s/Y3cPzBlE7ajNcgdqY4gMqf+bfCFOcrW2GetVKRwu7
	U36qlNP9AauO4wwJi5eBzLl1yiwPTCGDCgA58ygbUP24KLSXsNZdl3JE//Q4Pit4VCWhhKdu/z0
	cqnC3quuXv6yErlAKTOVpwZ3fisjcdYwdHMvtTa9Lc84HxA+gkFWKiymHUKfdqE3GMiPRGe8hit
	TbOZ9JDEzeNsLxym1NMNxl1jBl4c0LwawD3CrPUsg74x2n1CwF2Dg+st/LUw5sjOLbEQ6lN+gGc
	84o52N179Dti4vy/LzEyUwFms/QA2dYG37uhtx+a4YG7nhzItf+rav1ls5hg=
X-Received: by 2002:a05:7301:410c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38a44914403mr1273478eec.7.1797322373564;
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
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
Subject: [PATCH v5 7/9] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:29 +0000
Message-ID: <20261215081231.96219-8-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

