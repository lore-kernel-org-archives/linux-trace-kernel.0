Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322372;
	b=gVrAXoKPuYNxJra1ilf1TFbU4MwNz5cFm89rI8itKSzDLOIgd5LaZIuFNBZWBaQuWLR5
	 +w1V2Mv4EjZxMIkQR5gjy+X9TFVUDfV0JQxplwcjb7ghio9FV53fAjjF6Ryz8KCxn8Ox6
	 p4SYmmPmAhCfx47G6dLR1QUdXLkJeYvrDjHaw6v4OX5PU/DR4K2gQNTx297g6c0tgfVau
	 7HTLrVUXvRC6x7mldrS+qZvqga6uLzowLWLZXtIaxWf3YWNaAl9GF8Ya7f7lnMesR9i35
	 IA7RpNtF9t0p1vM/sJZzpInXHAcSAksI5W+oPzSNRhRWrLWyVj5nWB61zM/vdxRM45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
	b=CjjmxMgc8Kzhn7DDGyrU761awpTqUo0Y0YDJuDT8jSVUh7XSoWuUyvwjOmt7q99ssyqk
	 vKlUR7x7HWmEM2pZFr4eOu0hKMMQcR+2Ua45Rm9PJg7FgIddmuJCRxwWdEqcQnNIbGedo
	 jY5V8tp/JOOcIIP/Vw0sXrlfs5IxQXm6Y94kfwAwcIz2xpWGv63wcTzQtw5dm+31R9BDC
	 gx/Titn7t/FXk5jp2K5nq0WFDagQj/l0u19Ye/QWoVX/XpC++MFqeTFZz25LXQoeCalxY
	 DG/SRxVtNir7v6IGXNwRCu9SoeTSijusTAjjj3EKFXte11/oK2BwGB/wyRAmjB8L5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xW2ruRl/";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CEE606A6A0
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CEE606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW2ruRl/
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso301980eec.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322371; x=1797927171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=xW2ruRl/lQ/fbP0HHdMfAOWWrm3WsgpwFqQs5mzPBaUqnCmAZLR4/mXuQTkH0RiDM7
         6EZ3UEJc8IUsYcVIaA5vzrvIA1eiCc3FAGIjJmR2SdIJdo+AVVivnFbh+q4+Bd0sKp27
         W2E1pnXLahP1iRF5PzLNof18CjqwNpqloRMI+aNQa0CrE6YtiVaZc1J6+40l1JrHD79q
         gXekHREMYrzgJT7wk8n/fGms5YBNUAGpmkfJ7XE5cx2JJx2lkAyPuhOWk4YKKZB0rTqz
         5sjlwlzl/fkSBwonKXqwXeOV+IX6yb7XVWoJvTnh/leWrar3rkplUc03atZ6oekwF+T7
         eaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322371; x=1797927171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=PlwWHffSqtRQhBHSVp18JWmjOjbbqrGVvz1Vszqku3SFQS3ZnIDWJgCdc19mEGBMtF
         8zIudKg1c38d5mljqbRiP5z9P7xDpa07hHOUE75rl+99IAksH6mnmVW1J39IrdoXYq1w
         ZL2vZHXjQVMZSZGw/T8DTqgQp5cUJnlMJUBM0SCys4ySmK7b/73iWCy5pDkSdFhuA8Er
         2kIooeIPCO84slkXLZm5qA0dKRGp73/3DSptYV33oglYVQp2af3MAvbyKx21OmGqgVR5
         +/xmudMRdK2JseM5nTBqdBwfPbcS1SsUrDSDdpNO6nTRPNszuheSDuyddyiQ1H7Zlhs5
         fteg==
X-Forwarded-Encrypted: i=1; AL+hErHfr27WhTiInOAArdjfj6QmCZeK+n2o/UmpJa/e9NPmiMQFPa2QEp/JkiVMT2oOT72hMzFJffeM8l8wKJtHYpzyCTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0jrxW0tZHyYAHxgVt9SDvHFf8sb13EwYwLT46bHzF5cfMtAo5
	GoysF7gzMGvVr9WPEDnjVtms2K5eJ2Olk8JWLcVbvuh/BO8atrPWvGMD
X-Gm-Gg: AZFdTZfer17xIGLE4akuzKohBf8s9IXgrxNKx04YDNCpsQQxJna5pQN8MdDTjPGFxnb
	FDEEbeAKgHLE0/cRfuip0H2dGWC8SjeFWLJWpNAra4loJogrLzdK2TmqcgRtM+mKzvGfP70xC9f
	//jkJIdLy+KhNvtSo3xQmrFWaKA1q4YcqyBjfbfIObF//UIAYcygqUPiKJfEGRd86f/7GJ1eldm
	C9s7Mgc4wRR8aVPrKkrO7fVKK5Hl2gIyX6UOx7chvmq1/+CFz/UlNlkuS4mq3+XWq4T4eNlkRGp
	Ukk/DjKjFTrYsyVm6jGQN3MLOHFb4sLzzIJXTi5+tDmC/bfu8jd9a4IUVNsDh6HqRpntGzrCFx0
	x/Fy3njJFGFwkFTjvg4URtnSLHyIOsHMC5F2zXd4BB1xkc8zAh1qn5LA+E4Dn5JTg+20afw1dI/
	btrCsSbt0z6vG/wjNERbFAoqxkwbMQ3Eki3V6/GqF+gcoSALulNMz869lgAi+tgFjrIe6JOR7Qx
	dLp0uOZH/Rn+BBBHiMyvDP8SLpheNwQ7hSU7rnSquh5f/RWRTwJhcT3UHSWlSgeUgSYaQjUHjmj
	nIe/n52s0q7UWqaFM5/3wnySBS+9i94V+3jZVbV2KUOCQ9wiZESUR8v0muFfo9xwDI6m7p6PjWt
	00nancD+TBoPIgYrtKoCuQ8oiK4Y79AB2tPl/zpNKZZQE+xam99aA4h3hs3G6
X-Received: by 2002:a05:7300:2153:b0:386:e392:5031 with SMTP id 5a478bee46e88-389fc93bf25mr12471201eec.14.1797322371259;
        Tue, 15 Dec 2026 00:12:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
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
Subject: [PATCH v5 5/9] filelock: trace delegation grants blocked by the bloom filter
Date: Tue, 15 Dec 2026 08:12:27 +0000
Message-ID: <20261215081231.96219-6-dennylin0707@gmail.com>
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

The shared filter can refuse requests from both nfsd and F_SETDELEG.
Add a tracepoint at the common lookup result so each refusal caused by
a filter hit is reported once, with the device and full inode number.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      |  5 ++++-
 include/trace/events/filelock.h | 20 ++++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/fs/locks.c b/fs/locks.c
index 62d89d133ef7..8faeeb3f0695 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1585,7 +1585,10 @@ static bool delegation_hash_blocked(u32 hash)
  */
 bool delegation_blocked(struct inode *inode)
 {
-	return delegation_hash_blocked(delegation_hash(inode));
+	if (!delegation_hash_blocked(delegation_hash(inode)))
+		return false;
+	trace_deleg_blocked(inode);
+	return true;
 }
 EXPORT_SYMBOL_GPL(delegation_blocked);
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..b9a04be37aae 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,26 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode),
+
+	TP_ARGS(inode),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino)
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

