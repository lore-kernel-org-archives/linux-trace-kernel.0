Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576570;
	b=l1V13M5td0y129ZNuwupL+UFmz2vUORxIWh+nq3lQU8l97cpTsRCmIBG+GeO0rEwbivH
	 XAZwy5+C50FCtYhjGnc76r6riFem16hMyKKD4yDEqrueqM8N6DYdJZ5X3k1R6rHxqEvPn
	 6abMsqM3SmwarMrtTnmiEGBt7sNrFuLBo1BriKuzPUkCFchRn1I6c33nSGTjcNiCvjz3J
	 ojHJOvPr4en0NLc/SN/yDG6TuU++S+k/4q66SocmzDZOT4O8G4Q5BTlkYMPE1Xu2eCF9/
	 ho6LrUij1uaAK1LWaBMOEfKcHNfT2C/+YLh8maM0cXNm0rubP2ZSpON5NgSYEd0rWpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1EVGL5iY9GhVYiJUmkVvaCo534z8BLYnH2XpKmo4R+0=;
	b=0Gf9zgASuT0fEnRndjpH6FppPwljs+4A4FUJMoeosUKuCpdXRliXsxc8DloeSX3C8yQz
	 8FwFXuuXaKUZtDCQcKjubOLEC1nxmezis1FvGTDub4/SMNcXswJvcBfrrouEksPCTfjpA
	 FpiCYlyBpU6usr2/58D3VHXVcsPUHXLIlqK17Gu0ZLfDIgpeh6/wAUpmDWSxO6wPNx36v
	 6fZCsIlJtasz99q2RD3lMuiJkxBPOCgcjbml0mAlT+lqjeDoAXh6E0bbpo7bJj1X98MxU
	 /iaA4GCDylPC2Ydx2NLjwGCA6ytcKFGw2LyuwLtcptUgqsmSvv8gVGfmb68/dJNIwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDeX0ji7;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DCD606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DCD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDeX0ji7
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b877050391so187719a91.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576569; x=1798181369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EVGL5iY9GhVYiJUmkVvaCo534z8BLYnH2XpKmo4R+0=;
        b=LDeX0ji76wzUxWpP11I/xU/gJIGHb0sSjbjsceFByJuUhdVxdrRDJaWET/xzY2m1xz
         wDq+wIGRTgqaL0GxJCVZ9aTGqPPpDbWXjAMBlrjOdItnaznTLjTYZrEh8TV8yS3wxtOe
         cAG1p8YuUUp107pu0MeYIoqiM80zjjj3Qn5sxeVVCxOkFufphtuUQKsv4kYqiKYUYdut
         xxiJW9u4o70tmR28gUrDCt/T0GHOy9sVYmKRAW2mXWKe+92+wwxBem46DmCklmy5kNm3
         cxl4ltpiTTsKfJJdMNipcuLntz6SV16Yt4IJ+EtgEIL0sXqLLXFS8i/LnN4alptf6Odt
         KfAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576569; x=1798181369;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EVGL5iY9GhVYiJUmkVvaCo534z8BLYnH2XpKmo4R+0=;
        b=VORF6fs1YN+vvPe5AlILeBZ7x/Lg/ftEcigBuFcmHEtbUZ2ZjFjowxJnPEHChILsqA
         mXsatOhrVG1tQrEsoKhxFHuMLan+v10n/y8c5gzQmcpS+njSs2zzrvU8RiSFNzta0ivj
         rKsXIfnhKdLVSEnU694TLhCx/ysRhDymcFmUPBdx8e+yhMRS+SJkAcousB9RBtUTBc58
         dX0vV4NLrOUYaHOvUMlfObuTDrfSkMxCN5OwxCiK45Oav7jujiIZKYlikEGTpl6lL+7w
         J/FooXOdinZdO1IkM2zahJfLnHcJzG+V+cN1ejet64HDAPfPPVD9qbgFMoy/RWOCdS5N
         m/Hw==
X-Gm-Message-State: AB4q+uEX63uKcVyv3BpTInuo9+XTy+Hh6rZsy5riBUQfuUlHiMzYVPfl
	HBvk/xG1O7h1EEeOpPymOwdmXeo75u9CwEtUgtb4TcrXreDBT3JF6umNAlGg3Pgv
