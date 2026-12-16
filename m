Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433673;
	b=V9YwI5jDtuh15Kyuy9Wn50iho1tR1oTsd7pHbIaLjz6KOW/Osz8lVWjOUZHcdtYQ82Wo
	 oFh9gkwenYbLgODmjwOTpDUreYgJon3mBbOLKzol0pZ9lNbw/uzMYXBqwt/caZFBsMiA/
	 HBQ0BrvercaWbBi76Ze8L2dvaCUzRxrzj+nG4icBBTLJNRwkcKqpEIjOcbuIqeLcPRhpF
	 iQnGP8fxEOJcNfmkhCl81Bu/evUOIsHa4RDlUgPnvBgjorlnBKzyzWWghuNogdbmZeR2B
	 TH+WDGqyphiV7EKJfC62M38v12KgwM+v3VKTaHPnXUdDOHlq30Kv03oAzNC8kfITCMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
	b=fVptNHnsL1QaO80yUkU2QqTbbDrboTk+gIEdX16Y3T0rAvJ9qUPbgte+VRvDgbZRclVH
	 UYrz/HBlKOBQn+tRfwCVi0Iye8q4tlRmKYYP5y+MS4omlCs8CU6zg8e8T2Iz39ap3WZQ8
	 y7zO3SmYzt2UI78uyuCuuuQUYpQSXvgWXkO3RpOZ2cC3hU6s9+/dqseVj6108wDvcc6sq
	 hY5CbxlqTre45ispEDpEFJ36b8DODAyKRylv81TOo+Wj2A8S1G955dKTZFHG1TsETEJ6T
	 rmr+GE6nMpyCh3vPGYgPJYCphvnyCvVXkiJM5dHxWxi6bTxJ6nf+QJi5jLyzDSYOmFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F90F606A685
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F90F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so462822eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433672; x=1798038472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=S+AvYgooSs7dKuL6emELhm5cEzlyWceo6g4w3TqsR99TXIMIHRFkGtnbvMe1hggmZJ
         UN+6ThRDPdb0yaA2u+RDFq4lke/OSc/ylDTpndrebSkgMQp3PeoTmjKc/CUkW2dqpy7e
         4WwY7qQid9IeULCF0EWXnlzo313KxaYw571EtukFh5wmd2FqKy/R/Ifw6f5vnfJkDYxr
         /to8mfT8mGb5ea/CQrnARTsIRhFFnmc+fGhrd4rlVrhD51jW9BhU0GqurAs8EMgYZGZe
         RT3mbU2GalKnvmVx70NlKmFd/o29Ip9JsHEwgZQ0SWkZcqZiL19kmxQFgEzj5T+50tbN
         Lb+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433672; x=1798038472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=TCRhXyN9lBQNuhNR6h/5djVUavJx2Gna5bOXEdwWGpo4tBqMjh6ON7lUMeGXz84bwW
         PZm0tcS2YSXttdtnZpq+v1JTNpLqnkDR1aYB7yHsM0GSQ3+XN00wOffIk22pA2aZXjDN
         twlMVmTtcu9u7ohaQLEqqERslgmYGpZH8jJRy7fPrXsl2sf4uUr4S1z2OcPwXJdfaRQj
         L2/Eks5qJKKGJWwBI0mSCPfYaUQ/9G8wBSxdJTxG+Mtj9GVCYakeIuQbpmBy+k2WU1B6
         ZIWk8mffyz37Lk130LZgRiXfuKtxYuagQIe20mQug1FTTpHxz1F65aYYj72dGqLJ37ym
         Fxxw==
X-Forwarded-Encrypted: i=1; AL+hErFHoRRXtxcn3sZHOGOT5kNweDmQsaGahQc+L1R5FFkM88jn2ie0aiLVYAIVzgap0TFHsuOMTi30HbXocOVfbJ7JTwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt7CYPABhp9ycDp6V7ZXAjjDDkYb0kE60LonsuktOq4ElOui+7
	IfSK3wvGtjpx1ugaIT6TMRHmXw9vGLkg95e7UX3iwmuF6dz5YqrXnZcN
X-Gm-Gg: AZFdTZfPknksE6BM+HXg49MkZGwGD+Voj24dN/Ti05bbXNCMrOp7PIKA4tEKCG+ev+C
	RB1T56auAXBm9Clf6c/7s7tEeYW97XmMXRCWdagWfTwD6DIJCbuxpOpOlNLpOx0mTgkknRxOkyq
	0Unv9OALiSOcfSc2s/o9NtXSn26wCNpw0A37ZCgomjGyY2Upx3CKcOOipADxBxi4mkxWig0ILAm
	vrRB2jy6uipN2SQJEbl+X9yqshY24bQ1IbHW0VFiqyNgw+1xNCYxaSrlr8udNMPc8MzRNphUnCg
	hUY10qtgNI9wVrmJlYS2kg5h4b/i+1da3yVXUyc31Smuq+EXO1s7PwfH8NR03+CuQXpteOwLinf
	PicRC0nnaa3Q793DXmnLSh2twAyKdn84QMcU1wfDC/3icTNm8oVAfiAIfDSlfJHFM1FHi0gUUH6
	5GkSf0r4+GWHCdTUcvARC5gDhrheeP5Lq5Il2vSGtFHyDi0SC94RApZRDpdmT8DOr3fjgov6WOE
	ORu/AgwVC1jLvlWyG8vgXAj5GYAKYE+BDziI0GxcPnQ0EsMAH2nBX8GVnNGWIQoIMPsJBAn4OtI
	DLLEVxum2O/FTLgTMr/dEUlG39qzsiRxP9AKiNJb2ILnBkLwlfycooBBitFwN/9m8VtFN86MdKF
	27ncznxd5tbuxAJjAhrGJblEcIP7Sig8tZgF3XQIiluwb8nfHaaSIiMQTQBE=
X-Received: by 2002:a05:7300:f68d:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a542fd011mr4015249eec.24.1797433672254;
        Wed, 16 Dec 2026 07:07:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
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
Subject: [PATCH v6 09/10] filelock: enlarge the shared delegation bloom filters
Date: Wed, 16 Dec 2026 15:07:29 +0000
Message-ID: <20261216150730.96063-10-dennylin0707@gmail.com>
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

The filters now receive recalls from F_SETDELEG as well as nfsd. With
256 bits per filter, unrelated inodes can be refused after a modest
number of recalls.

Grow each filter to 1024 bits and use three 10-bit slices of the 32-bit
hash as indices. This raises the two filters' combined size from
64 to 256 bytes without increasing the number of bit probes per lookup.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 1e7795a430d4..16c387fc9adc 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1500,8 +1500,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given filehandle being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the filehandle to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1512,7 +1512,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1575,14 +1575,14 @@ static bool delegation_hash_blocked(u32 hash)
 		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
+	if (test_bit(hash & 1023, bd->set[0]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[0]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[0]))
 		return true;
 
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
+	if (test_bit(hash & 1023, bd->set[1]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[1]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[1]))
 		return true;
 
 	return false;
@@ -1621,9 +1621,9 @@ void block_delegations(u32 hash)
 
 	spin_lock(&blocked_delegations_lock);
 	age_blocked_delegations(bd);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	__set_bit(hash & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 10) & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 20) & 1023, bd->set[bd->new]);
 	if (bd->entries == 0)
 		bd->swap_time = ktime_get_seconds();
 	bd->entries += 1;
-- 
2.43.0

