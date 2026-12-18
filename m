Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576744;
	b=nYXwXzvxXtdOYY/1ll63SwObVPnSVccbbHaC2yf02R+EwDRO61k0yN1isdW/vjOwZSxr
	 RrEug13AdSKA/NuWKiYa8IDrUc/D5F1FThj8odKezCKCsGIFvRiLNjhST9Mhs6pSbTsE4
	 SSUAuUK9QGQQYlO1XtNaWBjwNzSkFGAH7l6FBNAtui5EvwKfHt5R3UrwqYF2Zax4PWm5s
	 zS3Ad3AAgjDUIaMyn/lsl/iOTF1R38Mwhwe2lRFENes1DSeFkCHxCSafoFhmdjOpiew4J
	 mgEZwnMLtfJc+lFLs+zOFsc58lbLMxDjMgUwk1EWpLqW/U+5jf3b3xF+YO65UyvzQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
	b=J8mtePWuiadmqG9MFdWcVQavyudbLAEFRewdjxeVUs77x/7Q6SBujb5QIIAevV1WQqxe
	 9x/pauKMVsu6n1KHp/dH0sJbhuAPvojanPL0kY7HM7bQhyKs3lvEYCKcgmM4RfHLhc4em
	 lUiVWoQ1NPlOKnqEyOmQsTYRkEwyzYjrqq8r5Msh4AA0fRKE+V2g3aUlJKNSfJB38x6F7
	 Bs/dwHqMwpLZGjY6Nv6IoDbnVoB9NzdVJ0u0tqGX10up6RjOz7lDIxpgsoVH7nXMP+iAa
	 B49+ZYPCYlPeZnDmtb6xEysR9g90gnyP0xQDdM9NY/WgzwsLMyUEZMYkeREsdAjbByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxmOC8LU;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ACE606A32F
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2ACE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxmOC8LU
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1144268b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576743; x=1798181543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=MxmOC8LUMy7ILWHS/TMzDK+TzV7YpTjHAKC4gIj4LtcZJkClysz9rWu3k6aXUIToMh
         /keDLMeZZRAoxIDKpb5t4xeKGK2OLQxGz/s6hq5B0bbmLtPm5UmOYCKKKLsE2xaQm4Ez
         QOA+6E5hnuJlcDNBNbABMzYG4D1V27/rEv/uW79HkU7NX6yqwCziW+dDex77yh4cWgQ+
         NLLMlg/iLYZwpd/3kBcqPjhqX7zvPBGMxDKZd1ronHgqTv43jaUHhYK0+8F6eXOzebTM
         jovX9DOX0dc4kyI2Rbzy/v/wr3JmfCQSEXaxu1677xx/mgNBpE+mimXhfsHM8K7Vn2Fg
         NXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576743; x=1798181543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=Var7MAANX44FtjtWHLUcGqTIKGEgMTDyPgISzjrPNKGBXBMZoZ2rKMqUF90GD4kGlP
         EzpbfQCwr4xllz+nJIuTxoe039sF57wIGIYx10sunNbH5uDqYjE7DEwYpzhoLT4cQCie
         dVSS9gLcqEqEOWW/1Er1C/abKiv4+HeaBgI4UvlEv0W+54AxYwOoamh7UraJ/GNv5GcG
         If/xZwyGgkeokzNvvSXIySZrKYJz0VA+QmhXENGz+MBR9CG9KljZ5U2uv541FzC3chDX
         60SJV4xVFGpt3j+IVgQLfo2hNEQDIc4ctcHWjkOzo2kSHZwbcJ+tddVi9pGyEvLbQzxB
         6Lzw==
X-Forwarded-Encrypted: i=1; AL+hErEpYgxdd1eFFF2hyIeVuMhAlP2xABNvdkFZA8Aab0/YCquyvseVdQyfgysW2+MW5UqKXT5HtgPuLbfJxMOzs7TK0C0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSUKQWtTxg76yqW9PlWLqCQR7vPC2U3q0KQnhl816dkDa12ksr
	k7ynqIiMBfq278Lbr82+pqD/F4xCLxabRQv9L+4CNWJHvUndC27hDFf7
