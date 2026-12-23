Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064443;
	b=k996Manqd25mu3QhkLzNCgshukgvGbe6kNnwPccjUx3ruNIa1LPaN8kAkMoQAMrYaPsF
	 P7ZomvRdTCL0XR35WKXg+pnEC4P+WomY4itkzGgXLRW//PWK7fl4kQFxCOk1HCaA+yJR1
	 F2F74zlrLIRuSJuP7OHYfLu8LiEn2GjjhfCHqW0t9SnWb1+ap+svsBunY5l0eU1uKiJMc
	 sC7iLKLOSU48uEz+NtBcSkXpX6PieVAotXFmooZJyXVYt0rT9dxD9GNvB47hHdY/zGc/+
	 WX/Pxluq6RxkaUAECRqjldDNBPqeEUVtCbdBQ3M/dU/dAaKq1M2QSiU6YjfRxJw3UYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
	b=hCSZZ/apkYS/7XYtF/9egxMAHCjKoLAWgufkkkvc3huNMggQ0zbBybYjPaQ/HrR7PtHb
	 enjOPq81oy3RtU4C1UFh5GNfJiWhmsJTMJf9EW8UIxw/UiskjInqd4840xaG+f+l50q/N
	 RcGSUAVwFCkOAkDTtm8/8zXAn19sJ+14sDxjRrSWUYaH5XYHL8X2nBAfKfV5UenwGFNq2
	 PSxrwZc1k0zHTiN6W6MaBz57U/eZBUnwgqDCDEoZa07ZTLFD9dAKwstfZnOiNQR7Qql3v
	 C1MsV9bgVE/B8dXBbBFmQcfouuF26JTvj3FPJfcqzEWyFDABjtjm8KE4wPJ91Cj884g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMpLlXfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzSrIj7G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ADA606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6ADA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMpLlXfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzSrIj7G
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLUs42062450
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NSUiYhNEcV/ntSTGbL5uSb/2
	KUU/jb24T4vT2K5FZMk=; b=EMpLlXfZKSsfiagauvJ3eWckvJckkrRW3yNzrw4w
	DrRUTKKQDvFKx/5hqfIIesBesC0/JVOw32438WLXcxlOi+iI5DToic4Ntmfmx+3d
	XWw190vzTrEdugBhMNzbIRRSd2uWW4ZaeqYN4qS31z2iBY0rTuO0qQEFgHa0yKLJ
	VUGUZhIq8UXc1hnPvkDtMHgTbSK4gGXFKQio9euCAe4iSaVJ4yEI+dSsKO5IBIO8
	BdPcStJ2i7FgddkHSSXYy/0G/+9JsMuJQFDOtO0CMmChh8JQIk3aKbtVmkg3p5mP
	/T+VLUkd1L4quQqz9ekiCMmGHbYBf+8SrMCFQtT1T81cEQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0t49m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:41 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3203726eec.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798064441; x=1798669241; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
        b=bzSrIj7GKqxXEw3WZfTa2ApIas0WiLROG1PoI4rvqUidxiFa9XwidngF+gegmJb4nG
         NB6nTWYafqFmvu+hho6rnHn7LSyVHIspYe8PcoaxUDP23u59eKqfl8B8foBh4E4yEWLG
         FwxtcHu66puR4j0n63Iv3HnVplz6wwv6eCEcMHOI1zvAJYGR5AQhVujtzOlWIXgypRFU
         4oHX4CMkTd6wphn++B+I9vL5ESZ6q4MJBeARNcyQ3JoFjmQ+SJQjNC4kDT8cfnEJMwCd
         0RM77OxfbKk3DZ/tFthxnD5ydZW8YjvEkv2n6mMIkwh1L46hiTZryr2JmDmd1025yorj
         6b/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064441; x=1798669241;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSUiYhNEcV/ntSTGbL5uSb/2KUU/jb24T4vT2K5FZMk=;
        b=m0D/8oCVSkHybpEqk8B3t4C6Wy2olNB4FLR3NNOe68ypYP6QeJpADOfqusMWrlSb1G
         WEZIHCLdGhdUSm7SX7CTOoOjrL2vJQfnitztzzjz/gEPEaAmXFqsE52hnoC4CxCM254y
         LCZK7eWSehw7s4Z6C+sjOyn8Euc3wVNuHrckSpt+R9rMX7tHeoorSI+Qm4xOIdhggHsR
         Ihj+bbNYk3EiaoJtW3Pn8EisMkANqncEFjwrfwuQHPfG6/z4cPpeHK4vIxWBApRLBoNJ
         kOY/cXRpPQpTTA3uC/oRKk0hZS+qaxtO2WjXrBVUrAQgdaaVtVMQchZf5T+uakZbYO6q
         Polg==
