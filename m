Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309814;
	b=00R3/QtU4eODs564R8TfscJInnEyyZX5kx+tywYPNFeZsamM2e11JR8ghHhb5vTpUWK3
	 ozuRy3wrQ8FgjsFWYA8FaT33MEDUSugPmJ0wA6SLW0cRceJWyy2uqcDehARFVeQIxQbLe
	 4mv79Un11nE3bJ6kuatpj/oVFmip6J6Ac65A7mgB/8shT/+66AeRMYtIKI25AU39ektvG
	 mb9MQl2hhKqh/I7USsNGIlk8Ezj21BxHnDWF9yEBD7+MlI82sn3Y5HNde2Mz2CCieiKDI
	 bHhCdfepQNmcf9Re0ww54lp20aP7V63ktNCf6id9/Z57sjGrqYScLb1Q7kQaZ1wdThw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309814;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QQ3Y//W+ZRTD6i/W2tZ1e5c6dInrgDqV5xsmc3pECLs=;
	b=IO/FzmDtSCMLZedf+63DGuwGhU0St8SwjhfoSIbCCPzboXkiQjjJX5WJwq4nfkHtrCdl
	 TodlyK/zpjom8jdAUQuBjxcziM5iZXFxZLaugnv4m5OmwTVSFdRyKMR/ll8DYqSK88A/a
	 Yp3AHwk8CHnuzoTgyK8lMqO3zHblc9N3wryVMlblrP641K0ynhC+nYND85xfJbWYx7TlS
	 yL9lrLRtjL70X2osOmFPrfh/ab7O5NUftx7AG9oDo97SmV5L28WTA4XF+3IcUdxrdM2YM
	 7EbsLDGZoxyxvf/8V0lsGIbBf0vWnamO7pBJ1mHiyoDnoQbXN3ch3o26EvTVeoyhOvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b="Qn/6GkcJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.71
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646FE606A322;
	Thu,  3 Dec 2026 14:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=Qn/6GkcJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A/nivGB5FSud0lmakAvOnvC/4bmEmo0tD8UZQOx4ISzHfXJrW4lxljPQja5/jP3ypeU7X7HhnKfOy6DKlIBqkNAG7FDWE0FScJFg0/m19IXAvM3sjb735XZn1tDAsHK4St3uGvyuqk3oXL5MNwgxwXNC/yqMdt9ifIRPwnvDy8L18VXMoNhNqUTkwJ3f0O8o/LFjWkENXi0cqhNPwTOLOrFZHNHdtYkHCjzld+u0y585hCQAkk/YBKGrB1tSOZd/uK6+zZGZhs/0lGvXJhoP8bkFCijJK/+kOA1YDD9gebhWJYPBTzVsgsc97FuPv/GiWN5aq8jWrIc2w+IcEIJbEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QQ3Y//W+ZRTD6i/W2tZ1e5c6dInrgDqV5xsmc3pECLs=;
 b=fF/ggD+9Wa9zYJDINK2kvkgWqdPcQwL6AyznIOJbUb34J4E9p7EEVIEDMCs6rX7rMd7CjaTuegdZLbthHcj9qQebVUplNObzOb+VzbRTBOKBd7ZsCjolSlTKeqRfAxQBI+JdlOu/v6Hi/E7L7SPdXmrKudMpLX5Nce93nwzMUlxcnpa5oDf4c6pSgH1cyGDslSI24UcevPUdNsfxYZayDJnhtL4k7XGbEK7/NQzXrQXnOo3sgyaBOBdASNgBANZGh44R3s6nWOZtgTlXXeEYVFqRbnP9paxeKxkvN2g4f3Kpxcz5hWEeeOpwXxlsy4Sb5zRefZxXhf6fI/y1YNjcvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QQ3Y//W+ZRTD6i/W2tZ1e5c6dInrgDqV5xsmc3pECLs=;
 b=Qn/6GkcJTrV7KF2hR8OJFULvt6OZQvs0I3d9LCvnnFAZl4gSGvpVCNwX72MfY0sG9EM8K0r/JCr0Yuhxl7kJCIBL59Us7y1sTzvelzzbrD3Ru3wvwBBzByu82yFll3V1WeRXMg8ot/LMZVgjwV0wDuviMQKEIJDntHI8P5+HFaP5WaZTlmwldHd4MoxRwIAhx4PpsZBNDyUCN7pd3Xzo4guhL2qGJin99nUYoQEVArLbaSTSg52E9yPdK3Knj3gFx16OdpGYQ4RrAO7IYyIN53aB7ASIKWVLWhSNB465IvsBmj3EMkePSdJz4Y5qw1iVdkIQ6z4sC8OCy+z2gnQu5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by LY0PR08MB666962.namprd08.prod.outlook.com (2603:10b6:404:204::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:56:50 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:56:50 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v3 0/2] x86/PCI: Work around AMD erratum #1146
