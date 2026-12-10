Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921938;
	b=bcf/xshfQzZSjL3ffzgf90lLJtrf2D18C6x1SGgcIZ8Y2zNvdyGJMfCO/LDFVLVtOGzi
	 ixVr5dbdxciJTngtVN4TcJJgtb05ENHe8KySlphL5OFggogMzpf6FoRsk7RYYgjU5Rf1O
	 8fvj77g3Xfypzx7a/OKqoE9KDAEP8beG0c79bJNmqMGY9v0OQT2sef7bI/9MusmKTlXNH
	 nRmZ85/NLFAX/Bh+aPwIUB+1EQ3L9D2/iHOHrjUhHFlkAA3xeijPE2D98tfjNeMiYd6kM
	 o6782Qc5XaY0dLA9BdCN7ZpbBXIXhNUk/1sGAhEGc0yOV7jWJGXmcgfmnyoHX6jbNHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w1x2TxT4zrOLvQLYxx/5PPj264fy8JAgKUPnXlfI/lo=;
	b=jCm2Ki5c/E1On4PRHUC70+LmRQQGgCrj8ZVIVJDt+LVST8wRoAImzg6WwaF8agsJRI4J
	 IsmOpGZ8iEs4Lw61PwTzwIMZbhtnXaGjpWOsr3WB3bNDP5dV4SWPGo1nDGpAU1ZZrruAl
	 eW03CA3yiUOmgAR/ciSz7ar1XnhM3ELpZYVLS373Seh2RXqFBijZy+0xlLajbflQ6Ezwr
	 FSoGLUfnF8Cu31wRlWFzTv7GQbHoKH9rItvA+glM2AatEo1BTts8Kz5Ngb48IQjEQsH03
	 wEuvs6X3D6+L26hlVQ750KTRTPF3WNFLn2NMN5cyOacOPIygbuhnqeXSyw+l0urkUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l2dj9Xc5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCADE606A32F;
	Thu, 10 Dec 2026 16:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCADE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l2dj9Xc5
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEBCpO2219609;
	Thu, 10 Dec 2026 16:57:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=w1x2Tx
	T4zrOLvQLYxx/5PPj264fy8JAgKUPnXlfI/lo=; b=l2dj9Xc5Ecdv/p3jN56Cfa
	rCnWaT5b8E7P6vEZOec9T9FTLsJYwDNag/W5bTFFM0l4UbJ+xiTe3JW1NfvcFpsQ
	fTh7gzhGn6bgJiB1HU3Y/kHKqIwmqT3d9nJqGrYZ1ebuz872TmprJhQb86+MfRd2
	zOXOMhIzCuyZg3wZoFSWpXpKB7kGW2JI+1Rbok4ulpM36AO391mxXzmtB4akGMyn
	yujNDSF1QEuflAwLFoMHm8ZePweGNxlwxI3K0Gk1vGSy70amdTTDseWVi66Tkb3U
	N/6aTjZ4ukoxDeR8vd3zF11TyY5FVCyg65s558AdCsBo4iCZYtN0o/IFI62C/gJQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7y7dq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:57:44 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAG496p656065;
	Thu, 10 Dec 2026 16:57:43 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84r2sq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:57:43 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAGvgg431064336
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 16:57:42 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CA5F55805E;
	Thu, 10 Dec 2026 16:57:42 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1010F58063;
	Thu, 10 Dec 2026 16:57:38 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 16:57:37 +0000 (GMT)
Message-ID: <14d18694-26ff-459b-b30d-e74d9e0de423@linux.ibm.com>
Date: Thu, 10 Dec 2026 17:57:37 +0100
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space
 unwinding
From: Jens Remus <jremus@linux.ibm.com>
To: Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org,
        mingo@redhat.com, tglx@kernel.org, bp@alien8.de,
        dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        linux-riscv@lists.infradead.org, shuah@kernel.org,
        linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org,
        linux-perf-users@vger.kernel.org, indu.bhagat@oracle.com,
        wnliu@google.com, dylanbhatch@google.com, Fangrui Song <i@maskray.me>
References: <20261207212625.1532012-1-irogers@google.com>
 <35aeb125-3a01-4422-b0e0-52b2d3769a05@linux.ibm.com>
