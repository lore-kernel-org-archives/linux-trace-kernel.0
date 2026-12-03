Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306027;
	b=2w54qNNI6rVWcH8wQnc5mBd1XWlmPbvKW/HG943yQMLp5cSihzMNPxoJsVbAKtVLvNav
	 Sh8HTWiChpt65kxPJTKd/C//w51HUt5896sMlwxxMKkMEah0Zd72cgCuxha1Ajt2s0BXW
	 tEFHNValFOowTqKwKV6n6DSuuyW+CE8INJODB9mg7MubdV7oME1v2iZX4Bikkt7vGQ/Kz
	 5eG8dNmYb35sdmFFwx42M3iXfJ5EQZZV/jmwJvwsUx0UnJCxmZb2EmNtY99XQSNGbDwcn
	 i8y1Oc7xi85MrmCZd5PQvze9K4yq12HDeCRIWZotJLzdJiXq8xM21Q2Y9B2DYY7TNxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306027;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=LBctPL1OQIefyfbR8jPM4GCSIiQvb1tUnRff6Ydad6zjnUdU4jGM4Xj1Cx683d1y7sdQ
	 vh2ck+jladhZHMbj2Cf/MRTHZZVOl5+XHcnWSk/PRAHBESYCLMD+OLn4UMpAnU36tWV0V
	 f5+Rf73LmFUxh1PqilkYawpszLkuDpLVGxq6/JjKoT9qaxOArBffMCYLLC8idHl8PyDp1
	 gk56tRlFbYjjMruBrKBfDCMl/bNlvY+hxWz0jw4XGaiMrtIsM4jS6fDP5Kk/uIlrJA8c1
	 YN8emX17mc1pU2Lf6+dU05TrC1VEUkWJEXnY2X2Rip42aU2ZW2q1ozBM1yAr3Bf+C3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fqQRhifl;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7344E606A32F
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7344E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fqQRhifl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796306025;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=fqQRhifl8mzPTPgWisqD2uYyrmcwkLTklgNMKlBgZGGTNnjAvEbOkTI9Oi6RMMtP7qjZtm
	Y+Tl19gQ94e1lqvz9mq7N0EpUYmqy8J9pQvRYLenrLcXOzWl7hB5Uy3iTJ/e0NENcxlcjY
	m/0g4CiOL4iJVYoqX85tjUx129gVTD4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-371-A-6DfSrJMI2D4nQMMaCYkQ-1; Thu,
 3 Dec 2026 13:53:41 +0000
X-MC-Unique: A-6DfSrJMI2D4nQMMaCYkQ-1
X-Mimecast-MFC-AGG-ID: A-6DfSrJMI2D4nQMMaCYkQ_1796306017
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AA2FC18A5DB2;
	Thu,  3 Dec 2026 13:53:35 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 5AA891956054;
	Thu,  3 Dec 2026 13:53:27 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 14:53:35 +0100 (CET)
Date: Thu, 3 Dec 2026 14:53:26 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Nicolas Pitre <nico@fluxnic.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Jan Kara <jack@suse.cz>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-mm@kvack.org,
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
Message-ID: <axF0VqUwSjUTIZWY@redhat.com>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: 8somgHnVVuFBm7fhQkQxcmcQaV6iV3cFBfvjg4EFZ2M_1796306017
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On 12/03, David Hildenbrand (Arm) wrote:
>
> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
> the VMA flags, assuming that a trap instruction in a VMA implies that we
> installed a breakpoint there. But we never install breakpoints into
> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> trap instruction at the offset of a uprobe, executing it in such a VMA
> will find the uprobe, and instead of delivering SIGTRAP, > we let the task
> loop on that trap instruction forever.

OK, I guess this can really happen if prepare_uprobe() wasn't called...

LGTM,

Acked-by: Oleg Nesterov <oleg@redhat.com>

