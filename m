Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498780;
	b=wY+WbsqhAjgij8BghtuyZ3wPFLndTFpoOZGSKk+j8AndW5njPIWZ645xuaYgVMhkFTeh
	 15ycPZ9pr3YDYh4PwqJZ+Q2FVZbCYjkE9QjWcz1EgOkQa1Jgl/n98+c/qq/ZflzB4l7qf
	 0HaYZKVz/AkqKfoIpHfruk+1VgYBYwmyR7yBfIqBxtVOPHKCcUO3AMKhgvOlnNDn1CLTz
	 BS4nsxsnLBgpbCSZHEArJ9D4eyXgCI5AK0/aP3KiTgsdHWqeEy8+e0GdhWZndfktL004W
	 QmI/+fUfyFGoQyEoehiwDpNYvoirGSi/mXWo4kBSGLYZFLAp/J7KkwXBgujR6s1Kc0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498780;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-sharedmailbox-routingagent-processed:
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
	bh=ICaDSBJ0gNuuXg58tLNHRT/+tYGA+m3CwfTb5R4dLRs=;
	b=SzY+BYhNEJRBq/bxi55PYgEJ1GeKNRXpcY13Xwd5K1iljc+OP2NZwXhmPYgod9o/yisu
	 UIecL9H01Zht3xm49KSTK0dhV14KR78WkRgDvgR4tZa+2w+3nlDyLG7pmbMhPVA61Fxea
	 YZzSngnz3XX4IfU1W/zJks7l1WvUP8Ry9vu1jRQSHEGkiGKKOJ7wlp8qarhsG4DfOMCgi
	 vCeruXhE9VR4kq1Dex4Qmg6dnytD8SZNIVVApfcuYZXFeESeauzNhJXyLlFakRnsG83XY
	 K9v28TxKW9ALjeZdSqXLCP9tKW9vXX/Z/q1dq8LsOXen1ZNAL7VEq4nq96aPslmpwLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NmsHWmui;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.44
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013044.outbound.protection.outlook.com [40.107.159.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FDA606A32D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 09:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NmsHWmui
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rbh15SLhSySIxZpmPrtt2u0TEVFWoComLnXuzMzGwnYK00xND9HwCdVx3rhjy8KWAEMelP8O0898AXMZCB1P1OnpILGeptbCF/i0UP5ZTRQmOcY2ZABN6CH546eJekrS67dyPe2NWAlmvA9YbO3wSDX3FIz8tOG6eZ4srLv8LTky1noXyZLAUd0aiEXlPdVOfAwUKFONJVbGXEGu3uBdkd30DMdCI5cQVVCQ4yatQ0iZiPvQeb0jNCu7l57WrtBy/GdL/cHG2secfNLIOg/+Wb+p5bt4jAL1gVjYjBm1UsToTc70VvrdRPp3UYWu69DGWiTqaMrMDBT4nxP6S3MZfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ICaDSBJ0gNuuXg58tLNHRT/+tYGA+m3CwfTb5R4dLRs=;
 b=LW5NnObb/7yJDTH+FsU77F/2RHsaTSU86lgQxN+A9ivCjxz9Cp3zmU8iddfl6sJuJ8F/LWvON0Bzpx1kJUi84slDbpIUIgFmrWxbIml/tYeQ9vp7k/ycVIa3gds+qHKfyq19ZZSzFa4cDT3NpIGWY3OGd8ve8OXqj/FnVSWdIOdBrPciLdylDlnErqKD6N/2fhLDKBtffDXCLckiSAV1aD4HQ75M03E/Vd6bgW33/V+E+Jyo/uIIdAvWf7E34jTCuJJ2yXIebM7pbOS8DNS/GCONGuO7B2cxSW7iXinDB+5BwX7HdRvF1eYpVXrsk7d2DWjytRcn1lC5Hwvmti4jEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ICaDSBJ0gNuuXg58tLNHRT/+tYGA+m3CwfTb5R4dLRs=;
 b=NmsHWmuierSmet7wQ1VC2Njf+c8XhpEbc1ECD1tr/fL76wnz4fZCtHOiJB6zQLeMEHYJVK00AmGbeLQycSYI4FzjW8NiVEdDzvXyYnoTBAH5x4CUDlswdZaJIdH3JnK8GY/JGFISWM6Qzixrs71cABy3sg4Fu5axfcQhmCLIPyJTAPszegiXvvs2ze79z0iSE6RExxHMKgaOvrzz2nrWZpQ3Ca2ZrIGKsnbSwvg52czNdck26VEAOX8H0TMahlesC8ndsbnbnGRxAeqK9e34e67jMxjDEdX/HX/l5TR4nOXX0qjwWZ8DtyhpdSmcvNY898Z2Xg4eW6yZMxPlEvLj2g==
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 (2603:10a6:150:30c::14) by AM7PR04MB7079.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 09:12:52 +0000
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe]) by GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe%5]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 09:12:52 +0000
From: "Hongxing Zhu (OSS)" <hongxing.zhu@oss.nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Hongxing Zhu (OSS)" <hongxing.zhu@oss.nxp.com>
CC: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>
Subject: RE: [PATCH v1] PCI: imx6: Enable clocks before COLD reset on i.MX95
Thread-Topic: [PATCH v1] PCI: imx6: Enable clocks before COLD reset on i.MX95
Thread-Index: AQHdjTi6xZBCX5/zpESCigONSJtinbdfWfoAgAFnrMA=
Date: Thu, 17 Dec 2026 09:12:52 +0000
Message-ID:
 <GV2PR04MB120199DE59644BDFCD66364E08C5D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
