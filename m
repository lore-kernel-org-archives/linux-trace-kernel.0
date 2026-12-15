Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343845;
	b=qY8x2EU1g06CIbiqx15c33JxmpBw7dvNQ8+52QC2jQ1pG+Q29bXR9cclNccpA2Ba26MH
	 cxK9OB7wrjsrkZa31cgqE89PgQnuYh8LyH1OS33t3xs5vDTvob3r2wN8EU3oms77pa1Mi
	 pirACs72rVN15cBbmUl+QtP1353UmDR3XI9tIY7JMyNoLrScPxG4Bf4NXfnmUjkShXjw7
	 MLTcQDjWJE/8SthR4riOR/3YwqFTUpTa/f0dVnLKn9+SdTxK+xdHgjDMKTJJ7KU11HLKr
	 8Vxl2CZULC3YHuDOiXgYkfCyf7Gz6I7Y000r65JfnxLahuvSLdFi2+sQEd/432/pnVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343845;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=IODP3uONVrbTO89y0VPMR61vH9JujKVRTaPde2sQybw=;
	b=ljtrwC66q4lVVbx36G58i8V5dtUn5PJAnHn6ymeL+pRSbr7alB/xXI3QDR4FZQPmbcCk
	 kbxkTZPc5ALlh8X+9qESoDAwtzspDX5TT1DIcHkMhmcqLGM9kGGJ+0iKFWzm3kzLcXx53
	 ii0Fr5ZMFM/bwRhT7ItSnQ0+S+ljcxdnKUp07YkByHcdVokmXQ6PDHwO0IvGCiDFxwXgW
	 LBPFinWrdIISsXc7DLIW6eFsXf+dEuH9/iFIZP+dHjgXTlq41xpyVUNr0mzVh2LRosjYf
	 lpbFyXPRteujSfswHqytNhqzIHvtBB0jIWOCmTGWATkqr5TbcTnEpKYTz8symR3Jvxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6KWgDl9R;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA586606A31D;
	Tue, 15 Dec 2026 14:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA586606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6KWgDl9R
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 296801A08E0;
	Tue, 15 Dec 2026 14:10:38 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 35B982F;
	Tue, 15 Dec 2026 14:10:36 +0000 (UTC)
Date: Tue, 15 Dec 2026 09:10:35 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Tomas Glozar <tglozar@redhat.com>, Chaosheng Qu
 <chaosheng.qu.linux@gmail.com>, Daniel Wagner <wagi@monom.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [GIT PULL] RTLA changes for 7.5
Message-ID: <20261215091035.66c4bde3@gandalf.local.home>
In-Reply-To: <20261215090548.23cdb515@gandalf.local.home>
References: <20261211125813.1140637-1-tglozar@redhat.com>
	<20261211102346.6101d5ae@gandalf.local.home>
	<CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
	<a3f42828ddcedc53161ff1bd62b0ffdd83f6bd58.camel@redhat.com>
	<20261215090548.23cdb515@gandalf.local.home>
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 35B982F
X-Stat-Signature: j59zbwr9df5g7sw9c4uf8i3dopz3aqud
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18J50rAExV1Epf8Y9Il5IBYQ97LCrDicKo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=IODP3uONVrbTO89y0VPMR61vH9JujKVRTaPde2sQybw=; b=6KWgDl9RXUkcicmRFbRv6vRrIYNtrldI4il03AxLJTsKv1Fs9YM3xeeGHWMuWNcSA2CTW/Jdyd8vGVmAX78J0VmhyTt+hlMF2j3CrINDhBja3euspOqCARBUqwSDp3MecxogBtMXLGQcN68JBSRFdyzZfqGHDhsaP9dI2JqVXUg=
X-HE-Tag: 1797343836-609898
X-HE-Meta: U2FsdGVkX19p7bGJW9KhTIE54HKO2jCePwpRKdFHtGQLZ5LiQlWVYXuSj3vomnjMPRsxN9IZwVgWjo3dFw5HxAkXr0n2nR8G1vgL2cAPyzwecJRnRaSyO/yN+KOR14iPCxPFUysLM/wGaUvvLXlXeTJ6uVvmvcQZ5uM8nFuQJPg+Vop6ODgzwkzfZhFbPGBGtsRWoWjZPRR2fTUyrkbCJJ/w5VkbcbZQ6WnWTfoqo8fHMSBDeSMuEyaL2z9Kst+Mjik90S7k13mBPQYnnjV8S5JnC2Xr8z4MH9ga0/T8zG6yI89Oh8VHxh2ekmf3Ha0/5HIqW2paX5duvJO0gM23BP4kBtnTwSY1UjUCNX+iHWEVHnDojl6VzPMj6XqC8TR0Od+sIXx2zZZbZTSJYrGkCQ==

