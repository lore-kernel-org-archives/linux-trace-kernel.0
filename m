Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335886;
	b=yaWWVVIGvJiSkDnmM7tZWTODQUMvYjEgqZ5cmNsPzS1oZzaklUyO/OdbfjkyWic2yGv6
	 8zfhkLgfcaMj3WNTjxOtFPd+yFtu8X/qrboN+ixaHQGDhogNuR2jsRFevXnHpCADTLwAw
	 evC/JICrtkgAHqYp5Sl7Rt0zBxO+aGUrK1+yNhh79kBS4rOMEiV4EPUQ+8UYrdRjTx55d
	 /p3aAIdzYad6HVShiwtJ/Oeh5YG8doBVbLNlHjryxouy7IiaipK7z7SgNu54fuilmS508
	 kqCOKYvkx/UJejB1/aOqsAHsJJkSEdlVYk9OaOqRGigUGEuaDdgXDk8WyeL5Goo3thQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335886;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	b=FoFtArcBTb9WZlkSEWUGvBpSJQLPcI1vFU4wy9ZajUP0/rH3GJYvWSnbVxyK/fOPTnUx
	 l8aj2dJqFDD6vbe+lr54hfUfNM620hnBmqqyhhwm1g0qyNIPfqKMdQW20HJDO8pRTtVH3
	 jG3AI7Po6aqbnop9YqJ7yEcbPVLJIh/Cw8jUOcnuKnGZYJ5sLp87dmyw7iS2tut4XAl3L
	 jEicKiAoukGG8ogX1SOFJgHbljE2s6Ovl1ddRAInEaTDAFezQeA7xmYnjQsVdHw4LBDJ8
	 8wymyy8G1qu4ho7TRKmyoMOKvZPuT8zAwVCZmlLb4Wm8sTp8pm+JSUJtwgIRvr1u7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR;
	arc=none smtp.remote-ip=198.54.127.149
Received: from out-2z4y-a149.jellyfish.systems (out-2z4y-a149.jellyfish.systems [198.54.127.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853CA606A32C
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jpbCN1317z6tkL;
	Tue, 15 Dec 2026 11:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797335878;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=hVOCOTFRO8fzvo0MntNSage5PAT95ima8RN1iVJ820+n7zLx7SHURfKi3mnaQVmYF
	 BLv99K35CwluJvYIuWZ2KNVvLtz5hLJQzH1R2O1s4eyrMkyFBfd2tjfg8ZgNf21vJL
	 /Own7IGC3kB2SYTdDUc67NiTPdDBF+s99xOUF0K3wYXouSZwQ12bCIBQH7CerAgbGn
	 79yIfrRqOwNW+Z4swYhf+abgbMunQKsCmunxkL1uuCn1dmpuw03hU/Nts8IPPOBtWO
	 aG70cyRL7ZTb4/PNcytb9yK9rvVlXGWlwyuyzZNQG09JXnxK7hOcsxZRKOmThXvjpx
	 QIDs9sDOWunQA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Jeff Layton <jlayton@kernel.org>, cel@kernel.org, alex.aring@gmail.com,
    viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, tytso@mit.edu,
    adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
    ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
    okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com,
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
    mjguzik@gmail.com, zhaogongyi@bytedance.com, hi@tychen.cc,
    linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org,
    linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/9] filelock: move nfsd's delegation bloom filters into file locking
In-Reply-To: <20261215081231.96219-2-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
    <20261215081231.96219-2-dennylin0707@gmail.com>
Date: Tue, 15 Dec 2026 20:57:50 +0900
Message-ID: <179733587047.496706.13511428046225938253@tychen.cc>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino),
> +			    inode->i_generation, inode->i_sb->s_dev);

I tried v5 on btrfs. Only the original got a recall, but the
snapshot copy hit deleg_blocked too. :) F_SETDELEG returned EAGAIN
on the copy and succeeded on a new file in the same snapshot.

The original and its copy share s_dev, i_ino and i_generation.
Their filehandles differ in root_objectid (256 vs 257 here).

I wonder if we can keep that distinction here.

Thanks,
Tianyi