X-Gm-Gg: AZFdTZcurUdvQD/W5WF58UjCbVkL0O3ywUxdE4a0Tc/sEp0nby6Q0WNk7Wye9hr201p
	ZMpoWQ5KJ2MlUbCsKqOGbECB5mhtKqOWNNd1TsU39no/KXYjxOtpSnZ82WidrqaSMbHaQtGuJ+g
	3okAXe2NX9BfWMYuiqjeY1uyYnHRudzjbhVdrbVwbgn6KMJKRpbXt76WkuUYVj8qbpatzsvHYzJ
	FqS5k9xUbhrcfiTut6Ia8foX+yuevDCycTQBZwhA1kgSSyfwTQ+BKWTP7lulr14Ztp7wE8SOiGk
	8Sbn/pLfI0o5qPAIN+JzsHD8Ntb4VvitGAidEsk81sxS0r7qOLxtU94Y2Kjd6etjN1mi0f4PvdW
	YBKsRGzz8iAWIqy3G2+C49PvMmGmriymyMFeRfG5fAiY9lFD5RkeR9LqnO6fG7lC9oyRopIOaz1
	92apDgde891r7q27ZLcsrEeNPvXgwyWRNNHX6U2k/6hxiAYWLi/3boHO4Bt1ggQT4MFCCIFg7p0
	db8N/dwxt1b3hKclqjVcU22uexaOGgWRCVKfmwEtpjM5we2NtJwtveHrfrzNNO643or1vTadls1
	X14G+ZIJv24Fix0ccw7z4PseLBoq9nkUnTpLAmk8huomEN43YiCM/29sm7GsDIlUywwSfecLX/V
	cTw1A8NphDGZOmd9Fer0ppq9/Lxo/KHtdy2IDv3lf473whO0zv7M+Sk3LjJZN0xz/FHPKco8z
X-Received: by 2002:a17:90a:fc4c:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b96fac1b69mr2444078a91.2.1797576569167;
        Thu, 17 Dec 2026 22:49:29 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm20382040a91.8.2026.12.17.22.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:49:28 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	linux-rdma@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: [PATCH] IB/hfi1: Guard SDMA sequence trace events
Date: Fri, 18 Dec 2026 12:19:08 +0530
Message-ID: <20261218064908.5448-1-sowmyatorra@gmail.com>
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

Commit 7724105686e7 ("IB/hfi1: add driver files") added the SDMA
sequence trace events without the CONFIG_HFI1_DEBUG_SDMA_ORDER guard
used by their callers. This leaves the events defined when the option
is disabled.

Guard the event class and its two instances with the same option.

With the tested x86-64 configuration and
CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
2425 bytes in trace.o: 1449 bytes in text and 976 bytes in data.

Fixes: 7724105686e7 ("IB/hfi1: add driver files")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/infiniband/hw/hfi1/trace_tx.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/hw/hfi1/trace_tx.h b/drivers/infiniband/hw/hfi1/trace_tx.h
index d88a65d143bf..8e3b6d7059a7 100644
--- a/drivers/infiniband/hw/hfi1/trace_tx.h
+++ b/drivers/infiniband/hw/hfi1/trace_tx.h
@@ -428,6 +428,7 @@ TRACE_EVENT(hfi1_sdma_progress,
 );
 #endif
 
+#ifdef CONFIG_HFI1_DEBUG_SDMA_ORDER
 DECLARE_EVENT_CLASS(hfi1_sdma_sn,
 		    TP_PROTO(struct sdma_engine *sde, u64 sn),
 		    TP_ARGS(sde, sn),
@@ -458,6 +459,7 @@ DEFINE_EVENT(hfi1_sdma_sn, hfi1_sdma_in_sn,
 	     TP_PROTO(struct sdma_engine *sde, u64 sn),
 	     TP_ARGS(sde, sn)
 );
+#endif /* CONFIG_HFI1_DEBUG_SDMA_ORDER */
 
 #define USDMA_HDR_FORMAT \
 	"[%s:%u:%u:%u] PBC=(0x%x 0x%x) LRH=(0x%x 0x%x) BTH=(0x%x 0x%x 0x%x) KDETH=(0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x 0x%x) TIDVal=0x%x"
-- 
2.47.3

