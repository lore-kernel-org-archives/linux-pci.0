Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910234;
	b=QyaXRK2hdBu0Efh3YdC1pamC7b87IQxPYvYl3+gvAeKIRwz9Bi1ydVY6G2gUzAcppwTd
	 9+viko1ScVK0TUKHWBxrpJBZ27mByYgNC4sDVC8zszDQSbvU3IQmDKV5uTuNXTNb62Kx+
	 hgok4nV05gWFQYSnPWmleTKRy/FJci/QTj4dwbhvKePCZhBxvpI/wPp8Jw+zXaBy7vf4p
	 tgYKgcP7gW3tQ6tPaou4NMRr0WE468zmj6MAdR0L8qlbjE/wiOWAiCoRTybBHQ1lYk5dM
	 UKjpR99nATOHOTxItRCHq3+Kk04F4r1AAf1SyFijaVdEqIz4C/vW+bp9wRfbSP+roFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910234;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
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
	bh=YFosY99T5eXeNBROhMwyFcMh4HX/VWAOdCggKHoKwQg=;
	b=noMsOZtM4BU2A2RF4Mu3ZOInHAkv8A+1PMlcAnFO0o4eVqWQuk2FPPa/z0BoXY2EZMbR
	 QCKDlSelYAdsWQ5o+1ENd/xyu8ZCA7T4whwOph/L9Qvajx8VlRpVNJvOoJ0DVs3W55f9Y
	 xzfbhclE+Pj1l6kvYvW4ebFMxgSb2iqpykblYCJEqpUAhPlcNd+YdECIYjp6a+pqUzZWd
	 JqxzTsB2I75KGv5dXQ/tIxxMFuZS/xRU/cQ482OgvmS+cgX5482+Sfyp9Nh/7NzAyvtAp
	 9f4gWoiC2g7MECMnm9nnf+OAr7+Nj06NBTHxbfL0mTzkRQKYpCI7AhaLunLi6XWKzQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EPxTNjDZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.42
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010042.outbound.protection.outlook.com [52.101.69.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CABB606A336
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CABB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EPxTNjDZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3KdtiaCyoxHnaTW2TzWfiSMjtsNEvjlv8RpR9G0VoR6lH4VhTEMZu9b1qSIkWD8CP4Zlbf7/lsTKk/1vyjIBnpaiwD6+TzPSzNrhV4FCGPlLmvPrzQclhQlCQXfvuvXEGfP9hhEdwFDL+y2xkCZoK3rwuUfZbqh8rtbLE4yJ6QZScdYcAc4cf1Kk4XB6oCxrPtt0mOtdOvCoPlEHk1/t65ixy8odQA9KcjZ+62YTwg/f4sZqMYXTTqtJ0vVy6mL1r5PXy4kyMB3ZA4+gPh1EHGMhr79JwrnXqhO/FZ3aPD2c+pO3/BY0Yn40S0Uw4poDNgpTjsE4KTwWkPHMVQyaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YFosY99T5eXeNBROhMwyFcMh4HX/VWAOdCggKHoKwQg=;
 b=bJo8Mv31gt41dvIo43G3BtkNfw5sInKpz7ZFpgp/ZueAkz1rLIkSFQ8zTHVrUM9FFF5/ZuR5+ncf3OUBS51rj0UTClF0x68OVL7CiPn4UBWhBllpcImbwosGoZKyiAYY4v73Hz8pjM6N5QG7zLIPvjmyKRkEGDSGogntQp+w/PJ2HgGXep6hsk2wX6c4YN6OdZsedr3S4rvioFwmxUpmnCwiDYBiIC8ZN93B8hsK9pg2mFqiVhWmsC3gD2/ES84SGq3QEOpvEO+ScA359lq6FnwdSvJGps4ZDBJwJQ4GbcT0g1nCC9eafV+YEXd3Ql2V5s9IeWt+qwXOgql1SnMkGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YFosY99T5eXeNBROhMwyFcMh4HX/VWAOdCggKHoKwQg=;
 b=EPxTNjDZtIco8FhxBUednyzj0Wc2xcnfkDY5IcM3YYR06nEFLS7DKK0HKq4NlYivjDm5iSaTy49hWfehCT6BI92lEcIC9wsMApO3X41EC0ETGubTEqw0n7a6zlG4vxsU2KFEnKDBIjUy5kBwhBysl21GZdeW/BhtjOkYmBRDcd+CcXFLKZgfzaSJAAPKGHukfoQYtbPbs6ObJH5GyFZOtZczFjVGI5LhawV5uQhpBNN7D/rRF1sE/OsTXZJ9tILR0qtT2bsnKuu9G7Gz/dKuigPNembBRUJ/uuki9MztLkc1CjrB5H4aZFTvDBU82BFTmDEv3N0m3dXyDMrfEvJfEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by PA4PR04MB9687.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 03:30:27 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:30:26 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Subject: [PATCH 0/2] PCI: Fix dedicated WAKE# IRQ handling
Date: Tue, 22 Dec 2026 11:33:05 +0800
Message-Id: <20261222-pci_wake-v1-0-1079aef6697d@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHHvKWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3YLkzPjyxOxUXYskU3NzSyNLA3OLZCWg8oKi1LTMCrBR0bG1tQD
 fTaq7WgAAAA==
X-Change-ID: 20261222-pci_wake-8b577929078c
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, frank.li@nxp.com, 
 hongxing.zhu@nxp.com, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797910406; l=1380;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=X4UYjlMwjLn7+8IL1jR3f6MUngNJe7/l6V6l5kq1jrU=;
 b=zaQvbVgGFDxqLTgIMME6U06eljMDHvRLxOguhUu2O/0XYf9yE/HVsCMgH92IoKmdNHpVDl8gv
 7I08IiCqdW3BAIqxnsCumQQJNMfl8efrjPpSOQeyVz3+kHVzOyHIlLd
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SG2P153CA0012.APCP153.PROD.OUTLOOK.COM (2603:1096::22) To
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
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|PA4PR04MB9687:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0a40d329-18f2-40ec-9d4a-77bfb062abf4
request-id: 33e6f1df-213e-4fd5-130b-08df5fdbeb69
X-MS-Office365-Filtering-Correlation-Id: 33e6f1df-213e-4fd5-130b-08df5fdbeb69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|19092799006|10067099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|11063799006|56012099006|260925022911599003|260925021911599003|260925021311599003|18002099003;
X-Microsoft-Antispam-Message-Info:
	s1+KiyW2HRAGpv4XJgQqzcxDep6YHNyPYwywU+3bY0h8bNPDBluBeHP4nA2QzXgG1dl0q9G83x5JbibI0tYt+djUu8/lt0ldKGG9LUHvdawyUDkeAlzX1MeHq5tfmrz0MLsMaO+qS3YyApUpbvidwLq2syR+srVA7I0BXtIfQC5hq4YGUEZpUhCueF7cfprSe8S9LW1w+VmwN6j0359vnH4Iz9Te1PFwfK7FZLgmUe4+3a+1na32YqVxS+X269/iWAYBUVv7SE/OMSlHEb/A60qrsIxJkLXFlvMUduU69E4qtRQ5pbMHYtd19cnNh7180rrUKWRvz+frVIwKAuNsoIThxHHr9j1ZavhFfnmgOLVspAKJUrnkiu5scHyf6F6zcr2RfUXy2uyR97OC+/KtUPrj464EcqEXMCkoDXrYO/lXUQdwG3iO9oCSvADpuVXqz1ObOH80CmujnsIDbhgmS3/ol0jEubuGRhWRXiA25GtOEKpGmxbx0jg1Kc5i1uyyjCNID5Qrk1sPxdOdAh8L4ZXvfVbjpCzpW/fM7LhXyTGhnM+/3CrFP+YssiO0E0+IYeCazdGUME0oghLtQSgGTrbKf4KN7h18A82TChVIBm/+mZGkMHs34+CRyj9ExzuUFptcxngZO2qhjgFU5UKDfD6UC18X2PWEx+i9covsiu4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(19092799006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bndqVFU0NFkrRWJGMEZuMGlLL3pQSm4rRDF6WGxYTU5obi9xdU9PdGszSExT?=
 =?utf-8?B?aUREWUdBeGJNUWprMWttbzJsR2lZTlhjYXJBWFczTHVObSt0VkpRa3JXWVdK?=
 =?utf-8?B?cXF0Q0xTVkd4djRWSTVRVFQxaXE3dzA5UXJCM1Npa1VmWHlVYnVmUEZsT01R?=
 =?utf-8?B?emhFR3NmZFdPTnJvdXpZQWtnaDBSU2hsdHhKc3RjR21yWlVuZ3JkaDVKeW9l?=
 =?utf-8?B?a2JLcHhtRUtMd09taXlkc3FqcXJTUUp0Z1RFZ2REanUxR0JjbWM1UVBMWjMy?=
 =?utf-8?B?QmZoTERSREw4OVRpTEdRU0t0VGNTV3FGR0pOYjVGYVd5R0EvSXJISVRoVjBV?=
 =?utf-8?B?cS9xV2J5ZVFDWk9wRFF3a1J3QWpLYnE0WFllVzRCeG9PRVFtZGJTQVF0c1Y0?=
 =?utf-8?B?bDllNllWOG1kc09lSVdBRkxnbFJQVDNETkVvV3grTm5JWmhTY09pS1hWL21V?=
 =?utf-8?B?azM1TEpSVzZKQkdVK2o3d2dFN3d3VmhYSlB5YVh5Tlg4SGhsMFEyalZJQUhV?=
 =?utf-8?B?TjBzMk8vRmNlZG9QbG4zeTRkOTRUbC9EQ1lOa1VQYnkwcjg4dFJJQVBqUnQr?=
 =?utf-8?B?alBxdUQzbXRwY1RNYmhBaUxIQm1lZDQ5WFU1V3dLbCtQMVdtVWd2SkNrN0Vj?=
 =?utf-8?B?cWZrSmlVc2dCempWQ3lldEZmZjZjU244QjRKWDNMc3RWM1VYM3Z6KzhXY1N2?=
 =?utf-8?B?eTdVUkZSQ0lGZ1IzNHR1d2xVVzJ6emdTU1RNMUI2ejhSczJMMGlKR0VBSGZu?=
 =?utf-8?B?SURVZm56Q0E2dmJvajZzOFJCYkpVOXdnUkxMb040R0dkeEYza01BWlN6QVcx?=
 =?utf-8?B?S3RHTGVHeXZXTXA3Q0pKMW1kdmYzU0RwTEtiQnJaMXJoSENlZlVtd09sKy9m?=
 =?utf-8?B?aGhtTDRNM1ljeSszT0tTdVpiZHVENm5qakt6elNQTnB6bUZGbi9FZndURHFz?=
 =?utf-8?B?aVNJQVU3M1pUZU83aXZUUkZnQUhrSGlXUDd5NTNnVCtjWFRvNHRNOXgvM29L?=
 =?utf-8?B?Y1dvbWFwY3p4RnVHQThEQWVsd08xd1NmaGlEQUxnOFFHaHAySktwbVpKSFgz?=
 =?utf-8?B?bElLMVVra1QxbTFJZUZMODlxa2E2anBvWHpOcyt5WTZ1WHJqcVFucXdXUk1X?=
 =?utf-8?B?TXIxRlVqK3hUdkhFYmtDalFJQmx6Uk15QVlxZlptaFBlL2FuS3lhUnhnT3dh?=
 =?utf-8?B?ZEhSRHo4cWhnRDhrRmJNSzg0RmlUOHFjcHg1NCttUzFydHdMYWlKK1BmWXNI?=
 =?utf-8?B?bmd3bmtvZnAraFVHWnZ6ZEQwNkNoUlhaSVNqUzBScjArdmUzYlgxbVJnWXlH?=
 =?utf-8?B?Q2NoTVdCeVN4cGpJTVpoU2RhbUJIS2YvY3M0c3RsVFAzKytxTWJUUnd1WC94?=
 =?utf-8?B?SDdYSG85eXVEbVM4WmFQUUt4S0M2dC9odFc1MHVDLzlaSmhnRVN1NkJhTTVX?=
 =?utf-8?B?RDcvZ0c0K2JFYTd3KzJpK0ZUaFVRZjJPRzhNZnU1QUo1eWVZOUhTK2ZiTGlF?=
 =?utf-8?B?b2tTQ292K1RCdnNPMmxPT2UyVEszQ1JFL0NZYVlqV29jNFZ2Ry9TRy9Semox?=
 =?utf-8?B?RnBuZFRxc2hvdkJPdXV3dUhrTlI4bUw1aEZ4V2N5VzJPdnEwTWhFWUp1Z3V0?=
 =?utf-8?B?dnl4QWRVbEU5dDZaVmxYbDRHK0I3cTFLWTVzV1lZcGRxZEhUNlJlM05MSFRo?=
 =?utf-8?B?Y2p4STJXSUQvbkhTTGN6U293QXdpYzcxa3Q0V1lEY0kyMnI0NDN2QTdXaTNI?=
 =?utf-8?B?dmpNNkViaFpnK1U4TGgwbm1ITjdBYmhIZ21GeEl1OSs1WWFyL1Q3a2MveHBp?=
 =?utf-8?B?VnJnL2RpWm8ya0I5QTIrdEhsUndpT1VrT0lJOUdNSHgvb2lXVlFaTWdpc1A1?=
 =?utf-8?B?V25ZZDZ6NjM0L25JcTBZM3o5Nk9ZOVhXRVM2dGNlY3cxZkZHZEVkQkNRcEZk?=
 =?utf-8?B?UHBhZk1zNlFyL1M4UkRrVnlYK2NqOWYxR3o4NWtqOGJ0djJqNEtRTXVNWTJ4?=
 =?utf-8?B?WDNaTm5CQ0NSNm9aYmdGNGplaENra0JNTnBvTDY5NkkxUC9rblAvaGpYUW9G?=
 =?utf-8?B?UmJ2NUp2MHBXVDJCNStUTnVMSWZadHFBZzVRY3ZsYTROSnMvTTAvVGZhbGZI?=
 =?utf-8?B?aFZ6b3dINmtuZUNGMGFZM3FmYk44QmJLSE1oWTU1ZFNoRWdDVDlscFBTU2Fs?=
 =?utf-8?B?RUVBU1l2NnJUV25rcUIxY0lIclVnQlpaV2RqNk8zaGM4SHNSekl4ZS9GOHhk?=
 =?utf-8?B?aHBPSXlGRlVTQlZ4eEx5czRHMXlnRVNkK2dhMDZCTGNUNXVSOTZtdFBFQXRX?=
 =?utf-8?B?NnZRamRYNnFxa0doV2p5M3NERGFYU1hjQjBHK3VkcjBLeXVLSld4YWxlcnFN?=
 =?utf-8?Q?Sk7WJi1LQpcfuS7NV9L5Rx+2nyeeMhgzw0CJW?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33e6f1df-213e-4fd5-130b-08df5fdbeb69
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:30:26.6241
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RvIEQUyfIuPPJEgzi6oI7S5Nfk6u6lUDAC4x/12w9D8grScD5kgk9l0VPXXrwyICjThA5lJrzP+NjlbH7wplyFNepglUvqw1XF20SErsZusvgvDTdmLjhT7jK9lrfdf+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9687

This series fixes an "Unbalanced enable for IRQ" warning after system
resume on PCIe ports with a dedicated WAKE# GPIO.

Patch 1 prepares for the fix by releasing the GPIO if dedicated wake
IRQ setup fails and setting pdev->wake only after successful setup.
This lets patch 2 use pdev->wake to identify ports with a configured
wake IRQ.

With smart suspend, a runtime-suspended port can be marked active
during system resume without running the runtime resume path that
disables its wake IRQ. The next runtime suspend then tries to enable
the same IRQ again. Patch 2 uses pci_dev_need_resume() to run normal
runtime resume for these ports before system sleep.

The warning was reproduced on an i.MX8MQ-WEVK with an empty M.2 slot
and the Root Port configured with wake-gpios. The series was verified
on that board to eliminate the warning during suspend/resume.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
Sherry Sun (2):
      PCI: Release the WAKE# GPIO if wake IRQ setup fails
      PCI: Resume ports with dedicated WAKE# IRQs before system sleep

 drivers/pci/of.c  | 20 +++++++++++++-------
 drivers/pci/pci.c | 15 +++++++++++++--
 2 files changed, 26 insertions(+), 9 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-pci_wake-8b577929078c

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>

