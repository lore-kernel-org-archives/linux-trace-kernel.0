Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063279;
	b=PkonQFdBxks+JWXrBKcGWYoF6hqKZgJucjt7LHDJYuHhiSnjmj7GZgF+fCkMXxZcbaxd
	 oHMUvrrQLfioLDOYO/3ACY+ifyL8CuxLXpMW4mvGyp1eaGoRih4CdSXK4zPL8kO6+Q9Fe
	 lhtVAVLVcKGmWGeILiu+jC6aaL/PuuCfsscMKfn0vm34a3httoWJoQtutW9x6qRERcvFo
	 77vtchne05qFf8fd4UvlS70di5ZWSMqUH8ZBKEDgCtizkr6iqvwG2x9Owt2p4gBL6fB1B
	 9eL7d+iHgpKMTc7JGe/VF7/WDj4GcNQ4eTSNOkrgOGyul0HuxlACvCk0i8dzMX+Jj8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
	b=WGWYkC97ztQjARGxV4PUMnVgQGnWcOqClJ5KMB6SgiXZx06XJK4C6ApzWRbkmYUDj+DK
	 RbmKIB1GjIndmHR7gyic4h+YYaQERtXXw/+5fLThHJXu45Bt0dsWW/ZnbiPwSZ7tyP9Lo
	 owXb4vueFn96vAoZ9RQHtKLy6AqAaD6w+ML/++O0Rug9OpdQVjEEkSJEjsOKQhSKANspo
	 3BFEW6+wbyeEY6JiHU+sK2iYuZhLVeY2h8TAecRdOaZwLfKRy/9pbr3Z41GHMQUjN86EU
	 1V+H9wXYSSo9JZo5iq+YS0eUaBcy5/V+V0R09DTgFRIx9X4sAMBzGHR2cNVt7uXMaPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kATyysBA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atR2G68v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F3B606A689
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F3B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kATyysBA;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atR2G68v
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNL4VUd1195768
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XN+HQO8gAUx15ffyPXMRFRM7
	FJNkYN/BCPa/XWoiewc=; b=kATyysBAgVIuxVfkxYhI5ST5uGOhF4zB4RkHjJq8
	Cx0OFdOmFgqJ00GBDOXkbWt7CYrsEsmcmXOXhDtcjPq/Y+y0L7IL5gYWjNQDeUEQ
	6usFEWy+NwF/HBS2dWd/E4lImUHMEv2hohUAo+aCVrvGIXo5PMFomYC2E876SFxS
	icBZa50DDg04BHDj6mJt6C8jgZ0jpvvJ+6oupQ3DXD68SrST0EcQ0VZTkTxwm7RX
	D9j3zqJ5kjuDnLTsBnf59Ckkg6PEWJcfHCyVjTQAY0PD+tBt9ObnN24rt8tekCAY
	dyviSYTBIXFVXeXuTytmre7zHwsMua2f6l/3MbZRJYnk0g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw703mv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so3668333eec.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798063277; x=1798668077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
        b=atR2G68vJJUivMQ702pAHPWpM3rD64GvY77OMbb/O7seXLcCgYp9xMjpuxSRy5I2BD
         j4IXmU6kUVUu1Kyab3K2tbr2RIj8ncgo+hQbU0cXhHaNn11oJhlPhNe27hwFH9+YQ/Vv
         l4XL6O5Jsxa6la11xbqsgQTgTEuUgEnbFqp/aYR4HElnaQHSGohnksxQWQPhS+dNlZkf
         0PuT6qPsZd7HpSCwsbui1RcfyDHZMXrjQrjRIFdliRFDkzmjAJBGKuO6h84HoHHD+fLL
         qsCIvZa1D43cbq6V83GLPYaZ3yiOPTwwdKGE1HZWk0PrmEXEAuFpgZmox4vT978zXRQL
         MUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063277; x=1798668077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XN+HQO8gAUx15ffyPXMRFRM7FJNkYN/BCPa/XWoiewc=;
        b=LwYsXhSZM9KSYAzC/3Inxp83uqg4LALt83f7lJ6vZd4TKbnkUKT2vy7t3F/iwORknq
         KCW1lxbZJ9o68l2AZ49MeEx5c6LEnCbM8GJOSs0FJK3MG2RXQHm936L2q0ArrGK5MyUK
         H+vLRaPAze9avUe/2Z7eMG5YYdVI8+ToHLv7SZXoZh777+J/S/IX4bQbp1pTNOTXFSEg
         uJMCz157yjXIz3ID/L3kS9rVuDP1SY1/5V0/+9r8pLclIp5JYLjIS5P/CMv5IbmDEKIC
         6FW2qrhrwucQ38HjpndHnp6AmH6TxaewQmUlFJPX0Ry20OLRMB2W17joQ3p450UxP6PC
         SepQ==
X-Forwarded-Encrypted: i=1; AL+hErE50Gu3wjTKiuQTdLYvlFP7qdgoeUEnZqMVINvfZ/WjjaciJu+PBVVfko3QEFp0e5ucSh6WtVy6qMqZ9aVyRnbv1JI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP9djTftiiR+W9ekp3XpjyHJx3+3EdO2DjbSSlCVL/2iLLEfog
	/aqNaQK+okr2ePj9BbhJS+OLDH4U9ljzlGrR3rp4l2W4UTH8SnBxy5m9guxDBlFW4jHk5qOka4m
	3IUgY5Awx6BUIlZla3y/qVMHd26UH8UmR8TJMc415AJPbb+QGNQLB/P84FhV0iGD8Hnqr+BzG4/
	k=
