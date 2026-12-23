Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064849;
	b=5cOOK8aUOgYaN/rKuVINYBZ2zkTgZIfVOLUNSVTb5dXqAeEf63mUQ25JK8K3zr6WSl+X
	 Ir5jU/GjvIAs8fMkKPQD/Ta3UNpTs44SKnsFOalGfZxXtZMThWd2ND6mKxPJ4vGQP7SxT
	 OQO0YhF3eq2jm8JeRYAOOHVFxGnv/LkrFjsCa7dDYEUM8tjRMlwqO0naC9oZ5AZGVnojG
	 9P5G6bRqvvuBwGrIyKpOaUqEXgRG9C77XQ2ffF5jZp7z70+kPt0Vqlm1om+Lu1qW2PC9A
	 JPxwu59Dcyejyp6QgDMoKe7QN/V9R5HlJ6b6rLBCz7y1/9f05TtYAkueQ1lCZH7H6JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
	b=EWwVMOB7yxS5Z7+qG7dnlVlnZMnFAunqnrfdQRC0lu8YvXkSrWhFJW+GdU3COPuafiuc
	 OLFWm7K2N5ie9M1y0wd6HfcIbdKOWSdfPgCVG4OGVmZC9WcKF1ZdnesSGQV2jKTKWjxl5
	 Ci9Sm7x9C6Vizo+fa0SdtwliYdnuc44OUln748BQSNW+dsir6H9NIPTh/RhfGnFYDlPfO
	 zL0aWbs4WKC05MuE8FC7Vg6RVq5XBOKYSLPozYNcOHRKGSf/Hh20vqRlfJe5eYm4IqZTg
	 FjLrT2vcHrsRaCKDAnh4xOLIkUBCIHwkw7wpgUMKe1hwOaerdlWCeWw5Lr0m0SbrGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCHISmYI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFHK3l11;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77156606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77156606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCHISmYI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFHK3l11
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLJAW3404935
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ARU2hO/Afj6E10RsHnUIitoy
	ZZ7PtyCVZ44T+vA+sCo=; b=nCHISmYIKp2i73S0BqA1tzw7C6JHC6muu5lEbM27
	DEO9l6SxYu0v84sTyh0Ki599d9297WrDZ8KZvR+Ap1ylCILy13/8iWqEx/xhuOPc
	YASet4/wRSUj0F+IoxRod3mgIDzmKzSVwY6seZC/IRzrE4kPyunxBPpvvHFSXifE
	cCieDp4I86c96FwpsGr6rXAzreSsMVWBFKitBeCV8heHMttNfYzN/tjqGjcaNN8r
	Y3bcz3vCPjgM8heq4kJup4JvVVukgjRjxko6FNk2FYO98jDdT7LrPlPk6ZwhaRNO
	4UZAA2PpefOG02ZNs4yN42PTFvax6HjbzSim7XOAcF4Y7Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamre1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:27:27 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aad61c18cso7588915eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798064846; x=1798669646; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
        b=AFHK3l11CVgidC4di9+Pmf87O8VpYCp+Zt1XDqpLVD7HaoqzGmDMesEi8zAjwBmkny
         W5ZOFWtE50bzMreTK66h8c+JUml4jTrWEwtn1BMavrN9fb3Zi9zoGYwSENxK8IVBAima
         izriuEBe/jb2Fu5j0egXq+/LduVEtVrZLl4gD5spXuEvO+bpqo9nkdIJ/lOjNYtsLMjc
         8cNpufdXV91La8dCDuYiaPfAx3ZV29kX2LbT4K34HJo5uNVmbTIGpRQgTBdJTkCC5FRz
         zQV1cJdIBRUNMFXEgM79hquuCw6JCWb8E14+ORruAZqbLaj01cF0iDQljXev/LpYGp+O
         a67g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064846; x=1798669646;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARU2hO/Afj6E10RsHnUIitoyZZ7PtyCVZ44T+vA+sCo=;
        b=pn4M3CPGrwm6iik2b9gYN6ic3a9RPs8gw0DHw8+MlS9tYFsxrkAGsz8UXgqmEr0dYo
         YfhExvNf7w+OSB8Z/B5ydji7LU4f564h46Cv8vgI0OM5CqcoeXpZaxqUQddvv/034tTs
         1InnhM2DVpq1zcquUyKqGfmgcXEmahycX66T57dN7duoOROjCF3RWriaNTOBGNWNzkz7
         UOGs1iPnebaN0cVIiNJujpxhfyf+EJMDsgXRyVyoraqUdomwgw6Sntb1kQRZUXoRyKWf
         fwY7ugYgLY4+HkY+j8Hl5IxQyR6T72NJDgtQxrsZXtmajmAvmjxQZ7rvwovPq4sUqcWy
         gBCQ==
