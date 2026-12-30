Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650688;
	b=HQPxdiyN0NkS+HPLiTW4wGFAK9CDzCpS1tfoS0CubcvoCrglSb5ztAxTHyx0k7YoTunM
	 Uio6pQ6mMaMDOXtRT6rdxhYmcXbystvlosTzcuacPcqOw8orIrOBrDZSqvH8wdbOJ6+SD
	 QCghs6/AsIamFCHM4k9RK47SSlRyiXxe8LgJzKnmsJsmtZhjPv1vZfa2k3XCejIlwpOfZ
	 X/DYnoKHWurT8VfegHSLuSVSuHp7OrWpWGExCJ47Umd5ODakEVlshCRtw0DuS0zf+XpE9
	 +dyRzLKU9w9SGnKU2kuVNYRg8sMWGAaSIk2C+Oac4U4iv6Z+FtNi1stA9TkPqOJazxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pOQrwzfQrthG5/o87JkIy8Ju+m958HrnVhMj411POro=;
	b=xVmE/7M+HuSiZEybcGcU7gTj/9zm5bUfA/eWLK5VMKyO8PikxXEeJPVavw2jJFgTcrAS
	 wsWFx8LJwFvGk2hiJxLszmOmEPUmDsdIDGwQIb7kwu+0hEBFitBjrpT6SBrRKG8Qm0zit
	 X/5RkUa37lbE+xJPbBHw4Fd18U4YYImJM/V4S7b/r9MAbiNugh0GiN61eGLD1Ikf8gfzq
	 skLykHv9MaPNDLXZgBFNAhip5+wXmtQn1FEHRX08zE1Yiyfz4+R9vuQsVLtmlGRgJDRBK
	 1nnhJ1XODphW8KFJuJCKAfuI5UGdBqRlcc2q9MXT6nqPpCj0BCAADqJ9DhqaNaiCOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCtfUFw5;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7132606A6A6
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7132606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCtfUFw5
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so65286985e9.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650686; x=1799255486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOQrwzfQrthG5/o87JkIy8Ju+m958HrnVhMj411POro=;
        b=tCtfUFw5slJVso5eiSUDtPSwT4oxmhAnq9NwNG1//hLRyE9Oy+LUBAG4cr5AbjqW4M
         6KU9aLxtrXhZv/3cA3Y3QGLIcZJsEYTWgtAbVmFdbmGj0+JLpSnOx1/4JBg4EBJfKV5l
         ymSVUphDHPSI+mSthgTNZhvhOdF2jmpmcjZXPqQ+K6g6s0TH9Ey3jsc7nTe8mLqivT/o
         5rCMfY+9486anWhw51jSYFoKmRbDtjkZ5pgLWzkRDMsE0mbpW488hOo/v718OiSNr7zh
         IWyqWccZMINVd3JMNMM1E6sFFHaOdWzBosf8pqqRkkazRxvvnfiaT5vWxl3GoFXWUjpp
         dvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650686; x=1799255486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOQrwzfQrthG5/o87JkIy8Ju+m958HrnVhMj411POro=;
        b=IkZ7GdiMONBLkRUScK5SB/SPmBpuppX3hTm053XmsY54zxI+RDZeUwBXCDaEMLaCzy
         iNpyrHvKSX77ITPqoWHRM+LTrG3NyajVH79c5jDpIMqAJIYk/IBQ0BtM3+WdTL9v0Eeh
         T18ULoEsY3YiBR7nVqFrkQw4QOtp3l84d3H7yjGyeY+If1pu0Fy+Ucq3OUDSNjJfUL/x
         /Sm1U+Ej4mkukR2JK3lATohfaYUilIUG7+P+FHATAfOuxtJZBCSyNlSVyI8P7VMIpLiW
         +dBZ2wqMn4ztk27xxe4TdoxRS+qivdxzhgJajcpKBZUckXshZPbGOJeTpTepiHort5HS
         NSLA==
X-Gm-Message-State: AB4q+uFJqNCBCgQCQ7EtMCERuC/spRESMzVtHl+gyAXADo/LIjjr2aZw
	B2sfVG9Xv/mXzm+VNZ/DEuxbgbStlhEr/1BdVjqXn2K0zaD0BADp9740
