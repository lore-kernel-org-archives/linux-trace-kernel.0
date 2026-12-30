Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650685;
	b=VdGGb6cPW7+dgM/WMQ63C0FYwxoyWJ1DU9y0CUALq1MSOeUZ0G7GAr6ffIizpmqTOPd2
	 MaxzD63H1dvwh36MxWkA4tvYRZYgmXeLKJYz0/czFtVsX8bKGQrZ8qyojuHBfDO2n45Lh
	 uaile4zBQbg35KIU5L7/E7QwepPpvU3ia7PkEFFF8tZZyz69P3+6Tupu4olDtVoJzpdcM
	 w13pONbEQj1QvttXbmAi8hyeoLfqjZ1pQCTavaM4alYvwW2AflUgiEH9hr10Y9QgbdZ58
	 k468qEua0Xxj/WxTUna/ym0+lTtbqelP/2Zofpe7xJfO7hSfNvS7RJftqreAN1/W/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UKigpZYc+fgHOqOK54u8zexJQCsgth3Z5FgkUj1pVC0=;
	b=stmBpM8lqApUQ9MY6UM0pYkDyQ/GbfYlndV9Xxdv3Kh2bF31WITTIO1t7y7wUB5JhHur
	 zo4DiNoP3yCsZNym+L+k7GL83iW50EjJa0Pi0RW2F2QJe8c7mvlc/tYoD8JF50lrCVh2f
	 2IuTBAo+8QMxdvaD75JlfDQOKWkHCdA8o16Inehm95hgnvg2kSeAkl6pdntH9IrY0NweO
	 r4ii9Kh9cbZqSinS8P4UEeW0veeBGrRfLECbmYIjHUWs+vrCtEEzumHAKorLu3XbZ2wyN
	 y7cPlMWrQRowe+RWnsidVSvyY5DG32jn3DcB5RJ2YMaNXicTNf+2k7JI/MpwVPI5X2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2nTcCab;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F324D606A68F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F324D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2nTcCab
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso57232555e9.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650683; x=1799255483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UKigpZYc+fgHOqOK54u8zexJQCsgth3Z5FgkUj1pVC0=;
        b=f2nTcCab15bIEMJ+EJMBmdmiCxnR16APil3bzPtz6A4GMuXJpzgrf4A+9bqwCdc2eh
         ZEEBQYkCLF4AWCJMs6wgkhN+xegcGkPU3HoalrWCk80wEcfgcZQHOCp0CqSm0BB2/0Ib
         iGPMid1Clf3GabWsgt4L3Ec5ZlMQG77to9YhwOS8w3anOYpV/RpR4YGlu7FgbRlyFl6E
         pYYEN1r3sarqHK5m0FJd8yPPu1EOSrIgA3B4Uc1KWAHaBa6NnVifQo69aorCg74Kn5E3
         94PgkpNHConXQYyLh+JrVGXruXm4VCZoydQ/jFF3POb/NvnFPUmEGvKbFr5xfhJKxMFH
         1wFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650683; x=1799255483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UKigpZYc+fgHOqOK54u8zexJQCsgth3Z5FgkUj1pVC0=;
        b=lbkHMigSsCyH7GodhMz+a8qx7+/l9FyzFzNsa6RIEi0lkmKiU4uTuDjvgwKAGrkrkH
         0eykeTc0rty/EWnMA47MgcumKCROdUMgIpOBbPdJX1riBLEITRs7ZlaDhX7LJCyxWs/e
         1IRh+lnYe1zpwBfvdJdwO3y2yLUM7WTmaW17K4EgCEfyKPqRiQFhZynq+vST+bEFbFDF
         VXggXeeSQcUNS7NBay3q4AThSFiEIpPL+u6c9vnITpk9e8lIpiqP+EEOnZYJVDTDYVIx
         CpAC5a4ZlBSJREi90VDW46++5u8ftXUycpmKZ1x6GdNrjfhi+F9J9DaVaMg+ee0fQA0B
         fCuQ==