Date: Thu,  3 Dec 2026 09:56:45 -0500
Message-ID: <20261203145647.707695-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR19CA0007.namprd19.prod.outlook.com
 (2603:10b6:610:4d::17) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|LY0PR08MB666962:EE_
X-MS-Office365-Filtering-Correlation-Id: f311ebdd-fcd6-49ee-4ec0-08df514da8e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	kOShk1rm5FIw6glI4kshkLBuEq47AezxApzlPVCbbS/cuEFF3/+LO/eTd99r8jPmhZY3IR6tT4gGG/FAdhYkjLBR5aIFty6yLYtym5ff9Ap9IPioyMRPFRX/0pNFoxTPWmJYxDH3XK9p19ehbB5nXa60uFj6XBGvwUSKPnuJNlMLG7cJ8u10P6u3Ibn5iUDGgY6UZ4BkAZLbdn9Y7SefBlfzbPR6hdqaekix5ZCrZzAxSubUyz81niNcZ9mq5S/Q0majjYvvoTEOoOvvPZDkfBg+wkW07pBteLJghIcARbTf4/6Sv/y/iCDpIF2cl3qPRuCFJDHPpk0oLfRcs1mKpwcb7Nyuk3cra21K0ZC2rS/Q7+1i+FXpJt7kz37JSRoRdLajU81g8oMejxBj2wNBVmnf1sAPH5nE4qvLepzR3Mx9NefHjO4DWCWkfqrkNEAmYArY00mfMgV5AKUCGrsfh8ylm4ZciwHzD6YXpGOTPPMgP18YjORDedaT7amj16+oRJab2jwbqvxH7mZFiKZfimTJSr/90sORv3r+6vIU3qvF2emDIKY3FuviKwq0TLXnEJEYrUcnOHmWCSG3dkfKv8eeA3K+mEnLvX8hXWI36FP5RAzhwBJD0GAnum4sZwY7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1nHbjxNpY9ohP14pGiugDL+TImD2aTIqraS64+gzVNhGkm3BlZxuAZoBVJOy?=
 =?us-ascii?Q?XepXrilHVlPV7cCYTuATHkfgadJ0AgRq1nI8EAxcB39SR4QyexNXx17vmXEd?=
 =?us-ascii?Q?NiQwKCLksaHpuu31upk8SInMPqvqKfkTacRPlDMe2vDRg3d5VFtnGHL3gTp4?=
 =?us-ascii?Q?kFGBrQU2AfFJjpOawqxL8cGSgqb7cXlPC57s0DGfEtjurbgOPlezBUHYHWwd?=
 =?us-ascii?Q?s8G467n4URkLaffppQwLcsZzceFhYyxYowqg5g1Ks7UYh2PRukmS/taqZ52/?=
 =?us-ascii?Q?Bax8nN+LEXdmik01b9tzx4Afz8GwvEb2S9b0AC29joBUNlvxABTAUn12QyAW?=
 =?us-ascii?Q?GTV4NOAmWVPg8fbWqd5YM1cn9ULrw8SB3wQDZU38oiZRV0xU93NVbTKHr1vV?=
 =?us-ascii?Q?gzi3aFy/v5eA6yxLCdeHtzcys8oyT2f/GgcFphl6AnqeFu4CdobqCJzQchCk?=
 =?us-ascii?Q?f2s7LrDUI+yd/px2f2nHqHsFG2CU+M0/rVbmox4pWlsD0vXOOOMevaeNp77G?=
 =?us-ascii?Q?KDNEjeUazHlxum87JADVitPzbXs+Y7qPhVDBvPfSf/MV5rMGNQMGds/c7IOM?=
 =?us-ascii?Q?WeEUX5gO2RCJUVlAslXkIhY1c95WUW9n7vaPFKvNTMQiFu0w0WY1HWgyRKsI?=
 =?us-ascii?Q?sKnxyaKgIQ0NVKV0eWelqQWne9amFhbEjLvfSmb2BErt/3V2b8ampgKEPYsw?=
 =?us-ascii?Q?qsYpFeflp1eNAk9ZP8sEEG6z0kkO3Iwyrc8GstI1CKf8HNxsZfKm3Zuvoj8E?=
 =?us-ascii?Q?Fhbl6L5a5xuwFCYvHbbUMJzE5XGYSpgphGfyDd8NZHi42jHKZTFaPTOvIU8X?=
 =?us-ascii?Q?KDpSHe6tm9GzEiL+552s7IzFHL+0+SegrAudS6rdTP1Qm/1GsgQuUpNZm/kf?=
 =?us-ascii?Q?DoVvEfR0N1LJXzSy5fWvjvcGoejTA81xqVVVqONawn+EFrplZXGhMjvWIdSI?=
 =?us-ascii?Q?AGYFAgz6kCRbckQkL0mVlJEcFmZ1nE0VPoT01yEIz5+FxzyacCPGMclDXfae?=
 =?us-ascii?Q?7XsQX65w9qQHhaEFDz0E8HoczmcfSEy2yWJAGkTY1dDpGsTtFZkzP9YvAaCC?=
 =?us-ascii?Q?JP6CQHwubDjIMYXto/oNEEEGq6A6IRc7hPlm2Vl4DiPKqi9NNktqTTfHBTqf?=
 =?us-ascii?Q?VzIXVOrqwQ/lRl6O9WQ2HlIZ7EYVUSIbZLbt4qmhN1zur7qg3Xzj8LUHRC+W?=
 =?us-ascii?Q?+n/jYRCBpAYKP1ibck7MF4MGivBrLKH4ANVlhYLR98MzkoSZrXQ4OqemdiCG?=
 =?us-ascii?Q?OxzFU1wpfkdfV6j4Gqj4bVEywsuPEhyyYh7K1h0hyn7VDq28KJzPQvKdByUR?=
 =?us-ascii?Q?PLJG7yMiZUZJq6U1qYe1GQAh8uAQvfi6WjxM2PuI5QJQrCRe/Xp65OoNP1ZS?=
 =?us-ascii?Q?qGyzDEFEDoMvwX1ae5xrlWHQAFeyUjZwXrx+Mz5UBcmQQtqqX8U195OaUsYk?=
 =?us-ascii?Q?kVQJIvWN9r54oFqvz78ySJTbdTHiy1PNib5+bh7Xr1nqMD/W1Tdfaw+tcsw1?=
 =?us-ascii?Q?XQO+Cq9w+8fatsi5aoEAOs13Xk/eLIBb52v++LyHjaGYsiAmo5gSfOO2KVWw?=
 =?us-ascii?Q?GOAb5YFFMd59Eu2+JIFzFHvjqMRRXtNu3yXRw4xUNoNYImAVvY1yMzGk8MEN?=
 =?us-ascii?Q?rS9xeiOwlSCMnkJ4fQ66odyMJgC+bedXDTKjgUa2k3exDddymX6+UjWE1pWF?=
 =?us-ascii?Q?3FQWx9vv14UQxxXSbp//Wf6z0yy3uYOSUmRKbA+EJfUtlvBbJRf/RfO6O/JB?=
 =?us-ascii?Q?+D3otj7ERQ=3D=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f311ebdd-fcd6-49ee-4ec0-08df514da8e2
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:56:50.1928
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: niQMVIRNqUs8xfRMre6U/QaQWxOev/tUimKaVfl4uihM38lH7CjsrodNlXHdjcZPigPoctA+Ryc5EhslbguXXRqHcgnXtGudegYoZnRJTFA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR08MB666962

AMD erratum #1146 leaves the DPC RP PIO SysError register of affected
root ports in a state that escalates RP PIO errors to a System Error. On
our Family 17h Models 00h-0Fh systems that ends in a data fabric sync
flood. Patch 1 applies AMD's documented workaround to 1022:1453, the
root port of those processors, where it was tested. Patch 2 extends it
to 1022:1483, and is kept separate so it can be reverted on its own.

v3:
- Drop the CPU family/model check. 1022:1453 only exists on Family 17h
  Models 00h-0Fh, so the device ID already limits the quirk (Mario).
- Add patch 2 for 1022:1483 (Mario). Its commit message records which
  revision guides do and do not list #1146, and the quirk comment notes
  the other parts that use 1022:1483 (David).

v2: https://lore.kernel.org/r/20261202170954.148541-1-anthony.pighin@nokia.com
v1: https://lore.kernel.org/r/20261201041109.2656367-1-anthony.pighin@nokia.com

Anthony Pighin (2):
  x86/PCI: Work around AMD erratum #1146 on Family 17h root ports
  x86/PCI: Extend AMD erratum #1146 workaround to more root ports

 arch/x86/pci/fixup.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

-- 
2.43.0