Content-Language: en-US
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <35aeb125-3a01-4422-b0e0-52b2d3769a05@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX/gHyIJj/uS7P
 4JTwwNVio+6uFb4iGyu5sgJf4e1g/0doojRd39J31RIxkGrZkX9oDD68prju6SXJyIG0jwGYBz1
 Ya45S5SEwYkymMWZngbn3wim2GzmyIKEkY+i0bLmg58yb8IprEgYDRP8mtZZQ+E6k5D1QS6sGRM
 vTf9EntiaJWhpacVbXKHW10N9qvEwfRPij4TtIU0rTUAed0VQTom6Kp+5GT+gUc+Mxo+5Sry2wI
 OaMM1nrOGa3xkISu9Acyq1b/R/XMbyjg951/74+2DS7vhUJtm55+wxIVsUJaXK243W5QWY9GlzT
 KJMJt5gVw0OrfPXyd/KgXZ0Ifd91Exwwrs3gLXM+6jINiqjuQY//OIaad7gya2/npzXHUpRw4NL
 0v2Vk9OPZ/hq6ylE3hlA7BYtccUntlLupsnXWKxniUNqILpFWjtVVc7orf1Zp5thMIciQbZMPzu
 B3POM7dasFF+4xq30jg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2YYwynM9+nCL
 BrIKrtJ9SysxjrIbBSXFflEFhxihEMmW6nvzqXRBIgEl+ZmiVsgOOUvTYjbjlp71eCrqSvgxtyx
 ntNB8gUljaKC2Jd49vcA9vvCuu/2Rp8=
X-Proofpoint-GUID: ptrwmbfakX3ZAwxopFbDK4HYRtM8jpi7
X-Proofpoint-ORIG-GUID: 85SnlqauLGafi7BD3LYo4LvRp9Zub2ks
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ada08 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=TOY_8snQAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=XdEzxUddt96c9FVtuLEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1-V9h6BHp-r8_tbamw7_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/8/2026 5:22 PM, Jens Remus wrote:
> On 12/7/2026 10:26 PM, Ian Rogers wrote:
>> Overview
>> ========
>>
>> This RFC v3 series introduces Minimal DWARF Call Frame Information (CFI)
>> user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel
>> for deferred user callchains (unwind_user /
>> PERF_RECORD_CALLCHAIN_DEFERRED) across x86 (64-bit and 32-bit compat),
>> ARM64 (AArch64 and AArch32 compat), and RISC-V (RV64 and RV32 compat).
>>
>> It enables reliable user-space stack unwinding across unmodified
>> binaries and shared libraries compiled with or without frame pointers
>> (-fomit-frame-pointer), using existing PT_GNU_EH_FRAME (.eh_frame_hdr /
>> .eh_frame) tables without introducing duplicate .sframe sections or
>> requiring new compiler, assembler, or dynamic-loader support.
>>
>> Following feedback on RFC v2, this series has been narrowed strictly to
>> the core Minimal DWARF CFI interpreter, KUnit tests, user-space
>> unwind_user support, deferred perf_events kselftest, and MAINTAINERS.
>> All kernel-space unwinders, x86/arch .cfi_* assembly annotations, build
>> system changes, and build-time minification have been deferred from this
>> series. The optional standalone host verifier (renamed to verify_unwind
>> and extended with standalone x86-64 ORC verification) is split into a
>> separate companion RFC series.
>> Motivation
>> ==========
>>
>> 1. Limitations of Frame-Pointer-Only Unwinding
>> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> Many Linux distributions, language toolchains, and prebuilt shared
>> libraries compile with -fomit-frame-pointer by default, and even with
>> -fno-omit-frame-pointer, frame-pointer walks miss callers inside leaf
>> functions, prologues/epilogues, and hand-written assembly routines.
> 
> This would be a real benefit for s390, which does not support frame-
> pointer-based unwinding at all and s390-back-chain-based unwinding
> is unreliable and not available in most major distributions:
> 
> https://conf.gnu-tools-cauldron.org/opo25/talk/Y3CVHY/
> 
> I'll send my s390 support on top of your series soon.

[RFC PATCH v1 00/10] s390: unwind_user: Minimal DWARF CFI user-space unwinding
https://lore.kernel.org/all/20261210165420.4052566-12-jremus@linux.ibm.com/

Regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