References: <20261216084252.888661-1-hongxing.zhu@oss.nxp.com>
 <sashiko-outbox-272564@kernel.org>
In-Reply-To: <sashiko-outbox-272564@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: GV2PR04MB12019:EE_|AM7PR04MB7079:EE_
x-ms-publictraffictype: Email
client-request-id: 88ffe633-380c-468a-9ec5-c4532fc197f7
request-id: f0021bd1-186e-4649-012d-08df5c1dee03
x-ms-office365-filtering-correlation-id: f0021bd1-186e-4649-012d-08df5c1dee03
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|19092799006|38070700021|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 m6OxlpFMLw5pwJcvDKUX3bMI56fZh1mc6hDVU1Rpsn2MDf2nDmiyPqZoe2k39Uzd6T8tDwlxxcedaVYCBEf/59CNpJsbyhZCnfJ2qADl8b4hW8GUseVM8Hl/vZomDHsjP5QSqqQie69Y3lwYc2jtjEdO94bmLb/x3zaEe60xCnQYnSY7zhAErk9+9eSRIrrHSVfxn4P5MBtNmNAx1B/9VdB/QSjgjiQmdwBIoGsyZZNyCC60eEb2Q51L1tN0SkPj9sPSldW71OlKAei8B0hAEG8SKHE1frAC6PdNmMyuRd4q8HH5jqDN+jIoRnpHChki5tx00IXc2sy1Dlh66U5sRQ3CP5+6gVd9P3/ZeZ8rrsFPJvx9xmZ4CM1BgRB1ygcLzBJiQmUCtM6eM5a77pcwFQYttm7I8yVaqVTQR76qKUXjSRYnTIFDoeKz+0i4YQCvCMXCOR81qMkgCkPtAOwkDSbVLcN9uONRWqKNkSJlExwTN+0HSvsfeZ7mpkK+6X5I5pZI35T18dZgAA2F4cupDu8ftioQke1+MR/ExljgL7u+vxYrIqgxy8czq8pfh2A4eWsqQ42TufL7Faqyf/z1T/zAZh18yI4IZkESqUhBXa8iwuSa0qmYEB7KX2gpTOpqpwJNMLOgvy4mnrcPbuCiVHmJXde+qfXPhBiO9BEN57A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(38070700021)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M2ZmTmt3S0xFNzNtUWliaFpvTDZnSFdtSHFiMGM5T3Nla1hRcFlRQ3ZKU2tn?=
 =?utf-8?B?bFBjWk1BRFRVa1BFWVdQSGc3dFhpZnJYV3FZcUtjbGhKY3BKVzJYb0Zaa2tu?=
 =?utf-8?B?RkQzbEF4YUx0YnlPRWE2bk1kV1NaR3kvemtNOFRQY3N6bHpuWDYxb24yUWdT?=
 =?utf-8?B?QWdoWjdBc0hjMmF3ZmlFNitFUUVPUGhiRitVSXhLSTZmK1Q3WXZkQXZ2SHpK?=
 =?utf-8?B?cCtFYzVqSktQZVJMYzcvd3owZXRWUFVscXRxOHhvOTFNb1M5TmFXOHNISGJa?=
 =?utf-8?B?QUhySmZncU9YTVJLcURta0ZSaE81Tks3NzZPU0l1b0xTWmJOWnV5VmhxQ05X?=
 =?utf-8?B?MWJHeVFMcXBWZmF3REg0WndNMmtrSkdSK2YyRzU2WkE0RzhDQ0FjZk8vNnhK?=
 =?utf-8?B?b3dJUGJDU1VVNzVRU2wyaURZOXVZYi9YcisrMGhoOUFrMGdZWDd6NTlSQ1o0?=
 =?utf-8?B?dE03T2VVK2w5NDIxRy9DcW5nZGsrelZxVXNvdWhJWTJNY2N1ekdSZUE5cm9P?=
 =?utf-8?B?TElsTW5GRWxETHJCTHFmVDArMkpXZ2pDQ1B6dlFCSVRVQ1c5V1c1eEQzQmhJ?=
 =?utf-8?B?T29PVXdtU3RLUjRWNkhFWDloVXVCSjcwZEVTRklDUTZjOUtiaTBZMUhmbkI2?=
 =?utf-8?B?WnpiUHlIVCtCZWMrbkR6aXZwcy9WYm1rQlN2Q2NNby9icGROcVF2U2RBdE04?=
 =?utf-8?B?UXgzRmhhcEJrMUNSbWg5a1dtQWJnQ3BGNS81a2pQMXljeEQzRTRvZklycHBB?=
 =?utf-8?B?UFVLMHhaRlI3SkFxU3R6NFpyblU1RU9McHBJeCtPd0RxVlpqUDE2Z1RYYm80?=
 =?utf-8?B?UkNwa3NZNHNkZzBmOUNnOVg3ZnFFSTYrOHNVODhqK053NEE5bTZhcFBjaTBt?=
 =?utf-8?B?QkRHNlBRSTd2ejk3R1JKT1YxYnB4R1pSR2VHNmZvYUdLbWhFU2lMcjQxN2pp?=
 =?utf-8?B?MUlheG5RaERYU3VkcHdoUjhidVVQbThVNGtMdXlvb1JSVm1NNE5vS3hHRlJL?=
 =?utf-8?B?dGJJN1hJQk5qQmp6alE5Ymt2ejZRNVBzN29XVis5eHJQdkhoenZNTXdONnBz?=
 =?utf-8?B?enhGdGV6Y21sMWRnMGcxVEpRVzJIb3hCL1FPaGV0SmNqTnI4ZEtVMmZKMERO?=
 =?utf-8?B?bGVsNU1QNHdrZnNheFdPcGozeHhINkk2UEZHWmVzUnoyUGQzL2VnOTRmbXoz?=
 =?utf-8?B?Q1pXUitDeW1teGM5RDZCUS9hUEt1Y0g1RldoV0k5V2FoNHRiWm5DbW8vL3hq?=
 =?utf-8?B?bUpya244OWd2UWFOMEJscVNMVlI3bFdWWUR5d1BtLyt4a2Njb1NRNXZXdXBM?=
 =?utf-8?B?QzhZNGhPMGtjbEtZdGxJSitybFBTQTArL3JOeFBVVDZFbnJjN1hQTXZGOFlw?=
 =?utf-8?B?SzBDQ2F0UGF6Ym5BOGJ1S2dqUHVjNmREaWFhaU1IcG9sL1Jua3gxUFZvWnFw?=
 =?utf-8?B?UHE3MUFUQWh1NVM5UHE4THVBS2l6NmN2MHBpWTZTYU16QWRWMm9NOGZ2QTV0?=
 =?utf-8?B?bjlDbEtEcDNpUUtNMnFKWmdtSWtwQ2RFTUlOTk1la1JtTXFGalB0Rk5xR1F5?=
 =?utf-8?B?cXpORlY2bjVaMXprZlBuTmRBQm44dXFQZGQ4ZTM1VjJmcENpOFZxbVp5RFli?=
 =?utf-8?B?QzczWDA5ZWVrZVpPWERkbGRQZkoxb2NBTWpEVS96cDZpQXlXblFkTnRRMm40?=
 =?utf-8?B?cWo0TkIzWUZZdHNLOE9mU1ZmVjZTd1o5bTF3QWJCL0NpZGdjTFV0MGlGRWU0?=
 =?utf-8?B?cGdGYU9FSVRFdFNja0hNNTRpN3p6YzI2enl1VUo0VG44TnRBdUdTYVpIdGFy?=
 =?utf-8?B?OWNKaExYVHlxeWZjKzRydnd0d3NzNUl0ZlgvYjB0QVhaMmF2KzhRUkJSS0dp?=
 =?utf-8?B?OWJZSmF1K3Zkd1Ruc1I0cXp0b0Q1R09nYm16dm1FU3hQUCtiejNWeHgvQk5E?=
 =?utf-8?B?d2ppNU40bzlkaXo2YWdCWWNKa09rbUExWlI2NWRWRXdZM2YxbzRKMDJmQTB4?=
 =?utf-8?B?eGZqNFRHcVBMUElIOFhJRmtrVW9Bamtoa1F6VURlT2t5UWZHWmh6T2NIdit2?=
 =?utf-8?B?VHdqRHBpeVl1OWdCQlFuSkRKODdldXhNWkpPTWxUNmtub2tLNlBBVFdGeXN3?=
 =?utf-8?B?QXYwbFJRZGJYVlhyQS83aUJ4T1lxeW1BQU5leUU5aWEyTWk5UUlrUUZuQ0I0?=
 =?utf-8?B?Vi9xTVpwVWhkZzJkRTRsOWZsRTI1b1VodnN1dVkxd0xYdFRGRmk1S3dwL0F1?=
 =?utf-8?B?c2R1djZzK1dtb0Fwc1lVcFpraWJlREpwMFFQSnZ5MVd5SHhaNWR2L3ladHdX?=
 =?utf-8?B?YTN1OHc0TWdBeTdkZ2N4RjFma294ek9WeE5pTGRZS2RhcWs5eGlUUT09?=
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
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12019.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0021bd1-186e-4649-012d-08df5c1dee03
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 09:12:52.6296
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lzMdBnQVHwgwMr0Et2fGW64RuYgxnUOH/YnAYynNufzfhihbky/0E52gUK3pLO3TIm0Hz2KLKZ8CmOe9yupFrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7079

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBXZWRuZXNkYXksIERlY2VtYmVy
IDE2LCAyMDI2IDQ6NDggUE0NCj4gVG86IEhvbmd4aW5nIFpodSAoT1NTKSA8aG9uZ3hpbmcuemh1
QG9zcy5ueHAuY29tPg0KPiBDYzogbGludXgtcGNpQHZnZXIua2VybmVsLm9yZzsgaW14QGxpc3Rz
LmxpbnV4LmRldjsgRnJhbmsuTGlAa2VybmVsLm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYx
XSBQQ0k6IGlteDY6IEVuYWJsZSBjbG9ja3MgYmVmb3JlIENPTEQgcmVzZXQgb24gaS5NWDk1DQo+
IA0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBm
b3VuZCAyIHBvdGVudGlhbCBpc3N1ZXMNCj4gdG8gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gUENJ
OiBpbXg2OiBlYXJseSBpbXhfcGNpZV9jbGtfZW5hYmxlKCkgYXNzZXJ0cyByZWZfY2xrX2VuDQo+
ICAgYmVmb3JlIENPTEQgcmVzZXQNCj4gLSBbTG93XSBQQ0k6IGlteDY6IG1pc3NpbmcgRml4ZXMg
dHJhaWxlciBmb3IgaS5NWDk1IGVhcmx5IGNsb2NrDQo+ICAgZW5hYmxlbWVudCBidWcgZml4DQo+
IC0tDQo+IA0KPiBjb21taXQgZmY1ODM3NjMzM2Y2NjRhYTkzZmI3ZTdjNWUyNmNjN2M3ZjEwMmI4
Mw0KPiBBdXRob3I6IFJpY2hhcmQgWmh1IDxob25neGluZy56aHVAbnhwLmNvbT4NCj4gDQo+ID4g
UENJOiBpbXg2OiBFbmFibGUgY2xvY2tzIGJlZm9yZSBDT0xEIHJlc2V0IG9uIGkuTVg5NQ0KPiA+
DQo+ID4gVGhlIGkuTVg5NSBQQ0llIGNvbnRyb2xsZXIgbXVzdCBoYXZlIGl0cyByZWZlcmVuY2Ug
Y2xvY2tzIHJ1bm5pbmcNCj4gPiBiZWZvcmUgdGhlIENPTEQgcmVzZXQgaXMgYXNzZXJ0ZWQgYW5k
IGJlZm9yZSB0aGUgUkVGX1VTRV9QQUQgYml0IGlzDQo+ID4gY29uZmlndXJlZCAoc2VlIHRoZSDi
gJxQQ0llIGluaXRpYWxpemF0aW9uIHNlcXVlbmNl4oCdIGNoYXB0ZXIgb2YgdGhlDQo+ID4gaS5N
WDk1IFJlZmVyZW5jZSBNYW51YWwpLg0KPiA+DQo+ID4gTW92ZSBjbG9jayBlbmFibGVtZW50IGVh
cmxpZXIgaW4gdGhlIGluaXRpYWxpemF0aW9uIGZsb3cgZm9yIGkuTVg5NSB0bw0KPiA+IGNvbXBs
eSB3aXRoIHRoaXMgaGFyZHdhcmUgcmVxdWlyZW1lbnQuIE90aGVyIGkuTVggdmFyaWFudHMgY29u
dGludWUgdG8NCj4gPiBlbmFibGUgY2xvY2tzIGFmdGVyIHJlc2V0IGNvbmZpZ3VyYXRpb24gYXMg
YmVmb3JlLg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogUmljaGFyZCBaaHUgPGhvbmd4aW5nLnpo
dUBueHAuY29tPg0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IFRoaXMgZml4ZXMgYW4gaS5NWDk1
IGluaXRpYWxpemF0aW9uIG9yZGVyaW5nIGJ1ZyBpbnRyb2R1Y2VkIGJ5IGNvbW1pdA0KPiA0N2Y1
NGE5MDJkY2QgKCJQQ0k6IGlteDY6IFRvZ2dsZSB0aGUgY29yZSByZXNldCBmb3IgaS5NWDk1IFBD
SWUiKSBhbmQgcmUtDQo+IGV4cG9zZWQgYnkgY29tbWl0IGM5ZGM3ZDczMDMxOSAoIlBDSTogaW14
NjogTW92ZSBjbG9jayBlbmFibGUgYWZ0ZXIgY29yZQ0KPiByZXNldCBhc3NlcnRpb24iKS4gIFNo
b3VsZCB0aGlzIGluY2x1ZGU6DQo+IA0KPiAgIEZpeGVzOiA0N2Y1NGE5MDJkY2QgKCJQQ0k6IGlt
eDY6IFRvZ2dsZSB0aGUgY29yZSByZXNldCBmb3IgaS5NWDk1IFBDSWUiKQ0KT2theS4NCj4gDQo+
ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1pbXg2LmMNCj4g
PiBiL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1pbXg2LmMNCj4gPiBpbmRleCAzMWQz
ODZhZDkxOWE2Li43MzdkZmU0ZWI0NWQ0IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvcGNpL2Nv
bnRyb2xsZXIvZHdjL3BjaS1pbXg2LmMNCj4gPiArKysgYi9kcml2ZXJzL3BjaS9jb250cm9sbGVy
L2R3Yy9wY2ktaW14Ni5jDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC0xNDY0LDYgKzE0NjUs
MTQgQEAgc3RhdGljIGludCBpbXhfcGNpZV9ob3N0X2luaXQoc3RydWN0IGR3X3BjaWVfcnANCj4g
KnBwKQ0KPiA+ICAJCXBwLT5icmlkZ2UtPmRpc2FibGVfZGV2aWNlID0gaW14X3BjaWVfZGlzYWJs
ZV9kZXZpY2U7DQo+ID4gIAl9DQo+ID4NCj4gPiArCWlmIChpbXhfY2hlY2tfZmxhZyhpbXhfcGNp
ZSwgSU1YX1BDSUVfRkxBR19FTl9DTEtfRUFSTFkpKSB7DQo+ID4gKwkJcmV0ID0gaW14X3BjaWVf
Y2xrX2VuYWJsZShpbXhfcGNpZSk7DQo+ID4gKwkJaWYgKHJldCkgew0KPiA+ICsJCQlkZXZfZXJy
KGRldiwgInVuYWJsZSB0byBlbmFibGUgcGNpZSBjbG9ja3M6ICVkXG4iLA0KPiByZXQpOw0KPiA+
ICsJCQlnb3RvIGVycl9wd3JjdHJsX3Bvd2VyX29mZjsNCj4gPiArCQl9DQo+ID4gKwl9DQo+ID4g
Kw0KPiA+ICAJaWYgKGlteF9wY2llLT5kcnZkYXRhLT5zZWxlY3RfcmVmX2Nsa19zcmMpDQo+ID4g
IAkJaW14X3BjaWUtPmRydmRhdGEtPnNlbGVjdF9yZWZfY2xrX3NyYyhpbXhfcGNpZSk7DQo+ID4N
Cj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBEb2VzIG1vdmluZyB0aGUgZnVsbCBpbXhfcGNp
ZV9jbGtfZW5hYmxlKCkgY2FsbCBoZXJlIGFzc2VydA0KPiBJTVg5NV9QQ0lFX1JFRl9DTEtFTiB0
b28gZWFybHkgb24gaS5NWDk1Pw0KPiANCj4gV2hlbiBlbmFibGVfZXh0X3JlZmNsayBpcyBmYWxz
ZSwgaW14X3BjaWVfY2xrX2VuYWJsZSgpIGNhbGxzDQo+IGlteDk1X3BjaWVfZW5hYmxlX3JlZl9j
bGsoKSBhbmQgc2V0cyBJTVg5NV9QQ0lFX1JFRl9DTEtFTi4gIFRoYXQgbm93DQo+IGhhcHBlbnMg
YmVmb3JlIHNlbGVjdF9yZWZfY2xrX3NyYygpIHNldHMgSU1YOTVfUENJRV9SRUZfVVNFX1BBRCBh
bmQNCj4gYmVmb3JlIGlteF9wY2llX2Fzc2VydF9jb3JlX3Jlc2V0KCkgdG9nZ2xlcyBJTVg5NV9Q
Q0lFX0NPTERfUlNUOg0KPiANCj4gZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpLWlteDYu
YzppbXg5NV9wY2llX2NvcmVfcmVzZXQoKSB7DQo+IAkuLi4NCj4gCQkgKiAgICAgICAgICAgICAg
ICBfX19fX19fX19fX19fXw0KPiAJCSAqIHBoeV9yZXNldCBfX19fLyAgICAgICAgICAgICAgXF9f
X19fX19fX19fX19fX18NCj4gCQkgKiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
X19fX19fX19fX19fDQo+IAkJICogcmVmX2Nsa19lbl9fX19fX19fX19fX19fX19fX19fX19fLw0K
PiAJCSAqIFRvZ2dsZSBDT0xEIHJlc2V0IGFsaWduZWQgd2l0aCB0aGlzIHNlcXVlbmNlIGZvciBp
Lk1YOTUNCj4gUENJZS4NCj4gCQkgKi8NCj4gCQlyZWdtYXBfc2V0X2JpdHMoaW14X3BjaWUtPmlv
bXV4Y19ncHIsDQo+IElNWDk1X1BDSUVfUlNUX0NUUkwsDQo+IAkJCQlJTVg5NV9QQ0lFX0NPTERf
UlNUKTsNCj4gCS4uLg0KPiB9DQo+IA0KPiBIb2xkaW5nIHJlZl9jbGtfZW4gaGlnaCBhY3Jvc3Mg
dGhlIENPTEQgcmVzZXQgcHVsc2UgdmlvbGF0ZXMgdGhpcyBQSFkgcG93ZXItDQo+IHVwIHNlcXVl
bmNlIGFuZCByaXNrcyBQSFkgaW5pdGlhbGl6YXRpb24gb3IgUExMIGxvY2sgaW5zdGFiaWxpdHku
DQo+IERlY291cGxpbmcgY2xrX2J1bGtfcHJlcGFyZV9lbmFibGUoKSBmcm9tIGVuYWJsZV9yZWZf
Y2xrKCkgd291bGQgc3RhcnQgdGhlDQo+IGNsb2NrcyBlYXJseSB3aGlsZSBrZWVwaW5nIHJlZl9j
bGtfZW4gbG93IHVudGlsIGFmdGVyIENPTEQgcmVzZXQuDQpZZXMsIHlvdSdyZSByaWdodC4gSG9s
ZGluZyByZWZfY2xrX2VuIGhpZ2ggYWNyb3NzIHRoZSBDT0xEIHJlc2V0IGRvZXMgZGV2aWF0ZQ0K
ZnJvbSB0aGlzIHJlY29tbWVuZGVkIHNlcXVlbmNlLiBJbiBteSBsb2NhbCBzdHJlc3MgdGVzdHMs
IEkgZGlkbid0IG9iYXNlcnZlDQphbnkgaXNzdWVzIHdoZW4ga2VlcGluZyByZWZfY2xrX2VuIGhp
Z2ggYmVmb3JlIHRoZSBDT0xEIHJlc2V0Lg0KTGV0IG1lIHRyeSB0byBkZWNvdXBsZSBjbG9jayBl
bmFibGUgZm9yIGkuTVg5NSBQQ0llIG9ubHksIGFuZCBtaW5pbWl6ZSB0aGUNCmFkZGl0aW9uYWwg
Y29tcGxleGl0eSBpbiBlcnJvciBoYW5kbGluZyBhbmQgY2xvY2sgY29udHJvbCBhcyBtdWNoIGFz
IHBvc3NpYmxlLg0KDQpCZXN0IFJlZ2FyZHMNClJpY2hhcmQgWmh1DQo+IA0KPiAtLQ0KPiBTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTYw
ODQyNTIuODg4NjYxLQ0KPiAxLWhvbmd4aW5nLnpodUBvc3MubnhwLmNvbT9wYXJ0PTENCg==
