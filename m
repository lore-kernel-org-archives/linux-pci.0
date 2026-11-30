Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020589;
	b=x6bxMH1tvQE200g5udD6E4uEVcg/IG1oAHpKQmWqxOF4P/KTv7CIOoPreYZ0/5gwKbAT
	 nzwtk4GryRLCD/qIRphRNGySMpg3HvOQBq8azd7GkcDMBwA1KNMTAg7Z/1Fqy8HQ+4SA4
	 KezxVzt8i3Z/1ATAc27oVDxu5r+5/3ROveUbpn5mq5+XqH115OQ/jru7u1bVlV63q4PVy
	 uD+28iskSqluj6NsG8LcKI+ByhPBWW4Yyg3CXeSzNLHY+LCfuVvs0PKLr0n0GrTWcQuJF
	 SSCLOk6wmYmjhl8Pbs//A8/GSfKSoqxvGMUBEazvABYXouK3y3bw+ghco4IIOD/WYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2tNdEmf8xIs7oa0sQeL2Xv+WGUIGMINppK3Xjkx/YB4=;
	b=1WXda1KhXGoeLk3ICHSjQ84qSUVOVXihjGRFpEJCwsiqUCvBd5Ot5Mg0sMORy8NHM9ke
	 5FXA6nIdMRPGyQ8y7NVI5XepGXPIfo7YdCXmNrqwBLquCUbQkfg6xXgmWtCwVqZkDMbYL
	 1td7J70CczH00X2ZQcJTax7iRGyf5lrnwBOHNtmWfLkUQKPMAVFCRlHVeO+yvUD7eHtqw
	 U6M5/UJqIMcS2gmPnP9ju9qnh6zK4oK4LdvVgD3mPOBPiAHdtOhRjph3Bo13VYf+qTb3I
	 X/3wD1Maqb8aobi+QlumWWd2Ju75XLftZkUAZd1wgWU6RwitmBBSEq+W2DoICJEf+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIIOwaJw;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B10606A327
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 06:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B10606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIIOwaJw
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0414c1062so59407665ad.2
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 22:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020588; x=1796625388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tNdEmf8xIs7oa0sQeL2Xv+WGUIGMINppK3Xjkx/YB4=;
        b=xIIOwaJwN5e3HzOjdqCd71Q+04SMUMBNgguLenqJNwbH0Jp7LnkJseLUuQvso+pVgU
         SsEFH+HFumdQ7yq3z2zWzLUutx4DSK49n9FC68IEJ0Twr5NqDBBlabiTwg5kEfi/EqxS
         cosyjHtZLp25OHBczMeBGn9//xLEnnR6dGZCmekJZ0uuA9hQhLR1wxoh87kUcdpo/ReI
         18L6nrUKN8UGQsck28auFP8DxvL63ggmiOpavN7fnhoHDy35TfrReUkMybH26psNqBUZ
         n0W2gH3DXFEmJFHkHbX+AXYXIACnn/dL62hDoT3V+RrYfppcaEm8UDR2I31MiqLVl2Uz
         BKzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020588; x=1796625388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tNdEmf8xIs7oa0sQeL2Xv+WGUIGMINppK3Xjkx/YB4=;
        b=tUYJOyKgx/p6KHIhuvXKHMK4wxZ/8TsEhcG/afZiELM2eOufGZO4z02HPfrY/3K3Ok
         iszt28s5u6SQ1s214duuFr+40eZO6gEaVsvm6gp7De05gdE8KL+ZuLS1eksZgIS116wS
         Z4egdjnd5qOY4ckRPUQ00UUoQx0hIg2Q2i2l2BPAs2DohXnLBViUoz0azoRDV/BLK9ZL
         XEBrFLEPbFeaDfFhMnQHCscp7VSHHCE1injFdQ5Z9x5FMU5PbCJs0RQ1CE570W6ZmmE5
         wHpRTgNQaqH2zqeKQI8ER+4apsyRgu4Ew2XI6OISf/XlH0kNyqu1/gIgCtFnDwmRQg5J
         1C3A==
