Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420531;
	b=jewrO4rJ37esU9Wy2LQoLr0lHBnAUMXU0j07ZXArDgZrNyupK7WN07DLHknpwjvjouco
	 80h1Lcl+yPdjgaiJNvbH8SakZLmM3e4FPIBXtyX0V19N1u1OEu3pwNEpJMEPVHWnLkpCb
	 3lZJFR+I1KmQLy/srUuRhZ/1O85PcxOnp8GvmNzvIvD2NWtkteEgMGgUIAHTn/2y6wbLJ
	 UxYH55ME2Zpw0B2Djn3rx5tNKoHJK2qrfDjUI9hlY/RvZQDCxfVgH33SMzJu4Smn+23jx
	 fCZ6UXNtTXObZZLvE/RkXsnYCl+LjhlT/UB/ZEG75Da74dMRmKBV5a817mVN/bB1lBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420531;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2b2kr3tCE3wBE61LfqVHrKZ2RXOKfjirGINK/AE/bug=;
	b=rgs9ao6VGJ64W2nuvVnGwmcdXejfnlc2XN2b827CgdD9QIvzfENXFhObuE8cBwUfSIqJ
	 P0YyzwC4rcIH0vnP9c8eS/0bWDfeMiz5UjeQf9bo58L1uWrW44xi/9d5As8KlGTVMK82y
	 60OE8smIh8l0yr8ISvCXkHP/SjCOHSOuwwzfiwsT/jWkS/06AjwlW24hIq57Q1X5XLTtJ
	 sr+vkOB52r3aegjTThS/EVEfvuTqzWTjyllnduFYgI8SRAAIvFsGIsIbFH/OPLnSs4hqc
	 UnNa+tyaQA0rPGNLz0QGNzRSBd8VQxTYB9x7Jt0V+LG9UjLOPVHUVQYNWcNo9APU9CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JJfXZB7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.10
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012010.outbound.protection.outlook.com [52.103.14.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F0B606A320;
	Wed, 16 Dec 2026 11:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F0B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JJfXZB7i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mfxBvlYMIhh/LTt5BTpf/xkC16HSJb47vCwl8HWR7uwYWPXms5QF5ZTiQnNY3d1+k1V6/wbz6g86se0UnHUDaHOPyZ1M8wzAvePPKIJp6pvYSgqigWxEGmnz3ETHDSyxFIbg12I5nPP1kBL9IXMxfnhER8Ic+hhQEVuEbQWnEE6YtxNtyTeDlzcnJOn2hTN682mZK5gKUprxMkBBEGrXStfslS9JrT0sdZSLTx0nlZuGkKGsaHHD3Y9qqyNulnSnEyAMgbJoNzN1yDwTqCZ7UDvwL9DPOkKH7cQEY0lrREEMx3qM0V72V0+r9u5Pu7YVlHLyxmZkZ+HnSsDlFT0kDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2b2kr3tCE3wBE61LfqVHrKZ2RXOKfjirGINK/AE/bug=;
 b=QvY0UXSf5TRswI7KZ7fd1d9Daq58DHL3C5CaIIf1FJ29btcHW3cIqMiLhhDSl2vjdoryVgmv8/Obvx3dQVzBlbgd1c7CkGn8DUICXjJrXUnqRFrgnzp1HYyg2UfXyfQOmMeM7WVfKicMw3E2gjI/cvuVumlwMrqk24u0Kc5xsboubGFW8ylLL+wJLXag5vefRL1QNx0aJPSVeQEGfPtGRp+GYZ/TyR0wZYIcN/j08n5HCkAZzJYxeQ9vZPDYRwk4Vt5b+iEHpEj41P2rTB6eriTLYK3Oz5Cd6x1RF6hrGqypGO89vw6B0GHUf2p9lKyjZ+gnt2CsjVFSLmkW8xD/NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2b2kr3tCE3wBE61LfqVHrKZ2RXOKfjirGINK/AE/bug=;
 b=JJfXZB7itB51hTK/UH7Lnph6qz839rSbv2X7p2CNnA/a4EnwqIyjTh0kJ9sXnvHiDBGRrH4/xY7vxg11mWNG+GZ78N0IDIVGDvWA69nWujPykv7sMKUKbQX4/R/aLm/EOQ7qmX4/qY3Q8a4ymOkEDhaEPSnG7C5Sfgk439kj2b9GUT2azLYvnf9Af6iS+6jxjdmh+R1gKqGRBXt6f0d7VHVtK96D8YK0F2TYiw62x2EhXFNBJHV1f5MSjZeubdRm92oggKi/ZIJL4SfDc4th6YsgErORb27QFtYWz13CI61EbIOPkJ+ZlMEZDyqEQn8VPGpVAp3KQzpQjwxs1tRJ5Q==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 SA1PR20MB6103.namprd20.prod.outlook.com (2603:10b6:806:336::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 11:28:48 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:28:46 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "rostedt@goodmis.org" <rostedt@goodmis.org>, "mhiramat@kernel.org"
	<mhiramat@kernel.org>, "mathieu.desnoyers@efficios.com"
	<mathieu.desnoyers@efficios.com>
CC: "mason@kernel.org" <mason@kernel.org>,
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH v2] tracing: fprobe: Skip coming modules in
 filter_match_callback()
Thread-Topic: [PATCH v2] tracing: fprobe: Skip coming modules in
 filter_match_callback()
Thread-Index: AQHdjVByxUNq6oWtjEKhzCcjNAskbg==
Date: Wed, 16 Dec 2026 11:28:46 +0000
Message-ID:
 <DM5PR20MB2134ECD8B34B65BA4E7DCB3DD25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|SA1PR20MB6103:EE_
x-ms-office365-filtering-correlation-id: 575f9f62-9bb0-4049-8f54-08df5b67bfa4
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|41001999006|8060799015|8062599012|31061999003|22091999003|12121999013|15080799012|15030799006|19110799012|20031999006|5062599005|24071999003|25010399006|19101099003|4140399003|39105399006|26121999007|4302099013|440099028|3412199025|102099032|12091999003|1602099012|10035399007|40105399003|261005200801699003|261007181701699018|23121099006|11120399003|260806224601699006;
x-microsoft-antispam-message-info:
 =?gb2312?B?RVZYVisvN1pLaEF5U2l2TzdMQlNRMWNiNHI5dkordENQN1pScW9OVVFPeitO?=
 =?gb2312?B?MmFIOE1hSmZmSjdueTJMWWpJaGo5V2NUUjM0OWlDVFVjSXd6QmJDdmswV0pW?=
 =?gb2312?B?Nis1RGs4TnYvbE02bkZYKzNPKzVBLys2VDk5RzZwK2JVOW92VStmM2dVOU5S?=
 =?gb2312?B?cnMwVEtlWHhuTnJRS0l2eTd5K3N3TFpHYmFmN0grU0JTNUM2bXR1VGF5WTNj?=
 =?gb2312?B?Y0s2Zk00VDZsdllabUpVWjRoMHNYSHZ5UlI4cmNHS0NvbGVPVEZrM3ViZHBW?=
 =?gb2312?B?QUxSMzUxdXZzL2o5VEpTeWlLTWJ0aXkvczh4NzUwc2hWODVSMjlzNDJtbUJD?=
 =?gb2312?B?UzUxQ0ZOTFhBNUdaRkgzWUpFYUtvN2xTWHhyY0VxaHNIRXdUV3lDc2dsNVJz?=
 =?gb2312?B?K0FzL254ZENrUzdIWWkvbUh0Q3pZZzVDZWRkd3FYc3loTXZhNnU3R2NIMEJs?=
 =?gb2312?B?RUkvN0F6MmRaMXphbXZJRVRFV1FyUkNLR2F0KzBRdFlVZVpxNVg1bklkdm9G?=
 =?gb2312?B?Nm54ZGdSZGd0NlQ2MWlXYVNZTzg1VmJ0Z1psMWVhaytSbWFvSEI4UlZ0QmJQ?=
 =?gb2312?B?NVEzTUM1VGRVaGh6TmlOT1VvWkZyZStmVVYreXpMbXozTnhreXVac1h5TWNo?=
 =?gb2312?B?U2ViM1NKUnd1Wk83WGJoRElXZlFiTGtSdVl1dlFJbXQ0NWU2MWM3MzRUVENE?=
 =?gb2312?B?QmN6a1prN3RaUGd6dnErUEQwSEpuQzZCOW5WNmNrL1Q2Nlh5aGh4Wi9zU1Ji?=
 =?gb2312?B?THVZK0I1dmRqNVl5VDIzMEVpSXdJMGZFZnV6OGU0RWVNZkVlMjBRbXU5Nk1R?=
 =?gb2312?B?WGhpVmhkK2U0eDZVWUthZGJtUVJWenYvVitHZVJaQmFVNDZ6b0ZwYWtFQU05?=
 =?gb2312?B?NDVsN1RqN0pxUUVMSUg2Ky9aVTkxMy80ck05eVQ3SVdjQURmOEJwWUZ3NG9x?=
 =?gb2312?B?SCs2Q0VwYVBZNUp6L0Jtd3YxSnJpM3BJd25DRTdMb282OTB6U3REVTVRMFFD?=
 =?gb2312?B?VzlCYUtNdFNYaGZPSHNMbjBaOGwrTU1oVXcxY2ZvZnJYTTBVam1FSzhTcGpm?=
 =?gb2312?B?R2dvejhVbWFnVHRPZVc3anVBMDFLY25tUVZwSDNYR0hjVWxMTzkvZ3U3TFYv?=
 =?gb2312?B?cEtic05qa2Z3MmI3YWxETGUwcU1yZ25Zajk1SDdjVzFydnNaVnREajk4bkdN?=
 =?gb2312?B?Rk5DU216S3BxNWRoRkNZQ3g2N3pxeGJZS2kzUSthQk5IVlRRQzdORXBneWly?=
 =?gb2312?B?SmZxb1BhclQyQVJ3S2lzS1pscldYZWdkSVJBQjBiSWRnbFNzaWJsTmNpMjhv?=
 =?gb2312?B?NU42dG9RQ2ZnWDQ3RGRJOHFpNFU1a2pzckQ5NWdBMVlBZWFkR3duWDV1Zk1v?=
 =?gb2312?B?YWUxcXovZi82QVJtOWM2WmpPNFJHWmlTZi9iYnJLSThNd0c3NHgvUTk0MURq?=
 =?gb2312?B?UzhjKzN1TC9raHJtWVg0aS9vQkwycXZ1Ukt0SnlvTm0vcnNranBVY1hidjVR?=
 =?gb2312?B?NnhPU2hDSlhBYWQ1MzRHVXk0S0g5ZGNGd25wblgyUm1pakNTYmdLVCtyQndT?=
 =?gb2312?B?enRNQXpkYXcrclRDOGYwNFhtVWZLRm9nKzNiV3c0c052d2w5SXdScVhHc2NK?=
 =?gb2312?B?NDJxNE9mUU5LRER6dDdjQ3JhVEhxTFVXM21wTFNhSld0elZUVjB6YWZKdHFr?=
 =?gb2312?B?OFpCR051bE1xTmpIY0daSjZ0dEtRVXlkNFVjLzVqa2ZIVE8vMXBlenVuK3Az?=
 =?gb2312?B?MEQweXkyeDlyY2ZMdzd5cEZQTnR3SnRMWTZZSzNYOER2MEswUGwvWm8zY3k2?=
 =?gb2312?B?RTRjZGRNTUw4ZXRwT0oveXk5Nk5kSTdhdlVrcFh2K01RUDYyeGl6VktLOXhT?=
 =?gb2312?B?Yi9hU29TU1gxd2U0S0JvaC9SVmh2NEk4YnZOTXpscmRJckNJWU9PbFVxM1F5?=
 =?gb2312?Q?gFwnuPEs73I=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?K1JCcnJpRUM4YkxvbEpSNnVmUmJHY1ZzclNTbzBFQzlab2pqQWtoelRyMHl4?=
 =?gb2312?B?OUVHb2tySFJwL0x4OVF5Z2swZlRTcmJlSTcxeUFCR3pheXlXZUZ4RWh5VGx4?=
 =?gb2312?B?MUFJUlVvK05veGNyS3JtdG5WNWR3Z1lqWjlJRW5DTUZBSm85WVo1LzdzZnJh?=
 =?gb2312?B?cnJuL1RIMkxoaFpPdVZERXArSC9aR0xGUW0vK1h2a0g2bFlEUm1BcnMyZXNN?=
 =?gb2312?B?c05wNnY1c2ZZa1FsSGhON0ZGd1psU1ZzR3BsQm9hUWFXOFFwbldsMjRoSUx0?=
 =?gb2312?B?TlA1OTFjNG0zQVZWUVdwOUNZd3BwV1lnM0hRMGNEbHN4ME4yOXp3dGlRaDRJ?=
 =?gb2312?B?QzBDVTY2MHBmeWcwV2VaK0draCtrSFA5djM1enhDZm5kbDllUDlXejVCSkdw?=
 =?gb2312?B?RkJJTmF6aVJ2V1lkOFpzSzlCMG1jenJyZ25uTmRNcVZKc0xnc0t6aWMxMWh5?=
 =?gb2312?B?WGx5NHh6Tml1NXZJK2tIT1ZvWDFGakttUjNtdUY4UDlwRDcrMWZtWWxMNGh0?=
 =?gb2312?B?cEhSVStrd0NGTVJnbkhLQTU3dEl2aTYyQWUrUkxZNXZEd3JZZTI2WlFRQkQz?=
 =?gb2312?B?aEVaRmpjeDJ0L3JQUHlDeklNNGt5NmhmMWJFM0lIMFhOd3B5Q1pOa3RQNnZK?=
 =?gb2312?B?dUxsUDVhTlNpL1hTRjFLUGJNVlBlVkFBQmVYRlE1WGlxYlpCZ21WMUVIbU1h?=
 =?gb2312?B?czQyU0l4R0p2U1JTbE1Vc3JlNXhrMGNCTXpBTURMUXZrRDBlWHdhUytaZm1I?=
 =?gb2312?B?cHlmaVJlQVNLMlJSb1RrUVh3aXFMQkl6dm1RQVhQNVRndFBVV1ZEK3Rwa1Ev?=
 =?gb2312?B?Sjc5NW5LcS9vb2dPZEhMSmVNUG4rbnByeXkzajNiYzRvRGdxOHpTaE8yRURF?=
 =?gb2312?B?Z2V6MUlLTjVIZ0dTM3NjOGRHaXY3UlA5OElEUzBBYWN1bHJhalZVbGhIbnFK?=
 =?gb2312?B?VnBBY1o2c3pRRTh1S0VYaG5GR1ZjMW00RGdGUEFad1hsRGpVL2g1MmlEQlM3?=
 =?gb2312?B?aTdhNHN5WVVSdkMrY2czQkVxK2JZa0xIZGQ3aUwrV0ZOcWRIODNNa3JWTWRv?=
 =?gb2312?B?UEZXSTRTd1hlMVljUUlZZWQzTFF3NkdTOHpmTTh2UkVwV2c2NzdqRno0Tks0?=
 =?gb2312?B?eGgwWFFCb0NxOFRrS0VTTjd5YURaQXJJUlprT3lndEpaVWY3N3djSWxYZWdO?=
 =?gb2312?B?MWhmNi9QL3dMQnkyeFZGUTVrMitPdWk1R1NtbGI3a2pHaFdmYXJXQ3V3Mitw?=
 =?gb2312?B?bTUyMmQ1bWZUT2MxUk90QzVSWlRqMllmUU1TVzQ0bjBwNER1N25vQnZYSzM5?=
 =?gb2312?B?NTJFU3hmaVJBa2toVUVwSzZWK2tVajNpZnJLb2lpa2lXZWxyNzcxWC9tVDZN?=
 =?gb2312?B?ZUJHQzlJUG1ENCtGaHBMcW0wcnhKaWJmZnRXTFVOR0huL0Y5S1dObDdjS0dX?=
 =?gb2312?B?dnV2Mk1Ma2t3RDFzVFBMV2k5ZU1uaFpWbGhlRm9sckpyWjdHekMxbmdPK0Q5?=
 =?gb2312?B?MEN1N25PYS9rQlVTK01ya1JFeE9PYU1qemQ0MFZpQ0RWSUsvZFpPK1Z5TWln?=
 =?gb2312?B?MWgzdTUrS3k4eXc1OG9iNEo5SG5EQ1hxVEdTZUU0bW55SWZNU01jemtDTGZP?=
 =?gb2312?B?OFJKVng4bU5tRjcyZVZkWUp4aWQ3RTJucUU4SGtxVzR3MlZRTnNMUG1ibzBx?=
 =?gb2312?B?S3RhcG1VaE5saVFCQzllZWtzUEhtRmJLNVhxcnpvRzIyWnMrbGxFUTFoOXlQ?=
 =?gb2312?B?d1NxbHYrenIzOE5kZUZ4QlJVOFpnOUx6SGgrTWFHZWJ4c3QxRmYzYy9FdFlD?=
 =?gb2312?B?SkVZNkZhSG9nQUZhZjl1dWo2Z05uemJUMEdRc3VNTjhnaXl1T2ZESUNXcVMw?=
 =?gb2312?Q?6U5zsogfiXJPd?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 575f9f62-9bb0-4049-8f54-08df5b67bfa4
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 11:28:46.4875
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR20MB6103

RnJvbTogbHVuYSBjaGFuIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKZmlsdGVyX21h
dGNoX2NhbGxiYWNrKCkgY2FsbHMgdHJ5X21vZHVsZV9nZXQoKSBvbiBtb2R1bGVzIG1hdGNoZWQg
YnkKX19tb2R1bGVfdGV4dF9hZGRyZXNzKCkuIHRyeV9tb2R1bGVfZ2V0KCkgb25seSByZWplY3Rz
IE1PRFVMRV9TVEFURV9HT0lORywKc28gaXQgc3VjY2VlZHMgb24gYSBtb2R1bGUgaW4gTU9EVUxF
X1NUQVRFX0NPTUlORy4KCklmIHRoYXQgbW9kdWxlJ3MgaW5pdCBjYWxsYmFjayBmYWlscywgZG9f
aW5pdF9tb2R1bGUoKSB0cmFuc2l0aW9ucyBpdCB0bwpNT0RVTEVfU1RBVEVfR09JTkcsIHJ1bnMg
c3luY2hyb25pemVfcmN1KCkgYW5kIG1vZHVsZSBub3RpZmllcnMsIGFuZCBjYWxscwpmcmVlX21v
ZHVsZSgpIHdpdGhvdXQgY2hlY2tpbmcgbW9kdWxlIHJlZmVyZW5jZSBjb3VudHMuIHJlZ2lzdGVy
X2Zwcm9iZSgpCnRoZW4gY2FsbHMgcmVnaXN0ZXJfZnByb2JlX2lwcygpIGFuZCBtb2R1bGVfcHV0
KCkgb24gZnJlZWQgbW9kdWxlIG1lbW9yeS4KClNraXAgbW9kdWxlcyBpbiBNT0RVTEVfU1RBVEVf
Q09NSU5HIHdpdGggbW9kdWxlX2lzX2NvbWluZygpIGJlZm9yZSBjYWxsaW5nCnRyeV9tb2R1bGVf
Z2V0KCkuCgpGaXhlczogZDI0ZmE5NzdlZWM1ICgidHJhY2luZzogZnByb2JlOiBGaXggdG8gbG9j
ayBtb2R1bGUgd2hpbGUgcmVnaXN0ZXJpbmcgZnByb2JlIikKTGluazogaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvci9zYXNoaWtvLW91dGJveC0yNTMwNzVAa2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5
OiBsdW5hIGNoYW4gPG5pY29sZWJhcm5lczYxMDJAb3V0bG9vay5jb20+Ci0tLQpDaGFuZ2VzIGlu
IHYyOgotIE1vdmUgZGlzY3Vzc2lvbiBjb250ZXh0IGJlbG93IHRoZSAiLS0tIiBsaW5lIGFuZCBk
cm9wIG5vbi1jb2RlIG5vdGVzCiAgZnJvbSB0aGUgY29tbWl0IGRlc2NyaXB0aW9uLgotIFVwZGF0
ZSB0aGUgcmVmZXJlbmNlIGJlbG93IHRvIHN0cm9uZ190cnlfbW9kdWxlX2dldCgpIFsxXS4KLSBV
cGRhdGUgYXV0aG9yIGFuZCBTaWduZWQtb2ZmLWJ5IG5hbWUuCgpUaGUgRGVjIDcgcmV2aWV3IG9m
IHJlbGF0ZWQgdHJhY2UtZXZlbnQgYW5kIG1vZHVsZS1jb3JlIHByb3Bvc2FscyBmbGFnZ2VkCmZp
bHRlcl9tYXRjaF9jYWxsYmFjaygpIGFtb25nIHVuZml4ZWQgY2FsbGVycy4gSWYgQ2hyaXMgTWFz
b24ncyBwcm9wb3NlZApzdHJvbmdfdHJ5X21vZHVsZV9nZXQoKSBoZWxwZXIgWzFdIGxhbmRzIGZp
cnN0LCB0aGlzIGNoZWNrIGNhbiBzd2l0Y2ggdG8Kc3Ryb25nX3RyeV9tb2R1bGVfZ2V0KG1vZCku
CgpUZXN0ZWQgb24gUklTQy1WIFFFTVUgd2l0aCBLQVNBTiBhbmQgUFJPVkVfTE9DS0lORyBhY3Jv
c3MgMyBmYWlsaW5nLW1vZHVsZQpyYWNlIGl0ZXJhdGlvbnMgcGx1cyBwcmUtc3RyZXNzIGFuZCBw
b3N0LXN0cmVzcyBsaXZlLW1vZHVsZSBmcHJvYmUgdHJhY2VzLgoKWzFdIGh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL2FsbC8yMDI2MTIwODAwNTAwMS4xNTIwOC0xLW1hc29uQGtlcm5lbC5vcmcvCgog
a2VybmVsL3RyYWNlL2Zwcm9iZS5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEva2VybmVsL3RyYWNlL2Zwcm9iZS5jIGIv
a2VybmVsL3RyYWNlL2Zwcm9iZS5jCmluZGV4IDQ3ZDU2NWExZTIuLmQwN2M1OTIyZWUgMTAwNjQ0
Ci0tLSBhL2tlcm5lbC90cmFjZS9mcHJvYmUuYworKysgYi9rZXJuZWwvdHJhY2UvZnByb2JlLmMK
QEAgLTg1Miw3ICs4NTIsNyBAQCBzdGF0aWMgaW50IGZpbHRlcl9tYXRjaF9jYWxsYmFjayh2b2lk
ICpkYXRhLCBjb25zdCBjaGFyICpuYW1lLCB1bnNpZ25lZCBsb25nIGFkZAogCWlmIChtYXRjaC0+
YWRkcnMpIHsKIAkJc3RydWN0IG1vZHVsZSAqbW9kID0gX19tb2R1bGVfdGV4dF9hZGRyZXNzKGFk
ZHIpOwogCi0JCWlmIChtb2QgJiYgIXRyeV9tb2R1bGVfZ2V0KG1vZCkpCisJCWlmIChtb2QgJiYg
KG1vZHVsZV9pc19jb21pbmcobW9kKSB8fCAhdHJ5X21vZHVsZV9nZXQobW9kKSkpCiAJCQlyZXR1
cm4gMDsKIAogCQltYXRjaC0+bW9kc1ttYXRjaC0+aW5kZXhdID0gbW9kOwoKYmFzZS1jb21taXQ6
IGM3ZTZlOTU0NDRmOGNlMDA2MzU0YzI3NjIyMGNiY2YxOTQ4ZDA4NmEK
