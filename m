Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322377;
	b=Lx2pB5VuDq3Q5VZkjR9TbpOPwnIf5jJO8PpALFlIH+/yp8afu+H/3j5yTXot3viiZkR4
	 JBejlNsXOJAN/TkKmWzFEGD4pVvDMMIhR8QRyzEaobuLrwNUAl4vsB3KOwfPkHlPx7N3n
	 j34B31eeW5ubtqRGjj7Vy4ccVEBJVBY73pGKqVgo23bBjtFlhbBqAe+Xn2+8I2Es0p+hL
	 z+LYgybB4HiHSswqYhE2gNGBzoLoK2Xx0EuTEThySDFPXkQxnUChNEEyxgt4zvRPzGjFP
	 MQ7TAiAVZXE62f1mk/qlzzvEwucHNptfvdOvdo7p4a8JlrQHvmU9ztJ8Vfx56HUIi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
	b=m9U9h3VPhJh8aP5H9tUd9TXQBX6ndvNheM0Khp0FCg7H+uV4a7nA4V4yh0BsDfNWAOGH
	 fHP22dsZ2Pv8nC0Opmf1DSCn7GLQWBwicyPWTYkMYQgFNlAN/iJXfbXPM5axDbtujW7UI
	 T/qa9dSY+KlMv6w3SiszvrF3vTSNxUUtSEYvvXJeBfjZVRGspoagYpnRtUVtnL+ICQFbI
	 JIYgL5K1nZZEVaiNgZHaHbMiSzml1nM/wcETAs7XQsGE1+5gzxwZjVqXsSwz0xtyY4X/a
	 aIwR01Imr/dBlC51wI2IsE96bqgUrBrHUhZ2B5qB/EO8moYjD1ko5OtJMvTk8Ns60zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5E160A383D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C5E160A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so107232c88.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322376; x=1797927176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=DQH+GLN+WbThNXhxERBxKyFZwHeycot9MmMRdDcJiIef0eta2EEvjXtErJ61stP4QZ
         /p5XHbt1KhpIp6t3gVYFXxIzH1rzqIhU+AKMAoz5FtLRbIJiAFelmf2KA3p/RGCUoKrB
         vSw4MUaTRnISv1o9rKOz98G8oZzFT6QWYb/q/ufalP2sNHJ1KCovEgUcM3lxk4TLd7iI
         GUtB+7hCDOD31mWSSUJzgo2T/XE/3EI5IpnVXMoM2nH6+C8BMrK3kdVtW35iZFNUgPzd
         8aR11fTFb1MSzfgsHtXPcoSqk1qY2jBiyHrzrBqYu6nYl3KA1e8NiuNchGRxuKHgVhzS
         dxFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322376; x=1797927176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=q+fjbk9jc2mNyt7fwe6BusE42BWRILk9AsylFsJJTVwqUUx9Ad6sSn0Fx99o7A4cyb
         ZGOeF0DHgxChQElPfyRxPoBZVGLwETeuI4Jw2uaimJkPrt/BCToBAixt4gE5jvTreweG
         GP3YWcrAVwTXwNYPxwjXoKoxtGIU9/r+vYCELKHJLr1SdtkA1sdme96t/zVUJUnpkrE8
         nBrDj968II8vf45e5b8jcj/gle3TXdGKlwurSHQPX4gqWEuzl/bLOdPGxlOO4CZYNaHp
         DlMoiFtIKc7nGmVYFsMOvk7cHZz3RNkfSF1kurQTVTRVC+xtj7SNL67fbX7KBKx9Ci5d
         7I2g==
X-Forwarded-Encrypted: i=1; AL+hErFieSHDwKZ2idaGjxYHrCJEdYG7vM5UA5ULVRf2BqFINWdnlkjsnfUAxbWYnp6nYpfGUOpY0zr6bThhcUBLyv4zo48=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxlKMZoJtfrDbnkTgc5Vg8xqyKm5Fh/uX9hfRCEYFhnKu10WtQ
	pww34dc8L6rLVQQ3i2/gvtr0w42l4lDTtkwtKS99itOJnEl745nq4X2p
X-Gm-Gg: AZFdTZe8Z/90UDdrTLb3AMncq655zU3gI8zjrG5fU6ZbkugXqbtQKRaYwSAD1VUNrU0
	Ya2wNlTGlNXrQ2a8Ws/KWyPegaoLLgbA43QKyvr6WUD+17qonykFAf3Lr9CyFJsiPwXZbKVTO0j
	up0y75k+dRhF5AX1BqV3SvnHFdrwCorIjNxYNooGsR0cKqhysmwgIGhFyiwA25U6mzBfulVqzBj
	F80eJS+9eXcMq6wc1vXXHj27B6W2di2R2Ga0KzqwIrEQVn5C7UzRjnoetpVBpjVbkhBTiPwMIJ4
	8YHuN+cscEaOGlnjRBmCTTdoyl+d7aWp9MQwGVRKUgOYoHObKWihi0RUuUaWfT+fGljaw1YSa+M
	zrgKlvqStAt4yyFLoqxT3x+j8yevL093pyjDsTQ9vdIoHh+Ni3zcWy7nH3Clvya5f4Azxvkq466
	35UXUmu51O8M6XJpq5SnUHfGKjx179weEnTrFgx9YKYGj+/7mFs6XrhxGqemEgwKtyLR8qfnwTX
	fRwhs3GnwOOOqz6VXJpTa1pWWNNnUD4v4lhjT64HQ0I/FY5HiWp/9clepQVLhgmRjnGcf9Ai9E8
	Qo1mmLyoRZLWZn1P4VLDwgicdh81bGZebeBVr0623tgNXk5dpnyvYX4v3tFeAMfC03iZX6NNmuU
	UDOM6M9l3KbCax9NOL1C1y19OuDJQzULsqKbSZSCSHp4AXhkFx2AnfweLYFlBciJhhzgd2Cr9ZG
	DC/1os
X-Received: by 2002:a05:7301:9c95:b0:387:702a:f166 with SMTP id 5a478bee46e88-389fc949f5amr9807028eec.18.1797322376056;
        Tue, 15 Dec 2026 00:12:56 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:55 -0800 (PST)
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
Subject: [PATCH v5 9/9] filelock: enlarge the shared delegation bloom filters
Date: Tue, 15 Dec 2026 08:12:31 +0000
Message-ID: <20261215081231.96219-10-dennylin0707@gmail.com>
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
index 6675aae2c105..e9de9830368a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1499,8 +1499,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given inode being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the inode to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the inode to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1511,7 +1511,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1560,14 +1560,14 @@ static bool delegation_hash_blocked(u32 hash)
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
@@ -1604,9 +1604,9 @@ void block_delegations(u32 hash)
 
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

