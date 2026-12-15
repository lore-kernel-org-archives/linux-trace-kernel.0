Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322367;
	b=sF0/wxEHIFXFJBUdiF4PJq51kqn/Xtb/HiOIVc/V1R9RUCY3RObp13QdqRcWpdbTrJEf
	 lBW7Absx7039JQZbOJNh18Qnhas7tAmBwaNBojhPDMh5V+WdVESZgAy8mgJkaevmWVklJ
	 +lCi29aN9CoUXQUOwJouO4zSRd7M9Q+gV3UsU0Y8mi2eq8QcXAnE7X8aC+uPujGiqdZPM
	 ZVPNjmRUDYvy/hk18ZuKkT/CkQ426X+IH+bem+OE4KMoqci2WerevIyYpOVKVWq17JWAi
	 KNJaOv0+USKqDFReF1047Cjwhf6Zzt872qq4dWHVidL8OEHbMiA8FS6SmdlqD1yZpJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uGmsMC3je4DFIUK/Bz37QQyQ7GzjYG6727w8Bv4Zo0Q=;
	b=NOzmuZH8tUfIMfmEOdZ+r9NBhzxII/Vtjtmm8wk/+CYrLG65IbzEU7EkgO8N1SvPQivz
	 7aGYXKzceNlfcnGmf0wnoeXdOV1if/aOljMP0RNSDspbDLzdTr31IPGMIwNMXvH176hw+
	 9AI8mod7HHaQLNOX6Nga2BFzaS+wQOSbLd12at69nw3CWiT6NbaX+3xXedegVZMEPpyUF
	 ej542ACzusNqAK/C6I8zobaBxsam1L1VWXaA4YydD1JcQD5t7BKEB36q1ocvkELiwCJqF
	 NLbi9cKVjfzgFZ1XDvab9cOJfWLs+c0fQ7dQmSZ3V7F3SF41TSs7p0/zK0gAvMpSn0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoOo3z2g;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293AB606A33B
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293AB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoOo3z2g
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso503377eec.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322365; x=1797927165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uGmsMC3je4DFIUK/Bz37QQyQ7GzjYG6727w8Bv4Zo0Q=;
        b=AoOo3z2g8k6K9XMrieidZQE88vEp6vulWjbDAaw2f0CNQafBO7cjQLsajpXVaZQx/E
         YWqEaHL6Y1MzE1UxHoLIpT7thjgFY1VJkGA2ZdAcodGZ7L8Dp25MsZGsBPSCf4T9wYvA
         0qu3HJcFeCmaIJniL6arbm/LkDVaIbGnl5R11V79UYgVEv5O/kBp6T3EGSPyJGqWDIC1
         Wn+4feRBfex6QYN2yn0RyNni9quf/7g4w7i55vKfKMJW4ynoHlJuXGgWVmDxMEN3ergb
         NtVBz/Y+U7NVckALIVvkLZ/H11VCgMMcQefQ2zKPG3EYxYulmKS6F7dnHOw+b87TNojA
         UEfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322365; x=1797927165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGmsMC3je4DFIUK/Bz37QQyQ7GzjYG6727w8Bv4Zo0Q=;
        b=UayhOahCdvyigiNFJfYAtpSl8qkTyxXTv5UkzofJ5GRsgvDjVQE7KR2piDPDj+ZmiZ
         Grhdx6uNBqvxHhxwXfNH495+i0t9vtSa1rLt0hvRV+JCst8kgVCi5p+ICDZYGrD4lwd1
         SjKQhslyxzptOGkNqWcIcAPSxX9Fx+nVnk2TJ2sUtG79ldUvtv7rZkCHJ40QryUE4fdX
         9vcw1JgWIS3ndffqNk5a2yt480ff0lCGn58GfuxHN/DpMys37KSg+Yh8b2Zyv/MLoZnf
         XzxdlI/zcf2Bm28kMTdhKxiFXjUEXq7R3/u2+F+Px4JsOv3Xela+xXtiLygM/4LT9n13
         VKxw==
X-Forwarded-Encrypted: i=1; AL+hErElhs53uat5fHeIpa19qXkYkr4673Oz5i3t6qjCZDPx3Xqw+5OBrwP3bnnxLFqZCOjgpUPsjmipWZpcrHYmWHE1a+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtBeZRg0nMqfgUr6H/eswumTUXXpMh1UiwqePPYyxVSvwelFWf
	ho/qgKyDDyDWVF5Cq9kGr2Gh9YA1Pa57Zsd4ee0ZJsvfDV4VvH6jkEdz
X-Gm-Gg: AZFdTZcWnNv7LQCNiDj9b5C+ZJ7rWcK3AU5sqahhdyovNo986AlKjdSL8v6PbIhoziw
	MHEHcCWrZJ8HiZkY5ygKyzEgYrr9YA7jEAZW+iYvjc7dvbu5RqQ1a98o777r331HN4vyyQQ0m40
	+WMHpZOlOeGJdUelXC5RdwoolPPRrfdkj9imggRjy4qP8jfPq06GJnhvaBhuIWZ2XrqUf+zxetV
	d2pvcLN8fGhUR2Q4B/X2u9UQUvrIOc+bc3SmSX8a22t6blLYUoLpS7NPrtVe/FhdBbOKXzrSZyi
	Wt7s69YGiVmMAYwZGRCEJhVSjoExxGD7u3UJOspTOM+C7H7XrLI9TTA0XdtNxN6zDSgXhdxd4wT
	xVYAEwrFnirrgiADNqox8Bs/JvSfkoSMIH6C/kPE3B3W5zT0ZiJthbXCX4+YBQFI/t5qyvvECkn
	hkT2JPvrCMVxAc4D4EZk8Zkd8WqOkYaCgBLydHJKS0whrYrCalQ9jRcj154s9fuuB0XsjKhnzOJ
	0qVcV1k1NL4pVOD+GLxkayn+VkE0b0oaQOMT0oW1fkBUmNyRNIHchZv3DJy42WWWNSnWgynjGao
	DmORcoKaTNaL+qQdCJsSNBWEc6j9SusZfZttb3utpm9xWdfyj+h/nYAmR/LPZ5Lg8QKe4eptHO0
	HD5H5z0eD0GdVVW+ROdIf/y/2CelqimlhXB4+ynf1f+qoCTonIS51tvehSAI=