X-Gm-Gg: AZFdTZf8aN/wMhJazh9N2/m/LGzyoK4fXkFtjxVpwVpzGTuNzXmG+QOt4NS56uxmMI5
	qUFui22FKZdZteTNSzmbzqfluafshP/sLudiShgk5TVtz+uNhWHv0KVtTCyAsbatJVCOTof3Jeo
	eh5rRwxrfcIIHuijpuv1nGEC3rncIRJeXSWBKPduCnneHAlqnL+MwO3X2w9jaEreEfTS8GCQSnD
	izvaCaKXx/w0YkV1laHnnHp5zmH053j1RruCHPs0hQ2Gui7HbROQ3u3qo221dzgF2fG/ZUAlw8C
	EQqI7kVL7UJ6J/bV8adTT9SKoUk0yjoBJKMOUANtXmlRy9AU4v3uxZAGkmPdzL7N+RaO7gPGrH0
	rIr6Qh8WTP4XWsdbwrQRLR5mr3XYoxpFDOoSI8OACNcQTEb7CnUksVj0EDap0Hyq9wbIAnB8/iP
	7n9u0idtXh8rUzlBC/EdJEYFgHpW4vhEJ/Rw==
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr8368034eec.0.1798063277080;
        Wed, 23 Dec 2026 14:01:17 -0800 (PST)
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr8368001eec.0.1798063276581;
        Wed, 23 Dec 2026 14:01:16 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm45419525eec.14.2026.12.23.14.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:16 -0800 (PST)
Date: Wed, 23 Dec 2026 14:01:14 -0800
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
Subject: Re: [PATCH v4 09/18] platform/x86/intel/ifs: Select CPUs from
 topology_cluster_cpumask() for simultaneous IFS tests
Message-ID: <ayxEqpjTaTVZEoF3@hu-ashoraj-lv.qualcomm.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-10-ehab.ababneh@intel.com>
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
In-Reply-To: <20261216004853.429364-10-ehab.ababneh@intel.com>
X-Proofpoint-GUID: IkWY_vKUiiL1HR7ndsD7Kz8T8-7nVhEz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NSBTYWx0ZWRfXyEqV811x87gW
 IYOkOq9mBWdFjnkI6b8UopNgHBBUoPwHHJtZzPsTDpKZ1D1VS9FSdcC11MSPJ/gy6l75IKW4xak
 TUhza0Aqv5cAUiRl2MbbLFSLk+gTL8FtqP6buUJ3e0+7EPOwn3CqaRDkN5dpDQNmuV8V2Vty/VK
 7nBxn+L64nI8NKH60dCJ1ZIgLSGpDkJ6po9FpZWFBif6Primibc1jAe2m/Fgc7Mvj/aIjX4nnz5
 FeX4NazhC80xsjKjQ7HslRnRR6Cy4zslSE7T12ePGMgP/ZR6IJTi6CzovMwFJxvsTS1RSeZ0MCL
 JdzOBKfvEWZM5pnr4OdkbAf0yX0uQ2H9zJ5Qre1PufldOdI2K7dWww6E8MuMv/dIOv04H9qkI/u
 d5oYyjErSsRUhDHeMqj0rplogTKYW3mon2UByBCo7194RpLWSl7bE8S+R2xhNqvsWnw0D+PjApF
 o6zOp3d9fbmJK7+EeTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NSBTYWx0ZWRfX0T5mPAhZcDgi
 NzuDlT5V3aFUNAu5mDBMWDZHKhaMbX9m3r09YD9sVZCUsGJ4xUXIpcf52uZ3kQNNneKnotTE1NU
 eH0cJODOHQcxFaE6coEEmmQ5V5dK3AA=
X-Proofpoint-ORIG-GUID: IkWY_vKUiiL1HR7ndsD7Kz8T8-7nVhEz
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2c44ae cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=QyXUC8HyAAAA:8 a=7PH2oCCeVbEOQfVSQVwA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1011 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230085

On Tue, Dec 15, 2026 at 05:48:44PM -0700, Ehab Ababneh wrote:
> From: Jithu Joseph <jithu.joseph@intel.com>

[snip]

> +/*
> + * Run @fn simultaneously on all CPUs that must start the test together with
> + * @cpu: all threads of the cluster if all logical processors must join,
> + * otherwise all threads of the core.
> + */
> +static void ifs_stop_cpus(struct ifs_data *ifsd, int cpu, cpu_stop_fn_t fn, void *data)
> +{
> +	if (ifsd->all_lp_join)
> +		stop_cluster_cpuslocked(cpu, fn, data);
> +	else
> +		stop_core_cpuslocked(cpu, fn, data);
> +}
> +


When all_lp_join is false, should SAF run only on the requested CPU, or
on all its SMU siblings? The mask says one and the dispatch seems do do
something different. 

On systems supporting HT, have you tried disabling HT in BIOS and
running the tests? I suppose it should work.

Also just for sanity, having the sibling offline and running either just
on the primary or the secondary alone should also work?

Cheers,
Ashok
