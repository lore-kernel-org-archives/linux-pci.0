Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410271;
	b=K3QWRPSArE/xDe1qtJfmT4Z+7abKj1Abo5VrJfg1T4ZEG78wurHg56Vv2L/lo73adKOj
	 xLhMqveFnfenKkJPnsVreTxBuGep+6ylmH4e+qA/vy7T/Sk0H9dTzVZBNLwdx5TXZbe4N
	 06PKCyZ474Xz/sRZBZNtUWPjRBvL1I3ZoBVhvjJGQ0ZYfJoEPfkv5m83P1g9yJ6DKUhS7
	 QcMWeEJncPV2lehmV197qs26KRJjlhtQZ2QUbh+0waSbT5fjVhD/0TwfA+dzJsASqe1Ae
	 T5+tsIju7wn/rk6ZKJi/tx2fziaL1moFPnAvmUU8VVX73Kod0DXWmdE07oNaq/16Jmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410271;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Type:Content-Transfer-Encoding:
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
	bh=sd2usZduWvFBdBx5HSFt44qnzNynR/uoiDK6YcSsDjM=;
	b=pcc1blAdgDLMrbtQvDO1nsHAJ6lh7F0JTD/txkBpXJAwpwveFC0dgS/4vL/gq1m0UxKP
	 LSdI9HJpKVtLHmSvDdBUgcy4JUd8VxFVBeabHMhAQVKkASPdNYlIfcUPb9KdaGBCxgDa+
	 4B7A6513AcHB3nl5TWX8wq1V6AFB29R2/iAVV5mEhsxgonOm/f2kEDXmlXpoVa48OjtFS
	 wua13EeyHlKIg+whewiWbn+dRres/op0gLiCelDXPAtyTwmtWZPMyRNdn1K1CucV4fInR
	 RQNniVJ4ThO8XxKun/egNrIxmR6zS2aPISZPmDAgYr/4CqikSl+LKhnGsE42fpxAWMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ID7GCujD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.14
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011014.outbound.protection.outlook.com [40.107.130.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4B9606A31F;
	Wed, 16 Dec 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ID7GCujD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T4oj5uSH+mpi4c04ZR5XivpWbWCgh4NIO8OfmertStZe/CfHbjc16KA1ES043PXYrmqeR6Ov8yBeppTzw6pGKwe3i56y9ezygt8BIVbSZ6rFH2LeI+DizsdE9QCTb4RUuFyjBTkTy3/STDjeJ99MytPSg5HCnE3bMpPAZ86zDZF5AxWhMpjH+xCgouhSXFwEEZEOZ44/CJ+giM0E1kwM54JyhWnjaI/nby8w4w2M7+R3vDKamPUyqLQtHsL4UxhACEwK8BkPHuDon9pcKb/8sLyodq6K9frqOBDlBA74xgCuUkzaY2jVoaa/dXcpOh2RSISmncFuOWRy8cQ9Uq0Q+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sd2usZduWvFBdBx5HSFt44qnzNynR/uoiDK6YcSsDjM=;
 b=sganho/e14UemWCc6IIASa5M1AFyaopNZJgtdayvXGCVSkpjwTE0wnV8Ao7hFTdVuK4de+9nkKzvPDe0eYZekhmjanIita18I1fRIIYWpkjeKvczsyTQS1x6PmXrxSCqreNLz3fsInh7Ds3CAnN5gX8cBBfTeyh8N7i8efJPiMOX/4I38EZuMQL3eiL0Xbp4sQExBcp3MGA3KRSNkfrbvFL0+qQ/ZyFh6YLfPO+QHV4Alpk9id6X+zRtDKXysuGaVsYHtiA2lm5/a4u/tvAvRctrCkiN0YqO+swTHW7JqX+i+EqqI5uh8TdHvKbch/Hli6gcW8owodaevECekY4PiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sd2usZduWvFBdBx5HSFt44qnzNynR/uoiDK6YcSsDjM=;
 b=ID7GCujDJu6lxvZKnZjthB3U7pNLdRRQs2Gc/AWRk89kP+3D7kbpZq0V0PFFXs4I01jOAY5mUtAoTxSm+kLwQNeIdypM55FjvyqGmfrivoIAYxi73O2sWplj5GG1mAEp9EsEtjPPLGrYhYqnoTzWpfk9cnlL+u9l4nMajozf7Km18S7t+8AhmqYHOLDsy3cMdo/AMd6RE+ON2uvGOWnPF9IQfURKdfp2wk9MLWAKP3nr5rwfgBSjBgxL0QTGZuG67bSDYLG5hKAkIhbnb3ZHBVUSfCjp1RElmjvX84jpJt8UX6txiXm9HFuDYaCj9uwWURF/odPAhAKMYmurM6jXmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com (2603:10a6:102:1c7::19)
 by VI2PR04MB11074.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 08:37:46 +0000
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d]) by PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 08:37:44 +0000
From: hongxing.zhu@oss.nxp.com
To: frank.li@nxp.com,
	l.stach@pengutronix.de,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Richard Zhu <hongxing.zhu@nxp.com>