X-Forwarded-Encrypted: i=1; AL+hErGWKw0cPsCPgDp5aU6Q8vzB2CPyoPN9iNQt0tHTyrCA/QREBrQMoKS7IoF5u8bcjCq+Ld3LYedsSAPVmcLvushj2z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHSm3z3kLsTB+KSDVtThBR6bebnCLqAJgYQr893ZU4MlwtelwV
	Xu++r435e/WnenlBRXlQq036bapd7/Vtx/snzb9LHEb3WyhrPTWAZ3IzN3MEwbveTgQGJaX41cP
	DiIsVdZidcdrFpvnP/8TB/sGXBL8xQy3IQENhEotoSlMLgk2VJWylBp/z6OO3HB2ki+5W4MNnzy
	E=
X-Gm-Gg: AZFdTZfetoxLtPfp6R8MuVcgi0jFN55ENqxt/Q5nmOyR7yjsyVDDB6pFzCOdw7ig0pt
	BhJyE/SBaRWwHtqQCH1wLJmWqxQ2UfZhzgIqyISdrKNxUqnOnq/mHT0NKOU6BRyPbbsCb69t59C
	zZogR0EFFCadu7FkkRCe95wpO6Q/D0Ia70eUhfe3jusoVxjzPkTRzwXEZgfk+3tYZ5ndkQ9cIka
	m0/vP8osfOQwlPQHVKzr94U9Pj6hE1XhZrwCaI13/IhqXlMFrSTm893QeCKRoah5JXmE/4+502i
	iciyKAGWvvN6FMJ8SMTDipX/fOIm85l7u9xsN66WP8lXxRwdRTOCRoRVQ5Et1siu6XCGAC7N5ku
	5zjKMdgaWmByHNnmc1jifKeWI0gtIO/z3lJcinZUJBZknI6tvzcEFPRAx29/IzBf4HfAmIhR0Hc
	rX8AaMNqu1eHJU888a3QJA4H2D2R2HST7sxQ==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr8509108eec.25.1798064846407;
        Wed, 23 Dec 2026 14:27:26 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr8509096eec.25.1798064845876;
        Wed, 23 Dec 2026 14:27:25 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm40648148eec.4.2026.12.23.14.27.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:27:25 -0800 (PST)
Date: Wed, 23 Dec 2026 14:27:23 -0800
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
Subject: Re: [PATCH v4 10/18] platform/x86/intel/ifs: Warn if a group test
 fails with CPUs missing
Message-ID: <ayxKy4U2RwSFSs0N@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-11-ehab.ababneh@intel.com>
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
In-Reply-To: <20261216004853.429364-11-ehab.ababneh@intel.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX99QFxi5T1pM+
 dKhaF2cbs+VTuuBSSlAqCfVVfiNldcTLk/JubcdIktHhGNrVl20Ja6ifobTfrc5d+8C5qhnzBZf
 1k8t1jOHWgZbc28KW2fw7dnF8ywNbo8=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2c4acf cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=0gE5aR6RZITUj4z2RYgA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: KSYnuUMBCLmeSsaf7acvi2l2XP8ViXhr
X-Proofpoint-ORIG-GUID: KSYnuUMBCLmeSsaf7acvi2l2XP8ViXhr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NyBTYWx0ZWRfX4mU3Q5x30HyF
 AkqQqfTu9QQTlUC75YwIzd3NHMk24H5LVfooiWNC6UPe789K9YAVLt9XV3DIc+2ctBxeiVv6jvU
 iKT99jeRtTboLdsgpVSTqmOlZLdEJdpFzxgJu+MPapKj893eQxsDyqpdq1AMFJzwC0xZRIIGQHZ
 1ZCknSpxKNWahKFQ1H1Z6intqBU5qLumwF7lQTvnK9b6GkDdUrr8VZhbz4Z7HWUuFeSUm0VFWUX
 6f9XEkfT2vW8ZpqctYtJeQ6Zof+itAuMN+foKD2wsNm6TMradyOL6Zjy8uJEYghxdBuTnESPTnE
 L+LFgavkDVVDK96q3D26ZZHA5SRCJ7m8pCycjexs0LWPNzUSkT6a8gukMXz1uA+72YhYoIWdyKT
 ErASOpwZNXfjRsmR60jRiqktyObmr6kuU8fxh5HCWx9kMWGpCIATqot7s7r/Kmorsm2P07i8+eA
 8L9piPKgqLmKehhlMfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230087

On Tue, Dec 15, 2026 at 05:48:45PM -0700, Ehab Ababneh wrote:

[snip]

>  /*
>   * Initiate per core test. It wakes up work queue threads on the target CPU and
>   * its sibling CPU. Once all sibling threads wake up, the scan test gets executed and
> @@ -471,6 +500,11 @@ int do_core_test(int cpu, struct device *dev)
>  	default:
>  		ret = -EINVAL;
>  	}
> +
> +	if (!ret && ifsd->status != SCAN_TEST_PASS && !ifs_group_complete(cpu, ifsd)) {
> +		dev_warn(dev, "CPU %d: test did not pass; not all CPUs sharing the scan engine were found (group %*pbl)\n",
> +			 cpu, cpumask_pr_args(&ifsd->grp_cpumask));
> +	}

Should this warning be restricted to just IFS_TYPE_SAF? Since ARRAY is
documented to be core scoped.

Say ARRAY doesn't pass while the other core of offline? 

Cheers,
Ashok