X-Forwarded-Encrypted: i=1; AL+hErH4G0xXNit8CzxRB+bUs41uCuIvcOkTE0xmPb1fFnnveMty55m8wHxaIITcqDUc6fqa82wKKfoUvzk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SXmf2bTmP3fZQvG9Fm9/z9OK4jPz0upMjjd6GdpkLsTkX4oZj
	vJQtWWNkBE/q8Qm1Ojy8dTHrHcLr3WkQgtaoU52zkv7MvW2baKZaIE8O
X-Gm-Gg: AZFdTZcRZKql5IUEKfJgtorwy/IbTPnPJ319PbdYuR4paEobhb+902St+RqaX2whRaL
	EAsoqqTv3O9MaaXIogYWsyctsJBoQynSIkTSBcDOoHXsSE4b38uRTD5Tv88iDB5My9tWW6QpYYE
	wEKHGa4jovREJeCC00Y4WRQjg9fHKU/T6pMR6adToz5I6q+KSQefgg2UNknK6FN7FNsePSW4oS6
	29Sntmt2Tf7+2+Y6sTna7+8V3nXkW7D+rJ7NDwDWFOgjJ8lDUxI8k6V9UQCyQtqcaOlLSNRyHUc
	n6Li5AfekIi2nrDAlI8bNFTZT3OOORXeKSg0b/ooaybQQAmNSuT9Q478D0QInszz5Z+b/RqNsiA
	MLiO18jJSRuqIxQmwoN2MEgbMZ67JXNcBrIbucDrEtLbIOjloZtK7qnse4+006VcOGBzC5rMMDK
	InNcK4TA1Bn9q5tp6NN0qgr/8FgYXU8jq8iwqOeCa739XXauKeVDvzjvankFJ/+E0ueu+Io+CGZ
	ucaZ0H3uDrna6iC1FRpk/wm49CUxzmr8qaSlmYOZnxr2BLQr6KeeqvP9F/vPHsLLtW7fl9BZazF
	mPpd2xX/739tg/xuctOpGFECvvg=
X-Received: by 2002:a17:903:b0e:b0:2ef:f9a6:1e5f with SMTP id d9443c01a7336-2f03f144747mr304774725ad.27.1796020588198;
        Sun, 29 Nov 2026 22:36:28 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm160816995ad.63.2026.11.29.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:27 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 0/8] phy: core: Add phy bulk helpers support
Date: Mon, 30 Nov 2026 14:35:59 +0800
Message-ID: <20261130063607.294823-1-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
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

As discussed in [1], some drivers may do not care the difference between
phys. Instead, they only need to treat them as a group and operate them
together. This means a bulk operation is needed.

Add some bulk helper functions for phy core by referencing the design of
clock/reset subsystem. This can relieve the driver owners' life who needs
to handle many phys, as well as each phy error reporting.

The example consumer driver is at [2], with the following function used:
- phy_bulk_init
- phy_bulk_exit
- phy_bulk_power_on
- phy_bulk_power_off
- devm_of_phy_bulk_get_all
The devm_phy_bulk_get_all() is also added as a simple wrapper of
devm_of_phy_bulk_get_all().

This patch set also includes another two porting for cadence PCIe driver,
and the the IMX SATA driver, as I have the document of these two device
so I can verify the PHY timing requirement. However, since I have no real
board, the driver is not well tested. Only the Specemit K3 PCIe driver
[2] is tested with this patch set.

Note:
1. The patch still uses -EOPNOTSUPP for dummy blob. Instead, I send
   a new patch [3] for fixing the left function.
2. libahci_platform.c is not ported, as its getter require additional
   check on the DT so it can no be handled by a simple bulk get.