X-Received: by 2002:a05:7300:2153:b0:387:6eb0:fc90 with SMTP id 5a478bee46e88-389fc93c403mr12354899eec.16.1797322365104;
        Tue, 15 Dec 2026 00:12:45 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:44 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 0/9] filelock: share nfsd's delegation recall filter
Date: Tue, 15 Dec 2026 08:12:22 +0000
Message-ID: <20261215081231.96219-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it. nfsd already keeps
recently recalled delegations in a bloom filter, but that filter is
private to nfsd.

Move nfsd's filter to fs/locks.c and use it for both nfsd and
F_SETDELEG. When a delegation being broken is removed, record its key;
refuse a new delegation while the inode is in the filter. Refuse changes
to an existing delegation once an unlock is pending. The record and
lookup for the local lease path are serialized by the inode's flc_lock.

Changes in v5:
- move nfsd's bloom filter into fs/locks.c and share it with
  F_SETDELEG (Jeff)
- drop the lease manager of its own for F_SETDELEG and check the
  filter in generic_add_lease() for every delegation (Jeff)
- use an inode-based key for both callers and carry a blocked key across
  ext2/ext4 SETVERSION changes
- age the filters by elapsed time
- refuse changes to a delegation pending unlock
- move the refusal trace into the shared lookup so nfsd refusals are
  counted too
- make the shared filters 1024 bits; nfsd's were 256
- no Cc: stable any more, see below
- new subject, was "filelock: don't hand out a delegation that was just
  recalled"
- Link to v4: https://lore.kernel.org/r/20261210234108.29596-1-dennylin0707@gmail.com

Changes in v4:
- note the inode again when a recalled delegation is given up or times
  out, and block for two to four lease break times, as the breaker can
  still be waiting after one to two
- keep the time the filters were last swapped, like nfsd, instead of
  dividing the time by lease-break-time, so that a change of
  lease-break-time only changes how long they are kept
- don't take the lock when the filters are empty, like nfsd
- hash s_dev instead of the super_block pointer
- Link to v3: https://lore.kernel.org/r/20261209122806.87651-1-dennylin0707@gmail.com

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

This changes nfsd's key from its filehandle to a hash of s_dev, the full
inode number and i_generation. Jeff suggested filehandles for a shared
filter, and in v4 I said I would use them, but filesystem encode_fh
methods may sleep. The filelock call sites hold flc_lock, and
nfsd4_file_hash_insert() holds inode->i_lock, so this version uses the
inode key available there.

The owner can change i_generation with FS_IOC_SETVERSION on ext2, or
on ext4 without metadata_csum. If the old key is blocked, the SETVERSION
paths record the new key under flc_lock. A real generation change
starts the 30 to 60 seconds again; setting the same value does not.

A recall that nfsd starts on its own, without a VFS break, records
only the hash cached in nfs4_file, so after a generation change a
request under the new generation can miss it. On ext2 and ext4 the
previous filehandle key also contained i_generation and had the same
boundary. A VFS break sets FL_UNLOCK_PENDING, so the live key is
recorded when the delegation is removed.

The last patch enlarges each filter from 256 to 1024 bits to reduce
false positives with both callers adding entries. The filter remains
approximate and can still be filled by repeated recalls.

Nothing is marked for stable: the fix needs patch 1, which is larger
than the stable rules allow. A backport would need patches 1 to 4 and
6 to 8.

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file and retries F_SETDELEG for a while when
it gets EAGAIN, since an unrelated inode can now hit the filter too.

The series is based on nfsd-testing, because "NFSD: Report
WND4_CONTENTION for a recently recalled file" changes the line patch 1
touches in __alloc_init_deleg(). On mainline, only that line of context
differs.

Hungyu Lin (9):
  filelock: move nfsd's delegation bloom filters into file locking
  filelock: age delegation bloom filters by elapsed time
  filelock: block new delegations after a recalled one is removed
  filelock: reject changes to delegations pending unlock
  filelock: trace delegation grants blocked by the bloom filter
  filelock: add inode_set_generation() helper
  ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
  ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
  filelock: enlarge the shared delegation bloom filters

 fs/ext2/ioctl.c                 |   3 +-
 fs/ext4/ioctl.c                 |   3 +-
 fs/locks.c                      | 167 ++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c             |  83 +---------------
 fs/nfsd/state.h                 |   1 +
 include/linux/filelock.h        |  23 +++++
 include/trace/events/filelock.h |  20 ++++
 7 files changed, 218 insertions(+), 82 deletions(-)


base-commit: b333863075709f5f14764c4cbd580a6873f74619
-- 
2.43.0

