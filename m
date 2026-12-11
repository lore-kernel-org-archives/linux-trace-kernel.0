Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008037;
	b=zGOwOShYXTwZzeQLZ1ZwyneKAElbaqb3137sljW6SsRo/I8+mJS7ZoyYRvvaLzWB0Z1b
	 pfGyv5VPh1YQ4g7Shi9UXJUxv25Qz8/AdCEcLKS2v051VWiFonsghHsKpgfsorhwtFdQZ
	 SqvgfaQ8mhE3axI7htxsMVtcQbmKs0YUx/7hxxvatwNXZaZalv6ldSHwqA8Ho+hqj5RhQ
	 M3HMAho9pvWLjD6uCT4yKa23jrHm4KLr/HbOuo8QrMDJ7AZI8gW3dWZKIsx1bxbP4GgRu
	 F+FK7SuEoGMhIy7dfotVoxKP5i8No0uBMozT1Rf+c5L9riHguv1cXlaAGGM0C5G9U6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=;
	b=UuuCtiMg3EuncLBSOw7CAIRRSCZEsVfoCA58/oDtUDoQHyDyuWOS1bZm1AY0KRb9qI1f
	 XLQSuWvnANSPNpBZ8Bv+cgEai3V7PdWs/l+XscL5inJPoy9uJJA96ex7A/FBrJIR6G5Y0
	 740xJ4QYByT25BVdfnlDMVMmpcKfS3T9+2n8vWvvb/hR0tedbQXrk+7maja/60J0m/1tq
	 rXdqV2A4P2ZDAJf6YOhDH7+svR2yTdjs41KLZSrQJwIpT+un7MuuD1MKSpwWyPpSk4sKT
	 j/Nxq6ywZNsSqzcNO7Jfpi1AUhjBSQnhVKcU1zYzeSu+pLyYfZMm5UTxdFYAszwKr4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y/7SchLu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gv3jKe4s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F300606A696
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F300606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y/7SchLu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gv3jKe4s
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvgVx2837543
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=; b=Y/7SchLudtmLuvUN
	yCCxhGlu3CbvSJv4Y+Kix4CclRa6e55I5NfLI9t/4puuk66SkXnVWVi/BKPeARzr
	DWEKOD+uiKVIT15MNAnv7F6YGQVxlC5aYAzfVQlm3hMUB53xDQmSrNt4jhYeFE++
	UwlDIGIbdoR53XMJtmAZxCpIzeyTsgE0wZwrrxw7SaYTa07egig+7gV053r5nxgW
	5l6BvfgEsnjGSGqYlB9X2/kgFurCpuGRP7oPfQlXsuQd9Atond7KdZYrXuPq+N1D
	tG/XBTfhvyc+GP+mxW9OV8zRsbQ5BuntHuzYcbjXvTyjQ9D7DjGqHet0HBjR6R7v
	BeKG3w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1vbgn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:55 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so1343664a91.3
        for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008035; x=1797612835; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=;
        b=Gv3jKe4sBHPm5NCVJpu9yYlQ1GbcNxtC9/lA/7mxtqeuVmeR3HhRQ3hWrF4GoWmqnV
         zuXF254I2BCyYlLC9PzmFp/S1bM1fUHiqJlqWuiBp9sXZlz/r4VhMbYUVfuV5ckEXLDi
         ld5IgWy7JXzpe6gC9Yd/c3j2abM8x+caSNzxnW5c+BYEfqt3AJP4Lgc74C5gzprN7mnE
         h85v91CKEdTA4+RpvS9R8oMm530iK23/h8ehfTs0j5d00NyMjr+Oy34jFJzZijVe4CWM
         rX7/gxGRge+7Y8vPZWIdo/hC+rz2tYAYHZWbWx7/gHLjDuhM/jhlve8nfmfugKr/GJRZ
         acuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008035; x=1797612835;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wq7mauBlQkO4ksJlhK5t4T21fUwzJZikFwECS+K4R30=;
        b=vNkSQAB1XFftajG1iCWR2vO+U4CR9AsUPxJ6IvhscnVXsi81bcBa2MUicTOo5sP2lY
         JhDBEL62rqPKEi0JtW9iKEekuKh9PR3JIstbdqpeMis1kfAi5O0P2nzzOFEVoePrBnDi
         wEK6Lp9wX/wS2bxF96oMTSmLIpkkGNVNtOF8KQV+OMFPfdam9j+bwvz/FKWF/xoQlz4X
         jTpGjr+KZBmMTfxZNktQe9LJFPZglN8Cdm8PGGX3XcXTngdn+/lwNGmOU3PmtsNkMnme
         zVaNDqtl4VnedHcuvfCWdyLj9sMnmjuy4mw9sctfqFhTf2WEWvLBRZ1bvOdKbExWL3ji
         4jlA==