X-Gm-Gg: AZFdTZcNAdjr/2fl8Cxwxs9dDt7lMTx/Yoe/mTzDaeRwZ8wi/rm8gItNCW4Yk+tzji3
	gSnNJbZ3qBi19PWbH0Iq9yAa/P9KkDncNnpeCaH7YcnMzcaKA0Zmkg2xy7uobSaNQrAm76ckCNC
	KWTNtSdX5FvGh3flQvdknVv9m6bhRn/cMs2B63+5n4QzJV5cAes1sJcEF0r+8D3zcFl1VM2o63i
	djoDN0vCd7VaZY7wPEluygqqLa/FrM484jp9wyJgMwWwfy/o7zGdc402dSRVB4A2pHyJovIDfUk
	6WydZLQKt9HlEEHZmvXn7MMmlVD9J5R5v1miwEHwOe0Do7DsuaJ7IrXXoiJr2QVAB09aRr0f51F
	YghakG2E0wkWHBiQOtY5RoZ8Cl1QmYqoh+GLubaIvVG7Eh5XsM+Kh/zMLw8StVFZBiCl/9qFwY+
	wDWH9rpufLMeKURN9qPOtHsawW1aYDYpn7maLum7bsas1SEyRe8MlyQJEZjMSNv+w+Qy/SAsWWC
	DTM0urDpCWnlUA8N5M/7MXqBFuo4nq1ouBgYXNYCtKV5kzGeeAt+pmcx80WR5vwK4DVzK5J9FjF
	+krxPcTq0LzZu7qwLfgX9QfZINx48RV6UTWMxei0BFdsezHWf0kvzNwGP+w77eCOwRYyQBBYoYw
	5SKw2k6ECm1vNG2CcbWo9lrLD2yPi9jUHwjjLWB23lqnWIoPKox4Io8Hg/5LJbbyVTpnjs69/W/
	NQ166j6EmcZKUgSQVDWlzbYy+WhVRSq3/5j9re1z3N4mhgGMABd7+qN9FNkZ2jQ5v/kw0aII5pA
	xogR/2bFP87Wf3j3yqmJmz49DzmT2S7AZcpn2s=
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr330904775e9.16.1798650686158;
        Wed, 30 Dec 2026 09:11:26 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:25 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] tools/bootconfig: Find tracefs and debugfs by mount type
Date: Wed, 30 Dec 2026 18:10:35 +0100
Message-ID: <8959398e4f96613f8df27e36b1e928175a560acb.1798650634.git.edumucelli@gmail.com>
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

The bootconfig scripts search all of /proc/mounts for the words
tracefs and debugfs. A mount path containing either word can be
selected even when it belongs to a different filesystem. For example,
a tmpfs on /run/tracefs-cache can hide the actual tracefs mount if
it appears first.

Match the filesystem type column so replay and export use the
tracefs mount or the tracing directory under a debugfs mount.

Fixes: 7e66ef0046cc ("tools/bootconfig: Add a script to generate ftrace shell-command from bootconfig")
Fixes: 2b86062a34a8 ("tools/bootconfig: Add a script to generates bootconfig from ftrace")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/bconf2ftrace.sh | 7 ++++---
 tools/bootconfig/scripts/ftrace2bconf.sh | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index 290a617..f7340ae 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -49,13 +49,14 @@ if [ x"$DEBUG" != x ]; then
 	set -x
 fi
 
-TRACEFS=`grep -m 1 -w tracefs /proc/mounts | cut -f 2 -d " "`
+TRACEFS=$(awk '$3 == "tracefs" { print $2; exit }' /proc/mounts)
 if [ -z "$TRACEFS" ]; then
-	if ! grep -wq debugfs /proc/mounts; then
+	DEBUGFS=$(awk '$3 == "debugfs" { print $2; exit }' /proc/mounts)
+	if [ -z "$DEBUGFS" ]; then
 		echo "Error: No tracefs/debugfs was mounted." 1>&2
 		exit 1
 	fi
-	TRACEFS=`grep -m 1 -w debugfs /proc/mounts | cut -f 2 -d " "`/tracing
+	TRACEFS=$DEBUGFS/tracing
 	if [ ! -d $TRACEFS ]; then
 		echo "Error: ftrace is not enabled on this kernel." 1>&2
 		exit 1
diff --git a/tools/bootconfig/scripts/ftrace2bconf.sh b/tools/bootconfig/scripts/ftrace2bconf.sh
index 3ed9a80..d82f421 100755
--- a/tools/bootconfig/scripts/ftrace2bconf.sh
+++ b/tools/bootconfig/scripts/ftrace2bconf.sh
@@ -23,13 +23,14 @@ if [ x"$DEBUG" != x ]; then
 	set -x
 fi
 
-TRACEFS=`grep -m 1 -w tracefs /proc/mounts | cut -f 2 -d " "`
+TRACEFS=$(awk '$3 == "tracefs" { print $2; exit }' /proc/mounts)
 if [ -z "$TRACEFS" ]; then
-	if ! grep -wq debugfs /proc/mounts; then
+	DEBUGFS=$(awk '$3 == "debugfs" { print $2; exit }' /proc/mounts)
+	if [ -z "$DEBUGFS" ]; then
 		echo "Error: No tracefs/debugfs was mounted."
 		exit 1
 	fi
-	TRACEFS=`grep -m 1 -w debugfs /proc/mounts | cut -f 2 -d " "`/tracing
+	TRACEFS=$DEBUGFS/tracing
 	if [ ! -d $TRACEFS ]; then
 		echo "Error: ftrace is not enabled on this kernel." 1>&2
 		exit 1
-- 
2.53.0

