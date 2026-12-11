Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966797;
	b=kC8Vw12AHQXdQHQ4eznu7fYIVjiG8DaBe7aeTJOjd+b2tYr8bGjThz7WfhFIdOC8MROj
	 738UfRUF6ffP2LF+ebue930mOY3/dDJ7BKkLv+K7AUGe3gnrI9eLQaC7g2yLDK6AYHsGj
	 bAzwlsqjezYQBDPHQzfweYhsuX0e60CwACA6k+OM3XygU+bHYmIRKHVjPFLridkpur7uM
	 2mZkCrO+OYorB6rwBEGCFI1YAzslqaZgvogLj6pI9UEw9ZdvCY8MeAQN+cYsc/MAcQdBR
	 xiNd+eBWKUauM/DthlVmiEaCRHol2dvVRXNEkahT3x29Wl1QmoX51vTOTY2mCGawIRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966797;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MXKzBSLHWvRKPdaBKA+XSpx4+IqAa/ipAtdxbUyQHhw=;
	b=hBKHHN35ZvJ6OqjOWQl2FWvy1kzhnfpJ1j9chkd4Rb/2YqygefrAU+L3echCVFcnM22w
	 QOWr38bQLP6tuNseqbGWIrM4mhdBwvwTHQ+TOC4Zr+RXvbqOOpNGi2P1oQ58trPOJgedJ
	 HLsoQZbG8fZEv4PjFZmV4elgw6qOD+/+3dO3d4wRBK6VrKjqQGVvUWVEKAx+5hKdVfbfG
	 bv94Oy8LhgcVJdLf09KC4383F93LGx5ENIA1D7wYfnfUEJvj1JrKpa2gFkvHY28fXg7Rx
	 SSHn6Tms0VTZ5Je+wALph8bvPxeCz8WJx+6rmnGky5tXJrm14OMPAdvfUd0Ekhfsv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=flpeL7sB;
	arc=none smtp.remote-ip=95.215.58.92
Received: from mta1.migadu.com (out-92.mta1.migadu.com [95.215.58.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D31606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=flpeL7sB
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MXKzBSLHWvRKPdaBKA+XSpx4+IqAa/ipAtdxbUyQHhw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796966794; v=1; x=1797571594;
 b=flpeL7sBKgGiUZxIvNhEyIMtxHj7v6RWqskqqeqqvHHorcObQGnGPdJjowfsP+DwLNSYCrSI
 wx68tn4ogVLUhcH9d80Lh9YHSD9afXlST/OHg1bpb78/n1DE41Z8vwUDb0Sy8I6HVANevy5PYR9
 T/ofrlJM/RXSvnpKAf0mqJGA=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b473e0835e94c091;
	Fri, 11 Dec 2026 05:26:34 +0000
X-Mizu-Trace-ID: b473e0835e94c091
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: 
 linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
In-Reply-To: <sashiko-outbox-260645@kernel.org>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <sashiko-outbox-260645@kernel.org>
Date: Fri, 11 Dec 2026 05:25:44 +0000
Message-ID: <179696674423.3242124.11253238720207286699@linux.dev>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Thanks for the review.

> Does calling ext4_fc_mark_ineligible() before ext4_fc_eligible() introduce
> global s_fc_lock contention on every non-extent metadata update?

Repeated updates to an indirect inode can take s_fc_lock more than once
in the same transaction. The lock is per filesystem. I haven't measured
the contention. For FIFOs and device nodes, track_inode() already takes
the journal-data fallback on a journaled filesystem.

The ordering matters when two transactions overlap. If T1 is already
ineligible and an indirect inode is dirtied in T2, tracking must advance
s_fc_ineligible_tid to T2. Returning early on the mount flag would let
cleanup for T1 clear the flag while T2 still needs a full commit.

I'd keep the locked update in this patch. A fast path in the common
helper would also have to account for callers that pass a NULL handle:
sampling the running TID under j_state_lock doesn't pin the transaction
after the lock is dropped. I'd consider a separate optimization if
measurements show this lock is a bottleneck.

> Can ext4_fc_is_non_extent_inode() race with ext4_create_inline_data() and
> misclassify an inline-data inode as non-extent?

Yes. A reader can see EXTENTS clear before INLINE_DATA is set. At that
point the flags also describe a real indirect inode, so tracking has to
allow for that case. In the interleaving you describe, this can count a
NON_EXTENT event and force a full commit during inline creation. I'd
keep that conservative fallback.

The plain access to i_inline_off is a separate point. READ_ONCE() and
WRITE_ONCE() could document the lockless access, but they would still
leave the window between the two flag updates.

Thanks,
Lingxing
