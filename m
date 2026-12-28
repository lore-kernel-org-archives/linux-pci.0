Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798446672;
	b=YgplQ5kyPtfepUorYZhG8JDyaOBzQ96ZmVtkuSWY5UuolYozsSrhx/gt4Bldqu/slfJi
	 H5ejnVr6208a8+mV2169Tf8e/3YLKn2ze+JV9u2F7ldPGD8E3R1oWxXYYrfUEIJRuvkMJ
	 bQ/EtLztF1a5L94oFcWeuBbm/Kb1R/zi5YMlEo4s1R8Tcq++Q0lbl0Ni3R4UvS1d2a52Y
	 5hg90+GvKEAACv2LAl8uFtMAmD7XN5oEwaXC71o/cIOHtAck+hIDLeZ3QvoBKm+MMxl0M
	 YEqnXISGWWInzMXZeOb7+1awBoKFVtqDxgRYJTGijkGYa6rwfIVYFw7J63s9h+/agBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446672;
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
	bh=t208gPQHSBJdWjU+U06JFLG+iuPqdUPh9IdH+05h1Mk=;
	b=kOo0Jhjcme5MlTsRmf6L3u1JKmP9NqpH2otRlrLc/a9huY13YnXRdMJOtI9lQACMXWBI
	 SNLX/eGHPHnREpWs9kY4YOdXrxJTS3DVkT1O5SOv22rf316MuCcH11SmckwyHGpDVtepi
	 867G5GHEadRACr0KsZK4D6jZ6lILlOLD2wLPqjOn1W7yV8c9g4hO+lhQvAx3cMHdjy7MD
	 W6bUzxneFdjyN3PYtuAnMCcC6aNpGZnFNQft1ZvabQPDqPGKzAlELHavlkINLSfff0QMR
	 U2AYmwtYYLzW+kBqQWBKKojaNu8uJ3enj8JAW+SSgteRJ7AL+wrJE7pkI6hlLiOIQ5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g2wS3Vh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.13
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010013.outbound.protection.outlook.com [52.101.84.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A45606A682
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 08:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A45606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g2wS3Vh7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DiO5Uo/VBYGPFFFYyaaW8fVOwaLnegt/BibI9vLeHmS1Cshncq+4HYvHUnEB7Bv3L+7qLePouFxFO7RiJHvy1goUv5D+38pMLpPpr6qQiJFVpY34EWMJQKZ6xsBMU1yK730geVI5CfC4mtHWYJ7lPkzPFnz654i+tWV1FJ54DVnbbycySS6xENmCqyoiPh27/bRYqX5YmPKNo2AmK5dunBAMiMqfmny8DL3Z4MJMae0l9hARDnM3aiae20icHsQrz3YvkkIWfioV6ZWtjpL89ll+4cCXR9ASPW/efazXj5YbkNBs19L06G6s0WBpKOQTqgcQ6DmRot/i4BdBZ9/BRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t208gPQHSBJdWjU+U06JFLG+iuPqdUPh9IdH+05h1Mk=;
 b=xI+VE5k7JOuU1oJxWTMlyH4FwuMoNrn5m1u2XIJo5W8Obk3f3fllwvYo5DF/TrXepCMhS4sCXHkhJjV5+MfWRjZ6Gndomo5DI3fO5j/aKXUVC3TAI+XWzxw/Pv38VIHz0U3XgRId6BxLw9Nqr4wdpHQgBk2IdlBh5FNgmaUG8s6/Odx1XBx3UWytc27pKd6FoHWlRnsU3UVzj2pjOkbF0lkako6tEQ1SO+kgPZAGfMFm5+j3+WDilxLZXEovgJFCN/UxN0rmhvtjEH2ZtTo28ZS11NH5iJZiI8XpXWHvGMxaPi7w5TZy2gKpmS5cFgm8+vQR0nSmasbnrL9/Pcv42Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t208gPQHSBJdWjU+U06JFLG+iuPqdUPh9IdH+05h1Mk=;
 b=g2wS3Vh7g+Y4wMQ2NW9KUY64IYWaImHGqt0JFcfCR3ytvZLXz3N8jdPtGlJxb++oJ4tzcXvHcq5bY9qJruSmIBL2qKwsAHaFU9Qu7BI4UauoBRFlNfyDsjN+hw35SRfUSIKT6Es4HGFXBD+TfZ+4WJwnsIRWJ8XJIow8tXq2U2g1UkoqQ3Llb5caaljnzHz+p/fPE8PDCxKAXMzz0qRpjItXRhXqKPA5EIZe4SD/JMRnTg08cfoWIZCtABlVocW/E68LqQHiEZ4ya1W25740mdXZfKEmxuVVtqGE6/vsLHvL0wpLOVmeFn+gDRDXsbldctounXuOWd3aOQlzeTmjJA==
Received: from VI0PR04MB12008.eurprd04.prod.outlook.com
 (2603:10a6:800:317::15) by AM8PR04MB7299.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 28 Dec 2026 08:31:04 +0000
Received: from VI0PR04MB12008.eurprd04.prod.outlook.com
 ([fe80::3e42:1e5:5955:d68a]) by VI0PR04MB12008.eurprd04.prod.outlook.com
 ([fe80::3e42:1e5:5955:d68a%5]) with mapi id 15.21.0731.009; Mon, 28 Dec 2026
 08:31:04 +0000
From: "Hongxing Zhu (OSS)" <hongxing.zhu@oss.nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"Hongxing Zhu (OSS)" <hongxing.zhu@oss.nxp.com>
CC: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>
Subject: RE: [PATCH v4 1/2] PCI: imx6: Make enable_ref_clk() a void API
Thread-Topic: [PATCH v4 1/2] PCI: imx6: Make enable_ref_clk() a void API
Thread-Index: AQHdlpYcHA4IcTrXe0uIjYEuc2wKDbdyAFeAgAAGcrA=
Date: Mon, 28 Dec 2026 08:31:03 +0000
Message-ID:
 <VI0PR04MB120087BA067D4ED0E430BC26D8C22A@VI0PR04MB12008.eurprd04.prod.outlook.com>
References: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
 <20261228064211.1087073-2-hongxing.zhu@oss.nxp.com>
 <sashiko-outbox-290067@kernel.org>
In-Reply-To: <sashiko-outbox-290067@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: VI0PR04MB12008:EE_|AM8PR04MB7299:EE_
x-ms-publictraffictype: Email
client-request-id: 690ec6e0-a814-4892-bc1c-63495d0c96d3
request-id: 3963d547-0608-4b9f-bb5e-08df64bce937
x-ms-office365-filtering-correlation-id: 3963d547-0608-4b9f-bb5e-08df64bce937
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|19092799006|261223233116899003|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|6133799003|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 TB2wCZGosxk0FcVWmqq8883RsIWXSBmhX5OF1tP5kMyLo4uAS/OhRkipoEsAxwkz8UvFhBzWkakbG9hNlWcmDTzLd0hhsoXMKKqJ7AQLT+8rjl7RM1L8YPoZo5Xn5rSgYqtUn/67y+TBeYhfIdlyNb33ilPj+qzHH8EC/RJn+yIyC64WNUys6uNJ6sDbDyAN9dyhWkHXMZ7JMEURpUANEXJOOFFo/YYAWsd/TQWzQ74Ej7v++xIh+ER9AFcy8m4Q0WODZc16OQNEsnhlx+FqR14bpo/c+T6W4iYUrKKf6AFB5sQJ1Ieoff74aCdNJZLIOuPqKpd0RJeha2ZW9Caq2XLZJD+IpPpKIbyeJmTOnpC9T4IbhtDzLLNAHcFNZthZc6WzyE0B2s+R6xJD7tdDWS3clThwDFJfc4Dfmzr4WcvHaQ7JfwSzlmKfjJiCjcsraZhdscTzl73aP/ohyuBUXoIDOWzUOm52HrKK3mpcnh5ZDFwViqERDEBHQd39NhfWThTP/1YAC8vrT+GGKFa+D5jk17xj70o1/25AeqVbh5PflJcCQpngH8FH7C38PaV+agA6YvoDZdBFfRV+8B3uSD5DWcdSUnNlfOC/Ua0V9FeIqoiNXEpdyMcWgXbuvmMfNWhw/3Kq3jxMEWV2KAPZFa9r2VC2Cv9YaPPasqVQ6II=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M2RXbWhjTXdHN0hYNFRadC9DNnZtSGlkQWRnV3g4bTdCMHVaK2VDNU1rQkhC?=
 =?utf-8?B?eGZhU0RhOXNSRGdscm9QRVRFN0tsVnQ1a1lJdTlXY1ZUTnUrYXZzN2ZHeXM2?=
 =?utf-8?B?eFRXWTZER1htTG5qaG1nSHVHMjU5V2xTUGlBdVZJUUh3REVOMUVCbWtLOGln?=
 =?utf-8?B?R0Zac2hGOFdLOFFiUmpoS1dnazdpSUZwYW9WMTVZZkg5dGZHS1pVelJaeUpn?=
 =?utf-8?B?UDhRT3J4UkVCMEM2NHAzdzVPQ3ZHaE8xS1A0SjhMMDJmMGEwbTEyRUZ4QjN5?=
 =?utf-8?B?bHJTTmN0YU5kMEhqUW9FQTBKVTVHUHFOWFZjbFBRL2ROZVc5aVV3QWIzSGhU?=
 =?utf-8?B?eTU2Ykh5cnQvdWk2STYvZkd1cGlBdzdVMU1WV3hQSXdWdWR0NkJOaTNWbnBw?=
 =?utf-8?B?WDd1SERzRUVDcWtoSHNNeURDWXBHNkFSakcvWGVMNmQ5NTlUeWd2M3pSTjZM?=
 =?utf-8?B?eUgzTEVtcnlXd3dNTFpWSGloT1RyTVVRTkM4NWFOU1Z6ZXNiVW9IRHErSElR?=
 =?utf-8?B?cmZod094MzM1bEFESC9mbHA4R1BrMEhSU3pKMVJsM2VDdTNNVW9va2J1cGI3?=
 =?utf-8?B?Yi9xbVNNa0VaM1BGWXFKSmR2Y1BtdGRSV09IbE0zWWZDQ3ZHZ2lLQUViTWZL?=
 =?utf-8?B?M1FDN2NCRFh0QVFjL3FHMGhrWERVbnUxdmdhdXRBMXg0enVteFQzMWFMS3ds?=
 =?utf-8?B?RXZyTzdoRm5qM3pqa3Z2STJ1MzcvMHYreGNvVHhDUm1mRERzaDRIUGkwYllu?=
 =?utf-8?B?a3ZFdFJDK1BHMUd2WjY5Mm1zc1VHemprSTdiREtZaVc4Wjd1Ym93QWVYSm9I?=
 =?utf-8?B?enRNZm0wMVhHUG9WTEVkLzlCYUh6dW5ndFpFTGorR0c4eWduMTkzZVZxa01T?=
 =?utf-8?B?TFNHdGpNK2FtRlB1aURHa2ZWNFI4bzBra01zN2xreDl0YWdVQVlDRUpzbTRO?=
 =?utf-8?B?a3ZpSWRPWGJwaGVLVm5rYUpTc3o2bEhFVklLZkl1QVB4WGIwRGc4b3R4UVR0?=
 =?utf-8?B?QngwRWJTVkJsNzhpd2tXcVBWZTMrQm9FbU5WQkk1cVNzbzN3U08reHF5TVNl?=
 =?utf-8?B?UUZyby9NYytlVWdLdWpLY2Rjb1NkQ0kxK1N3WVRiNkFYWnd4a1M0djA5QUFC?=
 =?utf-8?B?dHdVRzh2V0RHaUhxc1R4SXhKNFpLTGFyN0t0MVpva21NZ2IwSGFPSjRqOS9w?=
 =?utf-8?B?c2JPMHNtZ3ZiYXZXcmpTUHFGdG9seURzRE43aUV2dEpJbDhUUEhndk1BT2Ja?=
 =?utf-8?B?YmtDcHF4a3BYWGFKb2JEcmY4aDVWM2pQTkVBUFNsTUJQL0ZBcVJlSGpDeCsy?=
 =?utf-8?B?d2NQNXl4cEhHOE1MellxblpVT0NjWGxkWHlYaDFPZlp4eEJzYlFkNDVwaTdy?=
 =?utf-8?B?d2FONmt5SjRRc2hicXBYL1hZSy8zZC9WeDVkajN1RTFld1FIeEttZkxkaDNa?=
 =?utf-8?B?cVRCa243UmJjT29hZnJOV2wyQXkyR3kxWTdxdDFvK0NQQ0xGNVVtNEN5MHkw?=
 =?utf-8?B?bU0vRm1nVkhQSlZ6c3RXOXZRZUpQV3UxUGxYTmNFQldENC9JazhXQXV3VlNi?=
 =?utf-8?B?YVRNZlUySGs5eERUdGE2dWxkdENyaGwyZkpIbzhZRExIRXRadTBlbHZIMWht?=
 =?utf-8?B?bXUyU1lYVmhBN1lXaDNKZWtMbFFxQlNXaDVvb3ptL0g2cUJZUFVzM281UzRh?=
 =?utf-8?B?cGtLSm0vS1Y5S2RydE9mVldWdEk2KzBxVFE5V3k3Wkdibm1oRS9jZkordzdz?=
 =?utf-8?B?TTF1N1VDejdkK1drZUh1TzcxZENZWGtZaEhLdFBJdGwzVjhWRFgvWGJZSk1z?=
 =?utf-8?B?WEN6bE0yVEQyRW93MHFCR0JQcldXVVM5b2pQK29Ma053ekpLQ3NaMW10aW9Z?=
 =?utf-8?B?VVltVFVCeHhkbGdOYVRodldYM0x3QU1jY0RTY2NuMEpLeHFlY1hRazBQOG4r?=
 =?utf-8?B?czdnbkkyM2E4SDNNS2dNazllbHBJTzRrOUJBT3VNUFRUN2FxWlJDTExzTVFX?=
 =?utf-8?B?ZHdYV3kwSjVNRW5zRncwYWJ6UjFCaG81UUdCRVgvaXlpTjQyVXpvTXpvN25n?=
 =?utf-8?B?YXRKMVk0Y2hpWDUwbXp3ZFIzYVdObytqTDRDN0s1cUNVKzJWWVhxNDdleG1I?=
 =?utf-8?B?eGp5SnhnZ25UTUFMTGErV1p2cGJmek95UlUwTXYzMndCU0ptSkF3THE4eXE5?=
 =?utf-8?B?UVFrNUVWb3JnaWZFai82MkZVZzhQZW9FajZNZ29JaC9Pb2Rrd3FPRmJ6VGJT?=
 =?utf-8?B?OEpqN0tRa3RxbWZkSFhrMWx2OC9HUUVrTWJZc3JrQ2R5ZGRIYm8rQzJMZWpL?=
 =?utf-8?B?STljd1pWR051Mm5jcWpIVy9uY0xTWDlocVFvZSs1TTY5REJ2WFNSZz09?=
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
X-MS-Exchange-CrossTenant-AuthSource: VI0PR04MB12008.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3963d547-0608-4b9f-bb5e-08df64bce937
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 08:31:03.8612
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HlXt/sj/H0Hd6ebrNjg7ec5AeOx/Cu3AnMImEzOLZiSnDJOn0KYrsgB1e8cqXs5AbCCs7ZqOQPDABfxHBw4RaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7299

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IHNhc2hpa28tYm90QGtlcm5l
bC5vcmcgPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+DQo+IFNlbnQ6IE1vbmRheSwgRGVjZW1iZXIg
MjgsIDIwMjYgMjo0NCBQTQ0KPiBUbzogSG9uZ3hpbmcgWmh1IChPU1MpIDxob25neGluZy56aHVA
b3NzLm54cC5jb20+DQo+IENjOiBsaW51eC1wY2lAdmdlci5rZXJuZWwub3JnOyBpbXhAbGlzdHMu
bGludXguZGV2OyBGcmFuay5MaUBrZXJuZWwub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjQg
MS8yXSBQQ0k6IGlteDY6IE1ha2UgZW5hYmxlX3JlZl9jbGsoKSBhIHZvaWQgQVBJDQo+IA0KPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAx
IHBvdGVudGlhbCBpc3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTWVkaXVtXSBQQ0k6IGlteDY6
IHVudXNlZCB2YXJpYWJsZXMgZGV2IGFuZCBwY2kgaW4NCj4gICBpbXhfcGNpZV9jbGtfZW5hYmxl
KCkNCj4gLS0NCj4gDQo+IGNvbW1pdCAyMTgyOGJkMmYzYWE2NTk2YTBhZDQ0MDIzMGUxZGRhOWVk
YWQ0NWNkDQo+IEF1dGhvcjogUmljaGFyZCBaaHUgPGhvbmd4aW5nLnpodUBueHAuY29tPg0KPiAN
Cj4gUENJOiBpbXg2OiBNYWtlIGVuYWJsZV9yZWZfY2xrKCkgYSB2b2lkIEFQSQ0KPiANCj4gVGhp
cyBjb21taXQgY2hhbmdlcyB0aGUgZW5hYmxlX3JlZl9jbGsoKSBjYWxsYmFjayBpbiBzdHJ1Y3Qg
aW14X3BjaWVfZHJ2ZGF0YQ0KPiBhbmQgaXRzIFNvQyBpbXBsZW1lbnRhdGlvbnMgdG8gcmV0dXJu
IHZvaWQsIGFuZCByZW1vdmVzIHRoZSBlcnJvciBoYW5kbGluZw0KPiBhdCBpdHMgY2FsbCBzaXRl
cy4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1p
bXg2LmMNCj4gPiBiL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1pbXg2LmMNCj4gPiBp
bmRleCAzMWQzODZhZDkxOWE2Li4wMWRlY2NlZWQzNjY4IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZl
cnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1pbXg2LmMNCj4gPiArKysgYi9kcml2ZXJzL3BjaS9j
b250cm9sbGVyL2R3Yy9wY2ktaW14Ni5jDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC04NTMs
MjIgKzg0NywxMiBAQCBzdGF0aWMgaW50IGlteF9wY2llX2Nsa19lbmFibGUoc3RydWN0IGlteF9w
Y2llDQo+ICppbXhfcGNpZSkNCj4gPiAgCWlmIChyZXQpDQo+ID4gIAkJcmV0dXJuIHJldDsNCj4g
Pg0KPiA+IC0JaWYgKGlteF9wY2llLT5kcnZkYXRhLT5lbmFibGVfcmVmX2Nsaykgew0KPiA+IC0J
CXJldCA9IGlteF9wY2llLT5kcnZkYXRhLT5lbmFibGVfcmVmX2NsayhpbXhfcGNpZSwgdHJ1ZSk7
DQo+ID4gLQkJaWYgKHJldCkgew0KPiA+IC0JCQlkZXZfZXJyKGRldiwgIkZhaWxlZCB0byBlbmFi
bGUgUENJZSBSRUZDTEtcbiIpOw0KPiA+IC0JCQlnb3RvIGVycl9yZWZfY2xrOw0KPiA+IC0JCX0N
Cj4gPiAtCX0NCj4gPiArCWlmIChpbXhfcGNpZS0+ZHJ2ZGF0YS0+ZW5hYmxlX3JlZl9jbGspDQo+
ID4gKwkJaW14X3BjaWUtPmRydmRhdGEtPmVuYWJsZV9yZWZfY2xrKGlteF9wY2llLCB0cnVlKTsN
Cj4gPg0KPiA+ICAJLyogYWxsb3cgdGhlIGNsb2NrcyB0byBzdGFiaWxpemUgKi8NCj4gPiAgCXVz
bGVlcF9yYW5nZSgyMDAsIDUwMCk7DQo+ID4gIAlyZXR1cm4gMDsNCj4gPiAtDQo+ID4gLWVycl9y
ZWZfY2xrOg0KPiA+IC0JY2xrX2J1bGtfZGlzYWJsZV91bnByZXBhcmUoaW14X3BjaWUtPm51bV9j
bGtzLCBpbXhfcGNpZS0+Y2xrcyk7DQo+ID4gLQ0KPiA+IC0JcmV0dXJuIHJldDsNCj4gPiAgfQ0K
PiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IERvZXMgcmVtb3ZpbmcgZGV2X2VycigpIGhlcmUg
bGVhdmUgZGV2IHVudXNlZCBpbiBpbXhfcGNpZV9jbGtfZW5hYmxlKCk/DQo+IA0KPiBCb3RoIHBj
aSBhbmQgZGV2IGFyZSBkZWNsYXJlZCBhdCB0aGUgdG9wIG9mIGlteF9wY2llX2Nsa19lbmFibGUo
KSBzb2xlbHkgZm9yDQo+IHRoYXQgZGV2X2VycigpIGNhbGwsIHNvIGRldiB0cmlnZ2VycyBhIC1X
dW51c2VkLXZhcmlhYmxlIHdhcm5pbmcgYW5kIGZhaWxzIHRoZQ0KPiBidWlsZCB3aXRoIENPTkZJ
R19XRVJST1I9eS4NCj4gDQo+IEFsdGhvdWdoIGNvbW1pdCAiUENJOiBpbXg2OiBFbmFibGUgY2xv
Y2tzIGJlZm9yZSBDT0xEIHJlc2V0IG9uIGkuTVg5NSINCj4gbGF0ZXIgcmVtb3ZlcyBib3RoIHZh
cmlhYmxlcywgZHJvcHBpbmcgdGhlbSBoZXJlIGtlZXBzIHRoZSBzZXJpZXMgYmlzZWN0YWJsZS4N
Ckl0J3MgbXkgZmF1bHQuDQpXb3VsZCBjb3JyZWN0IGl0IGxhdGVyLiBUaGFua3MuDQoNCkJlc3Qg
UmVnYXJkcw0KUmljaGFyZCBaaHUNCj4gDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0
dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyODA2NDIxMS4xMDg3MDczLQ0KPiAx
LWhvbmd4aW5nLnpodUBvc3MubnhwLmNvbT9wYXJ0PTENCg==
