Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.47
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262477;
	b=Uv88kavBndwn98efZY+yFBsB7g2GqYTer7mXv3MFJ0pFKNdRYrF4VUtt2+LqRiCqM/xI
	 rGsV2MYJUGkG3rJZGVDApnUp/0EAzGqxxbtgGWtImlNYrlNOYGVRk+oUnekOnj2RDREJ9
	 n9S6PhvqZQybV/6qvrwIE8PvCrleL7AJ0EM6jcg5cdpDKXaZq42OdAoSYr9/ZEKkcTg8J
	 T/0fmEZZ5tDZWzNR/+5dMddl9rKhTAZqmJJ5yfEpbc43HtHjSOLy8gyOoPhG71ZHipLd6
	 qYR3jD6AXLn8wf99agk+1Qq3h0RqIYmPPr+QXaIUO1s4+XQCsVMGGPQBp8MEWd1EfkQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262477;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:x-checkrecipientrouted:NoDisclaimer:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=gICvLPuFMRcWConlBuc2xbTwo74Y+vbd5k8XS88wwsk=;
	b=YbxZANciIRioGTo+c3FaUXkSKQoE9wqph0NBiN1cbG6kzZDbp4X1l08Ya4DpcwYlzgsw
	 036VwY+I42hxxfxML1CwZRxnsYWbQoMbaMv9xV/y9fp5Om8ycy5ScwgTMMDDcjxEWa8U1
	 nPom2gCTrNL1aSOpLNbPOn4Hfq7fOOqbA/sNN/ShdeKf19QAvTg6TWmYFmMgmi6ng4woB
	 q7oLT+HKisv/3M3XsBA8EbtZKvdwK+YxWKRY8C8ojtk9QL+i0Yk5Lkz0Qp6LIee5coA6W
	 av5FYF3E/60nA2To+NsBDKV674p24FocVd4fbW32BjFoRk7JOY1hoGP6sXk61YOdKEQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="fYvPZz/m";
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="fYvPZz/m";
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.47
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011047.outbound.protection.outlook.com [52.101.70.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9077606A329;
	Mon, 14 Dec 2026 15:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9077606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=fYvPZz/m;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=fYvPZz/m
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ApE5kl/AW4PSflNDLBLGmAPbgppcyvL5dcO1Pfvky4wDBWPNa0dbLTyAUULt0uPlGDN5pgDD9XTKqK7jaJvsQyE+9s+6ohaUtrXP0N0jr5jIfU5g7jXZgFjfCvQWe2eJ7Ov8FTMwbCfN6G2yer/7VOZ4H/r/XsCAsuhgcN1DK19c+Iq6R8lGQzxWuWvNJToPziwj4xWGxrRXi9puzxqtoteVyPf92Oi7F9Scz0A6PMW7gZnITALpGe/vtUzvCrfYWmGybM+k5hVSPZcA2wq8Vkbz6nSH7K/7L46n83CGz8wVR2XxZPCMdcs1JXx2Z/Aldvrl/ZERXKHJkVUSB7IYJg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gICvLPuFMRcWConlBuc2xbTwo74Y+vbd5k8XS88wwsk=;
 b=KtKrTXi/QhypP61ceHblgKgMp3uqNMDS/x0jBS7cadWFyNCJ8KDJvwukoR7EVB/9WKAYVop+dLroqG3FJmX++D//E34WIxNOKPyshs68WaryGQNTmY/kHbzFu9w8ixmpSF3pucOkuQfWLvaBNjyxinUhmTT3NDKsGLEZnhtWhjdrdjIzgsmN3B2Ls9IT5fbM71B81idx4e9MtlxTt57jdAuuitAyC6IA0kar/+JrBZnMkRdqFEkgI34nE07o/QAQwka2mXdUo16vixFGumv5Pe6mHXd59dLVfKuas1MRbLnwQGs+K7w6mWoA+YtgH/loLJvQ10YM/uLBdT7MnANTXw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gICvLPuFMRcWConlBuc2xbTwo74Y+vbd5k8XS88wwsk=;
 b=fYvPZz/mk1Qek0DOa1IiRzb8Uk0QBx8jgSb26uBniI4DyoPULgok5PdtwByAvymxlz5YX85CG2X7WHABwFlzqdWQ077fI2NbkCVVrEpyHk0R5eDSWuq0i8KQK2vM61ofg6wKddKyjIXnTzdJ3dAPWNwM+Khm6SMxmJsWL1M8dX0=
Received: from DUZPR01CA0238.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::9) by DU0PR08MB9727.eurprd08.prod.outlook.com
 (2603:10a6:10:445::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 15:33:19 +0000
Received: from DB1PEPF000509FF.eurprd03.prod.outlook.com
 (2603:10a6:10:4b5:cafe::b) by DUZPR01CA0238.outlook.office365.com
 (2603:10a6:10:4b5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:33:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509FF.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 14 Dec 2026 15:33:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BxFdG0KTv5wweKjvJOBl+k4Dr4FCkBp5p7tQDj1ywTKUG4z7ngTajY5UllIEKfDRhxE6IbzYwcEXb0B5w5/RX9sw4kJUHDGuvYR0Aj/hNS/FdJp9+Yj+ATgdPByomOYgP6Wx80EAvMeTktVFxc+fvt3NWywm7DLP8aQ0e2lBGToiTiQwACxq+tlWcbq7O+XlkD3ZCTQfylZp3Mxcrdik9lGi5mmdCGbUYuPh5Qpkjn/Pdmy75itm8PhI+f43vhxmHqNsgOkgn1futZ1a+lSFu5lhosZZp3VGPCpVqjZONdyEbDyhtQXg/BXJaRBcw7z2CDa6UFF4tgCkontUFovL/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gICvLPuFMRcWConlBuc2xbTwo74Y+vbd5k8XS88wwsk=;
 b=r9XLBAU9KjWAtfegqyt3xPpEy9K90B2IFX6+6kIyzq8IqAsLIoMAowupjd6kAWVhn889A3tLOjheLNGo32Ewz9ZrmUsU+3JgHgnueJNqa/cbuX/+ic20EcZQOcJ388utOjap8jVXoEJf8LstHbSD++ceyiV72SKJhse3kdMkjqL3AP7ljxciAo/jOb8rrsuOq/+i5s254YwG+0baT5cozL66LdNwN7GstvgkvxVvZvUAgdAJUsrkcBK/wVUUEHdqkSCnUD5AtYZNWp9HDKFQ523BoJbW7z8HZkdj4I72qBHAZZQLRitZDvf1H1iwGNeuexquLUXeZe+epfeqE85JQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gICvLPuFMRcWConlBuc2xbTwo74Y+vbd5k8XS88wwsk=;
 b=fYvPZz/mk1Qek0DOa1IiRzb8Uk0QBx8jgSb26uBniI4DyoPULgok5PdtwByAvymxlz5YX85CG2X7WHABwFlzqdWQ077fI2NbkCVVrEpyHk0R5eDSWuq0i8KQK2vM61ofg6wKddKyjIXnTzdJ3dAPWNwM+Khm6SMxmJsWL1M8dX0=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from VI0PR08MB11823.eurprd08.prod.outlook.com (2603:10a6:800:324::5)
 by DBBPR08MB10556.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:32:38 +0000
Received: from VI0PR08MB11823.eurprd08.prod.outlook.com
 ([fe80::694c:3790:be1a:8ddd]) by VI0PR08MB11823.eurprd08.prod.outlook.com
 ([fe80::694c:3790:be1a:8ddd%4]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 15:32:38 +0000
Message-ID: <f984c1ec-90f8-4d1e-8b6f-f99c58d25675@arm.com>
Date: Mon, 14 Dec 2026 15:32:32 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 03/22] ACPI: APEI: GHES: track error status pool
 allocation size
To: Jonathan Cameron <jic23@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>,
 Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
 <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-3-157aac88560b@arm.com>
 <20261210002537.63ff5fb3@jic23-hlaptop>
Content-Language: en-GB
From: Ahmed Tiba <ahmed.tiba@arm.com>
In-Reply-To: <20261210002537.63ff5fb3@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PAWP194CA0011.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:102:4c5::28) To VI0PR08MB11823.eurprd08.prod.outlook.com
 (2603:10a6:800:324::5)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	VI0PR08MB11823:EE_|DBBPR08MB10556:EE_|DB1PEPF000509FF:EE_|DU0PR08MB9727:EE_
client-request-id: 9a21a225-2903-4da1-a338-ca7b2f0882e6
request-id: 71009c78-0d3b-4fc3-b66b-08df59f77bda
X-MS-Office365-Filtering-Correlation-Id: b649c187-7891-4009-ad5e-08df59f792ac
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|18002099003|22082099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 i/GyXLDoYv1J3NCAZdKB/ICYgUiEu6C5n9kl2/2/BtF/GUMjaTZ/BozU82LwUs6QGOo/8c8u7Slj/ulJWLYv/xK7vB8FyrmRIVK5C/uTVIntHqIz3ysirZEI5G+gyxGLSBPXiv+CA4ZxLxLdvjzxzW8D1C72AIZiyQmiSSUojcmEi+NjYzDbcFDj2SZa89f6YRWI927K+2JMKIANiK3JrEE7YhA/p7OfqSAWQTpZ/vgzLLwGgKEbXijVcCS18RlL3o6xV/+K9lDKW8EiK/zg5pK7L6ifO5esQuqRc8l+fdKwhy3xB2rb6rLISqpBLAGxTiOgv/Zm4nKHDSLTt+ccNibsYdH7hMNXHZBQFuPWArnrzwQZn8xr2l9dHtHxyFdztgcJG+edl3MULHDiMuRH/GQJYV+VkWInfc8YuCSTRjHD7iH6kM5dZq4vxmgjAh37PFjbDz8kn/+Urra4AZRh0/t9A+ng35Lx2uGJvjC5Yb4aCeGVPs+GkebzVhwYcKkQHTv8Bu00GEDb7x+aPjhwztfk907Fia7JhIGvZalhIMXsBw91LOn08N/o2LB7sHSPWtEUGPuQk3Xs263xfEwMHvB59Xmpu2OqxUSn4QVe3xw=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 Sf+QSpGlwkBKW44gFq3dw96scuYeBu0aAJT9latEbEqXqLSzY4WMrW7WfOxgzgclNDKyxjjv9DCDCtVUEsExf5PEzzwLgwC90JevgcdT8mHbLpLNkjZMk/nQSTFPDY5XtVR9bwvdD85CjGLMmUEQJ4tIaED0qXnNMZL5SI/agoOmfPTTwSYT2kz60kDeG6xJXE8Wmva17J7atkrlveYQWV+YwxS8mQvTyik52HGx2jd9Muh+b+HUCjvPPay619/jB5OX4hCfQvOMggF5tBOtSOJ9knQTRo9VxRJPxQuHcfN5ESusOxdqwyBXAJ/e2Gk6Oqc1rEfa4t4GAv5D8pi9lA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB10556
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509FF.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	71009c78-0d3b-4fc3-b66b-08df59f77bda
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|35042699022|376014|7416014|14060799003|1800799024|82310400026|18002099003|22082099003|261102123227099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|56012099006|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info:
	cR5e1wqPsV0CQN5Dt3mh2n7UrOL4aWO8s2660S0LmmwnHfxps7RJR2GU0HypQCikAGJsZcUJE3AIQikvpdi2HvMmWNhY2QPk1W4Fl1kPWDJbT2PgyTio07Jp0cSS7Zr6dsekxvAJ02+Y9kORZhcMm2uE7S4eryAc5s6V3KiiN32Xo8af1xcqvhIo7s+dt9jxTM/nDH/GmET2T4X2uKrKW/ht2JNFC8N6v3vEk1QcTcfV7P8CkjeF+fm3MMK6m2us2uf69y2lSwHajOAhiieNhAlX6k2T2PTYKQ4prgwqoz8LtgIU3h+RKeA/cF28SGI/sIouxNNX9A/wtm81CsI2w3eeuiq7eZ+Q79OSHLSJye/e1gIywKJyMWhlBiHO8hGlv/pp9puRJkvuFDrUSlU7UZHKx69A5Pt03rtUtrP3tC8jQgqxeodRDBJQ/4qsgAn6vDQDFMdTUzMtJeS2rUrKS72rmll8ha9/q1VhjkouKDf2lyLgRKe2Q9hbcCVR+zx/L+RjvwsqRA+t+bHYLWOmVZIe+ozT3vDpMFizoCF1794+F2p4cq15cHMDcfMzCPrlCGDTqQTcTegtNETtirB3En4rCoqVsdpKHYrDRCw9F3b2Kci1DU5ZlruEDLkBZiQilr1ZAuouKceCM2QEKMr3Fg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(35042699022)(376014)(7416014)(14060799003)(1800799024)(82310400026)(18002099003)(22082099003)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(4143699003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3tVfZEGi/K6Pvk9qS4gfv07IJGojqynl/6bdOhv2S3zB5RttBR98Qf6232GPu6KvhwHxGuzjfiOwcgxo/nDkAFQjekrId7Uq7PIxciP+BctKgeelNnRjaUysA59TwSXuT5aZBmpT8vKwYzOPD3PNCyqM0lK2z3HI45roRwbGWh8YoOaFZ/CqLtu2S+wLxI1CdK4ua2bEGWb8jJMxKlSrF5UhbdSJzFdmpKPfeZAJpeNvaneiRC9kV+5NsyIEbflmQah8pgXZ4lHYzu3DM88iiSy6h33WUm6pE8bU1yrSd8aalnNnGNwdMeEGJ0DAdAVaKvIwtEO6jffslF6W5v18YylElRJTi1WO29zc7LQEH8Jq1Y/+MKM44JBREsSEa6c24ANzr/Gec20aE1HVSSOoOgDraccUIcQwMCxu880wgto7+MYiPmjmciSVh2NoT+Ga
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:33:16.1471
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b649c187-7891-4009-ad5e-08df59f792ac
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FF.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9727

On 10/12/2026 00:25, Jonathan Cameron wrote:
> On Thu, 03 Dec 2026 13:40:08 +0000
> Ahmed Tiba <ahmed.tiba@arm.com> wrote:
> 
>> ghes_in_nmi_queue_one_entry() allocates a queue node using the error
>> status length read from the initial header. The subsequent full read
>> accepts a shorter error status, but ghes_proc_in_irq() recalculates the
>> size to free from that shorter record. This leaves part of the original
>> allocation in ghes_estatus_pool permanently allocated.
> 
> Why would that error status length change?
> 
> The Sashiko talks about malicious firmware changing it.
> If we actually care about that (I don't think we do as guarding this
> stuff against firmware that is messing with us is a hard job)
> then defend it where we take a snap shot.  So in
> ghes_in_nmi_queue_one_entry() check the length hasn't changed between
> the header read and the full read.  If it has "scream" and fail as someone
> is attacking us.  So basically same as the too long question which
> will fail (I think) in cper_estatus_check_header().
> 
> So as far as I'm concerned,
> 1. Not a fix.
> 2. Maybe not hardening that we want to do.
> 3. If we do, then harden at source for malicious firmware, then we don't
>     to worry about the size changing anywhere else.
> 
> Jonathan
> 

Given that this primarily adds protection against malicious firmware, 
would you recommend dropping this patch and ignore Sashiko?

>>
>> Store the allocation size in the queue node and use it whenever the node
>> is returned to the pool.
>>
>> Fixes: d9f608dc1564 ("ACPI / APEI: Only use queued estatus entry during in_nmi_queue_one_entry()")
>> Reported-by: sashiko-bot@kernel.org
>> Link: https://sashiko.dev/#/message/20260708141940.75EA51F000E9%40smtp.kernel.org
>> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
>> ---
>>   drivers/acpi/apei/ghes.c | 8 +++-----
>>   include/acpi/ghes.h      | 1 +
>>   2 files changed, 4 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
>> index 18dc77491277..03eee0b2500e 100644
>> --- a/drivers/acpi/apei/ghes.c
>> +++ b/drivers/acpi/apei/ghes.c
>> @@ -1348,7 +1348,6 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
>>   	struct ghes_estatus_node *estatus_node;
>>   	struct acpi_hest_generic *generic;
>>   	struct acpi_hest_generic_status *estatus;
>> -	u32 len, node_len;
>>   
>>   	llnode = llist_del_all(&ghes_estatus_llist);
>>   	/*
>> @@ -1361,8 +1360,6 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
>>   		estatus_node = llist_entry(llnode, struct ghes_estatus_node,
>>   					   llnode);
>>   		estatus = GHES_ESTATUS_FROM_NODE(estatus_node);
>> -		len = cper_estatus_len(estatus);
>> -		node_len = GHES_ESTATUS_NODE_LEN(len);
>>   
>>   		ghes_do_proc(estatus_node->ghes, estatus);
>>   
>> @@ -1372,7 +1369,7 @@ static void ghes_proc_in_irq(struct irq_work *irq_work)
>>   				ghes_estatus_cache_add(generic, estatus);
>>   		}
>>   		gen_pool_free(ghes_estatus_pool, (unsigned long)estatus_node,
>> -			      node_len);
>> +			      estatus_node->node_len);
>>   
>>   		llnode = next;
>>   	}
>> @@ -1431,6 +1428,7 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
>>   	if (!estatus_node)
>>   		return -ENOMEM;
>>   
>> +	estatus_node->node_len = node_len;
>>   	estatus_node->ghes = ghes;
>>   	estatus_node->generic = ghes->generic;
>>   	estatus = GHES_ESTATUS_FROM_NODE(estatus_node);
>> @@ -1467,7 +1465,7 @@ static int ghes_in_nmi_queue_one_entry(struct ghes *ghes,
>>   
>>   no_work:
>>   	gen_pool_free(ghes_estatus_pool, (unsigned long)estatus_node,
>> -		      node_len);
>> +		      estatus_node->node_len);
>>   
>>   	return rc;
>>   }
>> diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
>> index 7acf209061ea..56274dbe3bff 100644
>> --- a/include/acpi/ghes.h
>> +++ b/include/acpi/ghes.h
>> @@ -37,6 +37,7 @@ struct ghes_estatus_node {
>>   	struct llist_node llnode;
>>   	struct acpi_hest_generic *generic;
>>   	struct ghes *ghes;
>> +	u32 node_len;
>>   };
>>   
>>   struct ghes_estatus_cache {
>>
> 