X-Forwarded-Encrypted: i=1; AL+hErFl/Z8XtWNVc9eebbwp/YUtX4x25YCIsLsEfj1OTetiWVd74Io+36Dan9maxfvRHgZ4HuuRRMP/963UTzE5dB9OIvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAYZLQBt2+bOfhwSlUd+Rt+jGtKCTy1fhuHVIGBE4adRS74hOH
	GOjlw81X1HEAlxO3O36fO+xT/wwNkmSkU0T/LKZZM1vY1lj+rXOsZUUCbfGzFr/9qi2OSPFvU3m
	illJKCBLp4PKOt+/UIpQGnO+qFrZ2T4ra9j7Z5RZOFbKrcgV1MeXEBdIVsFmHla1xwQR7OZGuYE
	I=
X-Gm-Gg: AZFdTZf2UBsm8dng2JC7OpbOVQBZidyV3P82nAIxgABZ24Jd9AyBRieVwNQ3dHAam7S
	LXjzDI+Hg4na7zoXQq4vkuUTcvEv+nVlcW+V0Al3QvhjVkTjCnJiY5ugm7Btew2vjTfoHMXsEM6
	eV4SH38XkG+T8Fb/r/ET76w9UXKvhUUHTAw6tTOkuIYClHxMTTM4YaQlnBZZ+efCL0nkifqPuTE
	f+xCtA1g8r+0yv74O9EJ0M5zhrRg+T2HXRyqUH3X5ZjNsdbzOZ45WyQd1H08It9X5bJKGKln6AL
	LKRJQPF8IADCGrX7aaX2BNVMmidmvsbvaZFMNlxDPsqku2/ZuiE+CZrh57BgQoM6Rpe/vSyN7+N
	HpalCOwCIQVA9jaeOD/RsqpBbb+qpDkSzpoHrnmpWN0kxuTSH5GmfJA+cVFS70IrsCGbiMATyuk
	4uhs8fvtA=
X-Received: by 2002:a17:90a:1188:b0:3b8:bab0:86da with SMTP id 98e67ed59e1d1-3b8bab08766mr1867090a91.8.1797008034743;
        Fri, 11 Dec 2026 08:53:54 -0800 (PST)
X-Received: by 2002:a17:90a:1188:b0:3b8:bab0:86da with SMTP id 98e67ed59e1d1-3b8bab08766mr1867075a91.8.1797008034177;
        Fri, 11 Dec 2026 08:53:54 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4648412a91.9.2026.12.11.08.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:53 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 22:23:20 +0530
