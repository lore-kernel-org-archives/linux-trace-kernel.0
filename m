Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322369;
	b=XIrkTW75nzTAzPLvGHmtW0BoeZ89+53D4WUy/H1QMrHefHYuXzAm+nmF6uGTDOjnTqq/
	 Qc7byvYft19hyN7/b1CqI2dvVk0B2/U0uN/EJGgZi6E7yz8v9zIhj0A109Y7IIv+xdwLd
	 +TzmQAh/byMnLv2Ag/grnNrezwSpQAe6eUFkajX0R0Xsdnmrs+aZ2Toio+x1FsoCQzQY3
	 oqLqt+Il0dt8BL1Dh4U5z/b/yAr83K6W246U6iqihHprpWVFaC3zNAP91qInl1HzaaYVX
	 czYVmdn3W6SgnYxng2rpSnNF0D+SKEarmDX8F0Hopd2u5jFVtPbfsSjXUnc8RXw99Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
	b=JxMGa02kaQZ/K0e3xFOps9FAIdwsP4ClBOqFx0XCnL8YGUlkaied+dCFtm2KNuaaimq/
	 AEnuABd91uacY9oaj0+enO5KjRD6SuURaGv9U78CNApU8nhwvax/S9q1KC9sbGGEVco1+
	 QRDwE5CBPPy92SiFllSxTZITI3oQwsq4IApz4dSe/9lkivVIo8xlDFQcUaq+10Aix9LWJ
	 +gzdNV4lb/WmobnN27Kew5f4YibuR0RFdmqxS/meYhSnHDNGWbmOeqyGnajnNaYsNlEeb
	 gChStcCNaC7C3uyKyeWUBVFiqpXnY0j2eXMQbXdFUqoKGYuKS4avOWSoARr516dpdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0013606A69C
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0013606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so88149eec.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322368; x=1797927168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=o2nMS0kHgeSJgzqdtax052dBvbcW/u2qu2VSEwC88gL+YGaOpoRpDsohF6CDrCWH/p
         adxfbcCUVKAMgu525g0k1KDJdTeTpImCgAOSIakq1/YaQQ88gkGoJ1qxr1+60fnmYzgY
         j/kL0jAJq7n6tyldZnmJ0I2lBb8dHiZKf3I7ANdREp8OMkyyAoUmvjjIz2vGulJZGIOW
         UfA+7d1k4C4MqzgLrWXQSsX7Q7ytKj3MC/pYONlyJh2hEtPQ2+S2fnj47xVQ99W1kcnD
         PAxtO+/OlxFJRmfYxdrERd3ETYZKycMPMrLmy7dyYYG64PpXLoRDXsp9Az9J89g5jTPZ
         4jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322368; x=1797927168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=B1UrnDJsOfkR2BKT82ixQp6wxJ0sHgQq/z+OWVCJA8TIsBd/49aycVzirDpzNWiqHR
         nrULlDHVsxtKb32e9acSTM956O4Vpm05PRZV+PODCkiwo1L1eGzLprmY1C4H088HcMxk
         ac3u2ehkHhcAAk9vHeSjCW7lsNat/UyzkjS9TC/2PxlOO4EAueWpxpfpSKctz7mF1TWV
         S3/Iz12t/s+ea9ACAAi4TMIyWD4063yxMYTgvtWse7Y4iPlc+KgCFhSzVN8nMzWvNCU+
         2AnN16BvTBBJIDN8yTc8cGXhizZxhoSakcqPQQWcDiqjgX0ai0cNS4fTgsaG4ve/dcvw
         JvBg==
X-Forwarded-Encrypted: i=1; AL+hErF5OZnzr/LcHRe/naT9VWZW/OAgz57oYuvKMmzkmLaPoJXdQhA0Yjm2597dGSDiqP2yPzk6Qp4lZMVU9iOFdQxUTho=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXaTh7Jj1220D9UPVN3XJcKV5U7gw0vmapktGjTTixpRRHMpgh
	j76/cLGlpS03X0Yv9dk/VTYguEUwCDvu+WxaTHukyXf4FZYjOj+HYLvC
X-Gm-Gg: AZFdTZfyH7tcja8ZeyxfyZ1BMjXegDztw8j3IGLRiYyIwOgWPaVl8V+hsNPkqkeyxuR
	p0OkveMNBrTBbiVYXTg1OShpKQUIb+ykK8I167CSuOyYa0MWTW48gKMsKZ6j0Ush3ehpyddZIaX
	e694Jrgg2Ws8ph5jU++aAfRXB4w+wFatNPQAnTqGRB916ez9bwwPmmUXFYwsNy+zaiDn2tmvJfX
	tloY9PGTDzQqLdFPOE5P6hn3ZAXJztYGAIcBPoXRyWiKGQGd4Yxz38kVbilyQB3AtVgj68F663j
	Rez+wT22i6+roKTbq5hPlRH6zl9OSHYPv/TCVpN8D0sD1yLfFJrKJ+wjSZbZ3Vw67s5UOkPeg6/
	Y5pPxcQM0aqGGqEdOkCjQSYyN47gNuSUOFYbtrdvbZeO3sjPGBe94IUXZUwpT9s3qSLMC4J9n4T
	SdMpgSA3aStU3lodrQyM2anurmyXNJfn+imnaeuz9CREDopMgnEPD39ak+D1Ue9jtFv3p50FtT5
	OJITK1mtHm3MRdh79ulrsVtdYtwLy5448OA1dlXPEP54hBL7ITLFKWQ45rqw9lXv7MjakLHz2eb
	cljvmB/IZWFIQmxVVi+2Vk1x4ZgPXIYgsLIPvtOa1OorMDwa3XsY8wOgfMhAC5uiyDTE/Nzylsr
	FQYcUNw0JmIkBirinqG5HEJE3E2y5Pr7Q/sl7r0t8my3ztBFFa7HwbtS3EV+4F9FO4rXmacYRfw
	hbr5BE
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr10401905eec.24.1797322367763;
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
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
Subject: [PATCH v5 2/9] filelock: age delegation bloom filters by elapsed time
Date: Tue, 15 Dec 2026 08:12:24 +0000
Message-ID: <20261215081231.96219-3-dennylin0707@gmail.com>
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
index 2030f1b5f994..3435f012195b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1514,6 +1514,24 @@ static struct bloom_pair {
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
@@ -1539,14 +1557,7 @@ static bool delegation_hash_blocked(u32 hash)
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
@@ -1589,6 +1600,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

