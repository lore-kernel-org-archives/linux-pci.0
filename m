Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910236;
	b=5hVwdeMpZ4pmOPKdl6wu+br4lLOvnJTUZgzpDWO7/TAbxCwzqWnQ/0B6tYnNpCEB3Hgb
	 RnYuiDxNp3nPPSr8deBmB4jcsOvi1L+Y2DXDwY6+AKYIqZ/o45+lOYwpKpX/vs2QZQSyu
	 STZGfJdaiLIe9bVFXE7fFdEJPYbkAT09E2bVsTthlBXIkVq20CBEooo3Iv0oNHW8lAout
	 i03J1kzaI9HcCFCQVD/PJPPYICstqTozBjhZdiGuQul7VqQJgdIKra9iedyVyGhUx57+Y
	 oCteF5f4/3gS35mSXS5rAgGX7uxspoKkwCVOjTs3c3HAhPBIURySDJAU6y1RW95dxnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910236;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=nsjSEdrT4mnF/tcJxlJEAUMidHy6Ay+kBLYKm00IH9I=;
	b=ku0dTQTHsEb4mS1QgG/f8CHvYH6tGaHjJRshi5I391BVeRCSL7AVVchuRJqQc5CznFTt
	 1sZDHAKdaSOzyvne1EggOeI6NSmTleC1SKt19p3v/9WOew8oWMFhBDz2GlkFOOeNCn/d5
	 JbAg1CQAImUNkH6aqZJ6ohWaXkloIMIq5GtLX6MwsEtXwG1Ef2VZioMe9I9NFAq17ZV3+
	 wWJevqQxTod7/bOIvjUsgWnuNpNGVIy7jUBg3IefWpuLb92ByM2vJ2bpuPETiyaLy/BQg
	 IRJy+MUEO9QSf/bsl7RuP+T9fPzMduNHjY919vsg+dQVwtp0P79fJZ/fxt57CuqG49A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=B3xPf77h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.57
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010057.outbound.protection.outlook.com [52.101.69.57])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ECB606A334
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2ECB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=B3xPf77h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pfe8SNBAieVqMjm+vBCVayg40GFeWhUvBpMPEOo5TOZn+n7EF9GjSMdGm7LAkTN0CQo+x2Ca1NP82XeZ5FlFFWYQ5U34uXiFIOJZtpoDGKaHtyMKITKpg4B12m/x/yHVUJpnE3oSiokQUG999S1eZp3DauLEkY2S9WWTdnvc4ZncPXHd10uV102CoSSuRO+HOSN45SPvELvSsV8CJx/jSMoefcIgpJZUSyBiu8hzZFP6cv9XMVAwO0TcT7gV2pNWgSkWlZ/Fif/aNQGsMrQXoNcUegUlzpbz6VEXzoQEHR9rF6x0T6fCsKncNf4I473qZzfGRiv7747kvSdpHyB/UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nsjSEdrT4mnF/tcJxlJEAUMidHy6Ay+kBLYKm00IH9I=;
 b=KOrD5O4CgWBzrU5jxH7/3jKhB6Xfnn6+VvmQ04aExGIiLW/3Vgj9At/tTFcev+tybZHekOKXDH3L5o4g307Hloy+uODqdZIjiBbFpcMLhqmmcMzzTpi80G5Hlvy+aaZqpu6oqPt6rGYm3heo6cjVwafKxDh9BmdhRkc2BEZ0NSgI7nUUWbDLV1w2Z7+xQrWnsZiqEET80ZuFySWr7C+t4uP68tUDjXZe47+NkohPjVcKhn3M6gvVnSxLaxiekMOoBXBskxxiM/PlEyp6MDrDWhh4xJhs2i9zjArWBdfoIvg/9ljtRD3Op2B4TW3FRlB4qJq9gB1hMjVVd3uMmGImEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nsjSEdrT4mnF/tcJxlJEAUMidHy6Ay+kBLYKm00IH9I=;
 b=B3xPf77hh03hGr8TfwoonngB8m64ONoSGrZJwsQx5mPsQOq9EHxbqnZpgBDDKCS6ML7bTH1puMNq/XTWjoYtAxq5j4WVBwDNGJBL+cH02DQv7oiGPDFlOBpFO5Snci9nCM7kqPsA3DwdayGoivBMjxgxsDZ8TXhldW8H60Wrv6aI59NoK4mcWkEJbP762IkpqoyDleGCg8f3NmPBW0lmcb4Mq6dWYPgcn+Z1YbdPf3zmAAWQENRVSVVPn5PS8kOhAk/G/FAFbwQWW6tuYFtwGJzVMbR8FGlO6C+lSFlU1fHlwCuEUjL+f3fVtWySOy/oTKh7VvFt3hnFZVBr51x+DA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by AM9PR04MB8873.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 03:30:32 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:30:32 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Tue, 22 Dec 2026 11:33:06 +0800