Subject: [PATCH v5 2/2] dmaengine: qcom: gpi: Convert dev_dbg() calls to
 tracepoints
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-add-trace-support-gpio-v5-2-31625ab8bd10@oss.qualcomm.com>
References: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
In-Reply-To: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008021; l=7514;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=HipDGJBrOhgOZeYukfmhHQw8quBEYzHspB2xVfI7gz0=;
 b=ViQQG1oPtmzm6nu3TxHUTJJyAY7LHpgqXmblulK2uiiLbzD3jFa8wZJPXVLgxuojcAVoTMoJz
 LHAy7ZjOPMvDoU/rr9UUsxIUqDLxSEu4Hg9MCuiyLqxt4MOwfaLlfly
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX9IjmU6bwWBA7
 A40ktv4q+CG51aiKCUWKhdZ7bUri5Uw/FT6TC/p8ejO11NVj0pCODpEYnCMQD+h/SzbxU1J4iOH
 CTEfX9s3tK+c1+FFMPHtUhmHfeiMMH3Xh3Yv3eADGHrN6GlHwQ2dxSayWrfmAjq3SRV8WHvmnXb
 JJNspHVKZWQOK7obdtm/qjFQ/lPmT4R2AwSTB8yqkrs40nBjqtEN42EgsD91hHv9uCAnftrU4lW
 +1J7ucy43W+NkTJqvKRk8S7fHXNEWo02NRx7j++y+9vY08EoSupzd3Snm0UhAJBrxVYn3d4K9zt
 O1f/EUzUFmifVrWw61WCO4A5xKXbwcYu4QbJavt1JdSk5MgFZKMsFd2HcxWhg6PmZUyxGEX7rU2
 WMssM6ZgaFGctquh3jmXY1NFUihZZAzdJ0Z+3Lg9LgdRsSbz9IYN9DKAZHfYQ/5U+HLxUYSg8/V
 QbJYi0qonyAezJKKUFA==
X-Proofpoint-GUID: pYHje6fM1_4vWOMfjSTSqxsgh9BTIUax
X-Proofpoint-ORIG-GUID: pYHje6fM1_4vWOMfjSTSqxsgh9BTIUax
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX5SwMeV/i4CUq
 jv/G6jgNhhKPvGrjRBJ8aZmtxMk+Zj8ssEYCzFkp+ss3fPOfsFbiSco9afUSiCnpglN0YPuLAke
 3flUJO6xwGJqKhQ/pJWmQ0MrCjCUIEY=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c2aa3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=aSNI5RSwOxee8bqK_isA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

Replace the remaining dev_dbg() based debug logging in the GPI DMA
driver with the qcom_gpi tracepoints, providing structured runtime
visibility into GPI DMA behavior without requiring invasive debug
patches. dev_err() calls are left untouched.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/dma/qcom/gpi.c | 60 ++++++++++++++------------------------------------
 1 file changed, 17 insertions(+), 43 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index 3bd1e556a317..7124e4886586 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -684,8 +684,6 @@ static int gpi_send_cmd(struct gpii *gpii, struct gchan *gchan,
 	if (IS_CHAN_CMD(gpi_cmd))
 		chid = gchan->chid;
 
-	dev_dbg(gpii->gpi_dev->dev,
-		"sending cmd: %s:%u\n", TO_GPI_CMD_STR(gpi_cmd), chid);
 	trace_gpi_send_cmd(gpii->gpi_dev->dev, chid, gpi_cmd, TO_GPI_CMD_STR(gpi_cmd));
 
 	/* send opcode and wait for completion */
@@ -797,7 +795,7 @@ static void gpi_process_gen_err_irq(struct gpii *gpii)
 	u32 irq_stts = gpi_read_reg(gpii, gpii->regs + offset);
 
 	/* clear the status */
-	dev_dbg(gpii->gpi_dev->dev, "irq_stts:0x%x\n", irq_stts);
+	trace_gpi_gen_err_irq(gpii->gpi_dev->dev, gpii_id, irq_stts);
 
 	/* Clear the register */
 	offset = GPII_n_CNTXT_GPII_IRQ_CLR_OFFS(gpii_id);
@@ -866,8 +864,6 @@ static irqreturn_t gpi_handle_irq(int irq, void *data)
 			u32 ev_state;
 			u32 ev_ch_irq;
 
-			dev_dbg(gpii->gpi_dev->dev,
-				"processing EV CTRL interrupt\n");
 			offset = GPII_n_CNTXT_SRC_EV_CH_IRQ_OFFS(gpii_id);
 			ev_ch_irq = gpi_read_reg(gpii, gpii->regs + offset);
 
@@ -887,15 +883,15 @@ static irqreturn_t gpi_handle_irq(int irq, void *data)
 				ev_state = DEFAULT_EV_CH_STATE;
 
 			gpii->ev_state = ev_state;
-			dev_dbg(gpii->gpi_dev->dev, "setting EV state to %s\n",
-				TO_GPI_EV_STATE_STR(gpii->ev_state));
+			trace_gpi_ev_ctrl_irq(gpii->gpi_dev->dev, gpii_id, ev_ch_irq,
+					      gpii->ev_state,
+					      TO_GPI_EV_STATE_STR(gpii->ev_state));
 			complete_all(&gpii->cmd_completion);
 			type &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_EV_CTRL);
 		}
 
 		/* channel control irq */
 		if (type & GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL) {
-			dev_dbg(gpii->gpi_dev->dev, "process CH CTRL interrupts\n");
 			gpi_process_ch_ctrl_irq(gpii);
 			type &= ~(GPII_n_CNTXT_TYPE_IRQ_MSK_CH_CTRL);
 		}
