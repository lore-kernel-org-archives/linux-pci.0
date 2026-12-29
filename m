Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509233;
	b=tZmcLtFlQDumeIWmt+bMwgjeZm/jTy0mFFVk9p6aIbm4ZiJ8X/g5ULUc3GGyyAJROh9h
	 ckvBA3GH4m0gGjuu7U61nLUDKqDV4O/86k7j9yNeTcWQcBq/7y9OYImG/emUUZTL7k0jn
	 CanEoUsKLjrjSAICU6NTH+F92caT+0infPjlps4giVUDZRKveTZWvYtNxQk2kDkmOg5jz
	 VbzITayzWda4H5tB/oxE4Og+MmfSSrbxUDamvxeaGv/eAt8xdVmdhUM5zaL+D3aQ2ayqy
	 tRAaTSs9JJa+Ss4eul4kG7Yy7GuVBIW0iTaXSZ6aDyxlCMbxD3Z4Q69pj1k1nwEg98Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509233;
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
	bh=Yu5vLKETDXtMJDmvfC2Wn4TdOhxYQdHfurCEg5hgbzs=;
	b=PRT8nG1uEd3a3qB6ajnBIbGV04CTABzZkwNGy+e2y0PY7maD2WNi9ppJjZkTyOqJV8A5
	 I1Vlxdv0X5Kb86tIXfuTOi9STRVEiyiwJRzYTkstlEVD4fPW0s9jrEMROw4zOsa7QnN+X
	 J+KQI9VEln7IKLpUR0IS9B6zCcrL/UwS6soGxJyjJ+4bmvTxqTiWUktdsDCuJTIHiHpmY
	 m9aHrR0C1GwoKA9pPSKn8PAgEe13zV+VZ8Zz7Xd7QEZ9UnqhlIIUCFdy+MKtaISP5WiNk
	 Ia8SlKCrL2LeGGci5Q1MJfNlzRtAscb7od+mfEV2NpoLMGn4WIzb1M0aRbPmzgwoDKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=KVvh4eGE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.22
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013022.outbound.protection.outlook.com [40.107.159.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5CC606A335
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 01:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5CC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=KVvh4eGE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NRSAK7U/N/HYyTX5qoYj2boqJy/h8dUwLp/FWoNIaBWU2+IyQ8y2OV/TgXG1VRYRxCBXky3TRCgedJ8pZMvp0pDIhiaau5OGGAJacdSHXN/wTr6G1RrASf1/XHx2kmpiihH5g/Ws8bmHX2QUxK85sQWb4SKDOFv0CrHhjPTTbvsjcXtELLeSYis3CmZG59erTP6QH3L3BCkqJotL5xpnGE80HgsaEExiaZ/U1GFNHB6X3ZMlQ74XuefhvGmq1u50PktzDuFwxNI4pBS3WEpfoz6K8c9bKrg5lbrpykW69ULUzw3W71Cdoj+Lgd0zoj29lOUOfSnkotCDIwi5K5xupA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yu5vLKETDXtMJDmvfC2Wn4TdOhxYQdHfurCEg5hgbzs=;
 b=X0VJl5LSHHO1Z45S7fnPpKnEv3RI4wYg7OZuFuvccCUTrds07zc48rVvgbgUoJd/wvVNT0Mn9T7k/g3nvwpqTTgnCQVsAquj3oBr+waeSta+/WF9pofGeaosIr5mik60eHk+CrHxI5LJaOv2lSUThlkZRf1hxO0+S1ACh3G8ZJ9kmOUXSrFg4xJ+qYGfZb23l8Ig7QRx7bDcHP4yQIeWZYWa2lkH5fBzxCG3k5NOGx7PK1Jt94LqFYQ2w8trnwwmqPSeSPXjX98Toqa5dWaHUzz7WI8N6dWHOPUAYyeKd0pjW2fjxCVP5tMfCmOACYIQ+4YfWoFME4+kjdKe6uCkOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yu5vLKETDXtMJDmvfC2Wn4TdOhxYQdHfurCEg5hgbzs=;
 b=KVvh4eGE0r4A1h1B1EeODvdW85G7oKsKHkDT2XJybkIvLlDfRgQOIYCJqbtf//yDTZ3Z61pGFYfra4JTHBp1vregSvMhA5OWyO4QEeSYV9s65Lsj1b/seGPPo86gKCvI592uVOObQ6GE6h8qSwFzDA8EZ259QgLYM0NOL5CJdgHhe1B0z9eZVH0y8+NJnvvdvan60Jus6RYuYxxHG6Q+5MDhFoSyhJKEMlczrppGLU4N+qvwuean0Dbdiveh+AF0XgNDwbDzdjUu8HBmvDDzJzArhTMVuLNk/wRmudlU0gG4WewEI7bqZrd3AyxmdxM8HzhFemKFPsHAFPi4EuS7lA==
Received: from BR2PR04MB047874.eurprd04.prod.outlook.com (2603:10a6:2c8:2::23)
 by BR2PR04MB705229.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:53:49 +0000
Received: from BR2PR04MB047874.eurprd04.prod.outlook.com
 ([fe80::cc36:3d9b:4924:5af1]) by BR2PR04MB047874.eurprd04.prod.outlook.com
 ([fe80::cc36:3d9b:4924:5af1%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:53:49 +0000
From: Sherry Sun <sherry.sun@nxp.com>
To: Priyank Rathod <rathodpriyank@google.com>, "Sherry Sun (OSS)"
	<sherry.sun@oss.nxp.com>
CC: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam
	<mani@kernel.org>, Bartosz Golaszewski
	<bartosz.golaszewski@oss.qualcomm.com>, Krishna Chaitanya Chundru
	<krishna.chundru@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, Frank Li <frank.li@nxp.com>,
	Hongxing Zhu <hongxing.zhu@nxp.com>
Subject: RE: [PATCH v2] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Thread-Topic: [PATCH v2] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Thread-Index: AQHdk5KDPww81ZaApkmtyw9z0R4XRrdyzQ0AgAB6H4A=
Date: Tue, 29 Dec 2026 01:53:49 +0000
Message-ID:
 <BR2PR04MB0478740839D6654078F17EB2379221A@BR2PR04MB047874.eurprd04.prod.outlook.com>
References: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
 <20261228183441.3158737-1-rathodpriyank@google.com>
In-Reply-To: <20261228183441.3158737-1-rathodpriyank@google.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-29T01:51:45.0000000Z;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: BR2PR04MB047874:EE_|BR2PR04MB705229:EE_
x-ms-publictraffictype: Email
client-request-id: 7ee0d131-e340-4764-9232-1dbe9d0c6822
request-id: 71578c38-3f7f-4a50-757e-08df654e9535
x-ms-office365-filtering-correlation-id: 71578c38-3f7f-4a50-757e-08df654e9535
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|261223233116899003|376014|18002099003|22082099003|38070700021|261026140227099003|261022105027099003|10067099003|261009223027099003|261028144727099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 ULCxfx/G20j4io33JCGJdMdvcqCdghi53NbB5y0BQ9dOdqhz/fvjPKZjbJOQ53py4DwQoc5Mf9yEf5RqZ5pgeWCccJ+8BZ0uCT2e4xn20QMcVGoqq5SrKO8r7UuYHcVh9cCQX3eBXdk7+TofRNlGihLC7TsVj0VcXTycy0D3QNGVdDU0kqtv2aYmtWDShNSnXh3P0sKWOALpiKk/htx4I3wbGVsAOld9T4HboNhdyAe+w7q+oGiJP4nbYxDORil7lXK48ueb6fIvTN4Z7euFB+G8iZ2DCuEA3ialVBhKM/ei7kyDhPeDkpX/92T3i5UWIv9MccGgkRzj6AW1HMgKVv1NdMttNAilSCNYhf8mjEBikXpK+eFUujpefKmf3p7GKSSHMQpUtvHYDzZfGetdPCTitfCsQqBkru3AQj9w1le2hNNjEepC38rjxgRIUM4JmJ3q5nvT0hrir16yymPQ/SnURACK4FhNh1vnDiNQDSgMzFfc7/aDQP9YjYieF3N2yFp+4AFDP8unnML/yZBzhEFmv3zHBiA2NGtuyA12TZDaTBQ9UiDBrcmo8FHmra5aMa+Ony7aoU2wm9VeKfUGI17x1ipkSX21cmUNxopgtPPhwmncVOa7BYfai5U+9LS8FIRJz4QXepTXYBzBgCwUWYFVjX3xPvyBGLLvQ579d/5sJ3NM7PSEdBd9SsoUJEbnoiJ1huVDCil5BWjSLx5iE5oLJGPuP5+n618orQQxlnE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(261223233116899003)(376014)(18002099003)(22082099003)(38070700021)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(261028144727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VlVvQmlaNUd4a1lBZXdSMmFXZ3lreFRLUm15Z2VTMkZoM2lFSFJmYkE2OU5y?=
 =?utf-8?B?UEFpYXg5NTZGQTNnd1hlNW9MYzlwbHF6WDV4S21xVnBpTHNvTDNkcktjaXJN?=
 =?utf-8?B?Q2hCZVlPa3ZXQ3NsQ0RKRGNBTFF1eDlhRDk2VVNUKzNvdll1M0U4WS9XSHhQ?=
 =?utf-8?B?Q0lVaElOTDYrdkZNL1RYaUwwN1p3a0FoWlpuV2t3Q0crQkJ0dkVISytadjg5?=
 =?utf-8?B?VlF6ZDRpMFNEajU5eDNJWG1qMzQ5dVl5czEyQWgvcHBJTEdveXlXVUthZmlT?=
 =?utf-8?B?M3BzTldFWkIrUUxHbS9XWTFJNTFMNnpCcmFNa0p4QURqNG1lK21DbjlFTUdp?=
 =?utf-8?B?dGdYQUw3NC82K3hSYVpmcEVxZG9YNFlkQjVSd3RYUmc2eVlHcGozQlg2Q1F4?=
 =?utf-8?B?NVREV3Z0dDhSbG9paXlRUld5SjBYWDJIWGRrZEthYW16UksxQ0ZzVWZiUGRp?=
 =?utf-8?B?NWpNdFFnemphdU9iME01K2tqODQ2L0hvN0pSMXdVVGRmMDBHUGg0eFVGWnRn?=
 =?utf-8?B?cUpPcEFic05hZnZtNXMzR3I0Y21VOTVFZ3RGTWQrYkR2OW5mTHJRR2tjVDhr?=
 =?utf-8?B?d1hxS0ovei8weldYODRxTFFhRGtscmRHSkVpTUVES3lDM1lGenZFckFPNEkr?=
 =?utf-8?B?OXB5TUROYkVBZ3dvMlU4dGFLOGo3MkRjT2RqVjFPeVdIc1J4NndjbFNCNjZF?=
 =?utf-8?B?dUhkZ05vMmxmNEQrU0tPM3p5M2RXeFp4WExZTTdtSnF2Sjc4ZEhOZkxVbnl4?=
 =?utf-8?B?Wml0Rmw1R1JHMmdGMCs1NFBtOFVjS29tcnU2ek9xelo4bTRuNXNwcklaRjlW?=
 =?utf-8?B?b0t0cUI2Y2VSWm00SGlab2pQQ3k4M2lnckExUmhoMngrQkJ5UFNlQ1JEcmdM?=
 =?utf-8?B?ellmdG41Y09YaWVIY0FUOXJCamI0Y0ZqVjdBQUc4d2hkTkhVN0VVTVBqUEpW?=
 =?utf-8?B?MWd6MTRyTlpsdnpPWkdCamNsb1UrMjk3ZjVtNTJkNFlDZXY5d3h0OEtPUU5n?=
 =?utf-8?B?cTRmMlFKdGxRWUdRdlkxNlBsb3VQN2dWdWU4WnVnRmJMbXprSCt5cFRkOVNU?=
 =?utf-8?B?LzA3MmlyRDFFS3krZ21udjdFcVRpV0RZbjVEbHhqWHo0YlNqOFVmZ3FpOEdP?=
 =?utf-8?B?eHN4bThYdUpqK2V6cldWUUJHRTVFVXR3SlVWSDJIUHc2NGNmSmZwd3NIcW5i?=
 =?utf-8?B?cDFqazVNWFVaL0JYZnFOcjBPeFNzdUY0U2NZdnFsVXFUNC9uZlJlYkpzK2x2?=
 =?utf-8?B?S05pZUpPY3JjMVJjMXB4M3BNUXhEMUtRR1lLd0FpVVNGdkdhYzVOc25QTkdG?=
 =?utf-8?B?bFIzcDlrUXdwNitITTAwNWtJaGFmQWRYdlFXMWdqekhhNndBRW9wUUZMeG5t?=
 =?utf-8?B?dWlkYWt4cnpkeDF3RHluMzU4UVFsb0w1UzVnNEd2dzNQaHRXUm5UMC9Kbkt3?=
 =?utf-8?B?SmRyeXA5Q2NJOVJlK2dxQ0JwamErWC9xZzNVWDB0N25yS1V3bEl5ejVjclFw?=
 =?utf-8?B?d2NTR2hwS3JzT3dtNjIraW0xRUZweFE1MGZQbWhkR2xCTFRFNjNyb0dNeEdM?=
 =?utf-8?B?OVM3UFhBWlVUempVTnl4WHRWL3FtVVQrNzBVODE1RUtMYnBuYWpFWVE3TzNo?=
 =?utf-8?B?OWFnK3lCb0dNL2xsNXJQUXRsTjNLaE0yeFBBMUVpKzJZdXhJeGN0MjZoVXh6?=
 =?utf-8?B?TTEzeFNEb3JuUFFQMHI3M3FRbjZyNy8zeG4rc3YwMGFXcXlLblZ3MDNLODRL?=
 =?utf-8?B?TkVvM1Y2MDdVNGpzUzBaR2RSQ3VOQzVVSUM1NUFKb1FrbTlLZFpjYVJ3eElB?=
 =?utf-8?B?YUNETUMxNU8yRXNNUDQ5NU1zd2xMZFVUREsxNHZ6T2cvNVFUYjF4cEg3ZGt0?=
 =?utf-8?B?Y3lmZVNtM3c2cmFnNGxmcUh5VG40NEliZmR2bjFkaUt1RTlxYmlXdVNNMjM2?=
 =?utf-8?B?SFpEdW1kTy9MM00xNEYrQzJhci9BRkFnWUJGWUtBNEV5Y015OHlNZ2pQU0dj?=
 =?utf-8?B?T3A4OUFjYTR6UmxtcHNJY0I1SmpSUHlHbzJZVk9mK01zalN0aEExSGh4MFk1?=
 =?utf-8?B?a1VhdXlvcmQrYXBxam9kRmZLSExIU1Nzb3d3Ulo0ZHBqaDM1bE5aSkRpRjFn?=
 =?utf-8?B?RkpiU2lOSXpXem1icWtyVk9halB2RXU0M1M3SlR4eGxIMVBuc1EvclJYSGhp?=
 =?utf-8?B?bTJYQ1FCelBkU3FFR08wVGxoNnl2dEc3VUt2TzI3Y2xMRFRoN1pBMmFlcXZF?=
 =?utf-8?B?NnVDT2xWWFlxa011T2VSMENKU2tCZWc5MEwvNDVzYkxtWGd4MkJmQ1RneHZX?=
 =?utf-8?Q?DMW94P8fS65d34VYeW?=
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
X-MS-Exchange-CrossTenant-AuthSource: BR2PR04MB047874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71578c38-3f7f-4a50-757e-08df654e9535
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 01:53:49.4524
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: v5WC+C/mzNGdlWMxa2KxnhNLVnDaNCkeNAQztUU4J48zYlT2qwyhB81rGmfNSNZQND7fB6vIzafAMSJctoVp6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB705229

PiBTdWJqZWN0OiBSZTogW1BBVENIIHYyXSBQQ0k6IFJlbGVhc2UgdGhlIFdBS0UjIEdQSU8gaWYg
d2FrZSBJUlEgc2V0dXAgZmFpbHMNCj4NCj4gSGV5IFNoZXJyeSwNCj4NCj4gTG9va3MgZ29vZCwg
dGhhbmtzIGZvciBhZGRyZXNzaW5nIHRoZSBjbGVhbnVwIHBhdGggYW5kIHNwbGl0dGluZyB0aGlz
IG91dC4NCj4NCj4gTm90ZSBhcyBhIG1pbm9yIGZvbGxvdy11cDogdGhlIHByZS1leGlzdGluZyBg
aWYgKCFkbiAmJiAhZGV2LT53YWtlKWAgY2hlY2sgaW4NCj4gcGNpX2NvbmZpZ3VyZV9vZl93YWtl
X2dwaW8oKSBsb29rcyBsaWtlIGl0IHdhbnRzIGB8fGAgKGAhZG4gfHwgZGV2LT53YWtlYCksDQo+
IHRob3VnaCBwY2lfZGV2aWNlX2FkZCgpIG9ubHkgY2FsbHMgaXQgb25jZSB0b2RheS4NCj4NCj4g
UmV2aWV3ZWQtYnk6IFByaXlhbmsgUmF0aG9kIDxyYXRob2Rwcml5YW5rQGdvb2dsZS5jb20+DQoN
CkFncmVlLCBpdCBzaG91bGQgYmUgYHx8YCBoZXJlLCBJIHdpbGwgYWRkIHRoaXMgZml4IGluIFYz
IGFsb25nIHdpdGggeW91ciByZXZpZXdlZC1ieSB0YWcsIHRoYW5rcyENCg0KQmVzdCBSZWdhcmRz
DQpTaGVycnkNCg0KTlhQIENvbmZpZGVudGlhbA0K
