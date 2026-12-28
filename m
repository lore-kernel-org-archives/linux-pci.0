Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439933;
	b=U0YckBrHobyWm8DVaj0ylzQZGtBxoetrpxkna+5HnuFFUSTSKrHVqMJEVCzOV+HnaKlG
	 yaaHi/k/vUGHtjoRkvImXXYLRPHY75BEoC/QSruqQUDRov2oVTeUHc2bwlQgs5Jj3FBuw
	 KVT6CmVNvG8UQhp0OPmmSxdLkS085qD9F0iPike2qbwFbia7CFDY1slxANrNXWSJWfTUD
	 p263ABgQxAFUAcYDkwWIALgjKNlLgLgCWGBcP+ugHi/hhJWWHdOSOKxNDU6YK7CDhpy5V
	 P17UGff+xfQrHWqQWyjvHGgEnIsMc8VHvz1MqDCLENJakotLZ9zyGhCRxwZo+JCTStg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439933;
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
	bh=yWIP4e/1zn0I6GXk0lczDqvXveAI5mE0VkC9SlnZXs4=;
	b=NUbjWqn331JX41PkYTvzDayKdaby1N4w10XOZiOI4fc67RnLe0aSM1Ka45GvW/aER3Tt
	 IKYyR89PfQ/6fbLKB895Fcg3Fl6THqdeovhUdMm0xoLgbIiJ7GA5un8WqYFWM2exHs/3P
	 wQK93Mu4JH0iasaGVTNhaBIglLOi4Lme5Xhiabxk6PfDSqLV+ZbPvOXtJ8fSKqSuS2bgP
	 MntSwKAoEjhxrblbZ+ZICifmi/MbEcSJZ/oLMdCWv3WkDykltmRm76jPj0kWO+vYJKQ0s
	 yjs0FRdIpc89Cq/mQjLvEzbDZ3b/fta5T6bmiMl8oET1hS1RrgSOnEbPzffj/C8IYHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Crg8IJBF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.64
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010064.outbound.protection.outlook.com [52.101.84.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C907606A31F;
	Mon, 28 Dec 2026 06:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C907606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Crg8IJBF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kq+BSxSoSMWHqnB28/4i/PG0SoiGKqXhtszQ+WLELbMoz1LFdlvKKtSwgJhc3RB6FTXaIN6il27/jPGTvJljDm4SI6LeohU238Jw76dZqFPIrYIRQqWgiGfldz1bhVSrEjbXolbHALB7VqxMp2m7xydHMWNlqDF017uNgxgWjzfr7VvjUSOcc9L5LgP6VugrjwvDszNcJvkivmyRe9l5D4cZB+9AuiiKyOcx2t4LIpS7+cnd1VEeFJvQ5Uv03exY8vtoPn8Oq/01INEw3RH8VpIUsBH183eb7QwkGtesGBEMEiAAMV+IIjQbcaL+3C97UxJ17xt4/AQ+fvkGPQXonQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yWIP4e/1zn0I6GXk0lczDqvXveAI5mE0VkC9SlnZXs4=;
 b=ii5hMvOR22Bc6dXUuU0gE6v9Q07mgfBD8zbAsZTMBqZ6h0ypNgbdtZ7VblhXZLBbEROxqEUK7rsaC83EEPDt+ZV4JXC0FOCzA7rLhFTb+Jxh/WAParKv10nRCSkrxrL23w4zmvXRce1qLVdH3YGSTbGtkXDYyqT2Zp0ZRRpdBruFpscBQC8juoN/iTZuUo6gZKMK6AltB9Aj2gcMALsrs5BfsSnYtIjG3XRkgZkHmQvurMoZ2e0RiZGqYdjB6Axgw7MjIazWhcXpMWdbLi7rpC9womtUjOsYL8CPY0UJTE2SizwnznjrpKJzgXLGXnjNBm32fySsJFJFSciEG5BwVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yWIP4e/1zn0I6GXk0lczDqvXveAI5mE0VkC9SlnZXs4=;
 b=Crg8IJBFL93A0/ES+41Hhh6NOKsJt2bQQDzlHgfggOH6oCwVuKpZABFvjRIfK4NgQ3oxEociWzZQdJq+B+EDKDyOGmQCfq8FWoDvVT26wCP1soMOjQXMstKj9qsiDOvSurTLAqETKUrItqO7k/SnrbjgddsSIhjFS0H5L7KZO/1NFdm0FXqPlQQGvn91D9d/WuZ5Qs6z/nNln+c6P/ivcWdQMDQ4i7kdga83jTBOyjTEzglpswY6ZefPl8StQpK6ZUzxFptc+ZDA2WPERGyQ7Ha61g2q7LALgK6vGpekBR7/7dnmQXWTIHy7A/lcmcRgwYsHuYuz5UTg+GBJrLA4DQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com (2603:10a6:102:1c7::19)
 by VI0PR04MB10391.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 06:38:49 +0000
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d]) by PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 06:38:49 +0000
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] PCI: imx6: Enable clocks before COLD reset on i.MX95
Date: Mon, 28 Dec 2026 14:42:09 +0800
Message-Id: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR01CA0198.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::7) To PAXPR04MB8096.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB8096:EE_|VI0PR04MB10391:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2befe6a9-0752-4462-9f0e-a6699497d366
request-id: 113003fe-5cda-41ae-b088-08df64ad3aa1
X-MS-Office365-Filtering-Correlation-Id: 113003fe-5cda-41ae-b088-08df64ad3aa1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|261223233116899003|19092799006|366016|23010399003|1800799024|11063799006|56012099006|6133799003|921020|18002099003|261028144727099003|261021123027099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tw7ljfFC6tzEH5eTTtAJeNNOR8V2UiIT0Qfs6kx/gwHqKJVFdBMDb491k10ITcRmL2Oma6ky6jgBf6rh+V/GakNxOcLDgiFdfvjbjmtSDZYqYgbp3yW8jS3K+BMfXbKd9nT5eqJiogDTFDo14gMHMNx45UhEdk2ExekdbFbb55eo//LCJ4O+Jae+NzL/0Sm5NB//QOM6qtTRbqg/YiFWSQBoRpZlPvTu5eyA8xh6RMO3shejMcihYjY0X+U5/7Mf7YSiyqz7lTxINM/Q99pD3+LBtVgVcN5YajH8iIcqOTKzggPNnPxWFR53mFfDOqiSug1RVOvfDtYl3Q+TI5dAZgf6Uf6xco9UiFdzcLOkvsyArm8pvavOfBQhtAcCD8SsPgLZhG9wAy29lATuVbFhtq0H12Kw8gTKwR4ydrxHGhS2o7Kdir7zxCEyTDre3W84uCJtAMg4O7edKpFm/cdxRnQLL8odb3EYDt9JU/SP7wBSYc2DGpiHF8EK/pHDQea/TpfPySUfBamRUSWqEJtEjXLzamLiL/AcIYCJyIkLxeuRt1Ns6CIxMToq28s8nQXemIaLC2VSl90T2B981YEc13DYl6j6cbvYwHD+DtXe73fiZKWy70gvIoliuIW9lr0Bb2Qj9E59OEGCyFPLIRmdV+QcoNIjJlaGilKS9Watd6qgY8CVzeaFWEODiim6QtYJ1JePK2/zUi8dI3dM8elFPA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(921020)(18002099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MHpFaGR2VzlQN2VEbTIxZGxhUkZXRCsrd3dhRm90V3ZLdTAzWWwxbVpHNWdC?=
 =?utf-8?B?Q054NVdNRVVrSzhpTnBqcFNLdXVnajZldXk5Ulo4NWRZNHZqem9KSFpLbHQ1?=
 =?utf-8?B?emU1cHBIS0ZYTFdWTG9NdTVHc3JKUWNwc3dwaTh4K0QxaG9lM0IraUJCUEov?=
 =?utf-8?B?QlpId3IzN1lVYitUcGwxM3BoTVBpcm5uTjhCOExTM0NrYTVLbmVONDIwMVF0?=
 =?utf-8?B?WStXZ0hkOTIzKzB4NDR5UzFaS0N6cVQzM09aNjZxaG1OMzA5UFFuZ1U5bEE0?=
 =?utf-8?B?SHVQSmwzYksvSHl6Z21DTXl5QWlsRi9NRG5vQTRPOTlkQzM3S09rWkVnSmlo?=
 =?utf-8?B?VlJxV21DZUZzcFdRcW95dU9KTDl2K2RJS1IzUUJUSWJxd3pDTGhuWXhkNnZz?=
 =?utf-8?B?NHFZaUVZaEhCWkcxbGpnYmNRQWptT3BFck9jdlRmVjZMK3dMQXJUVVhMRnM5?=
 =?utf-8?B?V05QSE9QbU85NG5MNkJOMHo4UnVqS0ovTmlrRDFhblVRZUNTNDdoWkVnUHgy?=
 =?utf-8?B?YmxPaWxmLy9EM0NJNDVWOXBtci81VGxhbkdWWFA0OWlLb1ZIMGdsaDZiNVpn?=
 =?utf-8?B?ajViM2NXOXdlRlI3YnVtY2RJdXRpNldac1JvcXQrUmJSY1Z1S2h2eHBZeVor?=
 =?utf-8?B?UjMvcGUxQUdhdDhGOE4yVXE5a05UZzJRZERNSjlqRURSclFucHdJSFNHc2Fz?=
 =?utf-8?B?RU0vcFA1b3hpNy9helk1dDQyR21pUGx2U0J0Y3JGRHNRMVhRR0JMVHN2TFo3?=
 =?utf-8?B?ZlZvR1A5UW44NkYyTDdrQ0RrWnFMU2F2MVVtRkczVXFBdlloNTlTdk9tYWdV?=
 =?utf-8?B?Y3lOZFRQQkhnTW8yUUZPdWo5TmRwV0FVUWlsaE5RQzFXNHpMa0pMVWx6Q1FO?=
 =?utf-8?B?elByR1ZwZHRuN05OaFdzTWg2czQ2VTYxbTlqaVZWcnByUnczeUZhaXlxYlM0?=
 =?utf-8?B?UmkrdjFSSDBJRVdrTGNVaVRHVUFkZVNxNnVnblZZampYdGRianBkVmxjL2lN?=
 =?utf-8?B?S3BRV0N5S1doYkNueHV1U0xtaEtwM2JlZi80QVRZaFdONEJkK21oMUNPajJK?=
 =?utf-8?B?ZlBvMzZ3SGpzZWk2LzBrT1B5NHVUdDVxbmxzRFA5dk4zUCs4eVc4ZE9zc2o3?=
 =?utf-8?B?aS8ySjM1bkpya2tPbTlJb0JqWDNXbElEQVR1SVBINE9JZGxrNWRNYzRZNU5H?=
 =?utf-8?B?cS9lazFNRkQwTmpvQWdLNkZOc1UxVTJQajFtSy93WU5UOEg3NFVRZElaUlQr?=
 =?utf-8?B?Qkdrd1J2ZnVhSlpXekh2Y0ZXTVdlbHJqeUhvNjdOZ1dwVXF0VUhOWkNNN3Vm?=
 =?utf-8?B?bHE3cnNyaFlVMTIvZ2xtUk5TNUVTN3Z3ZlBkK3BaaXpTVHYxT0tSR3hEWTUx?=
 =?utf-8?B?NlY5eE1Bb3hPNTJ5U1NyRDI1YllyVHYwSDNOR2NLcHc1T0NsbVAvV2VpNTJu?=
 =?utf-8?B?Qi9MempKUVlqallhNTdjUDQxeUxCOUFiNlg2MUw5anF4WXc4d2Q0WXdZZUwv?=
 =?utf-8?B?WXk3ZitOb2hhSUo1YVZOckV0M0FRY2xFNkR2TUtKenJzWXE2V20rNTBneWxp?=
 =?utf-8?B?UjAwSENPVzVvektuY3J1S0xqNXQ1KzNBQ2g2UnFUT2dkSEZJWFJOM2hRQUd4?=
 =?utf-8?B?S1VTam9tdG1jQjZ2UWpHSXlRaTNZMzJLZ3lwNXJGZjRwYUhiYlVINi93UkJ3?=
 =?utf-8?B?NTgvNVhWdU05MTRGcngxSExmbWVGZUtlUmdBYk8ybHpMcHQ5OHpRZTgxeERt?=
 =?utf-8?B?YktIUjJKbEY4YmQwOHZiYWZGQVN0MjFRbWUrL3YrMGRwRjAxWCtWdHhBQm1i?=
 =?utf-8?B?eFQ3T082THJRKy9rT2NsQzF5YmJTZldNQmZFWU51b2k1VVJ0ZDlyRzlFRDRh?=
 =?utf-8?B?SytaS0FUd2t1SnNJdkxYeVVHcUZ0TjlUWGpBVDc5dHZweXdpRUs1T0pIdnhk?=
 =?utf-8?B?MUV5UnRlTk11dkFtaHNKQllVM0lnYllURjB5SWhUSEZsaDRFNEk0SmRNT20w?=
 =?utf-8?B?ZXY0MW5LbGhmQlNSaXZqbHV6SmNhaUozc0MyeUszRENoR2pITncvRHdLMElO?=
 =?utf-8?B?eUtWTkxWdFVPTmdnTkM4VEI3OFA1R3Z2NkFBRXg2NEN2VDFHVjQxbDM1R0VU?=
 =?utf-8?B?Q1N2dlNsdU1pRFlCWERvazIxRjJ1SnZZWFlKM2EzdjZtdUVvSGwxSm1iVks4?=
 =?utf-8?B?RWYxQUIybjB2dHF1NktyZUhnWXVnVzZDZTREZnRPRTB4UWFjdHN2WXFRNXFy?=
 =?utf-8?B?Mk9ia3RhTHhlTzgyWUdnWUxJM0dIbUd6cmJXWmRuN0thT0E4WGRZak1ISEo1?=
 =?utf-8?B?YkxBTzllbnM2YlRlZlRLWlhUSFZpTVZPQzBna3hhVU90UVQ2V0MyT3Z5cndw?=
 =?utf-8?Q?Wn4KTID09tA2OoIjsODCieZCCARaV9yKceHlf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 113003fe-5cda-41ae-b088-08df64ad3aa1
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8096.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:38:48.9456
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XIPmz+0y4JkabYrorvQkbMd5rHbS1zNmeZ/X8GJ0ydQbmle/s/OcReqwC++U2qM4QhbNiJ3zk44WOWYt20c74D2l00YzlHcZsiXJG1BYh+JuGFIHV6hsAIdd8hy0iiYq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10391

