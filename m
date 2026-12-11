Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008029;
	b=WZ4WoqC0ENiu6c6xTtNIyYZTjnYriEAmgTP/YN5PZY4OMaiRqbvmfxs/RShQoRcC4RWh
	 PqDo2IcMQimqfycEuk1Z4Dj1BOs373v/Ny9/u2wxsEoQrFyUGsgFSXNUlU/CSDNAQjs9w
	 2ORWIlWTNIEWBjvTQVA4xnldcgwBsBGD3m1NbzySIg5JQP+Yffm0bD8woisnSdukErpgw
	 XLi8bzRC36tKZm4pIh+JL/D7TSDnoVVLH8iX9h8VfLrsWYt42n1A/mBv5LdGCYadydmVA
	 bFvnjc2IzLahC07PBe2aqQRDr4hBtl/2Ef0w0CE9oeM44c/S3O8oE0uuHLX81sUGpXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fKxVM11dWVoTH+0h1fFxyEcT4Eu1rhT8p0DBKk49fM8=;
	b=TFC12XTdMzJhfcHDz8YJgUTq7wemup2ZCBzObUVMVEcJmtI9GkXjeHjdNOOmnNgbREkm
	 4hdvMPB00Rao0z5XbFC2T/eLdjXoB0WXB3KHkU/kZu0FKyq322NhaeK9WVRMFDEjp9KHS
	 gzHM3LGt2nu/taz7VPzVBM9vVi7nuKH/8yDGSw76L/fYRS1kdkoqi5WDnIJo1dz+QQnpV
	 iTxlW4RoQ8/KZ2hzILADa7c4X+AKyGA93OwXOf3WvVbvIJtrycH19RB9jjjYBT1b+uiB0
	 1ultpzS4q1SJtuq1cCphbwYqm/Z3mW82is+F9EVzo3y7TlusDbSXN4+htlaD4+I9taA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlLE6ESv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OD6bz14V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA415606A31D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA415606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlLE6ESv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OD6bz14V
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvYvx2282344
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fKxVM11dWVoTH+0h1fFxyE
	cT4Eu1rhT8p0DBKk49fM8=; b=UlLE6ESvXjt3iYy2yVfUP8QPfsYbuCfCVsH2zI
	IyLHWWFnycmmsWe1gLK/JEmsxzQjGCcQGNDs12IcKdZA2rS6NWgJaAbK/g1sEC1W
	uxab9fiMFCdnRbuCJHqtCxcUHnfHUDbHtlE+Wu/32yLy78c8WU4ZIMI2Vtf7HV4A
	oSVHqVz1d7DG9qaq3ABfuYDY+JTjvf5XyKuNu2bXM05kOzWE28n+odjJnD/96Hn5
	ka1VFTcyzFdALju5tvYb7j+9NMhDyunr1jP7In1vnweNHbd8o6pR1AAnE+2iPfBB
	gFykOQNQASwz3ry5XhqS1h6U+DcZBmWqaomJdizGcQhqw8QQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2b34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:46 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so875207b3a.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008026; x=1797612826; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fKxVM11dWVoTH+0h1fFxyEcT4Eu1rhT8p0DBKk49fM8=;
        b=OD6bz14Vki6Pf/4gTur3uSs8eAVoWySPa2OE7k07F/tmR3fvQHeQUa7VLqSw3yL3sS
         /NF2XtmMsQT9R5Hi6TDPKqnjrD91k8WIW+welxv1t8sEnYZF52Hx93bDmLsTK0NdmFDM
         /PB4PxwEiAx95i3aWINiN0hgu2O+xTuy5dkpv9wEijTHGuL8qdVprVab4OiP1Krgv+NW
         wM8LKHSPfciscVpa7RUdYNFja884q2RNRk6B3KuWGUHdcq7DvgjU2P7vK6PQRAdaluUc
         Q9ACCXqXVZ1dTePLceF3UyI5UEphSAQWqJzShrAE8AlKiuKG0RW2OQlDaJ7BhaFgpl28
         vAQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008026; x=1797612826;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fKxVM11dWVoTH+0h1fFxyEcT4Eu1rhT8p0DBKk49fM8=;
        b=MNpvP7kZHPv1Wn73x7TSzxufqiFWyiA/pirTbimhTyKRgfo3nmvW6qCnR6D9UeqiCA
         MjAXKwIb3aQD/Mo6SNcp7VNHXvE1gleCFM+IEoYP6Odf0yui5nIkak1Lzn1mk+4gVPh0
         zt95oAcHyUee7CKBdP3MxxffZw9Ou8wJrk1aq5X3SBlXv+KlYzI/rVdk2DQkLQY36yjX
         /ZSaqrTNpWARrezOhmhWJXzS1grdCF0ao7Gj5pCMXS1PJVHkm/RZigYha7PfFiIy3Ntn
         bpx38H6ZFI4FX15MmCnEvvoyvwnx5K4FB29B1xYZzQMHTbQZHfiwRh5q7ZYF6X9UZPAb
         pGcA==
