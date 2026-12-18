Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572757;
	b=ucMfySJFzZsWztNd0S7gjSoq0YzimMqAFcREFINZX0Z6bdWpPjeuMgwDoLshToxtIcEu
	 TQ8p4wIaqIAMf6zikQFnUzNd4T5//oL7W+7wUskQKZ0KfYG0GN4BUovDtspoRhlanT7Sk
	 AoKMwdEE0NfnNoZTDFnO5mIhgiBkkOb1IuQ5E77MFDnz3ONW7UFL93y73yFSapWhsJQfI
	 bSb11z88QqQl/38cZ3cLB96WJIiy4kq7cmWqqkeR+KLCgm8WPfmd8IRVm7dmF7eTww+Sk
	 l8eOEVd6hBXcuG6pC088NUKfQ/Iu+6DU0VmfF8GueX9hmKKssA1WLTT6+GgZqdvZeHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572757;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PNImcvWz1Pf/nMrovGAHqhiRFKKTtVrOcaa3VDWD3W8=;
	b=5VNazWifFTL2T/Vdan9n2Yix62J4uQKhlxb05ghgOCiRdVFkSHT5Zpyx3vvtBwvdhDfC
	 DhY3OV+yb1KTWazSTjOxQa+lbpAOHT7b5U9TiX8hcZBQtO43M0BPLmIAE1/Fwoyjr3Ma0
	 MhMab7cepsdt1hZNomBuFFq3ZhSd5cZXBDxFwgt2WT9xmzNpOxzxzNYXuOcjQ35OurZiR
	 sY5G9/cD947yW8rlBkzsfDsHJkw0OZeuM3nKSZkV7op0VjVuBIRuOjo8YObVESf+ExqW7
	 sNAkDFp/QdG7nuEn8tGpUvxgb5zUw79d7TJVKNuMLOx+O+K4jMTE1sv9WH3NbV0h+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GcgXlzy7;
	arc=none smtp.remote-ip=95.215.58.238
Received: from mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCAD606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GcgXlzy7
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PNImcvWz1Pf/nMrovGAHqhiRFKKTtVrOcaa3VDWD3W8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797572754; v=1; x=1798177554;
 b=GcgXlzy78Oe3qPCAy5j1dKYtiV+Xsna+s5TRp4YOCPXRHVRxasC18r8Kqnf2bNapgKaTRQxs
 JvQ/1ehyL8EHDZORM+AL9F+b6xW/uYOrEC17mt4WtSPjd4k39YXeDeXH6NviUrDbOoEx6Dt3Eay
 s5mqw+JkM/iVlzOjuXLfIEtQ=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 65014b16d9323ac6;
	Fri, 18 Dec 2026 05:45:54 +0000
X-Mizu-Trace-ID: 65014b16d9323ac6
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 05:44:52 GMT
Message-ID: <179757269269.2850267.8075639672539812010@linux.dev>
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
    linux-ext4@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    stable@vger.kernel.org,
    Lingxing Guo <lingxing.guo@linux.dev>
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
In-Reply-To: <giai3gde5sovtjwhc3dmf7ywxyfhpus54b63zdz42inyqlalqb@m3f4fo4s5tye>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
 <179748683266.1226721.93140235968984963@linux.dev>
 <giai3gde5sovtjwhc3dmf7ywxyfhpus54b63zdz42inyqlalqb@m3f4fo4s5tye>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jan,

> So I don't think this is really about the directory is it? Why does
> directory format matter at all? All the directory updates happen
> through fs/ext4/namei.c so they correctly handle both formats.

I agree that the parent directory's format shouldn't matter for
directory entry updates. The directory checks in
ext4_fc_track_inode() and ext4_fc_track_range() in v5 are too
broad, and I'll drop them.

> EXT4_FC_TAG_CREAT records the *created* inode and then directory
> entry update (but that doesn't contain the directory inode AFAICS).

Yes, the created inode is exactly what I was concerned about.
For example, in mkdir("P/D"), D itself is the created inode and
is also a directory.

ext4_mkdir() calls ext4_fc_track_create() for D, and
ext4_fc_commit_dentry_updates() writes an INODE record for D
before the CREAT record.

On replay, ext4_fc_replay_inode() calls
ext4_ext_replay_set_iblocks() for non-inline inodes, including
directories, before ext4_fc_replay_create() calls
ext4_init_new_dir().

Also, ext4_fc_set_bitmaps_and_counters() walks the modified
inodes at the end of replay and calls ext4_find_extent() for
mapped blocks. It skips inline inodes but doesn't check
EXT4_INODE_EXTENTS.

> Also some testing AI did for me seems to confirm things work OK
> (at least in this respect) with fastcommit and directories.

The particular case I had in mind is a filesystem with inline_data
enabled but without extents. D is initially inline when its CREAT
is queued. Adding entries to D then converts it to indirect blocks
before the fast commit snapshot is taken.

In that case, checking the inode format at create time alone
wouldn't catch the conversion.

Am I missing something that already prevents D from being
replayed as an indirect block based inode in this case?

Thanks,
Lingxing
