Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798595461;
	b=Z49cfLN+s9HjhCwKyCkUtZjr9PD+Kqw3d77gecJ5Nakw6nb9NY8gLZit3DdtdtyARlYr
	 a7QCQBCki/uKDgraEO98fBYIkNqdVG6kG6d/1HEiU4qMpWLOyTMGRVWesVXC/O30+j2q8
	 1sJtBUHh+4xBx22bnWJg426toPbt77TOn+vy4mjt0oC7PceXuxZ+QzJRWKFqdgqUC0RyG
	 eTfWUCpy1caQkZFA/V7x3UfWxSVx94QFp2UicRAH7CNHM1hVoPdsL+H9mgLnfMNsxDBbz
	 YclXqIiYnMQiWuLXpotc+NgU4IBdW+OKkn478Y6ouy9ut7JDRhDjJ3TlXJrWeQjaDwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595461;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nkmBcKDZ6u6VzmxcolEOeqUfyDaEO71Kf3iYp4vA9Zg=;
	b=PExW94+QKs1ueFLuKRBz8AyHUcASwkaiHrTr+QNFFsj9dBxBaWmTkRKdqOrapvaT9U0s
	 5BmVq7K34xScoz9si+RdVlejssRzEi7HLekYQAKp2hh/Svyc6TvgmfcfthpvDRIJp2h6f
	 DIWWuokLAzVKFAH7WiwVCcLxe8UiJtGH+KUahdu29BbHeVbqaY7lk5qwXWGDMdcp7rSLa
	 X6B5s1kAQ+LEKvN0VRI3wFmx8/4oBGM5tVzrgEYB57r/pochHqKZZFKQoMjt5fvYofYX8
	 NodAr9Jy2SpuGYuBA0zhW/plH21l9VAt4MwLvFTEfYTPTUDQR2R7lDKEYgXEobEcvwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=C9YFOOyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.24
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011024.outbound.protection.outlook.com [40.107.130.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DD0606A335
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 01:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DD0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=C9YFOOyr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ELk5i7Q75yozZ0hCziVWZjncrmJkijfSq35+evkNSt4DUruoxkwpNqbIWXSuqk2Zjpu54pHRUYsZki0+MWbJ2x2LhSKeEYrq1gMzH1tr9q60x9bNCtZrgazV69CMb6rJYExkUz/vPc7VlH/N5Gi3o1bRArzOmDoZcje+4K84toISEaFugRrVuivVWJyK0O40rqHraYfjp2yDsdkHKwlAfdCN3bGxLynT76qKWYGoaZZCn9piF37NhAax2TkXCxJQG1UW4gLkINWhPX19vXrCO8TbevpUJCi/D0AQwgS7EXxq2+/qf8cpiCpTtXRconmMTKOYWPFuKjidElCYFDDtPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nkmBcKDZ6u6VzmxcolEOeqUfyDaEO71Kf3iYp4vA9Zg=;
 b=MLHsBKdmBJaakod76COh6KpsJ/cUZBkk1qimW3URRNw99WfuUkFCUU5Y6lJ4aa3j83gsbvuTxHtTOX3oooLl994rAjanAgCvLrb8AdcMAI5Ns3L9wHF+vDhD2flcbzfw1FSFUN3RNAdg6rXXy58XUrTdcEziR2pAEJ5cHbl5BZIiMYL2LexlORseNJEZ/kg5v/uRs8jQfVuZR2SCxWt5NfysyxXFR/sqikKnwKUnUSBsYhrw4moDhadxjwKzw4C24vCVJueGZMQvUmTs2k19m/Ekf0KPfwFpcCQVoPFAY0AU25a/igjvtsKeOERAfihkZ1G4XcKk1JiJj76EmxpU9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nkmBcKDZ6u6VzmxcolEOeqUfyDaEO71Kf3iYp4vA9Zg=;
 b=C9YFOOyra2v4kHEYirFzOis6neJ1UwPnwqU1qbYq9UGS52xlF6RIWEWJAiNusrQc34FdC0EkmHMRD1+wzuRYggBtQZ9tSRBoLWY15uB71al968iZDaNXwpOzvqGbP5TYHMe/664pcGBK4uFgnduTdh0BAW3YGwpuU3PuU2ENLhflk9kucStWd+PM76hx6we9soAtCOM/jGAdRBUj22D0yIGUscpN1S6San78VRDmc+4KJF8zJABfWP+ubezOSk3MEMV4JYRphR7IT2yEuEQABDi0L9oiaNo5ZUzNgvPOCrbZyJBS35xPrcKiwM5H2UTG7mf9JTAJz8o5fxyGNYSZkw==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by MI7PR04MB221340.eurprd04.prod.outlook.com with
 HTTP via P2P; Wed, 30 Dec 2026 01:50:55 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%7]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 01:50:54 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: Manivannan Sadhasivam <mani@kernel.org>