The i.MX95 PCIe controller must have its reference clocks running
before the COLD reset is asserted and before the REF_USE_PAD bit is
configured (see the “PCIe initialization sequence” chapter of the
i.MX95 Reference Manual).

To comply with this hardware requirement for i.MX95 PCIe, decouple
clk_bulk_prepare_enable() from enable_ref_clk() and start the clocks
early while keeping ref_clk_en low until after COLD reset.

The first patch makes enable_ref_clk() a void API to simple error path
and paves the road for the second patch.
The second patch removes the code duplication in v3, and lets clock
enable and teardown logic stay centralized in imx_pcie_clk_enable() and
imx_pcie_clk_disable().

Changes in v4:
- Make enable_ref_clk() a void API.
- Regarding Sashiko' reivew in v3, remove the codes duplication, and let
  clock enable and teardown logic stay centralized in
  imx_pcie_clk_enable() and imx_pcie_clk_disable().
- I’ve removed Frank’s “Reviewed‑by” tag for now because the patch has
  changed quite a bit since his review. I’ll add it back later if Frank
  has no further concerns.

Changes in v3:
- Don't break the callback symmetry.
- To keep consistence and compatibility, remain the delay after
  enable_ref_clk().

Changes in v2:
Regarding Sashiko' review comments. 
- Add Fixes tag.
- For i.MX95 PCIe, decouple clk_bulk_prepare_enable() from
  enable_ref_clk(), start the clocks early while keeping ref_clk_en low
  until after COLD reset.

[PATCH v4 1/2] PCI: imx6: Make enable_ref_clk() a void API
[PATCH v4 2/2] PCI: imx6: Enable clocks before COLD reset on i.MX95

drivers/pci/controller/dwc/pci-imx6.c | 81 +++++++++++++++++++++++++++++++++++++++++++++------------------------------------
1 file changed, 45 insertions(+), 36 deletions(-)