Subject: [PATCH 1/2] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-pci_wake-v1-1-1079aef6697d@nxp.com>
References: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
In-Reply-To: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
 hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797910406; l=2515;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=UoWNVM68fpYP+4RYj0zhQwL+SlMCnZdUK8BVuQWTuDA=;
 b=NxYUQkw0ypKiVu9kmWxsdUij3d99VTRYbCj1IwuZzM5Ph9qkEZ1HdLf4uZGaGty+I9+c4HDvl
 63xFkwYB5yjBl6UTVMkwRazTeXHTTd/JKP5CLHFXGKQGz47kuXE3Cy4
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0017.APCP153.PROD.OUTLOOK.COM (2603:1096::27) To
 VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|AM9PR04MB8873:EE_
X-MS-PublicTrafficType: Email
client-request-id: f221cabf-c2a4-4b96-9415-ee69e0551ff8
request-id: 3cc48177-0cf9-4392-8a37-08df5fdbef0f
X-MS-Office365-Filtering-Correlation-Id: 3cc48177-0cf9-4392-8a37-08df5fdbef0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|23010399003|376014|366016|11063799006|56012099006|18002099003|22082099003|6133799003|10067099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	YP4t37EbRZsyR6ntKCc0APflre4DTFqoxRHlL2gIFWs0G81CTTobgelf3fcjLhCTwX/Zh6v3nq39WRm7+YJQ0U8zUsURngsMHceAqjXPgVu7EsDSvzC7zqkBXflyFt1YVOa/S8kXyYavwmoxdFo3FjYsfj8Jh/UvelOYnx3qIt1rtFSnlN1vx3i3DNcNA0jcqXIKD1Y2H6b6MrhW2+GW1mp5fpM+Hl1pXgnvD+Uk2/uzP0hzQtzPzsWWRpu2l5cdXj7dgzVswucIMFQe3MNOba9wNXbSzO2atsOryiSnnVzLdIDgYJEp1wOJeimEmqAluYJgE81XWENBn1NU8hwFTPPz1qMqy6SccRblLS9tq/l4038MM+BnJpxvwsa2Dzp+j5gJR2C0nJ6BOeWdgLoIL3DXQeQbjsi+5GucOSJiWk6tVIDVDvXG3V5Ru7zI7zPN4vmBdMLRsbtHW0+ESkRoHbsLS1/EY1QjNWQiG/EmK+A19euuJOcv0eihpUzXvoGWjQ8PMROA+DGW0I6BYJmzV/YqUv8NM7Sfu+QKmkxQUPu9yq3G6cYJF6FoE7LMV7L4oxQcdUs94rJa3eKw7IDhVGMSmn4fSi5988Wp+UzZmfO8cEzbLbqq9lMTtyPOCY3Mo0WGHXe5Wgdnj17tURIkSEF3CNdqlj07OZBfck1yhDg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(23010399003)(376014)(366016)(11063799006)(56012099006)(18002099003)(22082099003)(6133799003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QlEvRkpVNk1UTmJzek1LT1JMMHhTZTViSlNxOTgxL3krOVFGZnRFWFJxNnNY?=
 =?utf-8?B?eDlKWGQweHhPTTZPYXgveUw3SGNiUXJWd09ORDBKOXI3MHB5OGZWUWdCdTEr?=
 =?utf-8?B?VlBlOVhXdkRVUkFSa1h4b1Y1eUZIU1ZOL3MyUTUxc0xOTk1xZGJsOGl0WWpK?=
 =?utf-8?B?cU9lS2duRzdOUmZydk5HUW1BWjJ1RGp4R1FpSFRnc1ZIaTM4NUt0UW9ueVdL?=
 =?utf-8?B?L1FRcWFrT2pKdUFIS1FYd2xGaXVvVVVxSTJjN1VBZy9RK2pCa0gycDAwNEFT?=
 =?utf-8?B?TXNvTUh0Tk1QVys0b1c1aTVZK2JSOHIrS2dMdDJLeDB5emU0SHdoeEtNa1Fh?=
 =?utf-8?B?clNTUnBOQ0VqWEpjMzVuVmFlSzlGcis4SWpNN1RqTlpTRkczeFdzSHY3TDlT?=
 =?utf-8?B?VmIvS3dBYTlOQXVxQTNBK0tXd2dQRktWVzdzM1J5OU12aGtReURXa0FOYXZv?=
 =?utf-8?B?UG9VM1N6V1pSR1MvZnowWUFydHBIbzJsZGdXM3MwOHNCL2d4Ky9OQS9JYVFx?=
 =?utf-8?B?YWtYSkpsWktIMmY4dE8waDJGK0tUYjV4MkJDWjNEWjVpRzFMTnkrMmM3NlZ0?=
 =?utf-8?B?clJRUU8yWVJQV3E3NE5PbTMxTitVT2tZL1RpV0JZeG1LVlNDUkptL3B5aUFT?=
 =?utf-8?B?WjBhd2NXL29kU3BXYzFjUmlrWHdtMWJtTXZMWFdWNUxSVXJnOG9QOEhvVWQ0?=
 =?utf-8?B?b3UwZmdZdnNYTFpDMUZBZEVLVCtrdEVOaUZyQ3YyeFB1WC9xUGRJYXpBV0pP?=
 =?utf-8?B?dkFYRURuMHZpMEFtM2VCanlIWTVidTlXTzEyaTFZZURCeGNJZXRwTTUzRGt5?=
 =?utf-8?B?NEo0ZzRjT2RvUTZJS1c1SjFTdEo0S0tLRzlwK29ybXVXUnlHSjVYTTNUNTdj?=
 =?utf-8?B?eit4c0lva3lyS0xoSGZxZUsvQlBnNWR4YkF0U1JzNU40MEw1MWpMbHkyUnFl?=
 =?utf-8?B?RFYrcXo3dUJocFJpZGZiMStndU1ja1J1WXdCblVTOUw5R0xMVXgva0htUi9a?=
 =?utf-8?B?Tk9HS1doTEhPL1BYNGJUMm02MVg0M3c0NXJYOVY0alVFcG1ScTBnbVExc1VK?=
 =?utf-8?B?b1g5elJGSCtLYzNrbUhIelYydzhQUndEdVBTUGhrRkZxVDZ0OElTKy9RclR1?=
 =?utf-8?B?S1pzV3hwOTBLS2RWQTZlQ2lyRFM3WW0wc1lYaFJLQmlFbExpYWNPTzQ1QWpH?=
 =?utf-8?B?czNZd1BCMitQYTlUd3F1TVZVZ0d6SFljNDRBKzhjaDVJdFJtSUFJY25sTlMz?=
 =?utf-8?B?ZjgxUGJPRFB5ZnZ3NVhtQjdFRjN1RVcyaStEb2RsRjRySmlTbzk4YUNTSTE5?=
 =?utf-8?B?cjVqam52YWpDbm56dlVVOU11djBzWStpeGllc1N5cGpFUGtFaG9FZ3lhaEgz?=
 =?utf-8?B?dzFtZFI3RnZhSDVmbUJ5cExFcDNOdjFFMGV6Y1ZhZ3BZTTM5V0szdUl6cENt?=
 =?utf-8?B?aFVFMnhCT2k4dlZOdm9xbW1OakdpR1hscDJIV3lwUTNCZzZUbExNdS9Na1Js?=
 =?utf-8?B?V3Y1MmNsSm9uK3I1MVBURG84cE1mMUE2TjhFN0VXUUlrNDU1anpTV1hNMC94?=
 =?utf-8?B?aUNCMDJQZ1Y3NUtQZEgxRXMybnhzeG4vM1luS0R3UzJDSWQzQzFPVFh2d25l?=
 =?utf-8?B?c0ZNNFMvYVZucWZZcGNEVUpiSDJrbXYyVHdURHB5eldPVXN5N2FwR1BUbUth?=
 =?utf-8?B?anArUzViYmJ4VnMxUFc1M2hTaUZUYkx5VUxDYmtNZ0FqNWdzY1kxTEo2T2px?=
 =?utf-8?B?NUovRjhDWkxRcXM1eTB4eDNSQ09SUnZlaFNyaXk2S2xiaVhJS3FDYmlZdUFB?=
 =?utf-8?B?cXRwbHNEOHp1RmJ4VTZEYjA1ekppd25SZWZ6Nmp3WDkxMEVML2J0UE9CeEhK?=
 =?utf-8?B?czdibTVpNmg1K2hGY2NSSHdNSDZCR1V2YndNVFlFRnJtN1B4N0lqN2xDeGpo?=
 =?utf-8?B?UHBKUHVPbVhtOWZtdDFlMi92MlF5dS9RRFdpWVpkaUV6QjRyZ1VtTFlNTi9W?=
 =?utf-8?B?NWpSVU9ENmk4Tkd6OEcra1JxK0RjUFl0OTQ3OTZhV2hON09JT2NDT0lsN0Zr?=
 =?utf-8?B?YVppdEp1VklJZkttdmZQa28ySWYxbUhOMHBYYWZXVkdHYk1sOVl6SE41OXpX?=
 =?utf-8?B?L0YxMWJwK21qMmJIL0FYQmNzc0M5U3Y0MkdhQ3ZZR3pCZThiQnRPeTlicnM1?=
 =?utf-8?B?L3RJVUxYNk0wajcvaFN3aUFPcnkzU2hCUjdDMjlyVmJncHN6NjNTSjJXb1Rs?=
 =?utf-8?B?OU9UYTY3alNoWmRSVDRKL2VoK214UFVmZHhZSjd6bWtGU3F0WEdGeTR5eml5?=
 =?utf-8?B?eG5SbkNzS2R6ZUdMcjI4NEkreGJNbDZvVTY5OG5PUjZObXhhY2E4Y3UraWpB?=
 =?utf-8?Q?xcdmi5yOkCIBaIdEIj/R01R0KVGbk+fYjXHQr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cc48177-0cf9-4392-8a37-08df5fdbef0f
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:30:32.5008
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6vJ+mI2Xn/sNSnpLNLJDUqpICoq03foSiBJQ03bYTJhehuZGojNk4hvnph1K5Xb6++RZoNQU9IqxXJbpPswugQo4R8M8i4S9yKCST5RBgvPlYOIMh5h19QOBt9g9koW2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8873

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
 drivers/pci/of.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/of.c b/drivers/pci/of.c
index 03181e472f77..f1e018681bd6 100644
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
@@ -647,10 +648,15 @@ void pci_configure_of_wake_gpio(struct pci_dev *dev)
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

-- 
2.50.1

