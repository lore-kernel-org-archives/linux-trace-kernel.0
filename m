Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744128;
	b=2vpfMQXWuCipnJZ3cAw1VQWkvUi0bsYQTUUBaR/h3DN1zqZ+F/ZOAQAUVeEdkx+58Nti
	 btJQjTjRB6D4yJVEdPr2kmMnNkPAsZ9uO1l78uyRbiunXbK5IRBMzj/ffnocMky13cdPl
	 RDw1KO23fUyzm/0o1zNzBLNJyRXgQlHpJChwR3Pnwv0GhZQpW9JOUvO6/dLSTjZokN/2y
	 eIkp7JbmGbnPCgbjHZse1lbSqv/Z960mnBYe3dZUuyzJl2slF3oyvrsUKhp2Esv/dYUU0
	 pcSIdxkDQ736gZHTUf68VXWXf54IxZIZwqUTLArkOrWFj+n+3tQ4q3YX1UlbkvjMOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xvY862QYi0zXthKPrOqepbzgU2/psdMV8NOgg4KUWVY=;
	b=YgL+ym7+5bxG+5weAcuHAl30ylbKAR4EEREwxKhjEq9pqSuVoxI319gMDzVKePBvW+xP
	 KBZu9n955F2q/PKWnQwNCJ3DIID1yHuPgm5TTflBwurGQlVc1C7QcVXSBsjJj/UyB5uwc
	 4T/pIsTYNMAEZ7FB2hdiMM/wQ4TMlHjnFfcm9/f18ciGMeCldeaISHvmj/MXo8ZzdI0hc
	 aupA5avAinQiVX8WQ9kXhk/fX29rBRkCjVY74LDqQ424q3920VykxoVuzii2+nVy4qbiW
	 Laiea6s9cls7zVsvdW2rsQGc/uxZFCo4tWnAYj0jUOjXCKLnw0UidJCh0nwoRLi60rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIqa4FYG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8A3606A32D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIqa4FYG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so620559f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744126; x=1797348926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xvY862QYi0zXthKPrOqepbzgU2/psdMV8NOgg4KUWVY=;
        b=eIqa4FYGCTLwH/yS2bU03ueVm5j81OJuvFDHdm9+YsGeatDaRcNvmYnaX12XWWOdJh
         CYgItgS/2GmBl2c5RCi32fQQasxw+z8vkb2LT8ztdEOpFB3agVgGNS+o7pHLmoVkJCnK
         K5FXN9J7QB9mhnzxqh8lelRJxtBzXIySocrsKv1dkVZoF5NwWfedtIN66iKqXExA6cAf
         CmFsYmI264ZyYmSo5PUuhYY/QmZB345ad6Zf/PpV24YGEPCGAGrFDo6ncBHc/V3VPzAI
         faTif2YhH0gKvDWxWFt9PXtU7+V48gP7zsMRuq4YUiFoksdJynP4wmFkD4Mtcqdkm/+v
         e2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744126; x=1797348926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xvY862QYi0zXthKPrOqepbzgU2/psdMV8NOgg4KUWVY=;
        b=HafEAqMfikWvEqIKcAiVbSGDSB/CbJzdW915VmPNTxkr3H4o9NThNddtszFRHwUyRa
         TE2Efvr8WzcXrLWh3chdv8CZMOz3kpIZn1kFNf9D1BYWurjNawPxkZFpw5mMCojrx7Ke
         cV48Dc1sSuwy7MbCKA+ThFQVu7MoA8Webq1PDyISw2aYUaDNFrY6dk/KO7jJTQ7PIdHn
         xdvypmhxpKrmx7bEpDMB0e8VPvNRWZJifv6PAeaR/QlOiS3UvMVSs33PaMSXECR6zxf6
         6jNGOHH1uZRqkb3pic3O3RJArnSsz3azIqElSYhXQy4O8g7kelRtIWWy2UBs1h+/IrXQ
         xC6A==
X-Forwarded-Encrypted: i=1; AL+hErEz5bFEHpeeD9JzRfVUN3w3MqrN3SCfS4uMJjx/m6PXPg5BKJeHUrJJYDLWcs/BcTGLPlpjX4vFIQKEJxOXzF9m1MM=@vger.kernel.org
X-Gm-Message-State: APuU4Z83lTH41btuQ1vcXAy8wBEDe+fE//G1QgEa76kSqVo2SnqYsbEw
	S0f3eHfw55UvWevaSbupD/ivrd4sa/gt2Qu41JcIZoYsaaNIeq2Nnm3dn/ggKw==
