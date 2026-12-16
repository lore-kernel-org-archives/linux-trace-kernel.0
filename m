Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433665;
	b=RntqOGjev4bI/dJQsGQFXNoM+2CrtFEcC/ImPW3DAdRpx0xOabJO0GOutC1odvCrJPzy
	 SF8STYBU6z4u+ZjKYyNhLJ2fXtb7kRwdbneTq0B5Zzrwzb+opun1zpBL7dpiRry9joqBw
	 q0DVU8kPdxg1mwbB62UsJU/phv6rZtzrIdoEkK+eBJIcsE8o+TbT0C1U5g/M1ZPiTtmpJ
	 JmMZGBUq3YmQkzmJrQhPkSBRZ6SoWL68a8OmzEzy3KqK5iN7i5aLexrOQsP8D7pADuydb
	 +1Bi3mhvJtXAQr3HG7tNiFbiMUZU3nYsgOgFP2Rwi2Vu+derrz4ZvsdY7Hie7vwq5Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
	b=QytZ80RXVO22kGjRJyoKBW3mNNrFz1iITYBTgy2K5HxCX2Ry1SdtWND6psDkpUQmNcX6
	 YDx325G4TuC8WUxrbrg8rgtUGoZGHnQ7bVhTBLo72dUKPPdSW9ki/x3Cpa2MJYC22dEYb
	 HrUSDjsC2R3R6EvQVRgo6DNqVA1Db1gnmwLxHBffSJn2s8CLo9DM6GPUgOSkzW+aWcEGK
	 o1Ftvp8nuFkrvxJoFUdaiR++xtyz1WbQQOnFFYXjRrdrTBb+48e5lPa6APQfxjYGF1LFc
	 xhBejN9yCNo0cyW54uEm+m6junaSEh6NVIinjID6PRxeDPF5B/3Ai5Qf7IjAh/Wnohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C7E606A691
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C7E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so401947eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433663; x=1798038463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=AKw7mLFQ3VPT5bom8knOOLE0EGl8HA2hVVNtrWuXKEHTfYKaYN1jxghrZbJ9m3TsAf
         rNGDmIrnWB4IpqsZl4kS7lqTkslGlBLy6pILOQQ2Up5DqFUEbwl6udTobhPcUBdutmd3
         3o2VC6fKfzKzXjBS8Yk8EnIuRvIb4/UiIrdKyXhGtADQe2/81fwn+tr8c3I7CgZIleFt
         9uIlghniocWzMnsiGaRlPl8mBnTwdYaZ+PPjX0VidmjNXpaZvyu5PM8yFsZ00YpJLWZ5
         oymNAU9kmHXQmAD2Mjix8NR5nzci4pS09YDNw2w6wgJEulvWeCRZHfS2oVy/EUc+oUeH
         HC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433663; x=1798038463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=HbD0Y5ZYUgj/PoPIadA1UQ1Y/kspwtLFJMO++4ogrl3LQXhTazREVtsKE3GgTYbMMM
         aeAQKYTbF65BxG/Q9xKKmMJQ+3yf6WyZCM4ACJqtfPeyvjwjoVv/BEf/yLyi2SVFaBUJ
         fAnlH+KFqzA9IBBp8wZNvot52jdWSpnaZzMML8HEThJ+H9iZm5+ekmIRUdrbhBG3m9EM
         TGp1Peffg+tWO0mNKcDwLFp0oY3Do0csOllQZGmmBLJeBWPkpnYghzE4GAqbdNxh1pAz
         wOwIOorP29flXFv2LIcbfRX31HWXdrJL5F2/K6NZhV5B+Nkd4BHfVwrHRttXyQXEq29W
         8s+g==
X-Forwarded-Encrypted: i=1; AL+hErFD0vff9a5m+/2N5cgSxVe91xpxdIAe1O7M0+XKfO+vI7HPLnhAWpcHINTWwCig2NJMx0j1DR/ft2C0qsSGMXrdZ4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUkDyxRQmmJjk4yGIazKCJtAnhXF8/TLMqJTm5/g1/YIAfG9+J
	oCqWsKZcr8R2TFq8HDyuTl3sdHGVKl8thYmcZ0B/m1lbNw7lfARVXrqF
X-Gm-Gg: AZFdTZek7/yjqFUFn6VnToEfP9ELqfxB5MmMYd3ElwOcIV3+7AzxTnXaVCsPdWj/Pjv
	AIrEO0tkFkjmmJmZ3F+TUGrnRmv7tHVnQXqTix2ZrwF/y1CD9JW/IgbpMtJXUQRkPw6/Jji8yrk
	hTPIqAwsuChjopr73Xqkym+A3BnyzWDXeIo5HY2ojlqYHA5flNX87moTGtaUIRhw4gDXTRslEZr
	gwTBDrBr1W+TJb/wXYUlF2oKEN5UJj5I9WbZFhumFUbSSL4xifLyuwORc2CJG8iM80iqz5xdZHQ
	6dDiF2TDY4pzloqTJT9iHBdFjvmR0YKwZjmtNjt58k0b01Qgn3sGROpVIvrtrCJZmNzkcXjLhvC
	xgpVmsq5L91AWJWlGrqUoMONFyVc7m/BiM9V3cyORCJcTZi4Hd2ptfOSB479UcRfSgKtSZH7+rd
	kLiDpBQHkZ6TLFLMhNW+88f1mz4+8LEQy5H1nTJzCWAnrm/z5AZxUhXi5vrMYE9rAFOCrV/vaod
	1uwx1BDC//ZIxxreV1wqQlBy34QaCxinw6XcMIP7OgqNg8av0/Gc2nWPSQ8fdVAf9ZTZyk+pLcB
	eoSVFD7E4LEgbl7uQP1g7bmINlDHlMb6u17Fzu1sTkKIeM/zBggK4YnB0h5qs84fQzD7TiqyXtR
	qkyCqtNBxmCUgadSr8S0Rfp525hFQc7cMzzsTSxcG7W2lns+oLMc1pry1yAU=
X-Received: by 2002:a05:7300:220b:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a543773b8mr4729558eec.10.1797433663401;
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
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
Subject: [PATCH v6 02/10] filelock: age delegation bloom filters by elapsed time
Date: Wed, 16 Dec 2026 15:07:22 +0000
Message-ID: <20261216150730.96063-3-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 98bbe5a99d4b..61f33e70c873 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1515,6 +1515,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1564,14 +1582,7 @@ bool delegation_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1600,6 +1611,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