[1] https://lore.kernel.org/linux-pci/ak9KzNFF26B0Kttz@ashevche-desk.local/
[2] https://lore.kernel.org/linux-pci/20261125041523.242588-1-inochiama@gmail.com/
[3] https://lore.kernel.org/linux-phy/20260929084739.467082-1-inochiama@gmail.com/

Changed from v5:
- https://lore.kernel.org/linux-phy/20261125043639.249525-1-inochiama@gmail.com/
1. Apply Vladimir's tag to patch 6,7,8
2. Add test state in the cover letter
patch 4:
1. Move affected function to patch 5 to fix compile warning.
patch 6:
1. Fix wrong spell.
patch 7:
1. Fix spell error at title
patch 8:
1. Remove unneed error information in imx8_sata_probe().
2. Add comment for why this change is possible.

Changed from v4:
- https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
1. rebased to v7.4-rc1
2. Apply Andy's tag to patch 1, 2.
patch 3:
1. Add this patch as Andy's request for simpler bulk api handling.
patch 4:
1. Add reversed recovery operation in phy bulk operator APIs like the
   reset subsystem.
2. Use int instead unsigned int to simplifiy the error check.
3. Fix wrong error handling in phy_bulk_get()
4. Fix document of the existed bulk API.
patch 5:
1. Remove unnecessary num_phys and device node check in the bulk getter
   API. Now it expects user will give a valid input.
2. Add devm_phy_bulk_get() and related helper function
3. Add devm_phy_bulk_put_all() for future porting
4. Make all dummy handler follows the same semantics in other subsystem.
patch 6:
1. Add missing doc of the all function
patch 7,8:
1. Add these two patches as an example for phy bulk API.

Changed from v3:
- https://lore.kernel.org/linux-phy/20260923023304.78428-1-inochiama@gmail.com/
patch 5:
1. Fix spell error in the document.

Changed from v2:
- https://lore.kernel.org/linux-phy/20260904083709.425893-1-inochiama@gmail.com/
patch 1:
1. Add Andy's tag
2. Update comment for phy_add_device_link
patch 2:
1. Add Andy's tag
2. Update comment for changed function
patch 3:
1. Remove all unused function and make the dependency as static things.
2. Update comments for struct phy_bulk_data and left functions
patch 4:
1. Remove all unused function and make the dependency as static things.
patch 5:
1. Add phy document for these newly added apis.

Changed from v1:
- https://lore.kernel.org/linux-phy/20260831025319.94886-1-inochiama@gmail.com/
patch 1:
1. Update document.
patch 2:
1. Fix document format.
2. Fix several document description.
patch 3:
1. Split into two patches: one for non devm helpers, one for devm helpers.
2. All the bulk helper now use unsigned int for counts.
3. Fix multiple the while loop statement.
4. Rename of_phy_get_parent_count() to of_phy_get_count().
5. Fix some 80 line function problems.
6. Use PTR_ERR_OR_ZERO() to simplify the error handle.
7. Fix zero value in the document
8. Use two separate release function for devm helpers.

Inochi Amaoto (8):
  phy: core: Add common helper to add phy phandle device link
  phy: core: Add common helper for get phy phandle by index
  phy: core: Make phy_put() ignore NULL and error pointers
  phy: core: Add phy bulk data helper functions
  phy: core: Add managed phy bulk data helper functions
  doc: phy: Document some bulk helper functions
  PCI: cadence: Use phy bulk data api to simplify the logic
  ata: ahci_imx: Use bulk PHY APIs for calibration PHYs

 Documentation/driver-api/phy/phy.rst          |  40 ++
 drivers/ata/ahci_imx.c                        |  54 +-
 drivers/pci/controller/cadence/pcie-cadence.c |  62 +-
 drivers/pci/controller/cadence/pcie-cadence.h |   2 +-
 drivers/phy/phy-core.c                        | 546 ++++++++++++++++--
 include/linux/phy/phy.h                       |  69 +++
 6 files changed, 644 insertions(+), 129 deletions(-)

--
2.56.1