X-Gm-Gg: AZFdTZeinnsrBAxr4m+28dyxjY49YClEvo+JISI5+aPmq2UlKWPsVuIvwHmNDv+D+Ar
	ttqCzBldTfiLGgcYgdEWpkmxbDHqZVPhvi+0Lmw9BBGMDKMJvsqql75qmOgCKA8LrPZ6s0rwJso
	G57Ph9vThDQkiwt/UOrlypcYoOJ9gqBKZ1ZxrtflIX5xvBFGZdSu6WXt10ChT6WttnT91tSfcBM
	4GxD4UrPnAkdevlBuHlRHxzRUncr9448e/puj14LPG0DXkiIEg7QG7vo189Bja2DVfE4rc7jIS/
	l0ckDnlMVNdcwBAyZLAxzZTQjFvOLXIKWKre3/e5kQuKIkYPgLKUdE6ux7r0WNhM0gPKzaxpZ9W
	SJJz+Zpwh/ogQ+RMy3Or+/fyfFZRxve3yW2V5eM0VrtulCeyOyqc6fo5Bjo5dEQS1cT+BSMEQa3
	XdLIsl1NKz2PVrlr4qkIfK7wIgSU5LWneTpgAd4XCufkmOIWsDEUoQtUM31MFkHbO3Jf0VefA5+
	hTLZiS2xEAxGDjS2HYOiCKa4VQ5LD2+euEaUbw0MIheFOMDC85EpzvArro/4QbGTr2h8O7x8gsJ
	11iKuTUpsru5ZqzvcR0B197v/6GD4c8Ph9Rw+gdYdEft4aQ9s0HXbTja6OdQMH6nBivL7wtKqi6
	ucnER3cEid+hcqVZJ9l2jydmtp1qCQmNFSuTGrdmyoIeJUcr6Kwy/nA+iwjWKApATG06kY2gh/Q
	U9E5tk+jSb5n/IIrkDLP6IMm3m8p8lubZWUZWFOkBPV/8mawyEJ68qnJXlJFCGqOe20O4Posh5A
	dkXBp1j14h3F6AQyg==
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bc06ba0276mr64535125e9.1.1796744125905;
        Tue, 08 Dec 2026 07:35:25 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-2846-239e-c306-fd67.rev.sfr.net. [2a02:8434:fda5:4201:2846:239e:c306:fd67])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1898sm123554295e9.2.2026.12.08.07.35.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:35:25 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: anoo@us.ibm.com,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tools/bootconfig: Makefile: Create destination directory
Date: Tue,  8 Dec 2026 16:35:14 +0100
Message-ID: <59a5d7371b55a65e09b53273c283c51327d4cd5c.1796744114.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1584373766-3509-1-git-send-email-anoo@linux.ibm.com>
References: <1584373766-3509-1-git-send-email-anoo@linux.ibm.com>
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

From: Adriana Kobylak <anoo@us.ibm.com>

The DESTDIR path may not be available to the caller, such as
when compiling the bootconfig tool from a Yocto native recipe. If
the parent directory exists but bindir does not, install instead
creates an executable file named after the directory.

Create the destination directory before installing bootconfig.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Link: https://lore.kernel.org/lkml/1584373766-3509-1-git-send-email-anoo@linux.ibm.com/
Signed-off-by: Adriana Kobylak <anoo@us.ibm.com>
Acked-by: Masami Hiramatsu <mhiramat@kernel.org>
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
Hi Masami,

I noticed this install issue while testing bootconfig/fixes and found
Adriana's 2020 patch when I looked through the mailing list archive.
Thanks for reviewing it back then. The issue still reproduces, so I
rebased her patch onto the current Makefile.

I tested the install with a fresh staging directory, with only usr/
present, with usr/bin/ already present, and with a custom bindir. The
bootconfig CLI suite also passed.

Thanks,
Eduardo

 tools/bootconfig/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/bootconfig/Makefile b/tools/bootconfig/Makefile
index 3cb8066d5141bb..c147ec6bbcb55b 100644
--- a/tools/bootconfig/Makefile
+++ b/tools/bootconfig/Makefile
@@ -24,6 +24,7 @@ test: $(ALL_PROGRAMS) test-bootconfig.sh
 	./test-bootconfig.sh $(OUTPUT)
 
 install: $(ALL_PROGRAMS)
+	install -d $(DESTDIR)$(bindir)
 	install $(OUTPUT)bootconfig $(DESTDIR)$(bindir)
 
 clean:

base-commit: 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd
-- 
2.53.0

