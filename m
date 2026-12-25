Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198014;
	b=nn/US8hOLW0nwZAy8bagFqRvhu3K6z69IK7XccOEv3nTNuKKQz1akdt2JyNsCE/rvcld
	 108dXltkkJl4svXeX1/ynrq+FcJ+qHI/1NKV3fQz3vKYyAvb0FwCnZYRBsMWEFUUqbKvF
	 aokery6S5E+j/L/NBE9SRuaPPHQ4AGg72Mf69xpbuXp9XJdt5wwobMMf4ERrHvvuWimqJ
	 dc8tvcwoC6nKrfgnEHvH/oFjiZ+4ILrxKtWszB0XJt9hApvJ1OWyEssCmvP3t3/7nBZV8
	 gNg/rlnIJn3F1LzR1MNK6Gx7XzXkVJ+iMN9pkV6/S5w1700iKm0NpcgnZOjfD4MvPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198014;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=vYYjtpWZhsSuakz0bXWfbjA7mm6O0AC4+hzVb8yl9Jo=;
	b=1Zn+j1DUp4Sismu3Rzv+ZxE3pBUvV/A2feRknZPQn3ix82oTXetKeruKxTBLW55JvvKx
	 QP2PycIRUUzZZO4hExxOeOLA8G9d9w6j1RnrGJ8c1fNScGBDaEblI1CKGkCPpI3sH82aj
	 FRzOWwkWcp1iqduiErrGTuAJSqX9ktjl6JDbSG9NkwuhUwXTUwKv0doHENa60Mvs6Kugq
	 OLR4faLJajphf6AhUhwhOFV18LK3+6FdqQFdIMcXT4Dd26WIg3wGe33dNQHhlq1fEJr/2
	 rb9P9O+uKrbkYAft0nQi/9oXbpSoa7FhVLcE6Af+xfdqoHYdmcUxcakZ1kqVTFiAZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ENzkFa0y;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DC3606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ENzkFa0y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798198012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vYYjtpWZhsSuakz0bXWfbjA7mm6O0AC4+hzVb8yl9Jo=;
	b=ENzkFa0yPbKmV5OGtvyK+NCepA5QDdPw5fKsnD9qXAoyZIP9oTVQTvMx6MD+HkihphJvdb
	djepswrMWjKJbt1gS2NkA1mJgS6PPsMLjBPJz0gtMJoVuUcI/6/2qHeCCSc994tYicGIy9
	uRjqHyMizWs+vxYB9uxJQQorA4rPIFM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-177-u3VjJ9r8PHyVW1OxTrdehQ-1; Fri,
 25 Dec 2026 11:26:46 +0000
X-MC-Unique: u3VjJ9r8PHyVW1OxTrdehQ-1
X-Mimecast-MFC-AGG-ID: u3VjJ9r8PHyVW1OxTrdehQ_1798198003
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 66FB819560AA;
	Fri, 25 Dec 2026 11:26:43 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id ECB801955E80;
	Fri, 25 Dec 2026 11:26:38 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Fri, 25 Dec 2026 12:26:43 +0100 (CET)
Date: Fri, 25 Dec 2026 12:26:37 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Ravi Bangoria <ravi.bangoria@linux.ibm.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Message-ID: <ay5S7Ut7I6FIDExM@redhat.com>
References: <20261215221652.95-1-ndokutovich@gmail.com>
 <20261215234716.26-1-ndokutovich@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215234716.26-1-ndokutovich@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: EprdqVmQIwGW7TFUyQUrc_PtXipj-aZv6Ejz6OWzKXs_1798198003
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/16, Nikolai Dokutovich wrote:
>
> +	/*
> +	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
> +	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
> +	 */
> +	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
> +	pgoff = vma_start_pgoff(vma);
> +	return ref_pgoff >= pgoff &&
> +	       ref_pgoff - pgoff < vma_pages(vma);

Perhaps

	return ref_pgoff >= vma_start_pgoff(vma) &&
	       ref_pgoff < vma_end_pgoff(vma);

will look more readable?

vma_end_pgoff() can't overflow afaics, do_mmap() returns -EOVERFLOW if
(pgoff + (len >> PAGE_SHIFT)) < pgoff.

Either way,

Reviewed-by: Oleg Nesterov <oleg@redhat.com>

