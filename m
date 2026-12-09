Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803175;
	b=DpzM6Me3wi2E+7RucG7RK+lKl1MHAJStjR3Mn3P5SdvIePghFMSHUW9cNdxVzsD4TJE6
	 dxB9R/8Q1gbsqLIdHa7UAMkw8ibVtu0PesmfzdBKYor9pTj2SmPU9xm+L1ah0ajVujMnn
	 goJllH6xApilueqHcy1rj9B0mDmOiyBJJvaQ/0qSzu79zNYwC1tilawdlhc4PpFAcMwxA
	 DnzZOxwGZsADOq+cPNlY1FZpxgMnHWRGqOjDjqr4fHslWrA9UwS7SbEfAPbebXVTBcHBZ
	 c0LFe/GG29qSYl0v5+FsDcVyfByCC6DDcTPL8R6qStEt3LJVQcJ8eCGC1LxVM5Pd8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803175;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hWSW7vyYItWPTv+VkDYS6N/gz1/0692Zas+npZYbF1E=;
	b=ekJqsq/HsZO7vPDJQ4+Y0DLYGkJKYzTlCTv2pu7pHyHIbuWqtMDcyojGGA3E8FcoqrDw
	 ArZqcpBVL6galzTI8CNLHsiUzMTivwZDiZJi5namAw6TfdkXt0d/EAsnQoNNPrvjVNj6o
	 FvgXu5/7joiNA7/c/6gjwCUmg+ZJJ/T8uN8KEnDcomUNz2qZr2ORYGn/xnca21JnO87uS
	 7WDs38SiCOnEtuckqxA4tM5KcDBEoXV7rkVKQraD6nlu/gSgAeX6Rn9EKmEFua9nOAbyz
	 pGXewQy314QLpJLc95Yy4MVKiWONOK9UNQ6hi6oB6fSn4geB9AH7AgQYRFaBIsOQLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=midu2HDT;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF68606A31D;
	Wed,  9 Dec 2026 07:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=midu2HDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hWSW7vyYItWPTv+VkDYS6N/gz1/0692Zas+npZYbF1E=; b=midu2HDT2L5+d1iFAt/4go/RKx
	oT3v9RgHJYLJ3LdMtKNtGc8z34si1OuNSm4ANFttdCEk3LJe3umU5sOMlH1m8QLnB/IJd8X5MfgF4
	4cHhhT9U7agdpCfqNbBgsfA79EfwSnpRss1/HiT/G3/GSvq9Sem3m4dpT6+Wg+VAT43mKtuUR15pM
	qvu73zYovHKdEtzBAr3/NQGkffkC5sypxYV1ZdXu5HviLuVCK+ZAx9WjZMhfjklImrKsJY22RQtD+
	CkjSRITAML4z5kOrLZfKIDDaXYgoRhDW9x+lf9YJx8Rj4GZlhRGHOcUZusvokMr9cANJDKhHYHhKX
	9tHMe7SQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCaB-00000000UWY-3D1b;
	Wed, 09 Dec 2026 07:59:25 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D2C5D30033D; Wed, 09 Dec 2026 08:59:21 +0100 (CET)
Date: Wed, 9 Dec 2026 08:59:21 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Derek Parker <deparker@redhat.com>, bpf@vger.kernel.org, ast@kernel.org,
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
	memxor@gmail.com, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, x86@kernel.org, mhiramat@kernel.org,
	oleg@redhat.com, rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
Message-ID: <20261209075921.GZ2668564@noisy.programming.kicks-ass.net>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
 <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>

On Tue, Dec 08, 2026 at 03:24:56PM -0800, Dave Hansen wrote:

> Could you talk a little bit about the decisions you made to implement
> this with so many low-level pieces of the FPU infrastructure? Are there
> no other similar users? Was there no code to refactor that can has a
> similar role but can be reused for this task?

Perf has something like this.