@@ -945,17 +941,10 @@ static void gpi_process_imed_data_event(struct gchan *gchan,
 		struct gpi_tre *gpi_tre;
 
 		spin_unlock_irqrestore(&gchan->vc.lock, flags);
-		dev_dbg(gpii->gpi_dev->dev, "event without a pending descriptor!\n");
 		gpi_ere = (struct gpi_ere *)imed_event;
-		dev_dbg(gpii->gpi_dev->dev,
-			"Event: %08x %08x %08x %08x\n",
-			gpi_ere->dword[0], gpi_ere->dword[1],
-			gpi_ere->dword[2], gpi_ere->dword[3]);
 		gpi_tre = tre;
-		dev_dbg(gpii->gpi_dev->dev,
-			"Pending TRE: %08x %08x %08x %08x\n",
-			gpi_tre->dword[0], gpi_tre->dword[1],
-			gpi_tre->dword[2], gpi_tre->dword[3]);
+		trace_gpi_ev_no_desc(gpii->gpi_dev->dev, imed_event->chid,
+				     gpi_ere->dword, gpi_tre->dword);
 		return;
 	}
 	gpi_desc = to_gpi_desc(vd);
@@ -1071,11 +1060,10 @@ static void gpi_process_xfer_compl_event(struct gchan *gchan,
 		dev_err(gpii->gpi_dev->dev, "Error in Transaction\n");
 		result.result = DMA_TRANS_ABORTED;
 	} else {
-		dev_dbg(gpii->gpi_dev->dev, "Transaction Success\n");
 		result.result = DMA_TRANS_NOERROR;
 	}
 	result.residue = gpi_desc->len - compl_event->length;
-	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
+	trace_gpi_xfer_result(gpii->gpi_dev->dev, chid, result.result, result.residue);
 
 	dma_cookie_complete(&vd->tx);
 	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
@@ -1107,11 +1095,8 @@ static void gpi_process_events(struct gpii *gpii)
 			chid = gpi_event->xfer_compl_event.chid;
 			type = gpi_event->xfer_compl_event.type;
 
-			dev_dbg(gpii->gpi_dev->dev,
-				"Event: CHID:%u, type:%x %08x %08x %08x %08x\n",
-				chid, type, gpi_event->gpi_ere.dword[0],
-				gpi_event->gpi_ere.dword[1], gpi_event->gpi_ere.dword[2],
-				gpi_event->gpi_ere.dword[3]);
+			trace_gpi_process_event(gpii->gpi_dev->dev, chid, type,
+						gpi_event->gpi_ere.dword);
 
 			switch (type) {
 			case XFER_COMPLETE_EV_TYPE:
@@ -1120,7 +1105,6 @@ static void gpi_process_events(struct gpii *gpii)
 							     &gpi_event->xfer_compl_event);
 				break;
 			case STALE_EV_TYPE:
-				dev_dbg(gpii->gpi_dev->dev, "stale event, not processing\n");
 				break;
 			case IMMEDIATE_DATA_EV_TYPE:
 				gchan = &gpii->gchan[chid];
@@ -1128,11 +1112,7 @@ static void gpi_process_events(struct gpii *gpii)
 							    &gpi_event->immediate_data_event);
 				break;
 			case QUP_NOTIF_EV_TYPE:
-				dev_dbg(gpii->gpi_dev->dev, "QUP_NOTIF_EV_TYPE\n");
 				break;
-			default:
-				dev_dbg(gpii->gpi_dev->dev,
-					"not supported event type:0x%x\n", type);
 			}
 			gpi_ring_recycle_ev_element(ev_ring);
 		}
@@ -1416,10 +1396,8 @@ static int gpi_alloc_ring(struct gpi_ring *ring, u32 elements,
 		bit++;
 	len = 1 << bit;
 	ring->alloc_size = (len + (len - 1));
-	dev_dbg(gpii->gpi_dev->dev,
-		"#el:%u el_size:%u len:%u actual_len:%llu alloc_size:%zu\n",
-		  elements, el_size, (elements * el_size), len,
-		  ring->alloc_size);
+	trace_gpi_alloc_ring(gpii->gpi_dev->dev, elements, el_size,
+			     (elements * el_size), len, ring->alloc_size);
 
 	ring->pre_aligned = dma_alloc_coherent(gpii->gpi_dev->dev,
 					       ring->alloc_size,
@@ -1444,10 +1422,8 @@ static int gpi_alloc_ring(struct gpi_ring *ring, u32 elements,
 	/* update to other cores */
 	smp_wmb();
 
-	dev_dbg(gpii->gpi_dev->dev,
-		"phy_pre:%pad phy_alig:%pa len:%u el_size:%u elements:%u\n",
-		&ring->dma_handle, &ring->phys_addr, ring->len,
-		ring->el_size, ring->elements);
+	trace_gpi_ring_info(gpii->gpi_dev->dev, ring->dma_handle, ring->phys_addr,
+			    ring->len, ring->el_size, ring->elements);
 
 	return 0;
 }
@@ -1549,7 +1525,7 @@ static int gpi_pause(struct dma_chan *chan)
 	 * client needs to call pause only once
 	 */
 	if (gpii->pm_state == PAUSE_STATE) {
-		dev_dbg(gpii->gpi_dev->dev, "channel is already paused\n");
+		trace_gpi_already_state(gpii->gpi_dev->dev, gpii->gpii_id, gpii->pm_state);
 		mutex_unlock(&gpii->ctrl_lock);
 		return 0;
 	}
@@ -1585,7 +1561,7 @@ static int gpi_resume(struct dma_chan *chan)
 
 	mutex_lock(&gpii->ctrl_lock);
 	if (gpii->pm_state == ACTIVE_STATE) {
-		dev_dbg(gpii->gpi_dev->dev, "channel is already active\n");
+		trace_gpi_already_state(gpii->gpi_dev->dev, gpii->gpii_id, gpii->pm_state);
 		mutex_unlock(&gpii->ctrl_lock);
 		return 0;
 	}
@@ -1712,8 +1688,7 @@ static int gpi_create_i2c_tre(struct gchan *chan, struct gpi_desc *desc,
 	}
 
 	for (i = 0; i < tre_idx; i++)
-		dev_dbg(dev, "TRE:%d %x:%x:%x:%x\n", i, desc->tre[i].dword[0],
-			desc->tre[i].dword[1], desc->tre[i].dword[2], desc->tre[i].dword[3]);
+		trace_gpi_tre(dev, chan->chid, i, desc->tre[i].dword);
 
 	return tre_idx;
 }
@@ -1806,8 +1781,7 @@ static int gpi_create_spi_tre(struct gchan *chan, struct gpi_desc *desc,
 					 TRE_FLAGS_IEOT);
 
 	for (i = 0; i < tre_idx; i++)
-		dev_dbg(dev, "TRE:%d %x:%x:%x:%x\n", i, desc->tre[i].dword[0],
-			desc->tre[i].dword[1], desc->tre[i].dword[2], desc->tre[i].dword[3]);
+		trace_gpi_tre(dev, chan->chid, i, desc->tre[i].dword);
 
 	return tre_idx;
 }

-- 
2.34.1

