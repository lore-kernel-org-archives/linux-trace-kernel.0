Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439632;
	b=uIFZbwbgCPzL6p+Xz4WB7uKb2NhiWdJWA8aoWKvWZtYFAwK8GPCQtq5bXsUrMLZvmGta
	 qPrr/WQQYFnFYa6xMg/EiMwWvaGme+3PxCSSJpX4arIZ4whRAG0k/kcByGodkmMggoB6V
	 sBz86LvufnXhuQ2+1pX34FsCNW05HKBAH/TwWKRwyvjs0Jf54wsgXQc8i7UEWsyvW4rVm
	 /6BZmGZ6ShnNSog8FiwUmGvM6Pp7kq+8iF91f3kLuZBxVZihFsauWqStZqBHsp43Wc/bZ
	 hISU2A+GtaIiwi3UMVi6pQPXprPl02HPYJI/oMo1bh2t07MZACOI7S6GayEXZmzibVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439632;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Envelope-From;
	bh=1cP22YjEBlBNzO/FOqDJ2fKQ/SFwb1lglEy5DOl/INk=;
	b=L4NdjwmEW8nrsxMGME3Sxz9JFUwYAjODhSLf/x8cjIvHuTxm0KK/CER960bAlNcMoCXY
	 gV+D9O9FxxX5H6Z5yPckalzYFEf67m9eMYGmyGzLtZ/oOQjXTm8+rnfNU0t0nu0FpwRkM
	 2CMa5ImQF7rskP0pTnNERD9oRyYw5jPhg6WuycY+EQ+3qpnof1y4hH5QSBgX8J0MFekWF
	 ScTsyYWD8IqDaNwKqTbsKX9qSFOgYFg2pK7pm4N3vncQql3b87qIfbYr+RUG0/2CNmEij
	 rNcG8++d9pnidOr9nemdG0O7GgU9e2pomMwUSEa0Ewf4UP8p0WG3V8ZrwWwpJukXF1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=leBCEWZ8;
	arc=none smtp.remote-ip=63.250.43.79
Received: from out-2uec-a79.jellyfish.systems (out-2uec-a79.jellyfish.systems [63.250.43.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294A2606A321
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=leBCEWZ8
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jqKZ8658dz8sWP;
	Wed, 16 Dec 2026 16:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797439607;
	bh=1cP22YjEBlBNzO/FOqDJ2fKQ/SFwb1lglEy5DOl/INk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=leBCEWZ8uL8VbEWKvs+xj1GPvJfw+SeGwpW/NcCllw3p52q5NzfvibTJepyxGfmXm
	 XJLQgNDOWnw3nhR9B1gSO5AthEhadtSJBOrfsjTpWi4fz8573zh1iFeiJJMM5eZeZ9
	 P13L5yu3ynpS8LzS6enyhP8sTwd0NANYR34VmAYWzZpX0x373/+5rEM8fjDUPCUiUd
	 RqyFR5oWp37f+c2QiBPIe1nX7QYx0tGGmAhiCGdtzbkvQc1uWrmqdcCioTUledE4Ds
	 HLgUVtysz1RkKhflVfdYy3zEMasPYQPa2+2H7/ArNgyp+/Jw5/JeXscf6RPCJmrDk/
	 +Y/PmMiWnqMfA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jlayton@kernel.org, cel@kernel.org, alex.aring@gmail.com,
 viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, tytso@mit.edu,
 adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
 ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
 okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjguzik@gmail.com,
 zhaogongyi@bytedance.com, hi@tychen.cc, linux-fsdevel@vger.kernel.org,
 linux-nfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 00/10] filelock: share nfsd's delegation recall filter
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
Date: Thu, 17 Dec 2026 01:46:38 +0900
Message-ID: <179743959834.866857.15290702958999756392@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc

Hi Hungyu,

The btrfs snapshot test passes both ways now. :)
With patch 10, I no longer see false positives across superblocks.

For the local F_SETDELEG path:

Tested-by: Tianyi Chen <hi@tychen.cc>

Thanks!
Tianyi
