Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322376;
	b=lXjHnIhqbFx1/E0vScPoj8IQlDM0uU5BNPguTul31PtVGH2WoL8Qiu9Uo3WMWPEYgREZ
	 ONWfuvyPTNxEYYwzoUAa0sqSC6BNOeUq5maw5qIgQa6dhCL55ddrQsEQSWa2L5iDO97UR
	 Qc0OWOXeA8jCdt/VTyDE69mcaGDlWdA3r3LZUAC/UKD5KVVwDjy0rAexq+sKdKfbsyORs
	 RYrexWDEcK5EfUFIYc6cNgsu8tNVaC4MOa2pXJ+lNhEBB1V8NOiDn1m3BosvIO0ilIloi
	 siRM8K1e7eA7IsqWre/K5b2Iluc1y2IuYFNumilLbLkgkUqPGekhJLvMkk4vTBQRb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=IWSdp7ttDC/Lp/SZ/qN/5++LkvvbAYZRdDguSbakDaAUO7M5djwviWxZ5EwYddO5bLLE
	 yuawDTfDMBNI6sN6S7pG+rWGHyWdPssop1GBVbaNVOaLtE3dXesVp9hbQoOmrEsfDx6KU
	 kaNAhW4+MMuqCZO7OspKVCosAlMV7Zo25b5DmRUkE4bFiL8bwVm80SkLl8LNddAOagfMt
	 KRiOmgrnE6WR2A99piAaIHAqVd0MvGabcvvM57mAuBa9F4gPnMwDY83YPLGtoshgyva0c
	 XJ+ZNjtYnxhkQ5yJTFq8Mf3Uv0/tpW4h3mZYRfpI75e6fjNlW9cXj4BYaD2fKCViqyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B750F60A262E
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B750F60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so89335eec.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322375; x=1797927175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=sNPImUIc2g/UoUWfdQdst6puw53VYrpL0/XhDQ2OMvOk5E+aj37VQwfECiSo+l2zzs
         kCilgLKXvcEfY0RZawfZMlT7VJB06v8/bvfbrmIrPI0BBSJ63H+vA/31sAneKFsbvfAH
         7jY5KM/YmLgOHj9PrSpWxi2kzSwOiYDFEgcr0oEaNgOE9MLPpCAFllfC8yyG34+0AF+w
         IXAPvOgbmjJV0Dx59WaUM7No2IHvPHAkMKeqS2ghXNI+kRZPiIyY5aDGYXidB4MaextG
         u3nd6bJpTTKqHjQcrZHHNcxQA1j5V3rntdPgsw874hn2g8KVXCQniDqvBYSnxg6VgzgP
         Nn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322375; x=1797927175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=JmLwnrghPmyxF5u5qfmGSx8fdD/0scb/kWaAeNcqUk5XbHpFwbJN5LKONun1jqMWLa
         o4te7hr+K6T4IJ9uPUEcYDnlpMg4hao7MoY6lQ57X4VBeY728UtMmcl0xbWIqSDuKG1D
         WCK1W/YPLF6kCGPfwYicCdGkepajRcGn6efn2uHerZGMrEDFnhEQprRJ+hpZPS3rq08h
         DH15lD9YoAN67FMc/mzJGcJM65rpDuiT/MX3C9j8v5xGewoL9ozw0FuGoxB6kiYefV/B
         zrN0w+RCt5k+tsovPzFhTCdHucOoPZ9bpuggfhxqhSAlLBqrSaRR9dl9Ca4DCwm+u3Hz
         jOtg==
X-Forwarded-Encrypted: i=1; AL+hErErnEiJhomB17epAjepdThKcPgoiUZZE0pC1U0VvHP669OfZpUKccSPktslZPDAmpgGe7OTonsww+Gw0u2extSo3nM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2peFARr/FfcATLx9aPCi/lFbwZlhu+fptExq1OTA60i3Dnnkc
	pZNEN813xE+38QuS78vYHH+0Cy78fce4Qv4xguNXTeAsS/1WxwmH7jjA
X-Gm-Gg: AZFdTZdbM1FytbelbPL1T7hLOHyHiR1CeucH1mKWh78FXBFcSMi9NEjLntTozt00u3X
	KdM31IK0ha0LZsr6+fxMrAHAgrw5uWlHiSSXxse4OjVlFsQY6x65dRtEeqzjTollCak79kEgQxS
	lQRui5IHpMs6qS9VzPhMeHPCHyjRTqmD3TLZ4jofLJ+vfwfGH8CBtNzvPtYvIWQ9ENJetlifjgo
	28faPdZ9yrq7npXjOrBCSOAJplVQxJ8qkUne0cmg4fC3tTfTJvTZ2AfC33yiKhYrMtZJENlZY1W
	eYf01MwXvHJX98heMBbftv3tq+MwGfjEPZ+CeJv5/31+lLMektWuo8yq+fH2HpEuRHlnkEKAtuA
	eHsGoWllA12zzxJ73wKhLGRVSlbuF/bsLF4Zc1Q9pKcn9SlXQzZn9G6eV/ptDy0a70rPWs2ZRaE
	KtYLTR3SO4CzyWorRUSa8AXODhSPxEtciO2S4Wp1mZCP4l7vDIRxUhZeQebc/hMORZm8F29heVo
	8dgeIo+vCpRd12j7WEPE0qhtFzhPCyQDLyWQNuR3lQksKwF2WGF5KqqW5ksvUDCYmzE9AmvfhR2
	t9IpzbkE9pvpTGIjecDsFha6/pa+wTGyIcI1vw9HtrDlCcQQJeFH0jlOrNmkjOGrGBRYtejJFdk
	vrzOVJcDxebCg/OAVpQ4ucWefJZhmoJcKIDRJ33gG5TLjhuNrNGHYDUZkqHI=
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a40adea6emr2103262eec.9.1797322374823;
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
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
Subject: [PATCH v5 8/9] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:30 +0000
Message-ID: <20261215081231.96219-9-dennylin0707@gmail.com>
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

