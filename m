Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598988;
	b=ED9tfRwBkv/OllQnEs5WWgaizAxvLxZWlSdWIEZVILMWgtQJAg+A977XQpTjK9DubeFU
	 lM7gNh2nomfmT2B6tv87fa10OIUn8rCAtApsA3cMKRovEZwGF2wQgJ8thXc485K/i92Tg
	 Nm0JZylahX/MOigR+0UdFlBVqYuBc2jRcaZoTlNcYtglQDzytgEcqhsgvw2CIIXRUTME+
	 EceQsvUYe/kapAHddLTiFM+uESmDQgNzMu97yg0k0L/CkOT44ppAU0Ke4eSv+b/tfkoPN
	 /rIFwwAJKihK+IcNnWvUwUlcmCLqgcetAiqWTc6EtO1jb5MAN/sWz3Hzr8/nhkY7c0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T/QSI4wMLGBCaUMghkcU0RCMf3YZXzDAvyJWuOKZ5aQ=;
	b=Mfn9IH78m+EIfeLb2BX2JsRNaang2TTb8mPym2qd6ghfnbu02TQFVfWAg1rOaBNqqi0X
	 cNwnY/CbSyJycVjVpBA2SwBmX0sFjFuxglVnXIJjvPnpeIPtMHTjjR8mCD5peVUtsp/JA
	 FN4UNnBTcMRFthJGS8MOxHPxBHV5jlglxtxDvBUm5aHod/f6OvA2/j0Uy4yN0Yl9PsFgP
	 7agoW3kwIgTkaL7KsmYWCACyNyicwSQjg+ry0qccFhc2jETxqDegfvh6VbWl6cC5MI624
	 Lnd1AgHkISNbBtlzDVEiTzkinhvfGWu8Kc3JrYY3LLkbC5hehPJDbTxUoGkc8stRZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ek4v4nN2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577EB606A334
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577EB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ek4v4nN2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1736590f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598987; x=1797203787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/QSI4wMLGBCaUMghkcU0RCMf3YZXzDAvyJWuOKZ5aQ=;
        b=Ek4v4nN2RKgjjcxb6YC3IwvyXve7U3Mt95vwLl+9CSaciMlO8lYIIWVGezC7UhCyF9
         PNjNILfyBPMJLosbdx5j13OhDK42yDLSgTboKipKKEOB92wZ5tGM2RJm4CYLgjvYTHce
         58SUvJKLP88rK/uPJ/v7eWej9cZNjTJjJjz9BcWD8Gg+262FnqMFQEBQt50LSxmn6ct8
         Fo/Hgbtqf6D1PRUUM2CBUu/Uklqhdt6wj39heVv/pqQMnT+1VVOPllp/aLtc1eGSgHNG
         Jx1b+6Ct31Yuuvao3G6KzFp2IjOHhEEM8nadZmk7I/tSeJ6uy2Kwi7AiujGKfYgBqlgu
         YBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598987; x=1797203787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/QSI4wMLGBCaUMghkcU0RCMf3YZXzDAvyJWuOKZ5aQ=;
        b=lIm8zOVXs/oba0fKh32UieW2roP4GCInuu4Bw/8HKVpP8//ksx8lCFpGkqk6AnnN5p
         T0ENFmg1VCyVP5jtIs6ceKKm4VkBNjGmmbV27UI+rrFvB9uoWJbe0QaeHMxRehnsVOK3
         f1hdnjKd2xHLLgxA7V18jb/zJMCSspVi7iicgRdvDEGR5wk7m0KWxm3iU0Z0l8oSFJPg
         tQ/0aze3bO7zMUhkijM7ygKanFbIBW0W9p2bmfdq7TU0Av6G+Syz2pak0vjTcEOcZb/v
         kQ3zpBXs3dZrBxnnvj12XTEDRlTQbRkwn6GIW3wPccGkuDfbDCcKflsD8T3oG7/RMn0N
         XxyA==
X-Forwarded-Encrypted: i=1; AL+hErHovE55Fvq/KvcJxNG/dQLFa6rM3GBLwA0gdhOfBt/rm/TdatSs8HMC8TfTo5KXbGklNflHdC3Bt5kxXne401rL8pQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rmdLpuqVA3bbKM3tygIJ7BXMFNpGcuDSDKgs0eEqQ/adoyBMD
	kbTZfUg1vEcZVG82hnqc4X9WGY9tmp4AB8Iya7JU50AgciRBfPFAyFOK
