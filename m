Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598985;
	b=T2D+S3pV5gLdVqLvorlkF5wNIQPoUiTBj0+JLXtebz/N0KUnHG/HQy3DM5r9jAI/rjT4
	 hYu0bvUtKyWoFWqdNQHVnS7BPmeILpNSuV/e3W6dClvhXpAfCi56HELFV36i6ECgIfmMw
	 xS61LExGK3IDxLvpt+6tiaXXOsYzYZdbvuPPDwaVXq1vmhUZmuDSdOfQxu/BLnc7f8mjC
	 x+Ktj1dXAia43DNfK5JQGQi8A4jjAXp9/LiAA/+sZyRgPE7AXKSZRMrnjl/bh4Ug3dGQI
	 E+y1s2qrOWK10Xl83s+r535iEBVhx8gmxbkemfJigCXMsmOFmWyoynOEY72suBcsU2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HVju/QW8ud2NcszW10QUZFj5N9Jihk8bbEPQFavehzQ=;
	b=d+2+KsMTzEFPr4WscMyohrnpKvGJxAfp4hRSc2ajQUscmbpo9ZhUGeGviZWqPWlGWRss
	 HlAmeqXmV94XW8DGLgKXbzPtSm5PsONX2o1LH3h2Io+bfRtq4DlFYEtq39ktiE/caRo7u
	 /HGD/ud2eifIR/AN5VE7fXOEGIUKhdx1mPLHbvLQzNc3Gkd1BCeRuG3QENPlsbtIdRIDC
	 gLvod3VB/tqKdcs19nTCarIESATE3C/8RfZ83t2ml73qRL2K6tkW5yD18aYLCxnY6mVWl
	 8NbFUAxlL0BsNoaiGsF+7X4+4u03LfrpwZS4teQ2JsgR0USO+1oGBCZpwEOEubEsfKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrntRIha;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F76C606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F76C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrntRIha
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so28727985e9.3
        for <linux-trace-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598984; x=1797203784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HVju/QW8ud2NcszW10QUZFj5N9Jihk8bbEPQFavehzQ=;
        b=yrntRIhaB+qu1ZcIX/7g/ItBRCXbW1djZ/8+gjdnro5ueP0+l/lkY4ORCksH3bwwz5
         UQcyU2EVzTD2y1EGI9opI/4UUtsKQncy0HK0+/pOFYbHmGF7Gav83MSd7T81doIz7xN+
         6JaNO8vsyXdRalDtA/sqyBpexeIfrUyK0x8UokTI1DyldlUyqLEq7AHRpqhM/RM9CzKw
         oXpxBZBW65TxEUVnYCVTW3JaXSfXJ2OWkojy7xqBZMjfu70VTgxXaYsCQ8n51oYVFzfX
         SyvKWjf063vZCP9AJ5eqAUWtIJe8TOYPhofURt+vz4ibvP4orIZdNA5UhDR6wznUzEr0
         XvnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598984; x=1797203784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HVju/QW8ud2NcszW10QUZFj5N9Jihk8bbEPQFavehzQ=;
        b=hsStl0AQTe9rZIthSiep52RMyS1mzAx4U/NkmOhokiHyXUCqopDRhbXQCg/gSSg0Y/
         05Rj4+hK4cb9RfoOur3KrUoIV3ijz5ishs+JeAiOpvDiQKtur94eWl21Ws4DVJarCk0t
         v18dlPAwdg4PFuyGA09thmdTcxJ+bJw8R/bpwZwt9ECka0ME7rY/PtUq3u4avgK6UqJk
         Ino5kb5vGuwG48sxDRyys0NQPSWwFrDTW3emnamz6qxoYNBJHLrN5hhZt3rvZcpyUZ0F
         7qcEYvv3cPLR7AaghuvkX36axy7hZ2ty/0FfiBehd8X/w/DoqBJeOJrdAL4ubiikcI4y
         AbSw==
X-Forwarded-Encrypted: i=1; AL+hErExiF+ZSsqvlZ8ut2X1H7oUSm2aWiATZboZGDFcb+s9Hz9xQURCDGdMY7DHieCZuJqjmyRLrVxAZgrnFvKIqzx5gYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HIN1Q648m++XVQfeKNXt4KCcXvfq1a4rDKI4xB92HI7DwasqX
	AFOSwP4F2NFMQhioJkPpaO9MDaUhGYu/fc12eK0XmTHjurahn9R0Ry52
