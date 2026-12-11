Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999271;
	b=LCT6BAFW2fpdUZTprpkbwBFltNIqo87CelhX+HqNHrqz+uRzF11RLeft/30+NjycDbCH
	 aH9OBsCBWRX+Njuk1DG555rn+jCVMAYkIA4Iw+/f11sPXwkqLhPJ3IQrqRv5R9MclWslf
	 M4g8kk+kAwDrLcvzyV09t54H2uPrnF9HQyqEBJRoegS6uo0wFfjBpS5vvykPDqCfgtNCr
	 LjYW+5IQgPdTmLwU2WOHSVaaxNaD70jPHUDncmn1qVssME/HMU1bTo/xX2R629acdniV6
	 eUGi+Fk/60r7J6/vB3uYDJuIfCGLSpscjkdkg5xbk+bn6VNrOdn3yx77AlLsShSg32Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999271;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0yPWzuY5KbiYSoYUv1SrB4kR1JznahP5b6svOoPo2pg=;
	b=Pl4kw281gDe3CearWJd4H7YYpBwi1zMXe5pkbe3D+ryfKw3aZDGJ9GF7sGrigaMAClxM
	 Amwy/hYTxgWmQlhsteVUP90DiP46ykpWyNH6a9VYNxFQrcZYUVsKR0xF+j93JxLTRiPKi
	 gfFR5/2vSCBXCGKBrfL12izg8resIl3GPy3WrtOwwc/mNsObd80OMgkbGdk4i74zmPrLO
	 xlUtGUDySGqz9jdTUTr5MsApX8Y20OnPePznpdu/m7cJAemwusnjVoJ48P2D4XpBHAH5g
	 +qOFEt4+7eh0i8r86DOu7OMwLsIL2of8Mw8jUMz6EQG+HPv6VQiVbPh1IwA7li6Gddg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=axXFLBZw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.38
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013038.outbound.protection.outlook.com [40.107.162.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9D8606A31D
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 14:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=axXFLBZw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cP5+er6+PJO+4iI3g8Z3VsoQx/QwfWzvAwc17nPSLkpHUAWQMLDw4p2noq/hu9s+/f5to0KJdemjv9n5RTBbLe3zZ+E+mAGkV0KyS1oLvqD6SKmIb0bnDvUNnq4LO9OgEZCnFIsRxgKz5wiZ4j0U3/G/hegZSiYekWkMjO7AgV0bQ1nXLRyah1O25cURhu0WblHH/gjAhANCpMQ1BdoM2PLlcTG1fIZutkZL0lYyh2/+RiN3qCsvRD3m8wJ9jdxvSItIRieM899HrFWXikZpyHgFY3d4e7aNRwyuo9OdnOpUbFwYaIybmLDtdqLLultTu25s+uAKo9LBY/SR1uCLfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0yPWzuY5KbiYSoYUv1SrB4kR1JznahP5b6svOoPo2pg=;
 b=xbzkS3lMNTvw/qk58clVNjEZjspYpKhAVyY6mo+/JttwbN/swpyZEwx7a4V9E0DQPZS8EI7ivba6SsadgQQ9Em7ZZ6RoYXloEE0W4/5qcQ30g67CbhPu8doVcm5VPk94gLjLXjxC96HLbvNH00IROdJpSLKpnkOK0G7vfq9enyjlnfwgl0a2M2wSeZn3f1zMK3O2b3hXbWiSTj7PJKznEQ1hA9g3coDp3l1k2Om2kEv7bKL1DCv44WKZ7yIonRWyDZbZos+StuRKozUGYsYBQYiLm2ye5Ry1PI61DM9aj+n+Kidmt9h3n5uESp8hvKYgc/un+gtHQqfd1WvUtqqbgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0yPWzuY5KbiYSoYUv1SrB4kR1JznahP5b6svOoPo2pg=;
 b=axXFLBZwauezebyRhvF1Pjd2JDvo30+L+OJriOzpL9Yr5e8+2QBvgJUAXrXNbRMjUETihN79BNqXh26NpXKAHQAjhPjdrnnwNVk0r42l3zqFHMoyr+/Nln7LsVFHnpy9a3nI3s9+41wxjWefmUUDNy33bvy9pHxFGlPD6M39MXrAbny82bdgEhjaN63eh8lElqH4jdzQrSUu1MDyif42RFHU5fQ5fW6NHauygML/R+TqicaKHhiSoWZaR+VG+cmwUgoe0IFcCd5BNg/ygbOJJ/mVe3G9smnIPeBT0ZmxV0G5wgvyCYqIsuurkxieArJrp7Ea0mCh3PJIk9sQYbVhZw==
Received: from AM0PR02CA0173.eurprd02.prod.outlook.com (2603:10a6:20b:28e::10)
 by VI0PR10MB9301.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:2ae::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 14:27:44 +0000
Received: from CPH1EPF00000524.eurprd05.prod.outlook.com
 (2603:10a6:20b:28e:cafe::61) by AM0PR02CA0173.outlook.office365.com
 (2603:10a6:20b:28e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 14:27:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF00000524.mail.protection.outlook.com (10.167.241.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:27:44 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:28:55 +0100
Received: from [10.130.77.120] (10.130.77.120) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:27:30 +0100
Message-ID: <29424300-1c48-4abb-91e1-795730cac93d@foss.st.com>
Date: Fri, 11 Dec 2026 15:26:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
To: Manivannan Sadhasivam <mani@kernel.org>
CC: <lpieralisi@kernel.org>, <kwilczynski@kernel.org>, <robh@kernel.org>,
	<bhelgaas@google.com>, <mcoquelin.stm32@gmail.com>,
	<alexandre.torgue@foss.st.com>, <linux-pci@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <fabrice.gasnier@foss.st.com>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
 <axrT4G2ffQl1v-lW@debian>
From: Christian Bruel <christian.bruel@foss.st.com>
Content-Language: en-US
In-Reply-To: <axrT4G2ffQl1v-lW@debian>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000524:EE_|VI0PR10MB9301:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bb4c009-c15c-4934-b40d-08df5792ebf7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Ko2uq21aPg5suQ4ET7x+5c3YikbznVxOnN5d7ZDPllsDAauDyQwTVtqRldRpVUGJjIsNb2CcX933SdNnY5UKSh0yicVtUKLjN7d/0tAlhBOZ4mee/Nn320mL/tL15J8e4td2yD1pEkmEVhDSWNJvdWYHNzF50zNIObjF+iHs364ZClfbLwwy0gCUZ+1ms/76FtUf2xJ6+LngXTwBHo6AvhE2P4G3nf+jC7luamAakUXYeB6NfTSgp3tSfpp+Ctnqj+7UqvL8qDt9XgUuHyNZyxdXXELjLyatfaV/fuMra4JclOOxWoxSnKP60I1KVJxp9KB6jmaSEZpyEX1TBXM07qV/Izr5lB9C/wu0ET6zZcGLEq+GUAObNI8VSD6sPfLUQVCfr/7YRqqHx3Z/EM0xWVcOcy5Qn0u8J9pdE7RSto+SVb83WGhXJvBf2d+yMI25ISCZqRWkaKGbUCsxwsQlwGnPmd3SoEU7Gtg2RDvBlr9tOdxaaShNFTfSLTVdwItuPdJ3yP2WySnEtostEbls7NQVU7DblfnF/LRC4V4UT15eEQrS+teg2vs/9cjKp0m36VYuqITbLvWfEVCd7J+VCTgs4OiaZQfDtzcRTWnSfQDdLMnPJXJKx0qmyP0m1Z6WTucWIZnkX3c8GlbNHfRrQNSsZr0e8GWhIVhoFUfintc=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sy9ul053WWqR3F4pBwsGJ+SD8OWLjSmrOoa8gXdHx5ZuvjtoBtxUiSCYIsK3dMZFjfUu+gZw1V3umu/ie8ox9EWDkNlU5rG3V2ZHtCCX2dKmaqkACJLktQIlssyHSxCaB/mltpfDAFNtooHf2icm2uk1COsaafW1aY+KK1IEk1hJBH5y0qNGMBbVgA3NmK4j/q9iWX68cAUoHhxD9CU9l95hbA6FvjuEYke4RpOTgyhRgDevMCoWGKLwGT7P/vHqu4lq34A8U0bFu6+GDceESTtM5q1xkpSn6ptgEnyHEYW88PpWL/Mo82fc8URPRWynBKiqEWWYg7NbsHpEect5scuz3tbKYxEk+xvtx2kroAP+4NriL8pJnKJJG+5LrQ/lIgq+R0AEPizuk9Z7nxRL/eNUdaLQN9TZG2oQN846/XM+r0JHaJR5nC8TOsEu7WCL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:27:44.4671
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bb4c009-c15c-4934-b40d-08df5792ebf7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000524.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9301



On 12/10/26 17:38, Manivannan Sadhasivam wrote:
> On Tue, Dec 08, 2026 at 05:52:39PM +0100, Christian Bruel wrote:
>> STM32 PCIe does not support L2/L3 Ready, so the poll is not
>> meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
>>
> 
> I applied this patch, but realised very late that the commit message is
> misleading or incomplete.
> 
> What do you mean by 'STM32 PCIe not supporting L2/L3 Ready'? Controller
> initiates the L2/L3 state transition by broadcasting PME_Turn_Off TLP to all the
> downstream device and the device responds back with PME_To_Ack and then
> PM_Enter_L23 DLLP indicating the entry into L2/L3 Ready state.
> 
> So the statement, 'STM32 PCIe not supporting L2/L3 Ready' is quite misleading as
> it is the property of the device, not controller.

You are right. What actually fails is the LTSSM status read through DBI 
after the PME_Turn_Off broadcast. Their is a timeout occurring during 
the DEBUG0 read, before checking for the L2_IDLE or DETECT.

The STM32 does not support L2. Sending PME_Turn_Off seems put the 
controller into an internal idle state but without transitioning to L2_Ready

> 
>> Similar issue was addressed on imx6 platform:
>> https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
>>
> 
> On i.MX6, controller doesn't support querying the link status post PME_Turn_Off
> broadcast and hence this flag is set to skip it. Is STM32 also has that
> limitation?

Yes, the LTSSM DBI read becomes inaccessible after PME_Turn_Off is sent

A better commit message could be:

"
The LTSSM state cannot be accessed on STM32 PCIe after PME_Turn_Off has 
been sent. Set skip_l23_wait to bypass the LTSSM state read, similar to 
what is done on i.MX6.
"

What would be the preferred way to fix it? Should I resend the patch 
with an updated commit log, or would you prefer to amend it locally?

thank you,

Christian
> 
> - Mani
> 

