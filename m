Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299143;
	b=Zvz8d/r+4PmfljyxFResT5KXWgy/ubY7btXQ5fqADO07K/StfyVUPzr2w8/OCBaT5H7t
	 x2Obpdq7AQAVqAVK3+34WhCApKuRCYxqiLFx31TNBnf+oKacSJE7Se4qW4kkPpYcisAPz
	 +t2rI6Km9vekWPvk9E5o0YkdJSPdGvwF4+nNbJ8/upEEYmFv9Mp4gnnLbYXWINIl83IAf
	 qLNwHDVROsYByhi3PYR/7r1xvdaIcjFppCWckc2/cxirYRMZMNprFlSusBOve3VrQMsYY
	 DxAkcyETD3Dhfw9IGQRgowqjRQTWCxcMiNNN/ruZVD7TKU/o4i4YbGendQz7/cW2hjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299143;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=wWZNQtGFqca/kEAh7Z4NfKdjnXx3u/XHLRXxSCCMASQ=;
	b=scVPrk4kE/55CuqSJ7MxfcjWw54BbwUMxO5TvJ3STpHaJUxkrtPzW7Wg/rV4hILmERQE
	 ncPDGW9F0BxHc6Rx8MPBMcz7BVVVz92w36VOykcqII2tvwiR48JBHkgIPoOI4iKIrtbZM
	 MHWnDae1d4Up+ELykD4FZ+dFdMUtQc52A+wcKOlMpLvKLU68hyjsV6VuRIsef28I+UdvQ
	 9WHlLP3xt+QcsQ0dJG+CrKbH+THP5Io5CMofunOFyu96rWAUPfRH+YSDUT8w1kDW4eYXj
	 3niZP5kQpHgVECQd1ryUBmKDIzTdYnjhdg4+zV1DNzHmX4mVeSdLau3elZ1gznUmFUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QMBiEDvs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D1A606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QMBiEDvs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796299141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wWZNQtGFqca/kEAh7Z4NfKdjnXx3u/XHLRXxSCCMASQ=;
	b=QMBiEDvsy8xlsVgc1+bDG5FHP9Qma3RBbwKLsyNFbxF8CIX8BjcTlFmc3SkGGVb7Yvdrsr
	BrFUG3egTyr3xZg7PWvMaQDsWKtkGa3JZwE7KQmMYTgDzcgW8Lzvlaq1cvmpHHUJV7TwtO
	8lqgVMf9KrLLNunGMSXCe94vtm/iM9U=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-577-FUDO3c1CMRS2kSdm3EEuxQ-1; Thu,
 3 Dec 2026 11:58:57 +0000
X-MC-Unique: FUDO3c1CMRS2kSdm3EEuxQ-1
X-Mimecast-MFC-AGG-ID: FUDO3c1CMRS2kSdm3EEuxQ_1796299135
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DE066191AF29;
	Thu,  3 Dec 2026 11:58:54 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 4FA18195604E;
	Thu,  3 Dec 2026 11:58:51 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 12:58:54 +0100 (CET)
Date: Thu, 3 Dec 2026 12:58:50 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 2/2] uprobes: Skip remove_breakpoint() if
 UPROBE_COPY_INSN is not set
Message-ID: <axFZeslQUWCfJ1Ac@redhat.com>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
 <179629194562.2709886.5573348043761281153.stgit@mhiramat.c.googlers.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179629194562.2709886.5573348043761281153.stgit@mhiramat.c.googlers.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: MVhOCeDHmAiojTwDfPcNUDpffNC0aP4h9F72GUdgJmc_1796299135
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/03, Masami Hiramatsu (Google) wrote:
>
> @@ -1194,6 +1197,19 @@ static int remove_breakpoint(struct uprobe *uprobe, struct vm_area_struct *vma,
>  {
>  	struct mm_struct *mm = vma->vm_mm;
>  
> +	/* No breakpoint was ever installed if prepare_uprobe() never succeeded */
> +	if (!test_bit(UPROBE_COPY_INSN, &uprobe->flags))
> +		return 0;
> +
> +	/*
> +	 * Pairs with the smp_wmb() in prepare_uprobe().
> +	 *
> +	 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
> +	 * we must also see the stores to &uprobe->arch before
> +	 * set_orig_insn() reads them.
> +	 */
> +	smp_rmb();

Acked-by: Oleg Nesterov <oleg@redhat.com>

But again, it can use test_bit_acquire() unless I am confused.

And perhaps it would be better to change uprobe_unregister_nosync()
to check UPROBE_COPY_INSN once?

In any case UPROBE_COPY_INSN must die ;) see the TODO comment in
prepare_uprobe().

Oleg.

