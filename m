Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746980;
	b=G0jVNAWKPQqj+TK5IJATWb3G+UDXJ1y3uo/aN/rjOyXgooHOhdl5qbuQVNuTbb7RxICg
	 8JwZGHMNjf+TY+HLU6hLSDQNRnFnlKUius/CWozRzTSiBl3OYOB2WZtSpz2JqkNvko6NP
	 ocBKzntVf9xmm1puVjxjOzOsazO7G+PtyvnnMXU51vhweT4RjPYDOXUQx+M18zpmgaaKZ
	 duW+iTHffSyuqks1h2uSu4R7l2iPdoc9bRJiyWUnw900BtubjI3UvJPCbvHywu00ODqzJ
	 flA/Rx3Zf60sodJAaz+sHmoVD3uvO8chc3eLs3Whr0S97OngKA5vXah3fEmTcWPdPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ms+mD5dLgQTwPGNqFkOGOjDc8LT76vQPOo54DnAT9BI=;
	b=oaIsKn4qc/2PVuBctI5xqf2L0tdsiCaJqTDu/kGP0j1XW+6JpCjzgOtM2qZOBVJK+onm
	 tYl7xtuFutf25QqxXLuAQ2OjI1XddTslaqjxO+Xs7XJPViuzBvHlIfBQidNfTunZpt7M2
	 N/vf9ZLRQRn23QvPR+bcmkdUz1cjALVa+urTLLwU+sEgsOdb4k36mRMtRTTOOCjTizqZu
	 Y+YCmwc/ujiJKmYCDGohbC51pP2C3y/ABxvlvYSDOREFaFyNvg5rjeFkVx1aRZhWc40nb
	 1YfJAR0xZ+XFBOeCnaGSl8PWQiI0CozSkFhVdU+jIGv69m7/Rf/ms3go/RRUijMSR3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rbAm6Wv0;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEDD606A333;
	Tue,  8 Dec 2026 16:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEDD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rbAm6Wv0
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0HXA1144305;
	Tue, 8 Dec 2026 16:22:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ms+mD5
	dLgQTwPGNqFkOGOjDc8LT76vQPOo54DnAT9BI=; b=rbAm6Wv02ml2spqm6lLRsX
	ts1RGg8csQY5M0BeF7t9rDs6fsVzPBp+SgJ9z5Y36RAL+xxd1jKCtHfK4g5FK03o
	dr30BGwO+bESLa/RtP+BtFRyNCqqqAGQXNxGglBxa7F7a4Zb5fSaFFjl88Yr4RtO
	Cpfon56GtPHfk7LqKz3ZBz0kyJoJlf91JsA460H/bjr5PYGBzkvOUhhwrNY4s4zk
	jGMWBdH90sAUfV7mJHpmr8YeiEijTuAwkkb7hmWUgTVZK8z1uWHr+vRTbtttSbFZ
	TfPfh276pBNN2woC4SgWhaUGuyuFBiPJ/yxhUPPTRB4g50gNLivdAQtAx9enJCIw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qbmnw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:22:23 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnLmE113429;
	Tue, 8 Dec 2026 16:22:22 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6h0k9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 16:22:22 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8GMLmQ22872618
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 16:22:22 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF5D758058;
	Tue,  8 Dec 2026 16:22:21 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B57758062;
	Tue,  8 Dec 2026 16:22:17 +0000 (GMT)
Received: from [9.68.10.25] (unknown [9.68.10.25])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 16:22:17 +0000 (GMT)
Message-ID: <35aeb125-3a01-4422-b0e0-52b2d3769a05@linux.ibm.com>
Date: Tue, 8 Dec 2026 17:22:17 +0100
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
Content-Language: en-US
From: Jens Remus <jremus@linux.ibm.com>
Organization: IBM Deutschland Research & Development GmbH
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: kK_hBBhGgvD0TK0wRxV1MHhUK3OkPK1j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfX4Z1t3sZBPuY8
 I2g6HQlC1Cxu0DAIN1uu6lxFuI1M6sznMCa5LP2GLrdAQREa2hcMnvgjYBh4RuGyIc2Nvvc0kr7
 uux/2mfoq73epc5Ghm262PdE45VaX4MzYI+o+1Dm3qfjfUde9K6fb6immBwZSNreNg/OyN4BzNu
 mi5UECiFli8Mi/GbrWtd22asFyyAeHgqYxL2cwpm2J4XwlzYaq/ZpqXFdHG73wC48unHOvIpiOr
 CGoGb3ucVW+R120GN/JkJo/P3I1HKPI8gZeipcbFEvM2ZIXaq+7FbvwSLvoPM8Sddmyntl4G+/m
 mRGEXs5xQKNSLGBwv2nO0dYxLhzFkkVMtrkw0g9SiNO8cxMaB+XzdzxA2So2S2AIfAKxOSlG7xj
 cuO1Q95yDYWkch3WJr/EwhWspPl+70eksbZDPS8a5UzuSeg4rgJ1/RoLnU8wfUwiFdHVnSxiKfv
 j3Oj+xDR5/bGqsZtV9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NiBTYWx0ZWRfXz39ktCnphrnC
 db9HrlaDZRmMaNTzoETfApBTd5vLCrM+4JU2vw/RMVKzOE6fHpTh0S/AFNuk2fwhvys7wIxOO+y
 Z3EM8mCTdAfsptl2K0v287DMs2sEEME=