X-Gm-Gg: AZFdTZdUMePZHFr7v9zpYvxVmeHeBzRXpn2mY7s9dG4941Qr8x+QfM7jtmfCUAXaS5n
	id0bpkjcr9rk+luvUqxd2lL43ah7kyuI4+31Iv4nWuSu011idYTmARTkFfKwQXOdD4jkpPEMgf+
	OOZ3uFz3XvqPZv+/qyW4RxPRDP0NrSIdlf8VfkGsLz7zywsfF9EuuQR/8uqXuWPlV0QbEInKlN4
	N0wJEMLekr7tVJeU9e9Or/nMqdrfJWPRFcfjR4rXOP74r3zOZUcoFJaDpGnT89tMZGcnEkK7PRa
	i83yoIBpMYuOmr/MXA+XIGr3yaTZV9j7sp0cFajFqs7A99mEQ0GkVMgk0e1H21PCinIl+YBUFbl
	7+VQnv/Afs7lLVr2pJDFGjhyJEYPH6kYAruYKQtqzKlzeCW32F/6l5NpjuBqMnGMxyvJnu9Qu1i
	u3Mt+fGa17Psln96lVlGubx9tFW6rwvSrxDwaLvIKmqYJqTYBm8vLCeZ6gAEzXbNKFjMwkDJyom
	NoHFq9NrJf3Bz6EFFR3FuzZw+aUy16QJdMeFsRM0m+Mm3AR/AD2BsKEHu9xQI3/A+aTQhP/OA25
	hhIX8Iqp63GpBW0iYJ5ijehfMFb0/5dfdBIClCsywr+t/i/naJKk29XAMinqmN0ngFyMQ9G5mBU
	0q4yUxKYQoBlMVuf5G+/usGP02vKgp9334cOTyjdbunnAMUkVgY0=
X-Received: by 2002:a17:90b:4a49:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b9701cd626mr3793998a91.15.1797576743026;
        Thu, 17 Dec 2026 22:52:23 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c514764sm1275137a91.3.2026.12.17.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:22 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: kuba@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: kvalo@kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] wifi: mt7601u: remove unused trace events
Date: Fri, 18 Dec 2026 12:21:56 +0530
Message-ID: <20261218065156.5637-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
and mt_tx_status trace events, but no callers were added for them.
Remove both events.

With the tested x86-64 configuration and CONFIG_MT7601U=m, size
reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
and 1360 bytes in data.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/net/wireless/mediatek/mt7601u/trace.h | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/trace.h b/drivers/net/wireless/mediatek/mt7601u/trace.h
index 07696b672161..615f300efc1f 100644
--- a/drivers/net/wireless/mediatek/mt7601u/trace.h
+++ b/drivers/net/wireless/mediatek/mt7601u/trace.h
@@ -123,20 +123,6 @@ TRACE_EVENT(mt_vend_req,
 		  !!__entry->buf, __entry->buflen)
 );
 
-TRACE_EVENT(ee_read,
-	TP_PROTO(struct mt7601u_dev *dev, int offset, u16 val),
-	TP_ARGS(dev, offset, val),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(int, o) __field(u16, v)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->o = offset;
-		__entry->v = val;
-	),
-	TP_printk(DEV_PR_FMT "%04x=%04x", DEV_PR_ARG, __entry->o, __entry->v)
-);
 
 DECLARE_EVENT_CLASS(dev_rf_reg_evt,
 	TP_PROTO(struct mt7601u_dev *dev, u8 bank, u8 reg, u8 val),
@@ -327,21 +313,6 @@ TRACE_EVENT(mt_tx_status_cleaned,
 	TP_printk(DEV_PR_FMT "%d", DEV_PR_ARG, __entry->cleaned)
 );
 
-TRACE_EVENT(mt_tx_status,
-	TP_PROTO(struct mt7601u_dev *dev, u32 stat1, u32 stat2),
-	TP_ARGS(dev, stat1, stat2),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(u32, stat1)	__field(u32, stat2)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->stat1 = stat1;
-		__entry->stat2 = stat2;
-	),
-	TP_printk(DEV_PR_FMT "%08x %08x",
-		  DEV_PR_ARG, __entry->stat1, __entry->stat2)
-);
 
 TRACE_EVENT(mt_rx_dma_aggr,
 	TP_PROTO(struct mt7601u_dev *dev, int cnt, bool paged),
-- 
2.47.3

