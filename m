Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797137275;
	b=Lq5O10nmrD64/TZzxH9CYaRjjZ5lAAxu399k9ZDNGhMst1AwoSqgIrTfbtcIZ4ndzSys
	 rpZhsszL00ogH6y1G5Q3Eog7xLAzFFLrwlYWTr6bjCPsZWyLv1brO2xPVluoxxo4ejLqz
	 +cP08lgzeJtsZuwlRsXT+kUYQYCsBZ/nx1xdkUTUI1vyY0MPHjW78M2tGvqDaBftRS+2I
	 j76IaFP+Ms2bdv61ZahHnyd0/9aF8lKNQ88LK9jArDnZHVg8e5oojklVy7ZhEsWMSPJSC
	 M/lvay4B6Af1HeBXkSl9GtN6olzlPzTlU0yFvu/ufXrn1KYFc5yW77qCSCkXSeRAMtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137275;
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
	bh=/gZJpZHsWizRdZ3SgnuarJNkkHUcIFiMbfEAl68S+iQ=;
	b=WZVKOTp7/ShDBoC4JQkkJ0f8Fv/AKSUdP7hEJYIkaQ7ig3Jt9nvhloIlir9s3W/7sOtG
	 IE5eM5QYl2SC5aH16Q4S3fWcm6gvnUPgd8H7lWDlVJvjbWhBJ8unrjlkmJbIY3AYhi8av
	 tZe/+/gbxgLoXCAQ17ocoPVyLvW4gP2PGd2Q4IDPp7+ml4y4wcD+TDVsWOLnW1C6byOfN
	 VTYJJ7IL8WmbR+EEW5tjg1A9bKHskCzCW6Z315ioGrOIMwxSVX0fDng19YdEcY7Hs2Y1q
	 w0UkWJPiJiwjzOd0zt/76XnWDnxR8kx7C9qztasd/9A2XH9EbCYhItV1j6jmDfoIPBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QVX8nRp0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.74
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19011074.outbound.protection.outlook.com [52.103.23.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E34606A327;
	Sun, 13 Dec 2026 04:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E34606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QVX8nRp0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cn/pKdjzPH2j16A/CR0ByvF2NL1Svg9f0mHW+w1xCwV62YOxN6m+i5ZSynf7B4aCMpeEe8pwtgNbNhEHIOBJ7SKWpLa6F4/p1QtBjaKDLQE/RJ2lLU0IqCGTbyIY1Ly6MtgTOznJU1WMQ2YH2Zyophx5to/37AO+WQYz3dcprzaE7Vpz8MKGwLX9slUqW5o6+0ms2Gt2erec21/SDnMRugAapo0E1EyIXt8kjwOMb53UX10c+mXR+u/PazLEYmFI+354G/Xr+u87Sbw7BTtNsWLPHGFc0YRVFDKmCuGuBFngfzKWndAGPKN3TcChwKVULznviqD2Njy7XKaSL7wyxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/gZJpZHsWizRdZ3SgnuarJNkkHUcIFiMbfEAl68S+iQ=;
 b=vM5B4eo/QfKbt6HgeZwCsxX7X8bcrhRme2K/NcEKzDAjt+/nvGrdwMcbAiyTeK/tVCQZ8lN+rBJDZpQWYpAJK4YHWGqVCeShHulWzpFP8wA1L3OWluHhhIYB0k4XtDim5GvozH6z/I76GPpHvqA0G5g4+ByC/GXIXbOo+q2Wu5sLKFfPeetJxtklfiq9LCvWHM4PD2ypb9eGRrAs8MUy4va0e/QL/PpaltLanMJ0zJxcTHM2CPO4f3lO56GISRzc8vfeYc60nhQzM700rdPPmi9pG1/fbYh2vlTs97x/UzwdvxXjkZheh8p7O2IVpkLZnbWql8pbWae8yTKiyAA7tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/gZJpZHsWizRdZ3SgnuarJNkkHUcIFiMbfEAl68S+iQ=;
 b=QVX8nRp05oG2rb0Jo5HUzb1JX9YeGWr1PEV5g9i4MhPayd4cWkOl/v2SXO+poRyExT6TzQADkVqezvEYktSmc3DsS/ESVvvnItDiariEk9hbb5PBSlL8KJANsd4ubgAjVd0kc0JfkED9Umg+XxIaiM7GnWlfh9MnB48D0GyJVQUGIAHY2WCZm1wu4c3uvFedmOPxsqHEtm7DwJYGaUHUGjF8TiK2IK+ddpLk0zfBpCaew+k8x7iPtzqxXqJdsIuLbHQFYxq1ej4xZcsIKHmYfsb9jTmS2zLEYKtTSyPDxEeNpM7ds7EKc9OAqdvaC7eZXCtsIfZrwYAezApEb15MTw==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 CH8PR20MB995349.namprd20.prod.outlook.com (2603:10b6:610:2ea::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 04:47:53 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 04:47:53 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "rostedt@goodmis.org" <rostedt@goodmis.org>, "mhiramat@kernel.org"
	<mhiramat@kernel.org>, "mathieu.desnoyers@efficios.com"
	<mathieu.desnoyers@efficios.com>
CC: "mason@kernel.org" <mason@kernel.org>,
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] tracing: fprobe: Skip coming modules in
 filter_match_callback()
Thread-Topic: [PATCH] tracing: fprobe: Skip coming modules in
 filter_match_callback()
Thread-Index: AQHdirxTVGs4MAhJS0is62qj6r2eFg==
Date: Sun, 13 Dec 2026 04:47:53 +0000
Message-ID:
 <DM5PR20MB2134B8AEEE45985FB0CF8FB9D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|CH8PR20MB995349:EE_
x-ms-office365-filtering-correlation-id: c28e4fa7-07d7-4e37-e323-08df58d43f9a
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|4140399003|39105399006|5040399003|19101099003|24071999003|8062599012|31061999003|20031999006|12121999013|15030799006|15080799012|41001999006|24121999003|22091999003|5062599005|12091999003|1602099012|10035399007|40105399003|26121999007|260806224601699006|261007181701699018|3430499035|261005200801699003|23121099006|11120399003|102099032|3412199025|4302099013|440099028;
x-microsoft-antispam-message-info:
 =?gb2312?B?UEx3eGR0UGlsTUE0SW9mck1TWGtGWFlCSXNuVmNjdElhUVd3N1N2ZzlpdHkw?=
 =?gb2312?B?eHBUY294THhYRHRVbXo5aktQbjBTb3JnWit3WTI3MWJ0U3lvM3BPNUpzYVd3?=
 =?gb2312?B?blAyT3V2THM2MVNpVjlkWnB1YXRYNnJiVDdkK0JpQktFYzJHWFJ6cXFBSURs?=
 =?gb2312?B?YVZKNkZRZHdBaWcwUEFkUDBCWXF5bVhnUVFUc1k0U1RCblRuR1dySUt0WWND?=
 =?gb2312?B?dTFhanJyNndrbE1TamJncEhZYndWNVFlWWx3OXoxaHgwRXpDbG9YeGM1NUZa?=
 =?gb2312?B?cllMcXJ3WEF3ZWhwZTZaMVBTY2FJTDNUby84a0RTYXRQRU5SaXlwZk9TOWRJ?=
 =?gb2312?B?S3FPZVFTbjlqa2g4b3BKK1AwcmUrZnVoc0hZVUVwU2VjMHVXMlAxZWxPM3ZO?=
 =?gb2312?B?TTBDM1I5QWgrSFd1cWo5cVMwNmk2M1psbTNyRnI1QWJSMUJGWVdXY2RBeDBN?=
 =?gb2312?B?UHFOcXFJeGJjMG16L2hRNWEyR011VVFIMy9uRUFmeGg5SndpdGNNNi9Bb0Ux?=
 =?gb2312?B?OGhySXo0QVhvNTVDc3JTKzhFTDJPNnBzdm5pQS9HVTRrYWtYa1ZGemlaenJC?=
 =?gb2312?B?WWdlcGxLcmdsN042UEVqZXVRS3ovdXBJaTh3aThieURvWFdzWUxNand5cS9p?=
 =?gb2312?B?bDZ5OFhtaFg4SEgvZXhGWkZrU1JSV1p4SDNKOFp3ZEppeG4vbXNjb1RDVVBh?=
 =?gb2312?B?V0xuMDdFa20wQ3lGdSttUmxubU01N2N0NmtZMEpaTFVSUW1kYjU5K2Q5T21F?=
 =?gb2312?B?ekU0ZUU4N21IYVVjS3JoVW1Eai9tbnE2U0FiRWJJcTdndEdkaWRDS09pZDNY?=
 =?gb2312?B?YkhqS3d3bExCQnR5MUZoQW9yTmhNN3lTWU51VUpySDd2NXdOdWlZbnV6NmFS?=
 =?gb2312?B?bUJoRlQ3V1JwOUxjQUpBOUJkQVRWS1Bjck1vd0pNb0pGUGdjZTFKU09uR1VE?=
 =?gb2312?B?K25kU0VJM0R4aHNheStkT05nWTVRN0NMaVllb0JtZnZURm1yMlhJdFkwdlU5?=
 =?gb2312?B?RE5GdE84QWpUNkNZeFo1d0dLMkJNOUxPWEhmQjBlbWpacUE2YUJ1UDl6R0xu?=
 =?gb2312?B?eDRVeW1KbWc5OWsxZEVJT0pRN3d0NVhGL2piSEFmcE9ONlNSR3prbUZRdVRx?=
 =?gb2312?B?MjR6Y0J5aHgxMEhhN1M3THFuaTZUVCtRN1Q2RU4wbTVoRTE4YVZsSkJlR3Zq?=
 =?gb2312?B?d2pWUnF4MzBJZmQ0SXh4SFE3c1NPbDQwNERNOWo3YWNvYnpQdWFmTllmT2VR?=
 =?gb2312?B?WWY1aTJWb1ZrL29weGZHY1Bja1A0eXRZU1lmK3U2TGt1NzlCU1lmRHZqQ3p1?=
 =?gb2312?B?NTdLcCtJcThRVWd5c3VqY1Q5dUwxeTg0aTdMVzFFS1JqNEdhbVp2K0oza21F?=
 =?gb2312?B?MXMwNE1QQ0kvbTV3K0czKy9yT3F4VFZhaEVCRGRsTlI2U3BjejNvNG5ZRkdt?=
 =?gb2312?B?TlhtL3Yvem1mYWF1Z05zbE0yWVZwaTVqUGR5dWphemJtQ1hpSm1XcWpJUHNw?=
 =?gb2312?B?NFVEclJpai9vTnVUNm5DbXdaTHJoVDNyWHZtd2pqWSs1RHhIV041TUdEQ3Rt?=
 =?gb2312?B?cjZmQ1pTNmNTSk1pSVArUlZFZmRNUFJlbVY1Q05Jdk9wQkxMTjFIVURzdWY0?=
 =?gb2312?B?bDlXU3BuK1NvZ2JrNm5vS0VSenhxWG43enVtMlZMYVliazFPWHBmUEZ0ZWw1?=
 =?gb2312?B?eGE3Wm9zWXlEZ2RFdk5WRG1hakRtKzhlaFFqeFhnOFJxelVCR0MwZGJqRHFG?=
 =?gb2312?B?L0pZaEhtTkQ0aHRMNXAwTU9zVU10L2kyVGxiNEtTWkZlWHhXeUpBRUxONi9p?=
 =?gb2312?B?QWo3enZKN2xXaWw4Q0Y5WndQcXgyM3d6UWVTQzBoVG42WEFXWFdJdkwwc3hz?=
 =?gb2312?B?ZFlkMXlvNjIxeVZyWDA3SHNUaEs4Z1lXTVAvVk5ETmdXRnBZZm1kSTI5L29C?=
 =?gb2312?Q?CHZOYX72q48=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?U01paGQrY0RnQS9KWVFkSTZTOTE2Zk5JNGpMTTNTY3Y1Z2xOUko2SFl3bWtH?=
 =?gb2312?B?cXFaZEMvWExjUE1pMnJYQmxEblB1WTVtdlpxOFAyMkN1THpGR0luOEZKMFpR?=
 =?gb2312?B?dER2T2xUenpkelcrQnp3N0x2K09hbzl5VnZHV2s4ZGhmR3NtZTBTZE5yNHBk?=
 =?gb2312?B?SE9qVFgxQ3JKRFdWTHdXSG1YU1RSdzJpU0lRaTIwbjhQeGNuZU9GdmtHemV6?=
 =?gb2312?B?b3doMUxxQTZjaHZZLzBlMUc5VnRwMEdZMVRUYXA5K2FiMTFkY2Ewb3o3by9s?=
 =?gb2312?B?SWE5QWtwOWdDT2NDdUZlSW1hQ1B1TUtPYW9tWkx1RFdCNEgwaGtsNnFhVVBu?=
 =?gb2312?B?TjV2TU1pSXJWMGxCYmsrTk5td3ZCbHZmaEluMVVyODFNZ1NWR2dReFBRTnE2?=
 =?gb2312?B?RGRNNTBNT1FvYlNERmVhd01CdDdRL1lDSVI0bm4xcmRFWlJhZHhCZE5pckov?=
 =?gb2312?B?d0tzQjB0SlFvUUFrUEFkODVNN1dLWk5qUFFSeUVLd0g1YUZTWHdaK1BOQWlL?=
 =?gb2312?B?dHpEa3RwcWh5VVpnclR1QTBBcjlFUFg3dnBTalJrNWxhNU9EcVZpNTZ4SEE5?=
 =?gb2312?B?clJEM3d3ZFNqakU5cmU2cVdRcTgweXV2R01JaGZMOUVabEhEbC9LNnM3bktj?=
 =?gb2312?B?cFdSSW1qR3RFQWtyYmhjR3Q0K2FhZWpzT2xpMVc3NXI2aEp5NlY4dUx3YW5P?=
 =?gb2312?B?ZDBUTXhBY3c4UDU1Znl6V2NoM2tqdXFVeWlNMUJ0K29HcDFhUy9naEpHSnJt?=
 =?gb2312?B?Ynk1OStnWTF6YmxHWGlqV3NVdzJWL29yUjRrZE5vM3ErTjdnUit2TktjK2hB?=
 =?gb2312?B?Wmh2U2s2ZmxtVS9EdHhqSmUzTjZqYWMwN0ZQZ1FqSmJUZlFkMzFRdG1JQm5K?=
 =?gb2312?B?RkYrakYwbGRzMlpRUEVIWWRISkN6YVk1RGFYSjh6aHNLMS9WR21odjlCT3g3?=
 =?gb2312?B?MVdGUFNaUmExNzNScHdkM0NBR2RseC84clAxSVFJZFBYMG8rNDdsMmxmaG9F?=
 =?gb2312?B?ZC8vZnpMMENHZjUrUWJSU0h4NXpIUjJnakFWejFXUVk0bTFPbk5IS1F1QXg0?=
 =?gb2312?B?N3pacGFFUkR5aTl0TFNqNkRpOXNlUXMxcmgvdityOFhQUHVDd1ZsUjYvZWpm?=
 =?gb2312?B?MGxIVC9TcXpycStPbjQwdlROWkF4MHlJengzRHpSTFc5VzhLZlJDVWw0QkRZ?=
 =?gb2312?B?NGtHWW1tNzZhcGhVcG44SFJwMkFJZkI4OEhYVmk2bzdlOGxXZEhNNFhGM3JB?=
 =?gb2312?B?NENtenF1Z2lQOW94NGFmc2U0dE1WWGNEaUlyNFRBSlpsNHIyNU5tQmh1SGhz?=
 =?gb2312?B?YUNwODNMc00vSldVQlJSWGZSeGRDZFNtazIyTGZmK3hJaHo0VWdEYjlBVERp?=
 =?gb2312?B?SWQ2VXkwNVYrMzNKR2t6bXVETWF1b1BPRXkrWHN5RzNJU24rT3UvWUsyaEhu?=
 =?gb2312?B?T05KZVgyVGk0VWFwdk5WaEFxSFZqakRCWGh1dzcxQlorcmJrNDV5L2s1Q2Q3?=
 =?gb2312?B?T2ZtQnI0MEtGbG9sRE1pbHV4OHpBV0d0VE5YYlpkRS84MlluYy8zRElBaUhN?=
 =?gb2312?B?QnBtaGViSGVGZ0hSNUdIMk9wd0JDL01kOGdrbHVIaW5ISGZVVGVQM0lRZDNP?=
 =?gb2312?B?c2xyMnJ3QjFwTmRSNmpKa2pQdTlUMGdWU2hvQis1Y0cwRU9FZjdFVmNqbXJv?=
 =?gb2312?B?V1FLeFRqK0FTaU5ab25aOUovSUJlcE1nUjZPMzNLNDMyL2FTWk91SEVrK09t?=
 =?gb2312?B?TkgzQi9tenB6SU5qQVdTd3p6OForN0NEQkl1c09rM204bkJlUE1qQ1pZZHZi?=
 =?gb2312?B?SXR1d0c0WW5xZGt3RmR5T1NxUEpqeXNhc0p2RTZ5L0lFSFYwYzdFRy9UdVFa?=
 =?gb2312?Q?IOxVrWJELoyDj?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c28e4fa7-07d7-4e37-e323-08df58d43f9a
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 04:47:53.3223
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR20MB995349

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKZmlsdGVyX21h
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
Z2V0KCkuCgpUaGUgRGVjIDcgcmV2aWV3IG9mIHJlbGF0ZWQgdHJhY2UtZXZlbnQgYW5kIG1vZHVs
ZS1jb3JlIHByb3Bvc2FscyBmbGFnZ2VkCmZpbHRlcl9tYXRjaF9jYWxsYmFjaygpIGFtb25nIHVu
Zml4ZWQgY2FsbGVycy4gTWFpbmxpbmUgZG9lcyBub3QgaW5jbHVkZQp0aGUgcHJvcG9zZWQgdHJ5
X21vZHVsZV9nZXRfbGl2ZSgpIGhlbHBlciB5ZXQsIHNvIHRoaXMgcGF0Y2ggZml4ZXMgdGhlCmZw
cm9iZSBwYXRoIGRpcmVjdGx5LgoKQXNzaXN0ZWQgYnkgQW50aWdyYXZpdHkgYW5kIEdlbWluaSBm
b3Igcm9vdC1jYXVzZSBhbmFseXNpcywgcGF0Y2ggZHJhZnRpbmcsCmFuZCBRRU1VIEtBU0FOIHRl
c3RpbmcuCgpGaXhlczogZDI0ZmE5NzdlZWM1ICgidHJhY2luZzogZnByb2JlOiBGaXggdG8gbG9j
ayBtb2R1bGUgd2hpbGUgcmVnaXN0ZXJpbmcgZnByb2JlIikKTGluazogaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvci9zYXNoaWtvLW91dGJveC0yNTMwNzVAa2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5
OiBsdW5hIGxpdGUgPG5pY29sZWJhcm5lczYxMDJAb3V0bG9vay5jb20+Ci0tLQpJZiBDaHJpcyBN
YXNvbidzIHByb3Bvc2VkIHRyeV9tb2R1bGVfZ2V0X2xpdmUoKSBoZWxwZXIgbGFuZHMgZmlyc3Qs
IHRoaXMKY2hlY2sgY2FuIHN3aXRjaCB0byB0cnlfbW9kdWxlX2dldF9saXZlKG1vZCkuIFZlcmlm
aWVkIG9uIFJJU0MtViBRRU1VCndpdGggS0FTQU4gYW5kIFBST1ZFX0xPQ0tJTkcgYWNyb3NzIDMg
ZmFpbGluZy1tb2R1bGUgcmFjZSBpdGVyYXRpb25zIHBsdXMKcHJlLXN0cmVzcyBhbmQgcG9zdC1z
dHJlc3MgbGl2ZS1tb2R1bGUgZnByb2JlIHRyYWNlcy4KCiBrZXJuZWwvdHJhY2UvZnByb2JlLmMg
fCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9rZXJuZWwvdHJhY2UvZnByb2JlLmMgYi9rZXJuZWwvdHJhY2UvZnByb2JlLmMK
aW5kZXggNDdkNTY1YTFlMi4uZDA3YzU5MjJlZSAxMDA2NDQKLS0tIGEva2VybmVsL3RyYWNlL2Zw
cm9iZS5jCisrKyBiL2tlcm5lbC90cmFjZS9mcHJvYmUuYwpAQCAtODUyLDcgKzg1Miw3IEBAIHN0
YXRpYyBpbnQgZmlsdGVyX21hdGNoX2NhbGxiYWNrKHZvaWQgKmRhdGEsIGNvbnN0IGNoYXIgKm5h
bWUsIHVuc2lnbmVkIGxvbmcgYWRkCiAJaWYgKG1hdGNoLT5hZGRycykgewogCQlzdHJ1Y3QgbW9k
dWxlICptb2QgPSBfX21vZHVsZV90ZXh0X2FkZHJlc3MoYWRkcik7CiAKLQkJaWYgKG1vZCAmJiAh
dHJ5X21vZHVsZV9nZXQobW9kKSkKKwkJaWYgKG1vZCAmJiAobW9kdWxlX2lzX2NvbWluZyhtb2Qp
IHx8ICF0cnlfbW9kdWxlX2dldChtb2QpKSkKIAkJCXJldHVybiAwOwogCiAJCW1hdGNoLT5tb2Rz
W21hdGNoLT5pbmRleF0gPSBtb2Q7CgpiYXNlLWNvbW1pdDogYzdlNmU5NTQ0NGY4Y2UwMDYzNTRj
Mjc2MjIwY2JjZjE5NDhkMDg2YQo=
