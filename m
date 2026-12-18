Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576002;
	b=Lo0H23WlQp4Z0jKu7ppdG+mgrtBsoTx2db8ra8TabuGe1M8wN1YgCp40bvCYT9cdf8O0
	 gLDiyYLDqzZReyeDydk1qsjsaG0TFy5Z7rVMnHAMBBBm4OxxYZ9gv33axGDhRrOmFv+9u
	 Z12coMT5OX3L3fnZVoSFKZWAzZOq4W4C6SwYyW3+fcTjparly05YyytLVubPGFvDdkRP7
	 ybngfsWv+1eehlLjdniu32J9w9EECbsMDqC95iOlO5BWq8kGXFrgWDnr1XX8Ab9RouzOX
	 m2+F5RlbrzkFL/5GwX7l5xH544uuAmGfnlet4LmVy1zM1CB1C5hZRRcP6pWA7kKseoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mtKohcMiLgBSwUug43Y83b63IVq6kkAv46bG5SzxnEQ=;
	b=fMQXv8TXM4+Nk9b1jVHYKu0EPk9wwq4vwxk+Oi+pFt7FBdgu4EzQrrVUJXgj3JJTtul5
	 q6txwKAP+3J1mCpQ4d8VGjV3f6Y/vOoibLrD7NaDNc5O5MM14CGZRKB058RubS74NyYwA
	 Z09rCtPf8jHbNdshkYIOqAAuHiWuSxdHKtKla8nCrdU7n2RgyZmVaVKgOiCp9FNo+aOf4
	 Of4cJ6eNcmsm9D77PVlNZBzkYeNTLWh/Ou3CYEAJYL006JOjltpnwO6HnnJ0ZGsfDfnN+
	 SdjB+lppxu4tgSOhj16g672d9OUym9e5xyh0ld70wBLHrArUN0jl7N1pUboFBza7QMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o/K+1+gx";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE66606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE66606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/K+1+gx
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2100831c88.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576001; x=1798180801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mtKohcMiLgBSwUug43Y83b63IVq6kkAv46bG5SzxnEQ=;
        b=o/K+1+gx78TBJ2Lexf5H5voL/QjlSfyy1E5ZNFyWPJfUunGK42ZZVqDxLqeUHd2ybm
         1GyT0Dnpm/mP07GtCkT9n4WEKo5Db1lAS6r/rXGfe9CcwUVouQhkl+C0tajdLXeKhsHr
         LaMfRHXC03PesAiRwAFuM8eYEg9H8jEXbctzHT3FKl6igD1oFNcgI3IE3DgPE41xbm2v
         KYejlGjqoDgrDlYJMbpjKfmJFe2FRKo4mAQ1ACq/SaZ6yHhHAAmSDrC+iRu9bQARaLN/
         x9Z/s5iP2GeecOV2puzK7/Vg2DIX/totJEOH928Xzo6M+/EXRjfqP3fN+1M5mkCbTilw
         g1Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576001; x=1798180801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtKohcMiLgBSwUug43Y83b63IVq6kkAv46bG5SzxnEQ=;
        b=mii60e+RBosfJfySssh7HRUgxgAOh0Ho1bcrm8eDotFBeD2N6jnhglKN4VKjzk+jP1
         a7ikLTyn6dr9ROZWNMVJa1iKo1b1HnoGDhli5hweUFdB8sD0nXhXGJP4mvkMpTBoddbx
         kCc9d30o7Z0noq0+FrZY8zdPi19LG3ysIjtn2dJZ9cRrM49l31GkHn9Qex5Ie2eQgeaq
         YRxLclIgI7l+FgqD8EMvR8RxHLqxF4c3WXgvpWEze4mWzRoW07aBcDw66SNj8o4Q0gdB
         EJWzlaDK6g0aU2EiEpSkDSFTVA+OgWqONXxD+s+hzU9YDO5NAjx8k/zG0e7IfFefdfTp
         IWyA==
X-Forwarded-Encrypted: i=1; AL+hErGczu9WcMr6NSee4OVY3Q/kgcMNROhItNYp+mqEnsdUPBB2ilFUFXNsFnr4gjsd8SBj3wUETu0/CGexGGKWVw41lwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb2Urs1UkYbtAujKXV/NFsGq0UYaW/TXqY+tT0m/OVA8IKk3F5
	BIkfeujv1SF7KWkyolnQ/B4TQjilxXpAGvXUy3jGKC3ygyd/1Ym4Pqrf