X-Forwarded-Encrypted: i=1; AL+hErFtsjUgjBADsInRJdhjJL4O8kkwXUfqCkSpXN554B7HM5Rongl+GMZCQ8y8njdJx5dp2TjKyX/7FMG4G3gS+c0065c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvsvD19aLKsquiKYuhHM7PhY5TH7zQH71p9YmaaZB9/CXeI6uj
	5Jz/1ogCN0gIdpXm7V3MN2Qjk5xMzg4LL+t0k0X1ALYpv6/gb6JjbfYitXbuAEYqRgX7LAOXIXz
	cohJ+HiuPgCTCaF/LuICgLvkRxtJqS6mTPC0eIYzls8ZRM/PieE3Kr8iMSrvzaXZs91PDf/dab8
	s=
X-Gm-Gg: AZFdTZflTk4ZlKFSTfQHsZbf3ljB4mSvcToMMKoc2NKQ06q77e1l2hSRPobyw+PLdts
	AqGy4TfIbBkYuN5Bh3glHe8+LZNxK+1/q0KSlL08uVDez9oeHP2ApaZ/48M3cQmcHNzBO+43/qC
	n5JvO1UdERn9IBmdgmCf+sJWI/EwyUyfR/TXCgPzDiahWJgHcOB01JNHSF3jAotkyhrNgAce9Eb
	XHiBcoPl3S8gLimE5D4l/lOKte6Wtjcj3v4qI2kw+ji1NOm8bMg+GtfAxaahvxpbtfaszW1iJV4
	Kx9NwcS+8h2r71CQqvgh3kloOJnNhCdr8yzNj+5fGV864CaD2YQZZEFDO/sCkMNbvhi2ruYchRM
	j3zd9kWJF+jNLd0zUI8X2LByTTV28cjw3eIJ0As3HUCcfsfe6lxINgQSnmlayD8jJ7LJ8pCgV7U
	qGQnGonck=
X-Received: by 2002:a17:90b:2d50:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8ba6b8177mr2493937a91.27.1797008026081;
        Fri, 11 Dec 2026 08:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8ba6b8177mr2493914a91.27.1797008025385;
        Fri, 11 Dec 2026 08:53:45 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4648412a91.9.2026.12.11.08.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:45 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Subject: [PATCH v5 0/2] dmaengine: qcom: gpi: Add trace event support
Date: Fri, 11 Dec 2026 22:23:18 +0530
Message-Id: <20261211-add-trace-support-gpio-v5-0-31625ab8bd10@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH4qHGsC/4XOQW7DIBAF0KtErEvEDNhAV71H1YUx44SqCS7YV
 qvIdy92pSaLONVII31peJ8Ly5QCZfa8u7BEU8ghnkuonnasPTbnA/HgS2YosBZGAm+850NqWuJ
 57PuYBn7oQ+TWkquUV6jRsvK4T9SFrxV+ffvNeXTv1A6LtlwcQx5i+l6bJ1ju/i2ZgAuunei8K
 OOdfIk57z/H5qONp9O+LLZ0TXjVrLCbGhZNQGdAS+ucMRuavNGw3tRk0Uyl0XVaVbXDDU39aQA
 P/qZWjbwwIJUFfUeb5/kHctUQxr8BAAA=
X-Change-ID: 20260831-add-trace-support-gpio-99eb54d42729
To: konrad.dybcio@oss.qualcomm.com, Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008021; l=2561;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=AqpdSRWmytsQkywwPl/5ZoI7zc4g57xTaLmVmY7q0Yo=;
 b=ZOfRWn91vT1pTKUMdsouB9TLMkRZYIrAg9DPIyVL1/rDLcpyQcD5RuuSF3xM6t0Kdvda3anYZ
 BcvaFXlThhtA+EPBiRTaTeBECf3saWIRi7zpbc5hNW7Un//r9b/pFAz
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfXzdP3EVg0NsGR
 Seq4vGjiHmSW7uHYrf0y+0QMrkGCyOF2DRRgl3slo7J6lsVLid5jDwnMrRNh5iw8blWZfkdz4wG
 E4LMs6ObixOUO1xgR3wZhBTpI5TapQE=