CC: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>, Bjorn Helgaas
	<bhelgaas@google.com>, Bartosz Golaszewski
	<bartosz.golaszewski@oss.qualcomm.com>, Krishna Chaitanya Chundru
	<krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>,
	"rathodpriyank@google.com" <rathodpriyank@google.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, Frank Li <frank.li@nxp.com>,
	Hongxing Zhu <hongxing.zhu@nxp.com>
Subject: RE: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Thread-Topic: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Thread-Index: AQHdl0G4sQxzO5Gpoka86BLufFtKG7dzmYMAgAAFO+CAAFBqAIAA4hUA
Date: Wed, 30 Dec 2026 01:50:54 +0000
Message-ID:
 <AMBPR04MB4847520E8CBD69E30E0CADE87B9220A@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>
 <azNX38WDKqvqPeey@debian>
 <AMBPR04MB484752158FFF80FAB7D4F0E1EF9221A@AMBPR04MB484752.eurprd04.prod.outlook.com>
 <azOk4KE1M1Gxskwm@debian>
In-Reply-To: <azOk4KE1M1Gxskwm@debian>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|MI7PR04MB221340:EE_
x-ms-publictraffictype: Email
client-request-id: 55c5f583-8ee6-4729-8b12-d2489a708458
request-id: 4ceadc66-1f52-4b11-f6c7-08df66175783
x-ms-office365-filtering-correlation-id: 4ceadc66-1f52-4b11-f6c7-08df66175783
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|261223233116899003|19092799006|18002099003|22082099003|38070700021|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 3hQ2XBYjckYR0Ki9HmlCtdX5w5Ye44L5KpELJ6jgccEg+hpbughVx+f/BYzkzUYfPckxI60+daiftas6f/PhmH7gHVql1KFptDquRoTi6aQoegxpATYAYyDoM1DfmAeymgBRqg5eI5w9L0ppLlSJ79zwoVAgcZJeJw1zLDp7/ieSIvNSj7vAsHkm5lDIUmBueNsI+eoa1gunsCfPhcRJC+l83GzY+2QbF8CWj9Cmbt3jvnrFBLMXtweG28aQdHlNYWhSglnpxtw2cVNO2JNPBOoQbheNM0GPW0C8thYMcIV44stxx56SDTmrirs78gSIeP1gJXimPvNYafrkQ6HQiyuN1fEj+/qvG2G6yJHDj3WWkBRxZ4zZ1iNpMZpDr1hRPsJJNzE6frzySILmX+eEHFEGlGGSUO2iYcw3a8xoe2vjO/upq0KCip8eJg1iewKLc83XSxUP/JWtmqXVoQOkJzQHoz6oXLaGdwSME18wsnCbyLMceNL6Tir7j3twLKqQ+5FbHLMt0BlhcCJG+i2YI4/FPVkKtlgEMfRKxhGYyu3sAcJqM4cRQnX7OZo0xrFO2cG3XTdtGylBVqKK/d0U6n12VNecRr/oBabKHHZjcr/iQlfT4aaMIHsqt7RuO2Rw9Ig6O39f5+YfBAs4Q3GwPX8lexTCZP9MPMghZYf2WMqxZj4Dq5rLPwhzqggGT+QbMrvlv6rIvL2QjjcWNmy7Yvif/sf5aoMB4vrWw4VQfeA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261223233116899003)(19092799006)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NFpmMUtkUWNCeTdQVlZkYjdCSjhWQnBHNWpxbkd1cThkZGpIQzdlbEpQcWRo?=
 =?utf-8?B?S01mend3dEh5YmlYekZIcXFUdDErdHgyOVdnalNudG02WC9LckxCUmFyR1Yr?=
 =?utf-8?B?NTF3RWltQWZOTzQzZVhCS091eHRLZjBweURaeGFEVmt0NGhMd2tHb1R3L2dM?=
 =?utf-8?B?ZGd2M1gyUWRmblgwZFhmVW1hV1FvK0RFQnJMU2J0ZnBLek0xOEZHeDQ0V3dH?=
 =?utf-8?B?ekY2RGlvYzRKU1M2ZjRHUjF0ZWdMSHdPdC9mdDJaeVZmT3ZmZnBMNGNHT2J3?=
 =?utf-8?B?VGphY3VoTmZ3R1FibTdNNUhGU1ozaSsrNm16MjRId2dyRVlTaVAyNzBVa2lx?=
 =?utf-8?B?UDdvYWpncmRTUVB3M1IzcjRwMytWa2RFUStON1ZUYi9BemI0QmJvdmxJdFpR?=
 =?utf-8?B?ZmhNanlUTm9YTmZuNmVaVXVqc1lDQTVyTzRKOUlJcERZa1prQitCZDEzUnFL?=
 =?utf-8?B?THB6VmtYWVBvTTZqVGljaDl3SElHNFJ4Z3B2UDlxODB2ZUxpOHVYZGM4R1Qv?=
 =?utf-8?B?VW0xelZxNXB1R0p0UTdjalVZTGJRYWJKTUh3NzF0Zmxia0FCTFg3YW9IbjMz?=
 =?utf-8?B?WGEyZUxoMWJIUGl2dTZ6NEtGS1N5MmRqaG5PWlEvSEQyN1lCZlN5NHJUZTV5?=
 =?utf-8?B?TVpXTkc2VHFaakFockUzb2NCVmhQeVdCVElraHB3Q2t6VnFkek92ekg5N1g1?=
 =?utf-8?B?TXlwRXRsYXhBNUtRdm1yeWZMUStkdk13Y0oxRnJMSFp0Yy9RR0ZhZEpNcUwz?=
 =?utf-8?B?N1FwTmpaa0EzbndOeHQwTXZpbVBDcno1VFRETGo0OFA4UnBib3VLeHV0OWVF?=
 =?utf-8?B?OFR1TlhJRkFMRUthZVgxS2pQRkNxa1lBREgxblhpQzdOMmFGYis0NEtETHdo?=
 =?utf-8?B?bkxyWkZWWm5XQzUwMUMxRitIYWtTVitxTTdLV3IxeEpIZ1h6WjE5bk13dm9o?=
 =?utf-8?B?dzNhYmNwUWNjK1BSUk8wTFhJbWRrUlpKUkFDMHBtbkxpWDMxb1dkRlluWmhQ?=
 =?utf-8?B?YXpHaTRpQjBOblo1T2VqYUM3ZmZudzBadHBXampjMDdnZFBsSFlYSVdKVlkw?=
 =?utf-8?B?ZEN1TzdaeEtQcUhBakR3U3VOckZWaENsMmNkRDNxanBBT1RqTTlTVFRmZ0xC?=
 =?utf-8?B?L0ppcVBIRkpSNFh0NUlyUDRZdWNpbmRRS04zZEpqRmhtUTdUNnB2d2RRc1Jl?=
 =?utf-8?B?aTlrV2syb2FlL3Zzclk3OGxXWjBFbUE0ZkZlU3hnK1pHdkh1OG4wVndmRk0z?=
 =?utf-8?B?UE9CZis1c2hjeENESEI1ajhleWVDTVlrSXd6WWJma3BvbzM1SWpTNGV0clFY?=
 =?utf-8?B?cFlTNE9EbzlCM1lMaXdXSlQxUmtwNk9mY1oycUlRSTdQMTFZemRTRTFyNVIw?=
 =?utf-8?B?a1pSQUlodU1pNHJ4cExqVlJ4YlZUWHZQZ3IyQXVyZTV2ZG5qU1FIb09IMGtL?=
 =?utf-8?B?SW5GWDRYSXpBUXlqc1NYSVM1STdkYTdMb0t4ei93RENGMGtPd2JpY3YySExI?=
 =?utf-8?B?WTBnS2xZbUpuQk4wY2E0dWRtbHV6MEo1Zm9BSXpXakNmSE4xSU1ocnFDZjVW?=
 =?utf-8?B?MnN0akZsbE1sSW5wd1J6N3I1TWNpdCtEWUp5RXJZaXErMHp1a3U3ZDNOS05o?=
 =?utf-8?B?bCtXT1R0N0FZNThVM1RxMXpmMk5QVm9uMnpuN1d3NFM2aXBwd0o0akxvMlRv?=
 =?utf-8?B?RzFmTVBsdzFxbVVJUTZxeG16NjdTM0QyWWdhVldtUzA3dFZERDRnV3huaTNw?=
 =?utf-8?B?czgvVjE2cnlHWTNoRkRDc3owSy9Lemt5TktuaXR0S1kxS0NQcE9SMjVTKzRx?=
 =?utf-8?B?ajhldGJUV0M1cFY4WldjSjFKa2doelYreG9YRWIwZEZGTjBOWFloOWlsZFZj?=
 =?utf-8?B?cXhMSzBIVWI5dkQ4MnBmN25KejVtVTJFaFkrbU05RnhLT2xGNTRNdEg4Q0to?=
 =?utf-8?B?eGNPMkNXQnB1VElOTHRieHlXUTRSTTUxMWhLNkJBN3N2U3EzZzNXWkV3U1Fo?=
 =?utf-8?B?eExTRGl2TERycndUUFE4ZkI0VHZtSkFmSURaNXowSUJsb2o5bnIyY3hVUmcw?=
 =?utf-8?B?bERIVVB3WFZYUysxTllldjJUMmJVNFdyL3lyeXErQ2pJbzRrdlR1Q2plVHJy?=
 =?utf-8?B?WnNIemNiV0wzL05BUGVHOC9MOXk0QS8xUTV2K0ZHSEVxejd4dnlzb3pLbys3?=
 =?utf-8?B?MU9PenhhaEpKQzMrQXUzcTNBbkloMkU4UTBDWGpkZ0tyVHlBNjZlWitUZDVK?=
 =?utf-8?B?Y2NzVTJmbDU2K1dJRFVSTUJJQWo4dzUxOHI4QTRzVklMdjFFbnFBbWdoNU5t?=
 =?utf-8?Q?CkLeQii0D7FM+aqj5W?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB484752.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ceadc66-1f52-4b11-f6c7-08df66175783
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 01:50:54.7778
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 20W9NwQOJxGZyCSrSTX7JFRDWIpeevrgexKNeFRhebCu7+KxrLevY/HTPIJehEISFM5qRMI1Tw5bEL0+2XS5ZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB221340

