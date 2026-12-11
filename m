Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002631;
	b=00iUEqOfjJZ36jREVFkFcwCrEMUpPfTC8WRTHDV/DAtQmQB1UbByVNQzCaTQu+3/OcIe
	 ZCTATLzXjstneOoT7H9wD8AtMhp56FJg8YCOfNFQeNmiECsLgPo5k3roRbLeMSStgs8Ng
	 ur2F/90dZpDzPD8E4gHnCOos7DWsZjqLK+eaBsIRd1GtaHnDS+9VtUYNMUyNRJQ38R/zR
	 9gxG+wOycFVToEq+VICy1PGTsxVK5KAHWqliE9imMNucS0rUxwN5a34Mlm0D1/spUWzvc
	 ojyMp4Vy8g+VaiQ+sZq4yUVkCBixIobpkdVQi4jpbgtPR8geLJsXo4R0F7E62BK6S+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002631;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=S3vS2UC1n4Pu3eyDwkJyfnDAyztS4bJzvsIWv9W33q0=;
	b=l4aRoGqJhDvL/t38aT7cbk/ane/YJ+OIo56M3twvX9vtqFibewndKnIaC1C4cznfAOBj
	 KagZaBsgZPjqT6ygT+/952CJausTYrqR6XMp9N8G9lYnG0i7rhbzVFSOfBNNrHHpO4jjl
	 qlOiWtQ9ftk/2RjXtPFTw4ZyXLoGTWRqha7LcRiZa4iQanHHzsp3ESK4RcMpHSsLKRs3M
	 99XVbrHtvG/Qw4SPApOaguWAElZY4S9YbS8lY2jSulnC7ClW5/ucAwQaxYyGpcCgEvCme
	 gWDQAN+v0L4KePZTAEFotavjsI4maBZbQzDiwyStqEw94RX3GI0HjPHGWBcRrMUL+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=5HEFoZRT;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6A2606A31A;
	Fri, 11 Dec 2026 15:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=5HEFoZRT
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 67FEC120A90;
	Fri, 11 Dec 2026 15:23:49 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 9F9BD2000E;
	Fri, 11 Dec 2026 15:23:47 +0000 (UTC)
Date: Fri, 11 Dec 2026 10:23:46 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Tomas Glozar <tglozar@redhat.com>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Daniel Wagner
 <wagi@monom.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [GIT PULL] RTLA changes for 7.5
Message-ID: <20261211102346.6101d5ae@gandalf.local.home>
In-Reply-To: <20261211125813.1140637-1-tglozar@redhat.com>
References: <20261211125813.1140637-1-tglozar@redhat.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 9F9BD2000E
X-Stat-Signature: dhaig56i8oanaupdwii676wt7mdwwpsx
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/dDJbcHaNpu0XpqMGKMyLK0aDd+LP/+uo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=S3vS2UC1n4Pu3eyDwkJyfnDAyztS4bJzvsIWv9W33q0=; b=5HEFoZRTOVCpfFLsCxIhPT1l79UEOPbd9zMKpcC8RbN6mhcO1373atmrNihjTjLWthYil4HCoJRn+EYjF+IXtJ77QdmsOaC0BrZ92FXtMWs/fD3YmCBZd3CEDKyOa/JS/ba/fWqV7x6lXF5M5bZFj3xFeICjNY2783HVh25Atxw=
X-HE-Tag: 1797002627-588096
X-HE-Meta: U2FsdGVkX1/JZDtufvGC0rjPkFtVEJmXxL/2QxHWOdX60EbiH5A43rEMW/a7mjUxH3+PAz4UFbf7O9oFmLWJ4hwjZB4RyYUh24giReq4I8DsHuWcE+Zc7iwy2QTewKn28EHqKMBnX7RQmn2hfHpKKPrhiTiovj5EgQpOXOXnKv/teWr2Yv5pZ8PcakKoslOAREF6T6u4v6VIcIWXzmCKFGlIEYbJcw0SlzE46XFgF2iiIIlf5uBwJE8Q+HaB917MKtXTXSCtQoKXEtW9epQ7t7I7PshyczyzLPM3U8DQgDnWnppqs4rpyaBYUsxNW3L5yf/0l/zzc+Ev5qqo1jVxNSvfsQK6Oa93K2uPNf20v6xm7aaucmQ8Yw==

On Fri, 11 Dec 2026 13:58:13 +0100
Tomas Glozar <tglozar@redhat.com> wrote:

> Steven,
> 
> The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:
> 
>   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/linux.git tags/rtla-v7.5
> 
> for you to fetch changes up to a3b0ecd75b4be7f21b68b1f87a8a856a361b701c:
> 
>   rtla/tests: Test reset of osnoise stop tracing options (2026-12-10 16:27:43 +0100)

Hi Tomas,

Slightly off topic from this pull request, but I tried running the tests on
my debian test machine and got this:

 ~# make test

Auto-detecting system features:
...                           libtraceevent: [ on  ]
...                              libtracefs: [ on  ]
...                             libcpupower: [ on  ]
...                                libcheck: [ OFF ]
...                                  libbpf: [ on  ]
...                         clang-bpf-co-re: [ on  ]
...                       bpftool-skeletons: [ on  ]

libcheck is missing, building without unit tests support.
Please install check-devel/check
make: *** No rule to make target 'test'.  Stop.

 ~# apt-get install check
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
check is already the newest version (0.15.2-3+b1).
0 upgraded, 0 newly installed, 0 to remove and 1215 not upgraded.


I have check installed but it looks like it's not finding it. Did I do something wrong?

-- Steve
