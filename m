Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798529868;
	b=vfiOc+LeYbIswZsvSaFSD73Mc71e0oigNApoSAjSqsOkG/z0bfYYORrCKy1fFAEYvFYb
	 TVRaLrTwt62YmcqckOIp3D6lFW2XBAszXmuMNrM37FeoqGlgw5Y5lp5Pqt5iUzMdsl36F
	 eioEKH3oyFI4oYgzoDrOansRpsaRYszs0QKHEL+ArUDkrSd2Ezdlk2vlODbq3oKBuXbG8
	 jnTb7Rh2Mgev+PXe8HIsTj4h2tYZ5JmDeu+lztksaXGiCqmV4iUjh4fJo8Suj7UwhFD3k
	 +Mb1OukPd6XFYETV/PWKm5phKmz5rixM/sIKSUdJ/mQ+4vq+E/V6GfDvbbDSxnjwBJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529868;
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
	bh=TMagiVEIEyeC9UVgORpf27PnJ60IoIh3QER5HAtjR7U=;
	b=uGFybvn5joTSvKji3iHhDmI84AxOSuIuLSFBljH3fqLrslveGJIme6SQ3LhRU+IAfDIE
	 GEus9UTTwQX/9DU/bGlwNC1OJYx7lgKbFlWJ2UrTdGe1vHhugztW4AtvzwdYiFvytGA04
	 ipDrKKck68K6lW2HKDmSc5Y4lBMml3y7V9592kFA4fohFBTkC+MCS+0Zzt0dfd8DcxIfE
	 3BUtnetB525NoILMUzot9Qhd8nLSQps5mOlqOczjNwvenxVuvW/vak0GUjboEOuZcabpx
	 2HOqmSjrjvHfAu1OPPtXSn0sPKx7paTPSP6wvvoCM0KmektATshL9ep66tvMYyfLvvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=kLCSv9Bs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010011.outbound.protection.outlook.com [52.101.84.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1167B606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 07:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1167B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=kLCSv9Bs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OcBBtgNVVfutkaKfjWeLRmwaTbClCE7jDqcMTcXUTLdvNI/IymjibykPfqfug0SvtOyZ1+xckkjspUd56EBmhFZpeKw9L9NiI93sJzlRparQ28At90ij1EVDILyVUBJdkUcCRYyheB+BSzKYIEFSTbZUM2LRn/vO3r66/pwMrUsWfsdDbi4ElG1Uc4itMC4rf4Rf0skBIIFgfYfvJE1onYpZFViKteBHIW1f57YJ/YvzvltDzy9adevkz5owahU1F5BSSWY7IKcTknuEPBhXxc0RZc1bNV1+FA4RlL1VaeSlX6KcXbZH0HnNG6o2LxzMpqkKQJgqAf4QfvoV/+STnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TMagiVEIEyeC9UVgORpf27PnJ60IoIh3QER5HAtjR7U=;
 b=vqsEeOSbVglRbPKJrXgHKhc418np2RODMY0THQlZGXzbtw9d4LQ9f88qmbK9e8aBj2wgjRsKxc9V2Hne+DywyBuUScxAKzApOGPMltIHxpg83EuEpxgcTqEyvTbLVKw4pU0RLPJGH1o4VFrDrmHKUogiesDK6GEb4yYYJHaMGCAA1+07P8mEWGaP26d7bCbyHdFkkg5y/De3OUxSNOHzRT8funQ6f0JAb//O/PaX8cHs5dbx/QwjUwucgN8BpgB4ISJLg37p0yoGmPi6ZjRADUdCg6lC0c9g9CBhk6hCCalUd48WMFtkpfmN2gHATv5G2v5IkwrMSll03DKNkrFzZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TMagiVEIEyeC9UVgORpf27PnJ60IoIh3QER5HAtjR7U=;
 b=kLCSv9BsIqrYUQTL+LXButS87xNPDGFKpyugKaRkmU3YexaUjIakCwN8mzuBNJqzA+wDwq5DUlQrQBDTOrykN8UzdKNfXv38NBnHSz0n2E8Sw+aMQDcqdBbr+x1DTUBhRVIVl+8fjtGVm3fTvpjzEnvN/2WyM0EjK41I5oKuSeZ1vJMw0Rwa7aqd93GlfVW88ySkRCdxtcD30bK4pPmV3VOXDhhkpRRhHN5ojLl/7jSJabx8jLysn0GLobSsYkPay6iXrtISFLHKMSNIJxmW/j5aPHFAoUUHI+z87ZhxXBZaaf9QaTD5WNR4ZpY5A4ruYQfYBxxvmL04KUeXHsf+5w==
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 (2603:10a6:20b:7da::11) by GVXPR04MB10994.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 29 Dec 2026 07:37:43 +0000
Received: from AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb]) by AMBPR04MB484752.eurprd04.prod.outlook.com
 ([fe80::47e:af5a:c2c:93bb%7]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 07:37:43 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: Manivannan Sadhasivam <mani@kernel.org>, "Sherry Sun (OSS)"
	<sherry.sun@oss.nxp.com>
CC: Bjorn Helgaas <bhelgaas@google.com>, Bartosz Golaszewski
	<bartosz.golaszewski@oss.qualcomm.com>, Krishna Chaitanya Chundru
	<krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>,
	"rathodpriyank@google.com" <rathodpriyank@google.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, Frank Li <frank.li@nxp.com>,
	Hongxing Zhu <hongxing.zhu@nxp.com>
Subject: RE: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Thread-Topic: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Thread-Index: AQHdl0G4sQxzO5Gpoka86BLufFtKG7dzmYMAgAAFO+A=
Date: Tue, 29 Dec 2026 07:37:43 +0000
Message-ID:
 <AMBPR04MB484752158FFF80FAB7D4F0E1EF9221A@AMBPR04MB484752.eurprd04.prod.outlook.com>
References: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>
 <azNX38WDKqvqPeey@debian>
In-Reply-To: <azNX38WDKqvqPeey@debian>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AMBPR04MB484752:EE_|GVXPR04MB10994:EE_
x-ms-publictraffictype: Email
client-request-id: 662ac877-7102-423c-8c99-0559c1309264
request-id: 624a0b56-e5c8-4d1b-831d-08df657e9fc8
x-ms-office365-filtering-correlation-id: 624a0b56-e5c8-4d1b-831d-08df657e9fc8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|261223233116899003|1800799024|366016|19092799006|11063799006|56012099006|4143699003|6133799003|4133799003|38070700021|18002099003|22082099003|261021133027099003|261021130227099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261026135527099003|261009221227099003|261009223027099003|261026140227099003|261022115727099003|261022075727099003|261026121527099003|261022105027099003|261026130827099003|261022113327099003|10067099003;
x-microsoft-antispam-message-info:
 muRc6K/kVo5f8/FwaMo4EI9TYCPeAVWkU1IFaH56AjKPTbFFlu26yNiF/9tX5WKzh0ucAAvtUcI9kqaGzS+Lgy/e8f35oaBEWAX6TzMtsPZHS/AUaiyBsWwdQHnQB4To9ypCTNRzCtON3ipM70Xh6BC7vc7WnJ/dYB7zB1Q04cn5hSaHi6Kz1AmfHQF1HPpaUPBGlMBn7T8oZAievAKFPNAfbZlOLHSrhEmSfmHE/VehF+iPux7NY9gablTNDdncCqFeD7OfCeaVdHluirFbBOB84qFmYUH69+8Vznpn92dRGARtCdS519RleUzR69XZVnTVkfHIC8Ssc/gID7oJUiVwquEMFCjUawPfncUe+7UIJ+nIjkeXs1F+M10Vt5Y8V/MSn6AOFEYNUZabEUAID/HcyeIyuOjT1VfiCoOLjn9Rqs7+64/ujcIW4+jWRlVUs/rBL6A4gTYFzVySoWZxvHNWvzamyk992KM3tpvtxvMwVEpNiEMYdH7rmU7xSwX4oX3RQC7F1iD/7pWzoBdjjikxSQrPMTjzqkXAjirEPQkjU8cJjunKgcCd7pV5YlpbtLGJAoMjBcE05OyNNJrLMQlcfAewIeXqD0yfoQCoCJKiN/f5GOqislCP/SW7X7Pp5K5qwJBqNL1/MQizSQ2nSGslAd5ta8dfc/aBoS8vRe12qHVEuqQD/iinDF0tEQBDtkjveWld61MG2qZHI7qQ1lha1N/rqhnHW0/bZyQEM48=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(261223233116899003)(1800799024)(366016)(19092799006)(11063799006)(56012099006)(4143699003)(6133799003)(4133799003)(38070700021)(18002099003)(22082099003)(261021133027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261026135527099003)(261009221227099003)(261009223027099003)(261026140227099003)(261022115727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026130827099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TVRVVGVmVWxGdzRySWhSMWFkVEo3Zmo3S3QvZFhKcUFzdjczNm03ZjJtSmI3?=
 =?utf-8?B?aTlob3BURzJzdzBVRGxpZkplNU5aSkx1ZFIyYWU5aDc1UHo2L1ROTGxRYThQ?=
 =?utf-8?B?YzdiU1lrKzlPUTlFbWtVZkhnbGtkVThKQnJPMjkyV3lqSDhQcWFRT2VHYzlY?=
 =?utf-8?B?elJEWEgxdXdBaTc2WTJNa0VsMW56dEhySTlmNzBUZkQ2RWNLNG1POTN2aDRj?=
 =?utf-8?B?UDRRZUZMcVhtZDdYdjIzcXpmMXhVSGNvZVl6YVZKSUhyRDhqVDFFS3JWQ1Fl?=
 =?utf-8?B?YzArUzA1bjM0NGJwUFFEdi94VEs4V3RXakloSHRreUJ6OXY1Zk92QUxia0sx?=
 =?utf-8?B?LzdTUFRxU3NoNktNZEhCblNQTnBuRklUNmZGWWtiRE9hZzJvcG54KzJJQVBv?=
 =?utf-8?B?Z3J6OXdXM25TZXUrYTVIYmdIYmpKa1pubVIxR1RrSlIzMU5GWHNKTk9UaFYz?=
 =?utf-8?B?Nm5kVkNFeWVJSFhQc3JwSEJTTG1qbmEvb1FlOEhhcTM1MktvVkZiOTY5Q3hB?=
 =?utf-8?B?czZ3ZEgvR2JlRjUzUTRHL1lnV3dOVHcrQytVZU83dWRjWVQ3RmEyS3V0Sk84?=
 =?utf-8?B?MysyQmg2RVhvbWx0QzdzaStHVys1RGMzbHp5T2gwNTNIampHaXk4c2w4Ny9y?=
 =?utf-8?B?RVZKUTFkVVFIR2lKWDhNaWdiVUFFTzJ1Y1V2dnp4QXJRVmlUdDh3RDhkVWJN?=
 =?utf-8?B?V0V0ejM5YllYSE4xS1BreFAyOEN0QlRUME9reVhHSnhvZE5VbERQWWg1cUNs?=
 =?utf-8?B?bG1tbWZkTGhab05LWjRQVUlXZlZ0bm5ZSWUwYnB5MjhGc21zZGNtN2Jhb3Qw?=
 =?utf-8?B?ZDJLdzdtbnNSeFVWOUIvVVVlY1lwMkdXWFk5T1NENE1IdS9ET3lSeWx0MklM?=
 =?utf-8?B?Ym05RlhzWkI1aE9KOUpYYmQ0d2dZbEpwUmZVdTdqbHNBSE5SNWdvNk1QNDF5?=
 =?utf-8?B?ZUlWdmhzKzU5Ym5vbXJMY2I0N2lWV0wrYzlqbzJsUHZ0b3hSYkZIQmNUUWRv?=
 =?utf-8?B?SFBYSkFRQkFmZVVZNGhlYWwySnBzU0lFS3VzWStPWHVSSjFNd3pMY2U1YytE?=
 =?utf-8?B?RTR4Q0NCTnVtZWVxd0NmRU9aZnBRMUtPR0JFbHVWblRucmQyUCsrdllsN1lu?=
 =?utf-8?B?S0tZdjZpb2JHTDliZlcvRkxyamROdklxVXJRTFgzU2JaREhseGptNmQybXVt?=
 =?utf-8?B?c0VZNkF0R1pTaUpqVG9jYTlDRVk0eE5MTjNTZ3ZFZ2s0MlNtV3JTT0dTdXNt?=
 =?utf-8?B?WWxKTy9pU0ZKTjdHOU8yeXorNUVBZ1VrMjUwb3N3NDFKZ21CemNHbVUrOFpp?=
 =?utf-8?B?VU1wUXZZYzk4UDJwYk9QZk1QVHhIVmppZkgrS3pUc2RveGkreFU0Z3A3RkFS?=
 =?utf-8?B?WXBzTCtMNEpQQWZUeDVzNnI4SHZHbXRpWXY1aW5WQThjdGZocmVMdWh3Zmxi?=
 =?utf-8?B?NFhUZ1YxQkZPVUJmeUZzbGU5N2tXZ2tHcVY0OXh1cXJLWlY1Q0h1aFNHZkUw?=
 =?utf-8?B?QnBrcEVCYlY1Z3BYSnV6UVdKalRoMkVBRkRoRnQwYjQrdEcvVGJpQ05ML1gx?=
 =?utf-8?B?UGw5a2M1aGx2SlRaM3lmbmNPTjAxenErd0N3OFJib2J4NER0RDJEczZwdnNr?=
 =?utf-8?B?V1F5K2g4bElOSDFVYTludjJTejZBZlEzNnBtaTBUVS9PN2MvdTFJWmUrYmY5?=
 =?utf-8?B?bkpQb25RSmN4SndsdjNORy9SejU3cmRibkxaZWRpTUdIbG1uWlBUUVpZcSs3?=
 =?utf-8?B?UWd6aHFKaDRLaENITGpKanpHR0NTRjhZVWluNFQzNU9hb1U2MGQ5eG40Vkxq?=
 =?utf-8?B?dVB3RGpzRDJ2SHB3ZDhNSVhTSmlMR2pzVnRJdnFqR1JTTDdRb1Q4ZWg5UWlC?=
 =?utf-8?B?TmdvQzJDdyt5WGthMzh3SjdMdlhiRzU0QS9ka0tUL2FxZ1dzdFdUUTRUMTJj?=
 =?utf-8?B?N09uUW1zT2YyWmU3eGpIRklCZjZ4eFNIYnJSelRDZHJoaUNjZUZOZy9iZEMy?=
 =?utf-8?B?UVhzZHpGMHRuaVBQWjRLeThpTFVVWm1BUDJEREhxd2VFTUZTVzNXY1ZZRFNz?=
 =?utf-8?B?VW8vQnhvOG9CcDY0cW10VTg4WVRNdnBOYmlXNU5mZXlVK0MvYm51bEhHSjJw?=
 =?utf-8?B?Qm5GaEF4dEx5VHkzclVtL3NIZFowQ2NhRFN3SnNhZm1SRVNFSWFxMmQ1ai9s?=
 =?utf-8?B?TE12ekVSc2RSRFZTcVFNMDlpS0dENFF0MEsrOHBIYytiRTdQaUpnZWVpNUNP?=
 =?utf-8?B?eHpOaStXVy9Gcy9LNkhERFFZNWNiRGNhODNKR3NLdmdPS0sxVHVTMDRicFht?=
 =?utf-8?Q?B3h0l6eD+8PUtvtPlT?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 624a0b56-e5c8-4d1b-831d-08df657e9fc8
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 07:37:43.0551
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: B60sO9rMzU1py5TyFX4y/EJI1A/AWfe4gWtw5cIxf2fbTrbeSeQyDdY0vD6pLCYEEohI0ViIU3eP1xlHNWnMiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10994

PiBTdWJqZWN0OiBSZTogW1BBVENIIHYzXSBQQ0k6IFJlbGVhc2UgdGhlIFdBS0UjIEdQSU8gaWYg
d2FrZSBJUlEgc2V0dXAgZmFpbHMNCj4gDQo+IE9uIFR1ZSwgRGVjIDI5LCAyMDI2IGF0IDExOjEw
OjEwQU0gKzA4MDAsIFNoZXJyeSBTdW4gKE9TUykgd3JvdGU6DQo+ID4gRnJvbTogU2hlcnJ5IFN1
biA8c2hlcnJ5LnN1bkBueHAuY29tPg0KPiA+DQo+ID4gcGNpX2NvbmZpZ3VyZV9vZl93YWtlX2dw
aW8oKSBzdG9yZXMgdGhlIEdQSU8gZGVzY3JpcHRvciBiZWZvcmUgc2V0dGluZw0KPiA+IHVwIHRo
ZSBkZWRpY2F0ZWQgd2FrZSBJUlEuIElmIElSUSBzZXR1cCBmYWlscywgdGhlIGRldmljZSByZXRh
aW5zIHRoZQ0KPiA+IEdQSU8gdW50aWwgcmVtb3ZhbCBhbmQgcGRldi0+d2FrZSByZW1haW5zIHNl
dCBldmVuIHRob3VnaCBubyBXQUtFIw0KPiBJUlENCj4gPiBpcyBhdmFpbGFibGUuDQo+ID4NCj4g
PiBSZXR1cm4gdGhlIHNldHVwIGVycm9yIGZyb20gcGNpX2NvbmZpZ3VyZV93YWtlX2lycSgpIGFu
ZCByZWxlYXNlIHRoZQ0KPiA+IEdQSU8gb24gZmFpbHVyZS4gU3RvcmUgdGhlIGRlc2NyaXB0b3Ig
aW4gcGRldi0+d2FrZSBvbmx5IGFmdGVyIHRoZSBJUlENCj4gPiBoYXMgYmVlbiByZWdpc3RlcmVk
IGFuZCBpdHMgdHJpZ2dlciB0eXBlIGNvbmZpZ3VyZWQgc3VjY2Vzc2Z1bGx5Lg0KPiA+DQo+ID4g
Rml4ZXM6IDA3MWUyNDVhYjc0OWMgKCJQQ0k6IEFkZCBzdXBwb3J0IGZvciBQQ0llIFdBS0UjIGlu
dGVycnVwdCIpDQo+ID4gU2lnbmVkLW9mZi1ieTogU2hlcnJ5IFN1biA8c2hlcnJ5LnN1bkBueHAu
Y29tPg0KPiA+IFJldmlld2VkLWJ5OiBQcml5YW5rIFJhdGhvZCA8cmF0aG9kcHJpeWFua0Bnb29n
bGUuY29tPg0KPiA+IC0tLQ0KPiA+IENoYW5nZXMgaW4gdjM6DQo+ID4gLSBVc2UgYHx8YCBjaGVj
ayBpbiBwY2lfY29uZmlndXJlX29mX3dha2VfZ3BpbygpIGFzIHN1Z2dlc3RlZCBieSBQcml5YW5r
Lg0KPiA+IC0gQ29sbGVjdCByZXZpZXdlZC1ieSB0YWcuDQo+ID4gLSBMaW5rIHRvIHYyOg0KPiA+
IGh0dHBzOi8vZXVyMDEuc2FmZWxpbmtzLnByb3RlY3Rpb24ub3V0bG9vay5jb20vP3VybD1odHRw
cyUzQSUyRiUyRmxvcmUNCj4gPiAua2VybmVsLm9yZyUyRnIlMkYyMDI2MTIyNC1wY2lfd2FrZS12
Mi0xLQ0KPiA5ZjdmOWQ4NjAyOWElNDBueHAuY29tJmRhdGE9MA0KPiA+DQo+IDUlN0MwMiU3Q3No
ZXJyeS5zdW4lNDBueHAuY29tJTdDODY5Mzg3MmY5ZWY5NDAwNmRkN2UwOGRmNjU3YjJjNGENCj4g
JTdDNjg2DQo+ID4NCj4gZWExZDNiYzJiNGM2ZmE5MmNkOTljNWMzMDE2MzUlN0MwJTdDMCU3QzYz
OTM0MTI1MTgyNzk4MzQyNCU3Q1UNCj4gbmtub3duJTcNCj4gPg0KPiBDVFdGcGJHWnNiM2Q4ZXlK
RmJYQjBlVTFoY0draU9uUnlkV1VzSWxZaU9pSXdMakF1TURBd01DSXNJbEFpT2lKDQo+IFhhVzR6
TQ0KPiA+DQo+IGlJc0lrRk9Jam9pVFdGcGJDSXNJbGRVSWpveWZRJTNEJTNEJTdDMCU3QyU3QyU3
QyZzZGF0YT0yTEhEOEt1aiUNCj4gMkZVbHlnDQo+ID4gTmppNmJkdmIlMkZTUTRudUJmOHFISTlr
YnhMSktac2clM0QmcmVzZXJ2ZWQ9MA0KPiA+DQo+ID4gQ2hhbmdlcyBpbiB2MjoNCj4gPiAtIFNl
cGFyYXRlIHRoaXMgcGF0Y2ggZnJvbSB0aGUgVjEgcGF0Y2ggc2V0IGludG8gYW4gaW5kZXBlbmRl
bnQgcGF0Y2guDQo+ID4gLSBVc2UgaWYgKCFkZXYtd2FrZSkgaW5zdGVhZCBvZiBpZiAoIWRuKSBp
biBwY2lfcmVtb3ZlX29mX3dha2VfZ3BpbygpIGFzDQo+ID4gICBzdWdnZXN0ZWQgYnkgUHJpeWFu
ay4NCj4gPiAtIExpbmsgdG8gdjE6DQo+ID4gaHR0cHM6Ly9ldXIwMS5zYWZlbGlua3MucHJvdGVj
dGlvbi5vdXRsb29rLmNvbS8/dXJsPWh0dHBzJTNBJTJGJTJGbG9yZQ0KPiA+IC5rZXJuZWwub3Jn
JTJGciUyRjIwMjYxMjIyLXBjaV93YWtlLXYxLTAtDQo+IDEwNzlhZWY2Njk3ZCU0MG54cC5jb20m
ZGF0YT0wDQo+ID4NCj4gNSU3QzAyJTdDc2hlcnJ5LnN1biU0MG54cC5jb20lN0M4NjkzODcyZjll
Zjk0MDA2ZGQ3ZTA4ZGY2NTdiMmM0YQ0KPiAlN0M2ODYNCj4gPg0KPiBlYTFkM2JjMmI0YzZmYTky
Y2Q5OWM1YzMwMTYzNSU3QzAlN0MwJTdDNjM5MzQxMjUxODI4MDE0OTI4JTdDVQ0KPiBua25vd24l
Nw0KPiA+DQo+IENUV0ZwYkdac2IzZDhleUpGYlhCMGVVMWhjR2tpT25SeWRXVXNJbFlpT2lJd0xq
QXVNREF3TUNJc0lsQWlPaUoNCj4gWGFXNHpNDQo+ID4NCj4gaUlzSWtGT0lqb2lUV0ZwYkNJc0ls
ZFVJam95ZlElM0QlM0QlN0MwJTdDJTdDJTdDJnNkYXRhPSUyQm5nZjlPVg0KPiBrJTJGc1QNCj4g
PiB2Y0duQUVwdFZ4T21NWWwzNEJqUU1WTU4lMkJTSWN2OFl3JTNEJnJlc2VydmVkPTANCj4gPiAt
LS0NCj4gPiAgZHJpdmVycy9wY2kvb2YuYyB8IDI2ICsrKysrKysrKysrKysrKy0tLS0tLS0tLS0t
DQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlvbnMoLSkN
Cj4gPg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BjaS9vZi5jIGIvZHJpdmVycy9wY2kvb2Yu
YyBpbmRleA0KPiA+IDAzMTgxZTQ3MmY3Ny4uODc4ODJiZDVhMTRiIDEwMDY0NA0KPiA+IC0tLSBh
L2RyaXZlcnMvcGNpL29mLmMNCj4gPiArKysgYi9kcml2ZXJzL3BjaS9vZi5jDQo+ID4gQEAgLTU4
OSwxNCArNTg5LDE0IEBAIGludCBvZl9pcnFfcGFyc2VfYW5kX21hcF9wY2koY29uc3Qgc3RydWN0
DQo+ID4gcGNpX2RldiAqZGV2LCB1OCBzbG90LCB1OCBwaW4pICB9DQo+ID4gRVhQT1JUX1NZTUJP
TF9HUEwob2ZfaXJxX3BhcnNlX2FuZF9tYXBfcGNpKTsNCj4gPg0KPiA+IC1zdGF0aWMgdm9pZCBw
Y2lfY29uZmlndXJlX3dha2VfaXJxKHN0cnVjdCBwY2lfZGV2ICpwZGV2LCBzdHJ1Y3QNCj4gPiBn
cGlvX2Rlc2MgKndha2UpDQo+ID4gK3N0YXRpYyBpbnQgcGNpX2NvbmZpZ3VyZV93YWtlX2lycShz
dHJ1Y3QgcGNpX2RldiAqcGRldiwgc3RydWN0DQo+ID4gK2dwaW9fZGVzYyAqd2FrZSkNCj4gPiAg
ew0KPiA+ICAJaW50IHJldCwgd2FrZV9pcnEsIGlycV90eXBlOw0KPiA+DQo+ID4gIAl3YWtlX2ly
cSA9IGdwaW9kX3RvX2lycSh3YWtlKTsNCj4gPiAgCWlmICh3YWtlX2lycSA8IDApIHsNCj4gPiAg
CQlwY2lfZXJyKHBkZXYsICJGYWlsZWQgdG8gZ2V0IHdha2UgSVJROiAlZFxuIiwgd2FrZV9pcnEp
Ow0KPiA+IC0JCXJldHVybjsNCj4gPiArCQlyZXR1cm4gd2FrZV9pcnE7DQo+ID4gIAl9DQo+ID4N
Cj4gPiAgCS8qDQo+ID4gQEAgLTYxNiw3ICs2MTYsNyBAQCBzdGF0aWMgdm9pZCBwY2lfY29uZmln
dXJlX3dha2VfaXJxKHN0cnVjdCBwY2lfZGV2DQo+ICpwZGV2LCBzdHJ1Y3QgZ3Bpb19kZXNjICp3
YWtlKQ0KPiA+ICAJcmV0ID0gZGV2X3BtX3NldF9kZWRpY2F0ZWRfd2FrZV9pcnEoJnBkZXYtPmRl
diwgd2FrZV9pcnEpOw0KPiA+ICAJaWYgKHJldCA8IDApIHsNCj4gPiAgCQlwY2lfZXJyKHBkZXYs
ICJGYWlsZWQgdG8gc2V0IFdBS0UjIElSUTogJWRcbiIsIHJldCk7DQo+ID4gLQkJcmV0dXJuOw0K
PiA+ICsJCXJldHVybiByZXQ7DQo+ID4gIAl9DQo+ID4NCj4gPiAgCWlycV90eXBlID0gZ3Bpb2Rf
aXNfYWN0aXZlX2xvdyh3YWtlKSA/IElSUV9UWVBFX0xFVkVMX0xPVyA6DQo+ID4gQEAgLTYyNSwx
MCArNjI1LDExIEBAIHN0YXRpYyB2b2lkIHBjaV9jb25maWd1cmVfd2FrZV9pcnEoc3RydWN0IHBj
aV9kZXYNCj4gKnBkZXYsIHN0cnVjdCBncGlvX2Rlc2MgKndha2UpDQo+ID4gIAlpZiAocmV0IDwg
MCkgew0KPiA+ICAJCWRldl9wbV9jbGVhcl93YWtlX2lycSgmcGRldi0+ZGV2KTsNCj4gPiAgCQlw
Y2lfZXJyKHBkZXYsICJGYWlsZWQgdG8gc2V0IGlycV90eXBlOiAlZFxuIiwgcmV0KTsNCj4gPiAt
CQlyZXR1cm47DQo+ID4gKwkJcmV0dXJuIHJldDsNCj4gPiAgCX0NCj4gPg0KPiA+ICAJZGV2aWNl
X2luaXRfd2FrZXVwKCZwZGV2LT5kZXYsIHRydWUpOw0KPiA+ICsJcmV0dXJuIDA7DQo+ID4gIH0N
Cj4gPg0KPiA+ICB2b2lkIHBjaV9jb25maWd1cmVfb2Zfd2FrZV9ncGlvKHN0cnVjdCBwY2lfZGV2
ICpkZXYpIEBAIC02MzYsNyArNjM3LDcNCj4gPiBAQCB2b2lkIHBjaV9jb25maWd1cmVfb2Zfd2Fr
ZV9ncGlvKHN0cnVjdCBwY2lfZGV2ICpkZXYpDQo+ID4gIAlzdHJ1Y3QgZGV2aWNlX25vZGUgKmRu
ID0gcGNpX2RldmljZV90b19PRl9ub2RlKGRldik7DQo+ID4gIAlzdHJ1Y3QgZ3Bpb19kZXNjICpn
cGlvOw0KPiA+DQo+ID4gLQlpZiAoIWRuICYmICFkZXYtPndha2UpDQo+ID4gKwlpZiAoIWRuIHx8
IGRldi0+d2FrZSkNCj4gDQo+IFRoaXMgaXMgYSBwcmUtZXhpc3RpbmcgYnVnIGFuZCBzaG91bGQg
YmUgZml4ZWQgc2VwYXJhdGVseS4gV2l0aCB0aGlzIG1vdmVkIG91dA0KPiBvZiB0aGlzIHBhdGNo
LA0KPiANCj4gUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbQ0KPiA8bWFuaXZhbm5h
bi5zYWRoYXNpdmFtQG9zcy5xdWFsY29tbS5jb20+DQoNCkhpIE1hbmksDQoNClRoYW5rcywgc28g
d2lsbCB5b3UgcGljayB0aGUgVjIgb2YgdGhlIHBhdGNoIC0tIHdoaWNoIGV4Y2x1ZGVzIHRoaXMg
c3BlY2lmaWMNCmNoYW5nZSAoYnV0IGlzIG90aGVyd2lzZSBpZGVudGljYWwgdG8gVjMpPyBPciB3
b3VsZCB5b3UgcHJlZmVyIHRoYXQgSSBzdWJtaXQNCmEgVjQgd2l0aCB0aGlzIGNoYW5nZSByZW1v
dmVkIChzYW1lIHdpdGggVjIpPw0KDQpCZXN0IFJlZ2FyZHMNClNoZXJyeQ0KDQoNCg==