X-Proofpoint-GUID: VqJ4jTGga0yP4yDz7DKx1wqNwFTEoodM
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b182ec0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=TOY_8snQAAAA:8
 a=QegZ8fZzAAAA:8 a=VnNF1IyMAAAA:8 a=6ELsBCV_t0xjkEj8AcAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1-V9h6BHp-r8_tbamw7_:22 a=_Z14B2EILkUCX44yj2ln:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080056

On 12/7/2026 10:26 PM, Ian Rogers wrote:
> Overview
> ========
> 
> This RFC v3 series introduces Minimal DWARF Call Frame Information (CFI)
> user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel
> for deferred user callchains (unwind_user /
> PERF_RECORD_CALLCHAIN_DEFERRED) across x86 (64-bit and 32-bit compat),
> ARM64 (AArch64 and AArch32 compat), and RISC-V (RV64 and RV32 compat).
> 
> It enables reliable user-space stack unwinding across unmodified
> binaries and shared libraries compiled with or without frame pointers
> (-fomit-frame-pointer), using existing PT_GNU_EH_FRAME (.eh_frame_hdr /
> .eh_frame) tables without introducing duplicate .sframe sections or
> requiring new compiler, assembler, or dynamic-loader support.
> 
> Following feedback on RFC v2, this series has been narrowed strictly to
> the core Minimal DWARF CFI interpreter, KUnit tests, user-space
> unwind_user support, deferred perf_events kselftest, and MAINTAINERS.
> All kernel-space unwinders, x86/arch .cfi_* assembly annotations, build
> system changes, and build-time minification have been deferred from this
> series. The optional standalone host verifier (renamed to verify_unwind
> and extended with standalone x86-64 ORC verification) is split into a
> separate companion RFC series.
> Motivation
> ==========
> 
> 1. Limitations of Frame-Pointer-Only Unwinding
> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> Many Linux distributions, language toolchains, and prebuilt shared
> libraries compile with -fomit-frame-pointer by default, and even with
> -fno-omit-frame-pointer, frame-pointer walks miss callers inside leaf
> functions, prologues/epilogues, and hand-written assembly routines.

This would be a real benefit for s390, which does not support frame-
pointer-based unwinding at all and s390-back-chain-based unwinding
is unreliable and not available in most major distributions:

https://conf.gnu-tools-cauldron.org/opo25/talk/Y3CVHY/

I'll send my s390 support on top of your series soon.

> 3. Core Insight of Minimal DWARF CFI
> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> With upstream deferred user-space unwinding
> (PERF_RECORD_CALLCHAIN_DEFERRED / task_work) solving the faultability
> barrier, an in-kernel .eh_frame_hdr / .eh_frame interpreter can match
> SFrame's safety model by restricting its state machine to CFA, SP, FP,
> and RA rules (plus AArch64 PAC-RET signing, a 4-entry remember_state
> stack, and fixed 3-byte pattern matching for DRAP/sigreturn frames)
> while decoding and ignoring callee-saved GPR spill opcodes:
> 
>  - O(1) stack memory, zero dynamic allocations, zero locks in the core
>    interpreter, and bounded single-pass forward execution (CIE <= 128 B,
>    FDE <= 4096 B, LEB128 <= 5 B, state stack <= 4) with Spectre v1/v1.1
>    nospec hardening and KMSAN output unpoisoning.
>  - Zero new UAPI and zero libc/ld.so changes: kernel/unwind/user_cfi.c
>    resolves PT_GNU_EH_FRAME on demand from mapped ELF VMAs (vm_pgoff ==
>    0) with a 4-slot per-walk VMA cache and drops mmap_read_lock() before
>    issuing faultable copy_from_user() reads.
>  - Full signal-frame unwinding (including SA_ONSTACK and interrupted
>    leaf functions), 32-bit compat support (IA-32, AArch32, RV32), and
>    per-frame fallback (CFI -> FP -> CFI) across anonymous/JIT VMAs.

I noticed that, unlike GNU linker (ld), the LLVM linker (ld.lld) does
not generate DWARF CFI for the PLT.  See Fangrui Song's (MaskRay) blog
entries for the reasons (search for --no-ld-generated-unwind-info):

https://maskray.me/blog/all-about-procedure-linkage-table
https://maskray.me/blog/stack-unwinding
https://maskray.me/blog/explain-gnu-linker-options

Can we come up with an architecture hook, that tests whether the IP is
in the .plt or .plt.got section if there is no DWARF FDE and handle that
architecture specific?  Although only very few callchains in my testing
are incomplete, because they terminate in the .plt of a ld.lld-linked
executable or shared library.

Thanks and regards,
Jens
-- 
Jens Remus
Linux on Z Development (D3303)
jremus@de.ibm.com / jremus@linux.ibm.com

IBM Deutschland Research & Development GmbH; Vorsitzender des Aufsichtsrats: Wolfgang Wendt; Geschäftsführung: David Faller; Sitz der Gesellschaft: Ehningen; Registergericht: Amtsgericht Stuttgart, HRB 243294
IBM Data Privacy Statement: https://www.ibm.com/privacy/

