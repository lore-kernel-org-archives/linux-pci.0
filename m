Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798108540;
	b=b63WuiSc8PU/+cv8/XN0t1H0XUbWY5aFkg4B7xLIn4XBBcf/c958Nsk3CyKNXjD4nHRF
	 Jk4+DS83EP9Kqb2DLJdV4dyRlnZu1OsbW/5tw4/ys7jgg0JtC7NTaG7p3QADhsWlaN94l
	 zwvh3lY6ADlCrUWeO/VPrt8r3tn7RpoRu8FI/gq5bBG6VZRHPMBmXQvrW+ZXrXuZ6vfL5
	 15y6ZvgAW83fZ2aWwfQbsZ1aJdNVnbJrRZHSSI89eoEW8+6Gfc5GMi2M3KIBbrYhitfMQ
	 wq5+sjHA6t/u89matcD+53iIZXB0xBIAV5w4sUvsB0W2GmdUUmsyWN6vEPJ9/NNh7zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108540;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GTMMHmR1/uI8RQPYL61sXdzN9OpJJuFG0WvKyzmLQX8=;
	b=vlRkiw499/aPJkP96QnIUCmJaxOeNnbG+PwrENU33445NA5bzApJ0lXyg/JPa81xatM5
	 h/14JbgXA8DMN+KV8UZymlR9+W+exzhKipDQ7uKzyiBF1AO6054LXI3o0kX94aU+tYO9x
	 fk3ZVI+FqWTHPc4kVgRS0nHlxjxjXGuxGZ8tBtX06TdnLQXdKO/gDsng+1ParyOQiiAt9
	 IYUxQGRdCj0EvNtvuNc1Z5XZrVybepCyhSgSX+I0tP+txoIt0HCreT0KhrX+K+VccOg3k
	 muHxpwjJtGA9coukv0MdorvE1sRi95HJH1UG50RHJ+azIamI2Nf8xlb3t0PKOUXKmag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v3DGmdsK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.34
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011034.outbound.protection.outlook.com [40.107.130.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F66606A31F
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 10:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F66606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v3DGmdsK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WblCK0v82+zYnjMjGGnXABqTj6IIsyZ8JtqeFoMaZfWqbcAYwFBPdlP9JhGww3I6kaU8oO+WqEiRw3ekwt5VXvws40xmyv9G5V7enBOWnQtwYobI8MJ79dhc/eR1+nLxdy/YYTh1By11yYKkhUrTFjIh+z31WUyJ5bD7NXBvk754RYkToE7UUGWU2NY91nRZDQsADTFu0EQhbJB0nA1G2M50xBWhI61I0sZVoWPVn4oyjGQ2oswYbZbu5yGPYUJKQq6ZOy1madbSPkQosdMBn9JpufHu0cgsjtu//4VjkFYSrrpYMa//2fmp6gMeDmV6BX82ePjj382L5b1+lv0WZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GTMMHmR1/uI8RQPYL61sXdzN9OpJJuFG0WvKyzmLQX8=;
 b=CgmlKUzh/VTG0Qmu5f+30kGd54Rf0DO7MXCLvj8turOK+SYlkdRZJt2it9Ohe4zqXkq/6vOpZJWR/l7sbw7BOJ5mjAXsW1CMmiaa4q13nzLsEKrHqyb9O+7ctwdXUA21ruaSxd4xpF6gLDoi3O5ElTO8qkaxXvMFWJC/HqzQCP42fAe6Y6FnkIABO3JoKgyVquhBeeFFDizhDd6ssHTX/+4nNE9n/q+Atece3/PnU3ifDEqtZIi3cF9tqJUWEsOXaiFoWgYEii7V2Gm2mBRHo6fSwNlKnYMZbdHPDFRwt6P9l8MBs4VY+CXYzyaw954KU8gepcGLmJZBuXxqr773RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GTMMHmR1/uI8RQPYL61sXdzN9OpJJuFG0WvKyzmLQX8=;
 b=v3DGmdsKG+dfbVQNa021g0G23/f4CGW7sbfoGwyPMGOVfM8InAUDNleS2Dhzo9s/n6qIVdrQm/+fU7OxDdRxAzL+tQ6DOeIk1ztncpb4VDMP30vauMXa1gCQp3V+PwNdBsosZLd/cjtXXvVmvL/yjNUecgehEJU4pN2nbkWeKkYL/DDa/9Sf/rHmLeBRNpus3vX5GmSKcLfj5yYHRZOW/KOYWwYDc35CIcP6badFIo0LEctiZw+JlaP5tHdB0EA6tr5Y1nrvLsgtKxxvO43/qKnPMVkQRL9yAvrXHSYJpYSeOq42JOMl7GHKcDJXrkZ8O8UhkgTcFBwaN5Tye58nsw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by GVXPR04MB9849.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 10:35:35 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 10:35:35 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Thu, 24 Dec 2026 18:38:10 +0800
Subject: [PATCH v2] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-pci_wake-v2-1-9f7f9d86029a@nxp.com>
X-B4-Tracking: v=1; b=H4sIABH2LGsC/23MQQrCMBCF4auUWRtJBmwaV96jFKnp1A5iEhKJl
 ZK7G7t2+T8e3waJIlOCc7NBpMyJvauBhwbsMro7CZ5qA0psFSKKYPn6Hh8kuttJa4NG6s5CvYd
 IM6871Q+1F04vHz+7nNVv/YNkJaRQUpuR5rY1erq4NRytf8JQSvkC4hCVzJ4AAAA=
X-Change-ID: 20261222-pci_wake-8b577929078c
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, rathodpriyank@google.com
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
 hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798108712; l=3092;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=J89BXhb0bLI76XzWrq35QtCAFKOFkdsqRbdciteF64E=;
 b=ph0p9P7ReIqf2RnmR42sqkiM41GGpY3buUr9RcF0zAocen0dxJ675yfFjXa0jczKZrJXC1X3E
 eNlB4Nl/e75CtDV86G3hdxNyomkIHo1ImduwoBNF1s4DWvT4GvojUou
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SI2PR02CA0024.apcprd02.prod.outlook.com
 (2603:1096:4:195::18) To VI2PR04MB11276.eurprd04.prod.outlook.com
 (2603:10a6:800:296::7)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|GVXPR04MB9849:EE_
X-MS-PublicTrafficType: Email
client-request-id: f2d1003e-8b00-4cdd-ab75-5c36c829ddbe
request-id: 662be024-37bb-427b-d3bf-08df61a9a46a
X-MS-Office365-Filtering-Correlation-Id: 662be024-37bb-427b-d3bf-08df61a9a46a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|19092799006|1800799024|56012099006|11063799006|6133799003|261009223027099003|18002099003|260925021911599003|260925022911599003|261028144727099003|260925021311599003|261026140227099003|261102130727099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QSTXxK9mxYp7kYyPza4wGO7V1fXpD3B+82Em4QMkw2BlXDGaV+PRKZ+gomcMhVEOIdDLyRBs/e2l3x7vRn7IUF0cBWsNNxi+cretIk7Txgutrp5z60W3eikLnjFr9g1+8IctmpmUr3zdV0TVx9nczd8CXizgscCn2y5Ol/rNvZvUGkaDo9y9aFv/h2hQj9ShCJng5JyQDbL0c7DfPDp+U0l+pvfPGzFXSfisYDlNiYGIKgZ/La27GEHurI4/nfUzes7VMnWU/qnZCUq7lTk85nUZUNQHjMGup549z6EqXgrwWW0203oZBMeO7TbXQwiFxgHfNVWj5iLrb1VwYq1tzPRTTRBVQzD1fgQ8yxoCAHrV83q8ByIbKJqJyyZyfNGxyPbLkYUWeV5fklxBbJ2hsYQeYT1CcCUgce8UPE5t5rHzZFpXgRA/uaWsMIrVNvB+ihlzQl8qaXmgJZX6o0LjWHnL7pkWbUaVEmMDxZCq1ehoa/MAE0kTDsUoeGP1dP9u7CnRc5AwddV93SK5bn7g8PCjGZagpztBATduUDHlDqlqrpa3ArzUaUcHlK3eaHY8nuWGzPqtqZiO7vHRSr61Fc7WckO0aXE38TPCjDsQOEgYb+a1px4E3kto2/6n3shq
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(19092799006)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(260925021911599003)(260925022911599003)(261028144727099003)(260925021311599003)(261026140227099003)(261102130727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MzVwL1UreUVnRXNqOUZ1WXZwaW4rTWFFVGNCa1ptSk9TMThTSlpSZ29pTWVE?=
 =?utf-8?B?c3JRa1FFUkQvYnFpb0dQdFFycnQvdnpxTHNDdmgxWk9uU2lWczAyV3RwczJW?=
 =?utf-8?B?MFZvZkU3blQwdE40YmxyOHhXNDVJanc3ekViSk9GNEJpb0tPSUdFSytmeW9D?=
 =?utf-8?B?bytMTDFWWitCVXFWZFB2NXFzQTg1Q3pBTm1JbGJOa1EwK09XbzhHSlNKTEZo?=
 =?utf-8?B?b2tyVTBlRGJuU1pjbzF4bW0vTmtZSlBHMU9Ka0dsVCtYZnlhekhaMlMvelc1?=
 =?utf-8?B?bTZET2JpWTJBSWpjTUx1RU9jOHNzamUrQjloRDlBK3F2TEVvMzJWR2tEck1t?=
 =?utf-8?B?eXVoci9zc0NIQmMyT2wrejFXRmEyTjhkVFBUbGZPbDk5aXBPZlVxWitJWm1x?=
 =?utf-8?B?cUdWK3RMY3duVTlIN3dQSVNMWnZEUTBvL3NKTUhUZ0NQQjNwQzZYSys3Y1VQ?=
 =?utf-8?B?NE9iTE05czBKdFpXTUFneHNTSjZmZGRGeGZ5cVljNWE3Wm1XeWwva2YyZXlT?=
 =?utf-8?B?K0VBbWIxNGRFZFdYUW5tSHdJVEFxeTQxNEZ1TzBlVTdvUjYyenpPQ0h1WkVU?=
 =?utf-8?B?dnRjKy9wc3JDc1VnOHFqUDR3OXp5U2ptUEE0OUEyRHYrUTFhQ1VOcUEvMWVD?=
 =?utf-8?B?bHE5NENEcFNOK21MeEVPcFBCVlUyR1dWNlpOTjJrTUFya045UWgxckYrL0lr?=
 =?utf-8?B?WVBXTXlNN1JOMFRSQ3RFcWYzVTVNVHF6U0JKSkFHMUZ3VlIwdnptQ3JtWk9J?=
 =?utf-8?B?NVN5L3B5eHdjdW1ueGY5TmwyK2RmWklRbDVXTVNEOHY0TjcwdEJPczJMMVI1?=
 =?utf-8?B?b1NMNnFyL3pCMWJMOWx5ejRhQzBPLzY3Zmk5cFpDcmprY0ZkcDFTSVVqT0tw?=
 =?utf-8?B?dTNkRzBFeUQ1TDdhTkpTb1B0OTVhWDVmVmxoMElhRjhSdnNkRFZKMk1iSm9L?=
 =?utf-8?B?cU1TSmhlQ2FBMzc1ZGFnMi8weGdvMzRzQWtMSnE0aTk4Y01nTXdXTmhqOW9Z?=
 =?utf-8?B?dEs3Z3dFUTh4Z1Jwak5lT1g4aU9iOGhobVdOVkFGVDVqYkthSy9sdnR5bGly?=
 =?utf-8?B?dkRicUcvdFZUOVVabm0vcE45L2hBZ21GQzgvYmsybU1hTWFrd1ZNenlUK1Fz?=
 =?utf-8?B?Ti9zQTRicUJDNDRHTG1jZ3RFaUYrUHFhS2hhTjFjclRYU1Fmc3Z2TDFYeFRB?=
 =?utf-8?B?MVl6QU9VWWpZSklqaC9vaC93ekZVeklYSE16ZnpWYzFFaGk2T0orU0I0R0ZX?=
 =?utf-8?B?bVdsRHJCR1hzYkFZYjBkS3hZRmZUWnpjeE40QU9LeVlJQVBNWkNQeGZjWldt?=
 =?utf-8?B?NmF6Ny9lQ1N5VUo1R2plcEpMY2RPQlBPazdBVlE5bHgrTGIzM1RWc0FockN6?=
 =?utf-8?B?TUNVbVB5WUdqaHlmeDhXSTZUK2pscXRwUjZTcjkxY01aQ2tWQVlCN2djSHhK?=
 =?utf-8?B?R3NQVHJJUSs0RzgvSS9DMVY0YmQ3RkVlby9Tb1JuU09uWUVLTkNCemhyZStB?=
 =?utf-8?B?K1ZHK3pDdUhUQzMzTE9icEZYV2RpMkFCVk50cDlhRFAyYzRCNnZ6eHoyZkJK?=
 =?utf-8?B?VzNFbXY3QkRPd21HcmFUdVFReHU5SlhDYlNZK2Ztd1NZZmRiK3lwZVVtZktU?=
 =?utf-8?B?TWJVcXNpenMrN2k5NXhQaVFyc3lXTEJqejFValdUejFuUkdod3BkdFFybGFp?=
 =?utf-8?B?ZGlsU0U5dTJZQ1p4REZGUzFORnBoTjFDSmVDUXBTYVdRK0c0RVJvalFLZ29Z?=
 =?utf-8?B?VmlwVEU0VjhCSjJ1RzlwVmM4M3U1eWI2eFNMUXovakZ0NlhsOGJiazRmYndL?=
 =?utf-8?B?d3d6NFA1REIxcFJFb3BBUTF0MVkrSkw0dCtYLy9lai9FQVVubXlTaXd2K0Yw?=
 =?utf-8?B?Skc2aGRJZThXWGtlTk5pZkFBQTFuT2JKR2hSQjEvckYzL2VhVzVhWm5ZSnRK?=
 =?utf-8?B?NGM0SUdKMHl6QmJVYmNDay9RRFU0d0tqTTFTOFhEWDBwNW1jN0t6cXUwN3NN?=
 =?utf-8?B?eW9tQlVXZkw4WWIvNlgrbDVWSFBNaW8yRCtoZ1lHNjRDNlFKRkYxcVJrMk5v?=
 =?utf-8?B?SEN5K2xua3dPc0dJb2JNRFhTaUFjOE4vMHJlbUpqY21EU21iYnJnZk1uc1dm?=
 =?utf-8?B?TXgzNVRGcWNPZDdjdmpkbndzb1lvWWtSMjBQa1BPczArSTBXODdHT3ljREV5?=
 =?utf-8?B?eG4zbFJJcXZkKzFVMFkyblFZMnRBaTNUd2RqYnAyK2VFa1dLMHJuNDNpOUtB?=
 =?utf-8?B?SEpROW1kNVRKSThsS0NpZnV0dE9VUEN5ZGJVZXowV29NcWpWSWw5OVBXR0VR?=
 =?utf-8?B?N2p5UVpYcjkzbkdCV2twMmE5cXlEVFlPeHpvSmV3VHY2V0xkMUc0RjJxbkVy?=
 =?utf-8?Q?4rRHX34ktX1yJmXrPIhn6yqUsRdEzVYIkls2C?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 662be024-37bb-427b-d3bf-08df61a9a46a
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 10:35:34.9448
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GvbMPQiGMcnwVO1xMBpbPSs8azOsOPBlq4KdXs3tWwYiBh70VssYK5MvUPFCRiKxqbOLJzvzYo7lWxPr4x3H2RmFcCR49Hdqzi4v5IEvYcKbPdwVEr2Ivc3IhL9+lDka
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB9849

From: Sherry Sun <sherry.sun@nxp.com>

pci_configure_of_wake_gpio() stores the GPIO descriptor before setting
up the dedicated wake IRQ. If IRQ setup fails, the device retains the
GPIO until removal and pdev->wake remains set even though no WAKE# IRQ
is available.

Return the setup error from pci_configure_wake_irq() and release the
GPIO on failure. Store the descriptor in pdev->wake only after the IRQ
has been registered and its trigger type configured successfully.

Fixes: 071e245ab749c ("PCI: Add support for PCIe WAKE# interrupt")
Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
Changes in v2:
- Separate this patch from the V1 patch set into an independent patch.
- Use if (!dev-wake) instead of if (!dn) in pci_remove_of_wake_gpio() as
  suggested by Priyank.
- Link to v1: https://lore.kernel.org/r/20261222-pci_wake-v1-0-1079aef6697d@nxp.com
---
 drivers/pci/of.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77..83934ad409e1 100644
--- a/drivers/pci/of.c
+++ b/drivers/pci/of.c
@@ -589,14 +589,14 @@ int of_irq_parse_and_map_pci(const struct pci_dev *dev, u8 slot, u8 pin)
 }
 EXPORT_SYMBOL_GPL(of_irq_parse_and_map_pci);
 
-static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
+static int pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
 {
 	int ret, wake_irq, irq_type;
 
 	wake_irq = gpiod_to_irq(wake);
 	if (wake_irq < 0) {
 		pci_err(pdev, "Failed to get wake IRQ: %d\n", wake_irq);
-		return;
+		return wake_irq;
 	}
 
 	/*
@@ -616,7 +616,7 @@ static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
 	ret = dev_pm_set_dedicated_wake_irq(&pdev->dev, wake_irq);
 	if (ret < 0) {
 		pci_err(pdev, "Failed to set WAKE# IRQ: %d\n", ret);
-		return;
+		return ret;
 	}
 
 	irq_type = gpiod_is_active_low(wake) ? IRQ_TYPE_LEVEL_LOW :
@@ -625,10 +625,11 @@ static void pci_configure_wake_irq(struct pci_dev *pdev, struct gpio_desc *wake)
 	if (ret < 0) {
 		dev_pm_clear_wake_irq(&pdev->dev);
 		pci_err(pdev, "Failed to set irq_type: %d\n", ret);
-		return;
+		return ret;
 	}
 
 	device_init_wakeup(&pdev->dev, true);
+	return 0;
 }
 
 void pci_configure_of_wake_gpio(struct pci_dev *dev)
@@ -647,17 +648,20 @@ void pci_configure_of_wake_gpio(struct pci_dev *dev)
 	 * has no retry mechanism.
 	 */
 	gpio = fwnode_gpiod_get(of_fwnode_handle(dn), "wake", GPIOD_IN, NULL);
-	if (!IS_ERR(gpio)) {
-		dev->wake = gpio;
-		pci_configure_wake_irq(dev, gpio);
+	if (IS_ERR(gpio))
+		return;
+
+	if (pci_configure_wake_irq(dev, gpio)) {
+		gpiod_put(gpio);
+		return;
 	}
+
+	dev->wake = gpio;
 }
 
 void pci_remove_of_wake_gpio(struct pci_dev *dev)
 {
-	struct device_node *dn = pci_device_to_OF_node(dev);
-
-	if (!dn)
+	if (!dev->wake)
 		return;
 
 	device_init_wakeup(&dev->dev, false);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-pci_wake-8b577929078c

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

