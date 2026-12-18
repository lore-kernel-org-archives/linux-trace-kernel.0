Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590647;
	b=KQ2O2i3MUEX7PD0U4/OXk8G1rdZatLN2SDy2Z51FJ+TrSBiv9EFffhfb04MA5kJuKJPO
	 PAAyUJGbuTzWrURPLDa5zT9aklH4uxH8dqcY9aFE84mVw3oMra4fBBUFA7a32LL42tLfw
	 GW8/Sis+XgJXL788sRa7wojhayvVw1jeF+PJOYDeZsdte1D6GjcLoycGD8ucuBGJlp6C4
	 5W/Wl3+AeSVbuF76NWEisf5TzoY+aCHsQPrfL3JDWIEvwxwR6eVNnK1naR3eNfEEC3lXe
	 0JHG4kvBoGUOItf1u5LZHpXCXi76m27frxrGJx1MybOc9we5BMMogAroKMCBG8RBFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
	b=KH65XRHuHCgnmoqN+KcD+2dbzpnpMmsHICxoIyVKQuzUGuQ0sewQZu20fw9cWsV1nWbu
	 WBq0KkWIc3BQ5iFg/F2YPwaGUQlMeg85nbIHw99kBKfeZHYMD3g4mVLMtL0A/ocXfnSz3
	 ZMz8NZSrSICLMS0xN/m/MWa5vfp9Rc1jHpzkqp+EcXjHemqnr9QqYlRBdhsFej3skbNrS
	 ZA3Jv4NVELt2H/4MuHSQxCvP0aVoqdGf7VblMXv8GoPPBi6m6ec81JwwheTRyPcePObqJ
	 kw3vZeVDmEGQr75zySP0QmiuvKOsrXf+rtBFJUW6RVEMxbGYXzzAsvM+THexnqGT9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E36B606A690
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E36B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so500114eec.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590646; x=1798195446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=kOmfq2OGOCAdHWEBjDeVk034lQqKL/WZqrLhhAsGP9gZ/tQTmh6VbCejxkErNJgiph
         WaYZiv20XQspBDWJGXIVXLLlGOzlT6qjnrTJ/LvjZxxPyzpMwoEbzTzwHWHQVKam7j3e
         p9pC87FaRGTZ6EMHJPQKGCKSiW5EgdwEPdU58/+JD1quxR64r+h4wMN/rOVFNVSh0oyz
         iRxIf7FGZtPJL3RAo3/xZ0dcKf4nTiwdQcTR6YLA/EmOTZzFSfWV7v5KdaWBxFvro3zk
         X4fBU/YPfogvW8mOqFm+ZHYVS6s5XiGDSgf89Wj8Q9GbjjT43A1kNGi/5yGlpHL5YkyK
         5XvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590646; x=1798195446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=1sWxXL70uP18cFLjRUpY7ZOEss0Um8DmaDKMPeTevblwpng8dNpPPN7xlS7FYoibvt
         bIR+Bw+x83crnNQqCm+0pN68tWRU/94GP1sHOndP9I+q2Po1QnQQLE/qLrSgob7m6/M0
         qLFe1Azn2pP2CwO4O+Bn0TEcaszgigvz4W2nbavXuzB/AzRxxcF4VjAqKQKhl9xPzxOb
         bgkCUYRg9lpsBH+rhkBztUuII1xGteLhIEmYR1i9EMyBM+WgNHM6T3XfN0ZbKyWIpGd+
         rNJ8HA06chFF7OTMJrARjw+h7NgDsk5FkSRgQwiezwPOJbsurH+BPyByD9wjUQKt7IfA
         fsYA==
X-Forwarded-Encrypted: i=1; AL+hErGYkmgVv0Yu/LYtgMN/NW5Q7f4658yEdgoDB9h9Qk2yrW9VkgRJTn5415B9A6vreRhMEymQ5jim7NY+dugMpzY4PQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLwGzEwzsW7f2RfvSKZtTt1cm1IOtduTDmeD+wDZCGoEwAHz4c
	CzaeJFNY9oULm7/VJ3PR5DSwZruS0Hw4fZ3d5wkPwSMqEruANBh62/Ky
X-Gm-Gg: AZFdTZfQgCcusVa67K1hFMAiq2Gu5f/kPv2DXRkQD6wRg1a3b90n8guYY3qwADiGkCU
	qq2MNuI6Q7RZ8rTvh9Yp4HE3FUkSXGKCluEcIM8KAdA6vCyloz85PjTwd1WtGX2wntKBNJEs/HT
	bCmSH1Mg8n1Bl9hW+Grjqzjvot7K3ZCPy3P0gnm1mL6LIAbbN37OsBsHpKVn5DRWFvuXKKeeMi5
	yVhxaM08rKXldJwfFGortf6yZsH8Hwmbg5Zhq/b7YnYrolE5yrlS3Xs/gzljCeyNRyMN2ct4nQp
	Tq9opW0kDTPx+4VIqgqlfai2+XBtL3Lcg1xZwxpt17c1a6gCG36WXHh3LPJtHAKzEUlWw2p7o6R
	tzn38Z4pmkl8zo17L//hqYAFLZhAQuD0ZOtGmYUakCDBS7Rrd8FeKXmehErpYQe7U7RFNno6OnB
	Tb5gLcBGiVVAum5PrBZsGTzTbofr6bDQUvW+ULYcA9YOkhgNkA04vV8CB2plZIZ/oVacOrZ+k8g
	Du/NWLr0JrzLkFvyqbHbxWWeC2W0/Amifd0GLsHs95YMk7yEFSfAPefgSnjg0tP6VprMgusuJdd
	GYkm0dRB8LBJIM98leDGi3WZ9/EzeBwq405rvUVGL1TZzAMO8aXb14SCoMDSWC/JK/41YkhceLr
	io2W/GRpNaPB9nmHFLrL3ZE0+LS+X0Rof17ycS01mmwApq9o5veZB6uPIIir7
X-Received: by 2002:a05:7300:7b91:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-38a721ec95dmr6798544eec.1.1797590646140;
        Fri, 18 Dec 2026 02:44:06 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:05 -0800 (PST)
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
Subject: [PATCH v7 02/10] filelock: age delegation bloom filters by elapsed time
Date: Fri, 18 Dec 2026 10:43:47 +0000
Message-ID: <20261218104355.47010-3-dennylin0707@gmail.com>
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
index af00c9f6ccc9..502d2ce2b35a 100644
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