X-Proofpoint-ORIG-GUID: enD9Y6kp9LdFS8ood2ap289S-htZAdlt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX6/ViQNjKbH9A
 mtv6rjjExo2qvvV8hthyPdmSLaewB2pEWxwMKVeUWdHjXJrejx2IvGe1X1mwBekZqhUs63PxJNS
 GM9FDdaY9YXZgLhiuCcxoN/SXX1ySPTd0dH7n/vzDLh1y974HMruhuY1tEy383BDz3sXaSuru6u
 Y7KoAUqKJq2WdtS1Acm3Sbm/7Fy/2A7Whd8I7qvZ8gEqZgZoub6Sx6teSV6Np3RVMLfPoVQuvD/
 GFWwz3/miGcgSmqg6wrqCKsffYHsmNKkpe3WRnqIB1zNrdlseXFG9Mxe246oriiZBRJhePKlzN6
 W2PBxAsEtvsCu9z8oFlsQoci5yxCdKD4Kjthg/wGNk4ielIVUrYqIlJB6Wic+1jrvopGUrSaexo
 o4dBj5LEsFvEHC2HptQbXm6T2puPBD0NBzw0APAj59An2Sn4Wl1H5YdldUH7MXSaWPpaIE6u6tZ
 XX6lpTowdLKJYNu0rPQ==
X-Proofpoint-GUID: enD9Y6kp9LdFS8ood2ap289S-htZAdlt
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c2a9a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=bdZYBwkQuwfaf9MGlS0A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

This series adds tracepoint support to the Qualcomm GPI DMA engine
driver, giving structured runtime visibility into GPI DMA behavior
without requiring invasive debug patches.

Patch 1 adds the qcom_gpi trace events header (private to the driver,
in drivers/dma/qcom/gpi_trace.h) and wires the tracepoints into the
driver alongside the existing dev_dbg() calls.

Patch 2 converts the remaining dev_dbg() call sites in the driver to
use the new tracepoints instead.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v5:
- Remove the now-empty default: label from the event type switch in
  gpi_process_events(); a bare label before the closing brace is a
  build error with GCC versions prior to GCC 11. (Frank Li)
- Link to v4: https://patch.msgid.link/20261109-add-trace-support-gpio-v4-0-85ed08134917@oss.qualcomm.com

Changes in v4:
- Use TO_GPI_EV_STATE_STR() in the gpi_ev_ctrl_irq tracepoint so the
  event channel state is traced by name along with its numeric value.
- Link to v3: https://patch.msgid.link/20260926-add-trace-support-gpio-v3-0-8572bf7456b2@oss.qualcomm.com

Changes in v3:
- Move the qcom_gpi trace events header from
  include/trace/events/qcom_gpi.h into drivers/dma/qcom/gpi_trace.h,
  since it has no users outside the GPI DMA driver, and squash it
  into the tracepoint-wiring patch.
- Drop the redundant per-function breakdown paragraph from the
  dev_dbg()-to-tracepoint conversion patch; the first paragraph
  already describes the change.
- Link to v2: https://patch.msgid.link/20260909-add-trace-support-gpio-v2-0-01f81739bb88@oss.qualcomm.com

Changes in v2:
- Reorder TP_STRUCT__entry() fields in gpi_ev_process, gpi_alloc_ring,
  and gpi_ring_info to avoid holes: 8/16-bit fields moved to the end,
  and 64-bit/size_t fields moved before the __string() field (treating
  __string() as 4 bytes of metadata). (Steven Rostedt)
- Link to v1: https://patch.msgid.link/20260831-add-trace-support-gpio-v1-0-7b0fd0d0ddb3@oss.qualcomm.com

---
Praveen Talari (2):
      dmaengine: qcom: gpi: Add trace event support
      dmaengine: qcom: gpi: Convert dev_dbg() calls to tracepoints

 drivers/dma/qcom/gpi.c       |  71 ++++------
 drivers/dma/qcom/gpi_trace.h | 320 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 348 insertions(+), 43 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20260831-add-trace-support-gpio-99eb54d42729

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>

