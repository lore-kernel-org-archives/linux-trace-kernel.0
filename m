Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590656;
	b=g/ioZXZaLoaYoVptnqvWGBFXsSeLz27ctBkdNILI6+g3R876hpUAEo8/wHbC1wwL4Rg7
	 nwA6GePlWg9P31Zn8N+yonuK/mIs/hXSORec+Svq8nV5NwzF0Tgycae0zebfyp97bLaya
	 673ycsw76FrnssbrD8ZsBJvvBcegQK0XZlc+4tBierSPpoac+jSFs6hpuYdN85Bam2nDF
	 mci9NHfbMAt/Gp/Imzo/UtYKJGASAxnz30hsAxJl6k0Ng+MNOZC6jrtJ95JUPZfc4LYGd
	 V2j0OZQFkRAJ4bvVG/RHcFS+X6+qr9GBYQ4hLfEdXseneOxsOYFuUYE2zeKWU755sTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
	b=FyPuN4cOJ0qp/ZTgVZg/qqp89qshnrw9h7qvGagzeQD6m3wmggMkXrlSyXbu745Xnfkl
	 fri/NK9FVxJQ/ejl9zl+vhQSw2yZIsJdM7VTUYbctjq4HnGFCzarx4vHR0NwbgFPQ4khk
	 wz1tFYNCOwgAMatXN+id3M1SHZgKvPNgBvhCxYdQkckF5mPO8kC5nGTQZCwMTctQr0LxP
	 xTTR9oBLP32GpsVP2wp+AffeFlISdR3bI92bbXxnjZrPv4h+Eq2ADO+smgQa/rGNzagps
	 F7AyvWhLgFwNah+CmHPY9tmeZofdOuch9iOkbVKCFUDIKv0DDAn0ieCc8tgRxd+7Tcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEFC60A382F
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEFC60A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so677853eec.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590654; x=1798195454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=JM0bTKZrSyweJdWXAhELFSiPlY1QTd6iZWSfYQ6hQi6XzLXJ3wF6FGgPWXVqZPb1eG
         nFWTvPB1YQn2wDUkjwHHZnSPOkvuuvZPytSVKJe4KHvp/hAHF6mzBqAzVWhhgE/pJnZ9
         vc1xF+hAkPNdSEkYWBA1tI8OOV1sl+bPsCgm53jSdXQWrkJnimCj8Pp3uxL+zA5QXikV
         9dFsz7YG+htAFkeA9nOQ2uo7GImakEGwtCK0AJv9/74TfD8sQYj5vGAbVIHh5DW8ypyf
         JirrMfN3upZudadJr72dvuCyVKSERZCuK4QVgOvJpeMmEo14Zj0kDNC+acuRda+PLxAH
         UwQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590654; x=1798195454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=RhS2UxWuPIz8a9S5Q1RPtptKEgezSSVz4RaL2FRLXn1iHyzk+AstzKtbYJdl3QUKvI
         VDJ6gMmjFCHR28p/Iv1Vk/gvPtO90biFVWD97oNatoqN1A6RW39GOH82EXHZhFzrPgS5
         Y0RKZnpTVjUycDdiduyeXTjYOHD7Tjk0g7wnBXO4lgQ8QnWUJLPJaQP/d/6UbMt8CkU+
         bta3Vu140d/XNyZoHzdTPWwvBnzf9nACqPYAOEmQXtbJG88fSVNtaTN+hWQQLalh0gqu
         CIcpGOJ/W/p2m3iiDig7c1iRSMjLSpZuFkDYhjCBBJBNT6VIyhUEFBZSY3tuPNmal9Wv
         KZ3g==
X-Forwarded-Encrypted: i=1; AL+hErECzJcfXAOxmtTwPfwNMSIfaqEVw6hRtRBprn2dF0Gqit1TYF5zMqEMFuu6xUpLnaw/vAQfB9ip7wLgXviynRP2X5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJL7xtH8SIFQgt+UIjBuHH97Wx50z2kUZgUnDU52X/JMZEKZGp
	h1O1In9UmRyHbZI6NHFLTJrevyDAR5Vu4f/VmW6hShp6LrI4j0eTxa4+
X-Gm-Gg: AZFdTZdayW4cRxKTqHKcSdVrlWMRW2C8ABANa6Ogm7BawfrMSR5VjAP5aQKCwH7npjh
	DehzprpniEmFhVqsrrIVFk9Sg3PWhY8l83sSFMHt+90TUWY8ikm9+mqt4OsCshFgiNbYTQjJkIt
	aIiIjKBdN9UB44KW4jvjm3UKqGEM+MvnK2h90zYAaNuHmFZX1Lwudx3FeLS4020iiA81CZyPksa
	syBPhEUt26F09DVOS6iesUdgkO22A7GuRTbrpz2BYKdbdl/URZbUgIUSSm6d4XHvfQ4i/YGRyKh
	veaNjoAKknLif/m5EibSRQtrcmTcRla/lmUk/6Nzo0wdgFhHiryWlOQ0bcvokoyHAYlauHL0ghG
	AYu+ekQVGpcyj52RsCrPPZvwV4VPRlTn7q4in79tMc/Kuzi/YEzxj5zxgxksYtlKQdCAd61gF+e
	74FZbmqzo9jw9c+lKYqmN5xOq/V/OSil1MrR2QIpv7/gfqrNHKOl4/bl8W/66L78V9o3+mRU9P3
	YYr58ekO/TyCvMRjjOUIWyj8rSDKbvCfXVInNwn8iKjfxLaRQHK9rJhHwtune/7Webz/7Flp7Vy
	p29MgbQDN81L8YZcCGQQHx3WUxpKo+1bP/ujwOGyfXsNGNjSJP7mDjRSLOAqGq7lPSiKvDVXwaR
	Ld/PRhvT7jA/7nZJHrw3fDRxfCAtTMop35ICyDNcuTZmZy6VCwS8V4w9tChc=
X-Received: by 2002:a05:7301:9f0a:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38a72585252mr6448074eec.6.1797590654464;
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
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
Subject: [PATCH v7 09/10] filelock: enlarge the shared delegation bloom filters
Date: Fri, 18 Dec 2026 10:43:54 +0000
Message-ID: <20261218104355.47010-10-dennylin0707@gmail.com>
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
index 87dcb4673d73..671ee93b2d5b 100644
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