X-Gm-Gg: AZFdTZd2hcb1aSknDvBnlkYXw8z5frxLJF0U8PVHTB7MRwI4s/Q/E0yFbTCks9LHrLT
	Hpm5TA+/tZWqsi+LTq6g/9VdVavPceqazJAyB9lcUGVrxSP838aoEvC7rA+80R0MVRgxz4XJePu
	2rHFm6Ss/H7H2PICYIDtKhkAQrW5/vT30eShHUfEZDGa9bJeuPN29pp139wmm2lY85+do9Y0HiF
	L2PjWDwfry7a8NhuC4/2MuRilyfgr7+H7QOV+aU4/rwQgCR5hA0GLN1I6caEjfncu1m95WRuO5x
	3U3+zUdc2C3W5vQS9ReJXdYDJQdtffWnoY247+iNh4U7A1B8vaz6i0FGVdUuoUhX0POLZMZPsRg
	gl+rEUmw1IVYwdZ9LNdvETEKWzDty6sQl/QgaKXBcTiJpOjuJpuoiSmBQUduum8vYzrNpnrJFDB
	fwGrpN+OZEi1NUC9VctZGzww2e+yUozWxQV4JSIm+zR651g2bjXDDZhw1zHNJGQ09lWQE4A01CU
	aVuHxC1Ba6DpJ2zN7cmK3RvQfqTAtKpioMMCzU+mS7Mxt6eiPDPybQpvOtBkko2DbjQIbsUc1Xy
	U6/jd7KTmem6ZO/PlXDiorILc4aPDKBF+kO0tRWSVnqShANY1/4cMFALb5hu3NTFaafpVqLkPmJ
	QGv2f35e74hUy+ouEkv7pKmuhf+66aBbWkNufS2iIX7nIzr+fkcNZdoJfqbBMOBT1K9+3hD6S5I
	tKkGCeZze7XoPRuIPjBxWj6D72I08RZCrxquMUkxAYAQn1lNpnLzYda+nhppbuNvIxI+kXtQRiF
	oWl1jaYb3HTFdhgGw==
X-Received: by 2002:a05:600c:3b0d:b0:4bb:d92a:6d9a with SMTP id 5b1f17b1804b1-4bbeb84ccd0mr169813845e9.10.1796598983927;
        Sun, 06 Dec 2026 15:16:23 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm242630585e9.11.2026.12.06.15.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:16:23 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/bootconfig: Honor the value limit in tracing script lookups
Date: Mon,  7 Dec 2026 00:16:05 +0100
Message-ID: <8104dd44b815e26ff9d3835608351947dd9dfa06.1796598966.git.edumucelli@gmail.com>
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

The second argument to xbc_get_val() is a limit on the values returned.
Passing it to xargs -L sets the number of input lines per invocation
instead. GNU xargs also warns that -L and -n are mutually exclusive and
ignores -L, so scalar lookups can return multiple values.

Keep one parsed value per output line and apply the limit to those
lines while preserving empty values and reporting parse failures.
Lookups without a limit still return the full array.

Fixes: 7e66ef0046cc ("tools/bootconfig: Add a script to generate ftrace shell-command from bootconfig")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/xbc.sh | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/tools/bootconfig/scripts/xbc.sh b/tools/bootconfig/scripts/xbc.sh
index 16ee590661b4c0..44f0c7beed93c8 100644
--- a/tools/bootconfig/scripts/xbc.sh
+++ b/tools/bootconfig/scripts/xbc.sh
@@ -32,13 +32,21 @@ nr_args() { # args
 	echo $#
 }
 
-xbc_get_val() { # key [maxnum]
-	if [ "$2" ]; then
-		MAXOPT="-L $2"
-	fi
+xbc_read_values() { # key
 	awk -v key="$1" '$1 == key && $2 == "="' "$XBC_TMPFILE" | cut -d= -f2- | \
 		sed -e 's/", /" /g' -e "s/',/' /g" | \
-		xargs $MAXOPT -n 1 echo
+		xargs -n 1 echo
+}
+
+xbc_get_val() { # key [maxnum]
+	if [ -z "$2" ]; then
+		xbc_read_values "$1"
+		return
+	fi
+
+	# Keep trailing newlines, which may represent empty array elements.
+	__values=$(xbc_read_values "$1" && printf .) || return
+	printf '%s' "${__values%.}" | head -n "$2"
 }
 
 xbc_has_key() { # key
-- 
2.53.0