PiBTdWJqZWN0OiBSZTogW1BBVENIIHYzXSBQQ0k6IFJlbGVhc2UgdGhlIFdBS0UjIEdQSU8gaWYg
d2FrZSBJUlEgc2V0dXAgZmFpbHMNCj4gDQo+IE9uIFR1ZSwgRGVjIDI5LCAyMDI2IGF0IDA3OjM3
OjQzQU0gKzAwMDAsIFNoZXJyeSBTdW4gd3JvdGU6DQo+IA0KPiBbLi4uXQ0KPiANCj4gPiBIaSBN
YW5pLA0KPiA+DQo+ID4gVGhhbmtzLCBzbyB3aWxsIHlvdSBwaWNrIHRoZSBWMiBvZiB0aGUgcGF0
Y2ggLS0gd2hpY2ggZXhjbHVkZXMgdGhpcw0KPiA+IHNwZWNpZmljIGNoYW5nZSAoYnV0IGlzIG90
aGVyd2lzZSBpZGVudGljYWwgdG8gVjMpPyBPciB3b3VsZCB5b3UNCj4gPiBwcmVmZXIgdGhhdCBJ
IHN1Ym1pdCBhIFY0IHdpdGggdGhpcyBjaGFuZ2UgcmVtb3ZlZCAoc2FtZSB3aXRoIFYyKT8NCj4g
Pg0KPiANCj4gQmpvcm4gbWVyZ2VzIGFsbCBjb3JlIFBDSSBjaGFuZ2VzLiBTaW5jZSB3ZSBhcmUg
aW4gbWVyZ2Ugd2luZG93IGFuZCB0aGVyZSBpcw0KPiB0aW1lLCBJJ2QgcHJlZmVyIGlmIHlvdSBj
YW4gc2VuZCB2NCB3aXRoIHRoaXMgY2hhbmdlIHJlbW92ZWQgYW5kIGFkZGluZyBhbGwNCj4gcmV2
aWV3IHRhZ3MuDQoNClN1cmUsIHdpbGwgcmV2ZXJ0IHRoaXMgY2hhbmdlIGFuZCBzZW5kIFY0Lg0K
DQpCZXN0IFJlZ2FyZHMNClNoZXJyeQ0K
