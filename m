Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807008;
	b=Rw245XWwMnMofdgQd+ifegLDOlQAzwrDIUUMnwv/Gh/ANcMCtJp77KrV72GtNf5cLEAU
	 ly3ibVih8CznJR3Zwm+O4Q8YOCsLyTDAVfzg5jLgM4rmqeXePTc6zU7vtaQ3FwBn2Tu7Q
	 s3Cr85HHgEpwmj79rtARV6w/CFlmM6G3REgrpcMHpVC1NTSoZDCx1suGNPJzafrgK3O0f
	 mzjQcDWHtvgxcQzDg+6hWbooZuQ+m3TcEuo68KKu86G2ByoRT7Gj5PXUBeBswx4gagR9l
	 wxQz0AMygq4xGuPS8gGgbSYRuH6QXQM/fp6Rt3br5U1670/L5Q2VKz7BBU+Hcbb2bQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807008;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=DCBKGbbsItHRAcASS7d6ubZ3rxJ/KqqIOIs1BXo/8vg=;
	b=kaObyr8Ux3tcSARGopOy9bd2de3DbSoRux9kL7iccEnH90M2k3Y1wpCZvNVE+WJ8x2UT
	 JEPMO01HsG9ko0Ex8P/lEufM0XlNZl50fPjOVJJXQuV/fFb383QN12wFZyGx4vvW4fTno
	 acSct2oD8PkgJ75t396DPDgsfowL5PCAnAzRXO67shAEvrLijNuX78R7qSIwdr9R5saBw
	 uylq2ofqB7mt09NCAcvNSDREs2ohQuRHT0pWYLiDsARDeYz77mqGWmX12M9XDf67ewnqr
	 P2fkZ3cUM2M5F2MliQC+jLUM4oL7UdFouBdmCe+HrA3Nxp14t70k3TVqluBS+zbcVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fO4oXyFV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85131606A33C
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85131606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fO4oXyFV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796807006;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DCBKGbbsItHRAcASS7d6ubZ3rxJ/KqqIOIs1BXo/8vg=;
	b=fO4oXyFV/rK7IAxGtN5pA5DA7op399vfwErVGwHYL5XoyxzM3OQaXI7nocwWs2yVG3ZVvf
	26uAMO6X3Ak5xiU3mCCM9XvrLRr5FKNOYse6zdbStKC0GqZoKB3APILbsHFxXl6R4NsRz2
	QvwRO/hOlhEWjk/oJP8coSs/yZdzUaM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-82-9HN4BQRHOxid9Ii3BOpDvg-1; Wed,
 9 Dec 2026 09:03:20 +0000
X-MC-Unique: 9HN4BQRHOxid9Ii3BOpDvg-1
X-Mimecast-MFC-AGG-ID: 9HN4BQRHOxid9Ii3BOpDvg_1796806998
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9BBB51936144;
	Wed,  9 Dec 2026 09:03:17 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 1D2FB3000B56;
	Wed,  9 Dec 2026 09:03:13 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 10:03:17 +0100 (CET)
Date: Wed, 9 Dec 2026 10:03:13 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Lukas Zobernig <lukas.zobernig@gmail.com>,
	"H . Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Pablo Fraile Alonso <pablo@pablofraile.net>,
	Edgecombe Rick P <rick.p.edgecombe@intel.com>
Subject: Re: [RESEND PATCH 0/5] x86/insn, uprobes: Fix opcode map handling
 for multi-byte, REX2, and VEX/EVEX/XOP instructions
Message-ID: <axkZUbBT1xGyD262@redhat.com>
References: <179547260053.326766.11540305553612301074.stgit@devnote2>
 <undine-1796781669385439731-deb129c27ef4e2f2@undined.local>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <undine-1796781669385439731-deb129c27ef4e2f2@undined.local>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: oXZbVGadzP3M2sVEo44qS0w3VbhVljY6apry7xZj344_1796806998
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Masami,

On 12/09, Masami Hiramatsu (Google) wrote:
>
> Hi Peter, Oleg,
>
> Can you review this series? I think this should go via tip tree.

Sorry, I can't review. I know absolutely nothing about insn decoding,
it's all just black magic to me.

Oleg.