On Tue, 15 Dec 2026 09:05:48 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 15 Dec 2026 10:11:44 +0100
> Gabriele Monaco <gmonaco@redhat.com> wrote:
> 
> > That's because libcheck isn't using pkg-config and assumes -lcheck, which is the
> > case for fedora but not for ubuntu:
> > 
> > [fedora] # pkg-config --libs --cflags check
> > -lcheck
> > 
> > [ubuntu] # pkg-config --libs --cflags check
> > -pthread -lcheck_pic -lrt -lm -lsubunit
> > 
> > The following should fix:  
> 
> Awesome. I applied your changes and the test now continues.

I spoke too soon. It continued but then failed the build:

# make unit-tests

Auto-detecting system features:
...                           libtraceevent: [ on  ]
...                              libtracefs: [ on  ]
...                             libcpupower: [ on  ]
...                                libcheck: [ on  ]
...                                  libbpf: [ on  ]
...                         clang-bpf-co-re: [ on  ]
...                       bpftool-skeletons: [ on  ]

make[1]: Entering directory '/work/git/linux.git/tools/tracing/rtla'
make[2]: Entering directory '/work/git/linux.git/tools/lib/subcmd'
  INSTALL libsubcmd_headers
make[2]: Leaving directory '/work/git/linux.git/tools/lib/subcmd'
make -f /work/git/linux.git/tools/build/Makefile.build dir=. obj=unit_tests
make[2]: Entering directory '/work/git/linux.git/tools/tracing/rtla'
make[2]: Leaving directory '/work/git/linux.git/tools/tracing/rtla'
make -f /work/git/linux.git/tools/build/Makefile.build dir=. obj=rtla
make[2]: Entering directory '/work/git/linux.git/tools/tracing/rtla'
make[2]: Leaving directory '/work/git/linux.git/tools/tracing/rtla'
make[2]: Entering directory '/work/git/linux.git/tools/lib/subcmd'
make[2]: Leaving directory '/work/git/linux.git/tools/lib/subcmd'
  LINK    /work/git/linux.git/tools/tracing/rtla/unit_tests
/usr/bin/x86_64-linux-gnu-ld.bfd: /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check.o): in function `tcase_create':
(.text+0x1b7): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x1cb): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check.o): in function `tcase_set_timeout':
(.text+0x68a): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x69d): undefined reference to `floor'
/usr/bin/x86_64-linux-gnu-ld.bfd: /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check_log.o): in function `subunit_lfun':
(.text+0x5fe): undefined reference to `subunit_test_pass'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x611): undefined reference to `subunit_test_start'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x621): undefined reference to `subunit_test_fail'
/usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x669): undefined reference to `subunit_test_error'
collect2: error: ld returned 1 exit status
make[1]: *** [tests/unit/Makefile.unit:7: /work/git/linux.git/tools/tracing/rtla/unit_tests] Error 1
make[1]: Leaving directory '/work/git/linux.git/tools/tracing/rtla'

Looks like that "$(PKG_CONFIG) --libs --cflags check" needs to be added to
the LIBS variable somewhere.

Building with:

 EXTLIBS=`pkg-config --libs --cflags check` make unit-tests

makes it finish the build and everything passed.

-- Steve
