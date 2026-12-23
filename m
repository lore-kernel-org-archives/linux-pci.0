Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038282;
	b=JQoohT56G9kGjUASFb+vJ2nIyMxKtvREWkeTe+Z4PCM1Pujj7VBBygKCY+aAjTrL8xu4
	 7qLYhkMHQvifoFDPT6RPWJI/hEO1y5XJW8rke09l2YcRQUPSDOWoR8IUfB6gIpM9r0Vev
	 y2xElWOeROpglBbRlkvwOizLIioU/WD40dMs39y+XoAF6LuTaBtWhm/VLhv6pCU7q1Ul1
	 Mkh7zbyoVP7CuqfRxFOZh29ujBNNBpa6OTYEomMN0Oi4EkCRHpoQWOiPrMkDgPsukXGEL
	 hq6kH2X+fJJCmVSEK0L5UOWSIhztQ9hrVGeIAb429BCZ0pA1T7RFhhaKM5Sd9l6QI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038282;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=jCc31z8qf7HI3c6tw+JRnXb84IYbrYCIFKSH87eI1Mg=;
	b=K3j5jYoBcc56hz3305kwaSbf7Q1SRtgtS1ioVfNMXbJ4zN08KiQspQFqeETV3lq2k5Z4
	 ItCO7kP2m03r4h6erV5j2tjKe55fRP3VirZP5b3QFkg88aA3DSDL4xztZzff3F5608w7B
	 hnxJnmo1FNuLIiq9mUt0Gxlb9ETmoHokVDOvtI6pADFPrhfYekG1dmRmunwGT4reONuO1
	 xmdK0n6SXEc2jRwGbqGE195FWnScYYDoadcdM9ljp6DRPWbW5DqQ+VifYM4EXCnANXUf3
	 SpdGKjeGilnEm9S0Wq7nmNlaJeU5RGSPtp7qiR2YvNmhYefgQ5p6HBCxuItBwjNtgAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aFeIVy2q;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891F2606A31A;
	Wed, 23 Dec 2026 15:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aFeIVy2q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798038282; x=1829574282;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jCc31z8qf7HI3c6tw+JRnXb84IYbrYCIFKSH87eI1Mg=;
  b=aFeIVy2q9vwZmzcCCmoTI25tlErvkce638pwuNGMR2GucznDyjC1plYA
   zDCfl4H3pRFapeKgYjzpJf/DMd+GYJMZVXgnAuQgti0GGwiPWWpH0XFO1
   yWoDd8nbIb0lOPwIOonzB70XDSLyuz/OFXjgmzSH8NK15u0W4iJStDG/h
   ILY4lgK3rE8Ofu2CtgI/izDBU4VO95Z/m45Y2OM94U2zQE+49bHLcu1si
   /4MjD0+BmWY5pKSUAcoX/hUfY2A63dc+cS1Ap03WTa/MhfHmLGL8PazfB
   GECCULl4JNGVZfF1ax+ZnWN1zgav1lzgSIE7oKjz4hylGzP9ZxiFMFolk
   g==;
X-CSE-ConnectionGUID: KS0PDf+dT/yyaUH2/vHzjw==
X-CSE-MsgGUID: g3NnGCQoSmqGHvHRMPRjHw==
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="37611909"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:04:40 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:3413]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 17441fbe-2851-45b6-8c40-56e0659703d2; Wed, 23 Dec 2026 15:04:40 +0000 (UTC)
X-Farcaster-Flow-ID: 17441fbe-2851-45b6-8c40-56e0659703d2
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 23 Dec 2026 15:04:39 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Wed, 23 Dec 2026
 15:04:38 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v4 3/3] PCI: pciehp: Remove devices below a slot whose power control reads off
Date: Wed, 23 Dec 2026 17:03:37 +0200
Message-ID: <20261223150337.65562-4-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223150337.65562-1-sieberf@amazon.com>
References: <20261223150337.65562-1-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

__pciehp_disable_slot() returns early when Power Controller Control
reads off, on the assumption that nothing is enumerated below a slot
without power.  Power Controller Control only reflects the last value
written, so the assumption fails when the platform hands over a
populated slot with it set to off.  A removal request, whether from the
Attention Button, sysfs or a presence or link change, then logs
"Already disabled" and leaves the devices bound, and
pciehp_disable_slot() still moves the slot to OFF_STATE.  The driver
keeps a device that may be gone, and I/O to it doesn't complete.

Skip the early return while devices are enumerated below the slot, and
remove them as for a slot that reads powered on.

Link: https://lore.kernel.org/all/20261218134501.3198-1-sieberf@amazon.com/
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/hotplug/pciehp_ctrl.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pciehp_ctrl.c
index 88e29e0bb0448..4fb5c46488453 100644
--- a/drivers/pci/hotplug/pciehp_ctrl.c
+++ b/drivers/pci/hotplug/pciehp_ctrl.c
@@ -363,17 +363,29 @@ static int pciehp_enable_slot(struct controller *ctrl)
 
 static int __pciehp_disable_slot(struct controller *ctrl, bool safe_removal)
 {
+	struct pci_bus *parent = ctrl->pcie->port->subordinate;
 	u8 getstatus = 0;
 	int ret;
+	bool empty;
 
 	if (POWER_CTRL(ctrl)) {
 		ret = pciehp_get_power_status(ctrl, &getstatus);
 		if (ret)
 			return ret;
 		if (!getstatus) {
-			ctrl_info(ctrl, "Slot(%s): Already disabled\n",
-				  slot_name(ctrl));
-			return -EINVAL;
+			/*
+			 * Power Controller Control only reflects the last
+			 * write, so devices may still be enumerated below a
+			 * slot that reads off.  Remove them nonetheless.
+			 */
+			down_read(&pci_bus_sem);
+			empty = list_empty(&parent->devices);
+			up_read(&pci_bus_sem);
+			if (empty) {
+				ctrl_info(ctrl, "Slot(%s): Already disabled\n",
+					  slot_name(ctrl));
+				return -EINVAL;
+			}
 		}
 	}
 
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