X-Gm-Message-State: AB4q+uHu3SIw6kPDeDXL6kd7KGv8aLf7mF27Rn4+LpMSCibN4W7DWbuN
	FXoqHnaPk6cvCOcAAz52NUA4/rTk4FJlxlMxdjv1nQm2fjctHffs3D72ZWe8AA==
X-Gm-Gg: AZFdTZdSwdCEpQIu9jKp+zzireDMPFp8018kJkCFynV+IPCATmVpzhko1+295UVz0cp
	0CoJCoPmkIgFGy7H29OouFZNth6MgW3folqAP2Kj9nFyck35H3hfWGJKK2er+B718EdtHOVb8mo
	5fNJmAi/ZSw2lf+lIG+me2uW7iMmgJipWhuPMv6pjTA8/5ojW1We1vo0Qxa0Rq34spozIoRKYcY
	IeoW3vN0AfCcNcZO6YORdAZUL+P90rjLdSH6Fr1irRfi4LQi/RfDdsPRwwlb7VkGpn/K1O28PQS
	8+QUuQPZvmnF09SE3GrzN8su+LIgCJb3DkqaWSRfmFJguQi7REAIolRvjiFMpcrccb9c61JMVlw
	vIVD1aT6MvLJhdxpNIdmE+BgkYFggie61lrMmgqAaPEkTmB/H7TJC1ZXEP121X9pshiiA+BBwI+
	qq8DALf2ZMBXcGWaEMbKEZUPBI2z+nRYWu7W5eyzGNk6Q1MMFybLm+otArMbdCi3B53r5KSWUc1
	aizeg5QIeXsaFcnDQ2U9gy05aGbzJj6d3M26myzrv7H9M9Iy7p6qkEo4GUPelpudj+cHJ9uKKM9
	BzhtBdrII77MBp1A9mXiPgPboh5VXCgMKYRenUoHipjOosh2tUX9GPTbtVbVY3BzdF9QUZP7pZn
	110o9NJhpGnuzqWtiCqlvSAsRVnPzLbDwkD/uK3ynSoZkzpkj5zz7grlAw8+OyUD179PSr+y44X
	qhcvYMkDuvNYlHu27vPiEGyB6cjrROzG00fpXvQFLC01xC0FikmoX4tgvlmGGU2C5+zFxt9U6rJ
	Zyo+zq+oDFS/WrFLGL+v+N6srsYO2h6z4vzZQ==
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr391000845e9.3.1798650683316;
        Wed, 30 Dec 2026 09:11:23 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:23 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] tools/bootconfig: Parse the config before resetting tracefs
Date: Wed, 30 Dec 2026 18:10:33 +0100
Message-ID: <4392f432da1dc235673b5ebe2f06a6f7f848c669.1798650634.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798650634.git.edumucelli@gmail.com>
References: <cover.1798650634.git.edumucelli@gmail.com>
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

bconf2ftrace.sh --init resets the current tracer, events, filters and
trace buffer before it parses the requested configuration. A syntax
error returns failure after the existing tracing state has been reset.

Parse the bootconfig first so the script leaves the active trace
configuration alone if parsing fails.

Fixes: 5675fd4ef51f ("tools/bootconfig: Add --init option for bconf2ftrace.sh")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/bconf2ftrace.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index bf90bc8..290a617 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -62,11 +62,6 @@ if [ -z "$TRACEFS" ]; then
 	fi
 fi
 
-if [ x"$INIT" != x ]; then
-	. `dirname $0`/ftrace.sh
-	(cd "$TRACEFS" && initialize_ftrace) || exit 1
-fi
-
 . `dirname $0`/xbc.sh
 
 ######## main #########
@@ -74,6 +69,11 @@ set -e
 
 xbc_init $BCONF
 
+if [ x"$INIT" != x ]; then
+	. `dirname $0`/ftrace.sh
+	(cd "$TRACEFS" && initialize_ftrace) || exit 1
+fi
+
 set_value_of() { # key file
 	if xbc_has_key $1; then
 		val=`xbc_get_val $1 1`
-- 
2.53.0