X-Gm-Gg: AZFdTZfo7UvsCv9ofPLUCi5X8lyvrOw1KDE0Wq1PoktQ+5HSbAvqrzfTXaxh5rRAzPO
	tWUewXTEmcv+hAsgguTXEZzsGGVcULUCxcsMvfxD5AGESq/dLUqg8SexzUgQx6KcwWiAoRvD94V
	BIDdN3bHqLyYoeqhDJOYeYpZBuEd1YaIMLb4z9lVb+RZ7K+hnGgozjRvP7uovi19mt/o/lX+8KM
	6sivTR79KLLiv0JozCfG5tpIIcgr4GWEUhsgGZS9mhSj4apfBywBdq/wwmJJie7oSrmOb9l5U6e
	uwifXkc/1unohjlW3Q96agYqC+f/xj+hTFON20UnL6MWI10fkSKk/2GjsVfz430BMV4dai/IDAr
	6Lyo/A5/oCNwWCVHsg5TXd85wFl7ZYJUYJvdmEbtOg3JPpGCLkDTMBGjGDDp4NnSunHypSiaJNZ
	JRFfjYQQHo252YptOWMvTIw6kQyANMhoWPwd+ebrvCqFduQELVMgfPB4DJMwSnglbPqkNMcrCK+
	HktlK8CS2L/C97FbitO5BbsaIUsaTB9M+iDqdWOxV2weSbReQAoBfofkHB3HWfvxFK5+LmAEQzl
	6fteCzQ27CQ9vjI2gTeLqZ687LOQZiQuou3+EkBBtpun0PEnMRLigrharATTs70Y+HSP0LOJiyV
	Q5wyfgz7/ClQ7GCJRMraA21Q0k9Mn/i5e0v516xmRTOwqCN8STbBdkDvcKXpKe9Gnc4UFtiiOo9
	HVFN4oPoPV1JLKUMJnVElzVgAuLchdygTbDF0rNYagcZ31vM002HuPHwn4n9mBrGCPX/le/k1yM
	NAbmRqPDbei8kaslA==
X-Received: by 2002:a05:600c:8907:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bbeb8d50d3mr135622495e9.20.1796598986642;
        Sun, 06 Dec 2026 15:16:26 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm242630585e9.11.2026.12.06.15.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:16:26 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tools/bootconfig: Accept K and M buffer sizes in replay
Date: Mon,  7 Dec 2026 00:16:06 +0100
Message-ID: <c053d5e8bb34b785edca5dfad537c0e436971ade.1796598966.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796598966.git.edumucelli@gmail.com>
References: <cover.1796598966.git.edumucelli@gmail.com>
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

The kernel initializes the tracing buffer with memparse(), which
accepts K, k, M and m as size suffixes. The replay script recognizes
only uppercase KB and MB. A bootconfig containing buffer_size = 64K
therefore fails in the script with an expr error.

Recognize K and M in either case, with or without a trailing B. Keep
the existing handling of sizes expressed in bytes.

Fixes: 7e66ef0046cc ("tools/bootconfig: Add a script to generate ftrace shell-command from bootconfig")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/bconf2ftrace.sh | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index 3df9ca78c51c5d..bf90bc8b2cd7e3 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -231,14 +231,14 @@ setup_events() { # prefix("ftrace" or "ftrace.instance.INSTANCE") [instance]
 	fi
 }
 
-size2kb() { # size[KB|MB]
-	case $1 in
-	*KB)
-		echo ${1%KB};;
-	*MB)
-		expr ${1%MB} \* 1024;;
+size2kb() { # size in bytes, kilobytes or megabytes
+	case "$1" in
+	*[kK]|*[kK][bB])
+		echo "${1%[kK]*}";;
+	*[mM]|*[mM][bB])
+		expr "${1%[mM]*}" \* 1024;;
 	*)
-		expr $1 / 1024 ;;
+		expr "$1" / 1024 ;;
 	esac
 }
 
-- 
2.53.0