X-Forwarded-Encrypted: i=1; AL+hErFmWqHLRg8pHiXe1DASsnmamGvwOs2AVfyIPYr09WBu1KWvlYLqwbMcTl/41oIowJa0F+h1qHdscuyIqDrf48ttBzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHPz1aZpWceBetvbTMYsFS9WA3VzNt5PQiVT0nlR84mbz1gN+q
	NzPpz6D7cOHzUM7iuwGsLOh38mjlW0ez+0+0EDsW78ae1JlB6/j+8gbk3fRBbanYK6wx5UDAwjb
	aI2PjCpL7wxH1mRetIvh+5bh8BI412fsV8qyoe40UhWP29k4EDlAnTBfwJW50sX0PkrTUhUvho/
	4=
X-Gm-Gg: AZFdTZfuvJPKz/UVy56ZEQONaQCc8oMgbFNdoBg3mi0WeuA79Bw/aPBIos2mmXeyvPB
	OCIEeoYNlTwNsh08yt/1eou0YGCRBpxIRHa2XWvQBcVehfXGdbCtXP3dz9nTrl1Z1XtAX+I21Z4
	2MWLpkr0VnRG/1FDX2aApOUb2tjxUmdrsGsXSb0x5+yjWoDCVSqBtlKhibjxgQqEIIMitsXOCbI
	yb5oXGc5XX/iZGocyPmtWg7b9H4dVh2jnntqaKROevLPqmE8pdTo4hCfo3oNdIxFOpdSin6o+aO
	QOo/7rQSCWUHUlvNaPE0IKtELRo2M96DDwl0f007awRkng5rvxcfhi/H9wJvqQNiphPQc0eWhcq
	rZN8Uvm3xItQVcXBVtehOo0x5vDG66eCq0ZqrdGf1fkIEKpkMQZabZuZ++lSFMhKtqm6AaqBEw7
	csXxnDMe1DTox4gywLiUsZr0q4LvnCEeYB3g==
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr9138280eec.2.1798064441180;
        Wed, 23 Dec 2026 14:20:41 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr9138239eec.2.1798064440531;
        Wed, 23 Dec 2026 14:20:40 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm44400476c88.6.2026.12.23.14.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:20:40 -0800 (PST)
Date: Wed, 23 Dec 2026 14:20:37 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: ilpo.jarvinen@linux.intel.com, hansg@kernel.org, tony.luck@intel.com,
        ashok.raj.linux@gmail.com, platform-driver-x86@vger.kernel.org,
        linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com,
        bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
        hpa@zytor.com, rostedt@goodmis.org, mhiramat@kernel.org,
        mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
        peterz@infradead.org, sathyanarayanan.kuppuswamy@linux.intel.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v4 01/18] platform/x86/intel/ifs: Revert SBAF feature
Message-ID: <ayxJNTbwvHvV-D0n@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-2-ehab.ababneh@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216004853.429364-2-ehab.ababneh@intel.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfXyWH67Vq2nfvU
 hi1fG9RLAkbs/nxR/pDZ5tHXdieTLgnVo4I5TRc9eBvdYxbrR8D4W1dLMzG6LTbVb9W3uLPOfjp
 94inlOKha5j1kLqQ6r7hVi+x2HPI3+KS4QBB1WGSwCsifr1g2l4Ev6ekenWo3AXx0IimfYF92HE
 6bWgKKUUkcrNgw/KhuxZEOxcGFhHkzMWMN9w7vcU7bs1dcL0JSDkSJhCjfIRYzNruXi7NOw1tZn
 5ZmPECJgBeG67opabaqXQhrsERCD078SkaLLrVLs7Q8H4BNwpa9GnaQVkeB5dFvLxwBIPsgZz4V
 LkHGuk7U7mpecwDCVhsL1KwtXwY290XJefp3ok/xqVs6WRRVBbNW1w4H7fXbpb46DhEJavF9I1M
 5HwXjWPpM56FJDP0JQ3+rzMpT0sNgJ8UT+CwDaMpvGtmVxsPQZrLf+1uj2KyEJg1ITzfnX8uwA0
 IOsPsW2pmDYb0Q01SBA==
X-Proofpoint-ORIG-GUID: hYozPfBdkWgg2zM-hqGwZfil4ox3oEKV
X-Proofpoint-GUID: hYozPfBdkWgg2zM-hqGwZfil4ox3oEKV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX+NKjc9/L+ieU
 Y1hjBO79CnkrVNza7ZmJKHL4FwKCh/qmL4ovLPKmJz+HSM52gcvNfoCqg+h8HbV5cTW03mWlOOX
 CrZ9UOCPuIRi1HKYvA8GAlBr1cAzkPw=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2c4939 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=QyXUC8HyAAAA:8 a=siee76M4rwd90ZygA4MA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230087

On Tue, Dec 15, 2026 at 05:48:36PM -0700, Ehab Ababneh wrote:
> From: Qiuxu Zhuo <qiuxu.zhuo@intel.com>
> 

[snip]

>  
> -	if (ifs_meta->test_type != test->test_num) {
> -		dev_warn(dev, "Metadata test_type %d mismatches with device type\n",
> -			 ifs_meta->test_type);
> -		return ret;
> -	}
> -
>  	return 0;
>  }

This check also applies when loading a .scan image for
intel_ifs_0:test->test_num is IFS_TYPE_SAF(0). 

Is dropping the metadata type check for SAF intentional? 
