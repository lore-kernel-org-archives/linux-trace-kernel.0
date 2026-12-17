Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487179;
	b=nHGY+Bm8n+20+M5r+0pKCu4RaPGWXpFtiED7qeSc3rqtHvZZFntKq9njwdlxkKVcjHbu
	 Ru1oPyiUcN35BakW22qsn5npnbI2qBAqtq+yAKkyA9uvy0n13D8D63rvKQM86sqJ+bUJo
	 gt2qIFFV35OAgK/Zl3mSOfq9V08UgG6txpyeO7VELEUtuWq73bZyyIo+WCDPSeiO0Jb6p
	 QCCVKlSI++sKOk5uk7oqEIa0eNc+LAIdfOLAI9dem6MtPP0s+b/E3wmLS6TezMdQGvHux
	 QFrSDw1WbTD9L9a9QMq8oxqIDkBRclnRXGpZnVovoAeWX+7AL4S8Wo+Dm/Lw7gWmYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487179;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dpVepoWKQRN5yOflS/ThWMVDiQULtuyKKpnQEYMvdnI=;
	b=Ow/p/D6n15IZXASni7Mb9OKebHClAS24qKFMxUjQr1YWH5jVjxN4lU50/n3TL3DjVknu
	 +nMWIpsko5uhJo1AXOkxExmIfLw4fpk5wfy1U4Y/YkztanSYBavHiT5k48/Gd+ZIIoww/
	 U9Uk3cYNQeQdeCvdx2JdVHrhIG7yblrx+0e6hEFoM+6JtFiWo5ciaM0PwD8IL5OvF98W0
	 9AQzxJciu7g3gcubTpykUyS5qjp7D/RMrG/17RNTZnx3m+S3S2+5rZVfjk9jYddsRTUcC
	 EFHyo3UBBnuAVq1cqJ0nq0NZcd2CQJHdeSeQ8UnSc4xqkfaJx76fa2/P0U89oE6xFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UmwZKu2u;
	arc=none smtp.remote-ip=95.215.58.224
Received: from mta1.migadu.com (out-224.mta1.migadu.com [95.215.58.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C300606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C300606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UmwZKu2u
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=dpVepoWKQRN5yOflS/ThWMVDiQULtuyKKpnQEYMvdnI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797487176; v=1; x=1798091976;
 b=UmwZKu2uldUiZpawFavcVRrm31i+6X1o47lUtzJ+wmpIel05k3dl2cMb1YLJlWVPbbfw+aoP
 nO0YJEYQv3NznHyZxjoc7dzDXjzrcYDfXAkzPZTHFQbWRD8eqvNkdCggmetBu1IJ/ZnuSGTo2qu
 pb/mOujIOP601A3+Hth0lxK4=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bbcfe6a6e2689cd9;
	Thu, 17 Dec 2026 05:59:36 +0000
X-Mizu-Trace-ID: bbcfe6a6e2689cd9
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 05:58:28 GMT
Message-ID: <179748683266.1226721.93140235968984963@linux.dev>
From: Lingxing Guo <lingxing.guo@linux.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>,
 Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Harshad Shirwadkar <harshadshirwadkar@gmail.com>,
 Lingxing Guo <lingxing.guo@linux.dev>,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
In-Reply-To: <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Jan,

Thanks for the review.

I agree that ext4_fc_replay_add_range() should check EXT4_INODE_EXTENTS
and return an error if the inode doesn't use extents. I'll add that
check and explain the restriction in the commit message. I'll also
look at ext4_fc_replay_del_range(), which calls ext4_ext_remove_space().

For the helper, how about ext4_fc_inode_format_supported()? We also
use it for inode and create tracking.

> Why is indirect block based inode making fs fastcommit ineligible here?

Even if the block mappings haven't changed, replaying an INODE record
can reach ext4_find_extent() without an ADD_RANGE record.

If ext4_iget() finds the existing inode, ext4_fc_replay_inode() calls
ext4_ext_clear_bb(). Later it calls ext4_ext_replay_set_iblocks() for
non-inline inodes. Both paths skip inline data but assume the remaining
inodes use extents.

That's why I'd keep the check in ext4_fc_track_inode() for indirect
files. I'll make this explicit in the commit message.

> Why indirect block based directories make fs ineligible as well?

You're right that we don't track directory block allocations directly.
The case I had in mind is a newly created inline directory on a
filesystem without extents. It can be queued for CREAT while still
inline, then switch to indirect blocks before we take the snapshot.

ext4_fc_commit_dentry_updates() writes an INODE record before the CREAT
record, even if the directory isn't on the regular inode queue. So the
format check at create time alone doesn't cover that conversion.

I agree that forcing a full commit for every indirect directory update
seems too broad. One option is to keep the directory early returns in
ext4_fc_track_inode() and ext4_fc_track_range() and check the directory
format in ext4_fc_snapshot_inode(). That also covers create-only inodes
while journal updates are locked. We could then fall back to a full
commit if the directory being snapshotted has switched to indirect
blocks.

Would that be a reasonable place to handle the conversion?

Thanks,
Lingxing
