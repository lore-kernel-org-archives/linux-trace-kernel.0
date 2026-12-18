Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628730;
	b=JUdrGzTsFfCd9YGSdAAqoy5Tb7R+OiXLuFvgmyC+gF8Fas023Q6QJ8jihZFe6I5wA1AP
	 LHpibG+OjKl624Kr5nhGp5NGKrxIIAaC1ZvtkaFn7Sz3MT87D+MsgcZ+uyEzM8+IZkAae
	 aHoXWShylaw7BalRTKqfDuhAdkkOABClbGD2iRZjoHhufjot0iuuPRMRbfZ61hnbf1VdU
	 Dav6xSV/nUd1RFdU4CiV8sReMnHE7gFkDubKFqyhkgg1zfqmQh/2av2XngXo/66/8Sr5l
	 UkZj/+lD1ECHNpcSIzx1xIKlQbjq+90FT11f/OqVbDpBOHYm7WL2O0oV7SPSG5awykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628730;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OmSJCAet/eXynh0h+/LQqiBaiJAMTHZhv+XgnRhItbQ=;
	b=0539HRETe2rX53seF8Gr+hhtd5Ajfe4sCzrbEpDDY1Fji1oVjA80g0eF2+V1xRBHYzXi
	 AJnqgc5SsxQqwfmEnnAbLlcEsI+hEDn4uZEVDZ/TpxzRZOYDR7IYGkqtN7WH6myc7KxU4
	 0BPX6CoMRGakOMCxpN5tqGP/L2NM3UXBt6lPDh3WQJuTw1V/HQY9sEH34i1Rd9L4CXfgz
	 AEzJWwxAX0vacLn5Rbr0HyvyPO4nOfCeKMKl9txoHQALUeeCItgoBaFLaS96ubgFf5lt4
	 q9JhkQaU6rryF50lVETbWPqXTvBsgnHTFyt3V4nywZhZWQlt++7IX5PuY//BuRQ7dlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I0utQk6G;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FC2606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FC2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I0utQk6G
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RuXOhy74iXzrYueZLLa/rpOAFweHOmWLsw+BG3NUPVA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797628727; v=1; x=1798233527;
 b=I0utQk6G3LES/eY0OXGf666EIAKY7/NbLztN4Wk+1rTsgUYkMts7WWYLf2JfxQU3SuQDCIlJ
 Lm0+W/fnu5YFsoLmsr88GgCcND37IuFflPe2nbqvS2CKTO1EBYw82Yu0PfaBCtaDRdVakEqdsmH
 qMcMHDOpqaukTOsPteixmh84=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7cad82c95d817f8e;
	Fri, 18 Dec 2026 21:18:46 +0000
X-Mizu-Trace-ID: 7cad82c95d817f8e
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: peterz@infradead.org,
	mingo@redhat.com,
	oleg@redhat.com,
	mhiramat@kernel.org,
	tglx@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	jolsa@kernel.org,
	ast@kernel.org,
	alexei.starovoitov@gmail.com,
	andrii@kernel.org,
	gourry@gourry.net,
	ljs@kernel.org,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 0/2] uprobes/x86: Fix failed unoptimization of nop10 probes
Date: Fri, 18 Dec 2026 13:18:29 -0800
Message-ID: <20261218211831.137350-1-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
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

These two x86 fixes were patches 1 and 2 of "uprobes: Don't stall fork()
when mmap_lock is busy" [0]. They don't depend on the rest of that series,
so they are sent separately. The remainder of that series will follow
independently as v3.

Patch 1 fixes an optimized probe that is left in a state nothing
recognizes when unoptimization fails half-way. Patch 2 removes two WARNs
that userspace can trigger.

Changes since v2 of that series:
- Dropped the references to the fork() patch from both changelogs.
- Rebased onto tip/master, no code changes.

[0] https://lore.kernel.org/all/20261216034126.786115-1-jp.kobryn@linux.dev/

Alexei Starovoitov (2):
  uprobes/x86: Finish an unoptimization which failed half-way
  uprobes/x86: Don't WARN if an optimized probe can't be written

 arch/x86/kernel/uprobes.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)


base-commit: bd13f4a8791713094633b4ac151c496113115ab6
-- 
2.56.1