X-Gm-Gg: AZFdTZfqvX0gmHmiDJPGLrKSNnUYS2qqk93LVpK45h/Yvzb/N1xLSkTe4JMKT9lhBQV
	mQOFJQZWpgqdV20DIPf7Xpaoh/Db7SI0xNINRX3xKTAG/8vEUZnpvG2gUrt3bOeQkYAgXivIFzh
	KVUCAesjHcQy4qezMzINObBwW45qU+54HhPc8kndGoMt7eZtxnh4A0Vry1XJEjce8LfcGbWGzdl
	lEI9uufTbYYY3xH/z0sZ+8IeKq1rJS1N2F/dlSrYyf2qfXXiGtxrhTn3XgT8LFn3zybSfHZjSvR
	IcVcYVJaBzx6Q+EcM+aeUKLyg2k7I9a6clTJN8xPAh2MChKIFbcXHHUlw6I5yqGnHtr/LYRYnK0
	3wPdk+B4EOIXoDQhkEFb4NQbMfj97HxUq6VgowH6kOOhh6hJ10xKYFHs+QNiywAij6u4G/HoHVB
	tu4h21AnYRxwpUNvZSimFiy5jPJWSoWtNlZddEy5MkzXA/hDQPbNqowaHz5CiyoUQ85aWZhaiGv
	I81q8pmZLn8EZDvprd6PCtluuRhhYcYL+f4ouYMdZ6fgsJ+pGUjbX+0r5fopgJWRx1CG2YaqpAJ
	gNiYjaZc4GyTXkso/Z8ld0Revp6dQMV1OdZFryR18Bk5t5q/oCqEeT0HMM8quyPRh3M6UOKtZ2W
	IMOYJG4AhoVDV9kmX3Ha6mp7vRzMGD4YioBIcSbSqMAy9VnBvGdc=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7637:250a with SMTP id a92af1059eb24-1bc0788f60bmr4031070c88.8.1797576001439;
        Thu, 17 Dec 2026 22:40:01 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm23384895c88.5.2026.12.17.22.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:01 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	linux-rdma@vger.kernel.org
Cc: kaike.wan@intel.com,
	mike.marciniszyn@cornelisnetworks.com,
	dledford@redhat.com,
	mitko.haralanov@intel.com,
	jubin.john@intel.com,
	dean.luick@intel.com,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] IB/hfi1: Remove unused trace events
Date: Fri, 18 Dec 2026 12:09:27 +0530
Message-ID: <20261218063927.5062-1-sowmyatorra@gmail.com>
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

Commit 4bd00b55c978 ("IB/hfi1: Add AIP tx traces") introduced
hfi1_txq_xmit_stopped, which has no callers.

Commit 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
removed the caller of hfi1_mmu_invalidate, leaving that event unused.

Remove both unused events.

With the tested x86-64 configuration and
CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
2522 bytes in trace.o: 1386 bytes in text and 1136 bytes in data.

Fixes: 4bd00b55c978 ("IB/hfi1: Add AIP tx traces")
Fixes: 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/infiniband/hw/hfi1/trace_rx.h | 26 --------------------------
 drivers/infiniband/hw/hfi1/trace_tx.h |  5 -----
 2 files changed, 31 deletions(-)

diff --git a/drivers/infiniband/hw/hfi1/trace_rx.h b/drivers/infiniband/hw/hfi1/trace_rx.h
index 8d5e12fe88a5..e986d099178d 100644
--- a/drivers/infiniband/hw/hfi1/trace_rx.h
+++ b/drivers/infiniband/hw/hfi1/trace_rx.h
@@ -76,32 +76,6 @@ TRACE_EVENT(hfi1_receive_interrupt,
 		      )
 );
 
-TRACE_EVENT(hfi1_mmu_invalidate,
-	    TP_PROTO(unsigned int ctxt, u16 subctxt, const char *type,
-		     unsigned long start, unsigned long end),
-	    TP_ARGS(ctxt, subctxt, type, start, end),
-	    TP_STRUCT__entry(
-			     __field(unsigned int, ctxt)
-			     __field(u16, subctxt)
-			     __string(type, type)
-			     __field(unsigned long, start)
-			     __field(unsigned long, end)
-			     ),
-	    TP_fast_assign(
-			__entry->ctxt = ctxt;
-			__entry->subctxt = subctxt;
-			__assign_str(type);
-			__entry->start = start;
-			__entry->end = end;
-	    ),
-	    TP_printk("[%3u:%02u] MMU Invalidate (%s) 0x%lx - 0x%lx",
-		      __entry->ctxt,
-		      __entry->subctxt,
-		      __get_str(type),
-		      __entry->start,
-		      __entry->end
-		      )
-	    );
 
 #endif /* __HFI1_TRACE_RX_H */
 
diff --git a/drivers/infiniband/hw/hfi1/trace_tx.h b/drivers/infiniband/hw/hfi1/trace_tx.h
index c0ba6b0a2c4e..d88a65d143bf 100644
--- a/drivers/infiniband/hw/hfi1/trace_tx.h
+++ b/drivers/infiniband/hw/hfi1/trace_tx.h
@@ -985,11 +985,6 @@ DEFINE_EVENT(/* queued */
 	TP_ARGS(txq)
 );
 
-DEFINE_EVENT(/* xmit_stopped */
-	hfi1_ipoib_txq_template, hfi1_txq_xmit_stopped,
-	TP_PROTO(struct hfi1_ipoib_txq *txq),
-	TP_ARGS(txq)
-);
 
 DEFINE_EVENT(/* xmit_unstopped */
 	hfi1_ipoib_txq_template, hfi1_txq_xmit_unstopped,
-- 
2.47.3