Subject: [PATCH v1] PCI: imx6: Enable clocks before COLD reset on i.MX95
Date: Wed, 16 Dec 2026 16:42:52 +0800
Message-Id: <20261216084252.888661-1-hongxing.zhu@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SIAPR04CA0021.apcprd04.prod.outlook.com
 (2603:1096:4:28a::13) To PAXPR04MB8096.eurprd04.prod.outlook.com
 (2603:10a6:102:1c7::19)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB8096:EE_|VI2PR04MB11074:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4bd43776-9cff-46fd-99d0-6537a2d1f18c
request-id: 7a949f61-177e-4f92-a7f5-08df5b4fdadd
X-MS-Office365-Filtering-Correlation-Id: 7a949f61-177e-4f92-a7f5-08df5b4fdadd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|19092799006|921020|18002099003|10067099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	rMt/Qs+jQZw7vTxZOmno6uR98DcKjCdmgb/bsPGeAG2wJzgLhO4QGe/HZWVwVDygnfAeEx93/L6O3UCcuvIa7woNtX2O3Zphgp6asKtwqPTxDugKOyB8Le3o9hE9O7BvnyNkdMkr+KduZeuwiJ1VgcCunqyqHDRwAVsb4LRK3CFpWPVYU1RWRX0F2DtXOEa+5v1G2FEDFF9R6UuJAqaXSfpejEUg0g3aGwYA/brxN68fwcosozNeN5QMIRtShbYC9d3eU5yIKoXOImQIGUOjlUFYka0X92euS4oBYQ4bQ4aAxC/bcCRxopVu0r9tfkNWtE896KsLTiAP4xhlHEvegLeDefj4YEAiDmsdI08HsX/G1hnjYUqiIK7Alu3VuBmIob1d+6g4nWyeMgwFNyoPRRC40aTfRCUGPVTyFMoXt9xA6ui/N3ltscwh45mAb3gdKJLz4IaxkisF6xIdLVKpaYYUzsnzEFm5WLxtjidbqy6iD5aSQu7QVqlXA9Z1rV63aVaITMMxZarrgTlwOWVAY2W9PKpe4JNyws5e8ElUOuQrHFq8H464h42A7mKreWTfNcPDCN2F/tROSpE0r98ZXd5/gA1gxsY/1pU48W73YBjJES8/glCQpTZjzqifkpkrEahlCKnMDoWqB+kCSKiceeWrAvhCWFFkx3NoWuHl6Aoao2/Mkb8Ji0zkta8SGlRQoOl8VpAi8aOwUK621PKwZg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(19092799006)(921020)(18002099003)(10067099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eURyS1VqODVsLzE5MWhBejAxM2pGaXkvS1Y0dUgvNFg5NEdvNE5tSHVmR3Ny?=
 =?utf-8?B?NUtOU0tldzdpZE5NNzVFcHhXeFBGYjRYZGlxODVYLysxekJaT1RUQ1FWS2Mw?=
 =?utf-8?B?d3hJeFZWdmgxb001aE0zK2RsaFB0UkpObjJWZUY0UWExTnVnaUdMZ0xmV3pr?=
 =?utf-8?B?VlRSYk9DNHp2aHJ3STBtdUR1Rkt6aWtHcllOL3lRakplYk5yNnkrbUQ5c1Z5?=
 =?utf-8?B?cEF0NVZaK1VhenZhZDVLNVVWZi9Ed1lOcGtQMllDNk9UR1ora3dVQmlJV08r?=
 =?utf-8?B?akt1ZytvV0RocXA4cks0c2NNTUxKTnBNSi9jdkR0WWdxZFpyZTlaN3lEYnRw?=
 =?utf-8?B?MXZuT3l0Y0tTa3JITDVmMVZMdlVVSTVxWTFjUzNCSHIzbXRBS0xFVWhmSDlJ?=
 =?utf-8?B?enJDOHh1dkY5TEltT04yWjJyNjhZdFNmN3JvZ2dvQU1lZVFqYkZWY2dMRjhK?=
 =?utf-8?B?clBPM2NpcXJheCtGUVZzUEY2RDlkQlVubTBISkJSUFJUNjRabXpURlZYUngy?=
 =?utf-8?B?WHV4M1cyT2lZV3FGbXE4QSt3SFZtV3YwSUFNampYUXZzRlZXSHRDMStlNjFr?=
 =?utf-8?B?cXlKb3VXSkJnc2F1MlJPQm1vT1NxWWIxeXNrSGxuR251dE95Wk5aV1RINHRY?=
 =?utf-8?B?b2pZVVVnaXl6Vnp3SnZIeEI3bXlKQ3dOVEtjeFJQMUw4Nlh4MDhwSHJaVnRm?=
 =?utf-8?B?aURwN1V1QUFLZ1FMdklpNnM3Z1lsZnFWdWVEb2I5YUxGUTM2NWFPa3paQkdw?=
 =?utf-8?B?WUdKR0hBVk5wWGpYbTNseFBia3pwQkNkb2ZJU1pka255NjJTQjgyQWhhL3Vn?=
 =?utf-8?B?dHdYbHM2T0NaWkhPc040S2QxQWRmalRnME00eXhZa01VWXVicnZUWjA1Ui9r?=
 =?utf-8?B?OWVCS3VacjBrNlNFV3RRc0RMZnN1YUZBVm84cWdVVXhlNWk2LzVhblBNamN5?=
 =?utf-8?B?YVJQUCtGWGcvaGJ6ZjJJZDMzUXpZZ0pKR1dQVkRaWEFTbjVQWi9CZ1JpN3ps?=
 =?utf-8?B?MUtyYkQ5SzBJek5FYm5IQ3o5T1ZQOTh2emVwZVROUG5qT1ZCNVEwVjBMWlJK?=
 =?utf-8?B?OXhoZWhvdnd3S1NBNHNCMEV1NThLdUliQnJJU2Y1RFFQNXc2WUk0VDhBdWJW?=
 =?utf-8?B?eXlQUW5hUWdDSDF2ODhmemVzZ2xaVUdsdnhSdUZBdC9IUDRweU1FZ2ZzQk1k?=
 =?utf-8?B?RkN3UFlVMFUxbCtZcEV3VXZFNHFBNnJUMmtIL28vZ2tWaHZOU0JYa2JsNCt3?=
 =?utf-8?B?RXRKekdZbEt2NEZqM1pCYmFEczVNOG1CdG96K3FaaUxHMk1rODNaeUJHTDc4?=
 =?utf-8?B?djZ0dk1nOWJnV0RmZVl5THZvMkhzVTIvZ0VjbUVOUXpaNm5HZWJtT2NSL1kr?=
 =?utf-8?B?L2ExaFJVNjN2bWtWWFNFYmczaitNQjJPaHlrWE0veEdTVXBPL2FOcUtTVzJQ?=
 =?utf-8?B?T0ZhRjJtNmhMVVZNYm9VQS9mRzljekpSMFY4ZnltT3ZRRFM1WmZ1b01za0Z4?=
 =?utf-8?B?ZWlrZDNVM0ZmTWZON1owZjBuTFRiSWEzZnExVVRNZEdMRjhmeFRkeE53SHpl?=
 =?utf-8?B?QlREZXp0eVFheW00QXV2dVVNMm44QkdPZXR1NGxtOXFCbjlOcmdMMEZobVRO?=
 =?utf-8?B?aWt6M3o3cjM1allGdFY0S2xzbGJoYlNqMDJrQU4zSTNacSt0aU1jVE9ML3BW?=
 =?utf-8?B?OXU1YkxXZVI0bXc5OXljV0lWUTQ1ZnJBdWZyVVY1U2d0ZmtTdWY4L2lHMDF4?=
 =?utf-8?B?cmQybDVrS1RPc3R4VlZOVExtYUpKZTk2UHFKZGE5eXpINlA1Q0J5QkpLUUNE?=
 =?utf-8?B?NUkzalNOY045Tlg2YzVyMmJubW5uVS8xRDRwWmI2d2t6WFFneitHZld0SEtm?=
 =?utf-8?B?dnowU3JPbFl3QUVKUFNLK25vOVArS2FzZkR1Zk5taEpzMDVDZE8vb2FMalk3?=
 =?utf-8?B?RjAyZTRObnRYQ2hPYnNJWUpqSTZpQWtocEhkYjdCdEtJU2JFdkRGNmxIeDZI?=
 =?utf-8?B?VTJ0eUhaOXJBSkliQWFpNm95dEtJQWtBOEpzU1hnYmgvNFR6WWVXQWZkNzBB?=
 =?utf-8?B?UmQ2S1paNXVTUVNKaUZ6SHl2Zkx1amM3MlMxRHkrSHlzckNzRDZuMW5scml4?=
 =?utf-8?B?RjBOSHRtTXRQRTAxN1gvdUhabU1peWNTU1RwWENvQ3VQQmt2Q3pJVnNWMlBa?=
 =?utf-8?B?ZnVOR1lxYjNCSVZLeGI3R09iUVZod2NpQ1FuTzRZeEl5WUdseitEWG5sc25Y?=
 =?utf-8?B?NGxmaFM1cXZYODU0d2JlVUR6S3ZLV2xtc1dodHdvNE9DTUhaTElDY2dEK0tR?=
 =?utf-8?B?TWsramtuYTRjRHU0SGFuRy9uKy9wemxDbTBpcm9zdFBtajczTmM4Y3VEQ0M5?=
 =?utf-8?Q?EWCb6kV0aAd7MtiOOuySxYiLYVX/n/+A7jcTP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a949f61-177e-4f92-a7f5-08df5b4fdadd
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8096.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:37:44.4455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PewKz/eqVOyX/HQKiGn1AC9zvcjVaaT+VqRh9WGQj1BrzU2S+7YepfLuVBFd4A/ObN+zniAKr0b+Lq8BcvYWtEFDrtDfSnryod6onrAVRvbjzxeMaeqZEazV1tdQMVLA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11074

From: Richard Zhu <hongxing.zhu@nxp.com>

The i.MX95 PCIe controller must have its reference clocks running
before the COLD reset is asserted and before the REF_USE_PAD bit is
configured (see the “PCIe initialization sequence” chapter of the
i.MX95 Reference Manual).

Move clock enablement earlier in the initialization flow for i.MX95
to comply with this hardware requirement. Other i.MX variants continue
to enable clocks after reset configuration as before.

Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
---
 drivers/pci/controller/dwc/pci-imx6.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 3917e11dc632f..f24f2da12b55a 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -134,6 +134,7 @@ enum imx_pcie_variants {
 /* Preserve MSI capability for platforms that require it */
 #define IMX_PCIE_FLAG_KEEP_MSI_CAP		BIT(13)
 #define IMX_PCIE_FLAG_PM_RUNTIME		BIT(14)
+#define IMX_PCIE_FLAG_EN_CLK_EARLY		BIT(15)
 
 #define imx_check_flag(pci, val)	(pci->drvdata->flags & val)
 
@@ -1449,6 +1450,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 		pp->bridge->disable_device = imx_pcie_disable_device;
 	}
 
+	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY)) {
+		ret = imx_pcie_clk_enable(imx_pcie);
+		if (ret) {
+			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
+			goto err_pwrctrl_power_off;
+		}
+	}
+
 	if (imx_pcie->drvdata->select_ref_clk_src)
 		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);
 
@@ -1459,10 +1468,12 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 
 	imx_pcie_configure_type(imx_pcie);
 
-	ret = imx_pcie_clk_enable(imx_pcie);
-	if (ret) {
-		dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
-		goto err_pwrctrl_power_off;
+	if (!imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY)) {
+		ret = imx_pcie_clk_enable(imx_pcie);
+		if (ret) {
+			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
+			goto err_pwrctrl_power_off;
+		}
 	}
 
 	if (imx_pcie->phy) {
@@ -2186,6 +2197,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_HAS_LUT |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
+			 IMX_PCIE_FLAG_EN_CLK_EARLY |
 			 IMX_PCIE_FLAG_PM_RUNTIME |
 			 IMX_PCIE_FLAG_SUPPORTS_SUSPEND,
 		.ltssm_off = IMX95_PE0_GEN_CTRL_3,
@@ -2245,6 +2257,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.variant = IMX95_EP,
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
+			 IMX_PCIE_FLAG_EN_CLK_EARLY |
 			 IMX_PCIE_FLAG_SUPPORT_64BIT,
 		.ltssm_off = IMX95_PE0_GEN_CTRL_3,
 		.ltssm_mask = IMX95_PCIE_LTSSM_EN,
-- 
2.34.1

