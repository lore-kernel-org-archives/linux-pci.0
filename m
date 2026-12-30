Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623111;
	b=2/DgCv/OnBDKLhd1ihL6vUApaif4L38cs78Z8WYSfveiZ6jNs0blXRO7k5DRVS1muq25
	 sKbh189aIR4gN9H/oH78D89NmhYbzALe294vmrcvZMIWRKzjmmTdMlB65SBXw/SQ7Niz4
	 oxbyTP8bBSXjBpkq9kS4LzGengAiALs6FF262j3cWjQI53p/OA9uXrsWa6MthQZe4wio6
	 At+CHYtRfy43Gj9u6Tz8nj5Mjf6B/f35YoCZo68udAxTomEcH7JnkgTimcC85xN12jADt
	 rbLy1jd/Ez8+WhCBtB5amr1KqikYFok+D1BSlUIiTsbbnVOHxgae18hpa2y3E7Ngstg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623111;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=SCLn7ourXAOAmqdbcPHlpn5yPbIX+52xFpyfT6wYHL4=;
	b=MTaUclg1qk0JmGseDI2gKLSTB6AciPPGyI/6YfH3nXGmBdDmaBgXySJxoPsVS+SKijEm
	 4EkM7SuuCTtbArfMu+GjpaBDOsR8pwB42AMdmTdzKGUQWfls592vbLxSQVhj5+xTSZmDg
	 e9JHLW3TxRrBvEQPR5NRz/jj0pzmDBf5h+9ru77rke76Hf05UwtGFhzhvnOMsRiR1J2Sb
	 pVIAKf0YpZLqUov47WCJMSzYSSnVsayqh6voAg7/+jy7uLaL63Q+gALZZcmon7dRCXjqL
	 gm3BkqWg0SX7XLboa1CY25b1v3FuqcEMKPBA22ivQ4MVyDbXZWA3vk0RI6mSEevbyaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QuFvnDdS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012066.outbound.protection.outlook.com [52.101.53.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13A3606A31F;
	Wed, 30 Dec 2026 09:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QuFvnDdS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K0S/Z7dkEuMogzUul/bR+ZV+dlvCvBYAS7oG9ZwGtH06+aHMN4j9Y2mocwkGECj7WnvfhM9wEcFRZlKF8fkEIQgRklOrcVq+o/8F1eJzlQKuRbYHeZASJzYXho+ABLxYjgJ/kJRNN3gjJc8izMucANfOcFhFRwkebYyOS/qklTyfaid32pgwWxfwNoowuXlFEN6jw7nb2cp+D7rk0M9p/EsecIp4YIrC3lOV9aO5zop5GglenPj//nSNiNrILIVIxp+QpPiOOXpL79KKA6ZOHThlqaxjlNFwYU8KaAvqeRd+4jky//hnf/SlwL25coD1SEbRAAQma/yhDwwmMld7SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SCLn7ourXAOAmqdbcPHlpn5yPbIX+52xFpyfT6wYHL4=;
 b=pvR+KKgsfsWwS3rE3bd/gOnSA2ldiHyR7QsgfpTntxmytYsG40/52oN5EgwXfVkTBRNrlv7CWNX4hKFaaBSCJDkyfG5cLFU/gq0rdo0kXEUVkFouYdhVLqoiYxxlAnp4UMkVbkEcO5SE7TbvepSIs0W4EH0IvomA/Tbka0lUDriBpmV69KL4dN4S4yeI3MCkw/QCVzj6TAO41lXzAIf7JSf9aZuZpQRjfR777icH7Psqdm+01XOU76P5XrdKMeA2Afshphdcrc0BbrTzj8AGSG4CWU9yA0ypbqiw1uAPG9G9kfw9vDRWy+6o1wCW6U40quviFJGUB33u8auPAc8TmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SCLn7ourXAOAmqdbcPHlpn5yPbIX+52xFpyfT6wYHL4=;
 b=QuFvnDdSAuhtJI0O6SiHhN57nlwMFY9TYvm6erc6jOCWsSjQVqrMFHUs5d47y8Yk4kpzoWOCz9bW9LIMK+VAgRv6RMR87dK+ge/VIDjregYPbOLs117+BGFx0REpDzJrJDnkNmRe+zkJQzcqSjjspZWFlufrmKHMXE6+JcZqBY2UpBCp9AswP3Oy23Vz40vkCY/7OgBW8l3Rz8OgfmtI4hFQllKeZmtNxTfzyKRS3fHVLwlIWiJvu2a6CGLkrqkfTfo8hVZWz0vIPOJFjYquRelyyRFhBjTZxWEhz9iq7QpiwCe/JrDkDBXpix0FrWO7JgE5tW8beWaU4OhM+Q/wvw==
Received: from MW4PR03CA0314.namprd03.prod.outlook.com (2603:10b6:303:dd::19)
 by SA5PPFD911547FB.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8e4) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:31:43 +0000
Received: from SJ1PEPF000037BA.namprd05.prod.outlook.com
 (2603:10b6:303:dd:cafe::53) by MW4PR03CA0314.outlook.office365.com
 (2603:10b6:303:dd::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 09:31:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037BA.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 09:31:42 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 01:31:23 -0800
Received: from kalok-SPC741D16QM3.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:31:10 -0800
From: Alok Kumar <alkumar@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
	<skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
	<boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
	<lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
	<tmgross@umich.edu>, <markus.probst@posteo.de>, <jhubbard@nvidia.com>,
	<apopple@nvidia.com>, <joelagnelf@nvidia.com>, <ecourtney@nvidia.com>,
	<cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
	<alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
	<kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, <xinmengs@nvidia.com>
Subject: [PATCH v6 0/1] gpu: nova-core: add fwctl driver for firmware control interface
Date: Wed, 30 Dec 2026 15:00:55 +0530
Message-ID: <cover.1798620169.git.alkumar@nvidia.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BA:EE_|SA5PPFD911547FB:EE_
X-MS-Office365-Filtering-Correlation-Id: 3cf1ff76-8e66-4b46-715a-08df6657b6eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|7416014|376014|1800799024|11063799006|56012099006|6133799003|3023799007|18002099003|260925021911599003|260925022911599003|260925021311599003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	F4/07YCKVqLMnmrka1FCZKvkQIIGAT9j/rjOUyfSQeMkqCBVrM2gSiUcZGcUQmdz61H5j3IbBMQw3FFRWRCDyq4wxoVOzzqJ+JY40JwoWAi+3Sr74J4T68yMVdO8Axc357t9PKgSSi6J+0826D59CmXBeFPt7J0ias0mBjw1IFhnMjudPye8xzB6mFHcV9uE5UrJ4Ex4INRO3enwYf0FteCp2VBmkv+cWAmY/Ce7IasUkw3TvRzqJl9zr/UVC1zJZ9CFvrV7d25dwUndowjx1RDmzOOdj2be+BxzLtLXkNEWUFe3ZoFHtYiXCyjO+p5uC2uXLjO4EwPHVP3fU1GynGsfxuIZVkTuhNusoYTQBPvF0fazdfVtPv17kh4AkG8Xf9NH4TxaeixKhx25sEAzbQn+cpOCE+xiHA5FWFWa016U0zYghEj5+58LJ/09uAmDQ11eEhEorjW3DzZqcr4lb3MxLv5gAxOvljw1iX+B/6icLpL7joVkSQZ0xaV+0LFuB7fX9KhjmoPwq6e8ta3zhqWO6XbYAC28k36rBqIqgDlOccyehhF+L+MbLj7ZRXTYtE6Z0VC41jTVILazk8PDdqLDHkzNbSpuZO8P/n7OAGRUjVpuLh7ToiFGNitpYSANnK9sN0MjHSVSq3Q9pngCiGLqoFTc83NQ91lPEySQADB4nJ1/gT0hE/iRbaXRUsOpX946wA8fIMpLjuh3gZuYVg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(7416014)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZBhYDKGv0NEk0rh2h6daSr4jlMrCl+IXuYCVAv5jjQanK4h6xtNYUNnmfCD6Lwl7cp/QmM3TF0dXzRIRbLbj3UOWRMJZIaju4d0lGkj+d6gPJMmmCwbGbY1kxNpXf+zAbBIeKtao1B/AsXmxcwkVI8qtioBySM9Mb9+OD2OUiJRYmquEzQk6dNUjpamTbxrEGHPgSThLAfo7wMgdNS8/iMvJVogX5iUhV5lwBfxUwis1+yN+p7gDdnM0cK55yQmCBA7uaBIFj7nGjadIlnUDuvsAXKU5eG3YLdB39Ng73srbz5A0HDnizeQaGXAPg3QdXQFCMdrFWM30lsFYd7SoelxGY0Ttr5A2h1eTNytviCiiak5wLwK3eT2X8vOxTwy8O50vPj6FJ0rMNm4i/+wc1sqBSueIUHa9s/BMfHZtmMNKmUavEQ0c1UrhRqD9LJgc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:31:42.6717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cf1ff76-8e66-4b46-715a-08df6657b6eb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037BA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFD911547FB

Add a fwctl endpoint to nova-core for the GSP GMC API commands used to
manage vGPU types on a physical GPU.

The request passes through the Nova Core allowlist before reaching
GSP-RM.

  userspace
      |
      | FWCTL_RPC (FWCTL_RPC_CONFIGURATION)
      v
  nova-core command allowlist
      |
      | typed GMC request
      v
  GSP command queue -> GSP-RM

Userspace supplies the native GMC command ID and command-specific
payload. nova-core constructs the transport headers and permits only the
seven vGPU management commands for adding, querying, assigning and
deassigning vGPU types. Other commands and scopes are rejected.

The eight-byte request header contains a native-endian command_id and a
status field that must be zero on input. The response echoes command_id
and returns the firmware NV_STATUS in status. A successful firmware
response includes the command-specific payload, if present. A nonzero
firmware status returns the header alone through a successful ioctl.
Linux errno reports request validation or transport failures.

Changes since v5

  - Make the Nova Core FWCTL endpoint optional through
    CONFIG_NOVA_CORE_FWCTL. It requires FWCTL=y. Nova Core and Nova DRM
    can still build when FWCTL is modular or disabled.
  - Assign FWCTL_DEVICE_TYPE_NOVA_CORE the value 5, following the existing
    device type values in the UAPI.
  - Rebase on the current drm-rust-next tip.

This series is based on: [PATCH v9 00/29] Introduce NVIDIA vGPU manager [1]

The drm-rust-next base is:
	https://gitlab.freedesktop.org/drm/rust/kernel/-/commit/a46b451f01976c7ad7c32213ffd749511b4eeb14

The integration branch includes the r000 follow-ups V2, the Manager
series, this FWCTL patch, and the companion VFIO driver.
https://github.com/alokk-nvidia/nova-core/tree/nova-vgpu-wip-20261229

Userspace tools
https://github.com/alokk-nvidia/vgpu-tools/tree/m1-nvkv/fwctl

Previous versions

v5 posting: [2]
v4 posting: [3]
v3 posting: [4]
v2 posting: [5]
v1 posting: [6]

[1]
https://lore.kernel.org/all/cover.1798550026.git.alkumar@nvidia.com/
[2]
https://lore.kernel.org/all/cover.1797576992.git.alkumar@nvidia.com/
[3]
https://lore.kernel.org/nova-gpu/cover.1796197508.git.alkumar@nvidia.com/
[4]
https://lore.kernel.org/nova-gpu/20261124144204.19072-1-alkumar@nvidia.com/
[5]
https://lore.kernel.org/nova-gpu/cover.1793906674.git.alkumar@nvidia.com/
[6]
https://lore.kernel.org/rust-for-linux/20260305190936.398590-1-zhiw@nvidia.com/

Zhi Wang (1):
  gpu: nova-core: add fwctl driver for firmware control interface

 MAINTAINERS                        |   1 +
 drivers/gpu/nova-core/Kconfig      |  12 ++
 drivers/gpu/nova-core/driver.rs    |  28 +++++
 drivers/gpu/nova-core/fwctl.rs     | 181 +++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/fw.rs    |   5 +
 drivers/gpu/nova-core/nova_core.rs |   3 +
 include/uapi/fwctl/fwctl.h         |   1 +
 include/uapi/fwctl/nova-core.h     |  36 ++++++
 rust/kernel/fwctl.rs               |   2 +
 rust/uapi/uapi_helper.h            |   2 +
 10 files changed, 271 insertions(+)
 create mode 100644 drivers/gpu/nova-core/fwctl.rs
 create mode 100644 include/uapi/fwctl/nova-core.h


base-commit: 3c948eb65bd7e0a5aeaf6bb90a3e16a30924100d
