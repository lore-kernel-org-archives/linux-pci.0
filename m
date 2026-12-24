Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104990;
	b=3Zw/cWJyQHaeur2fAMuTLIhL2I8inPbDcQ7y39MLvDz0SGESNxH5DFIJt/dlVzF4gAsq
	 BQ5XwiT6CBKSA1R8y9vI/IHfvZygzHAp2cN685ddgTrwWv3SSaul+9Rvr9UR3/C3gS5lo
	 Xs82dx7p2BwRscbega/fbpfC/JEQZO+fxuFZby0UP5DPJ0AkriZuvRVv3lp93AcS245mF
	 BuRBjqEVMbSSJTo71PAk46LegWsABYiXM6wli4sZp+BUhlaEHjtSvFEWxaTFkuUQcck47
	 Xj9r+VOb3WeoAXE0wYw0MtCkLNNs7D5DH+dvo1nY4lmVIgemMf3M+c5Vl3ZMnhb9HqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104990;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OK0SOgv1mnkiYwNdpp991H87e3kteZqnX8bCgb8CDg4=;
	b=VI1YTUvB5ulcYxc2ljG228D/kLREXEkTt2DP6M7QWCdDpWeqO/ZeTD6jqwbtHjDpXDZ/
	 VTt8DcyRjaRo+wkUt8+nBBrATqfOteZ1EhpIV+JlRjA60xwoV5P1xOEGNHLmDgc5/J3gw
	 UG0mVKanhq2iM7h6ayYbF7L4MttxJKd+5ulslkHbxDwQ1WqG6buJ3AgOS0cKYQf/drxGy
	 pfssTKRhtoMnCbJ0roqY5gvx4oDMEZzy2j4M06QW7Q0araJMLH7lM1GWRqs8N/PKO8X3x
	 mXfHQP/he/5PtQSwBl+zP5EgaxVnRVgAgmZqDDv0NiRXJROfrCfpdJ6H48uybz7Mz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hieco.com.cn;
	spf=pass smtp.mailfrom=hieco.com.cn;
	arc=none smtp.remote-ip=115.124.28.121
Received: from out28-121.mail.aliyun.com (out28-121.mail.aliyun.com [115.124.28.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87105606A31F;
	Thu, 24 Dec 2026 09:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87105606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hieco.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hieco.com.cn
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1039481|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.272661-0.000916451-0.726423;FP=8136457379291164158|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=zhangzihao@hieco.com.cn;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kV5xlBN_1798104976;
Received: from localhost.localdomain(mailfrom:zhangzihao@hieco.com.cn fp:SMTPD_---.kV5xlBN_1798104976 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 17:36:21 +0800
From: Mouse Zhang <zhangzihao@hieco.com.cn>
To: bhelgaas@google.com,
	rafael@kernel.org
Cc: lenb@kernel.org,
	liuj97@gmail.com,
	yinghai@kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	tingyin.duan@gmail.com
Subject: [PATCH 0/2] PCI: acpiphp: Handle PCI _ADR values that cover all functions
Date: Thu, 24 Dec 2026 17:36:09 +0800
Message-Id: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
X-Mailer: git-send-email 2.39.3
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

ACPI v6.6, Section 6.1.1, Table 6.2 specifies that a PCI _ADR
Function Number of 0xffff refers to all functions of a device.
However, acpiphp passes this value directly to PCI_DEVFN(),
which masks the function number to three bits, causing an
unintended configuration space access to function 7.
On affected devices, the PCIe Device Status register of
function 0 reads 0x000c after boot, with both Fatal Error
Detected and Unsupported Request Detected set.

On a system with a single-function PCIe storage controller
[1000:10e2], the ACPI object has _ADR 0x0000ffff and no _STA.
The baseline and patched kernels were built with the same
.config and booted with the same kernel command line.

                                  Baseline             Patched
  Device Status                     0x000c              0x0000
  AER UESta                     0x00100000          0x00000000
  AER UEMsk                     0x00100000          0x00100000
  AER UESvrt                    0x005f2030          0x005f2030

To check whether the fix also eliminated the probe of function 7,
we traced PCI configuration reads during boot in QEMU.

With the same ACPI slot description and a single-function e1000e
endpoint, the baseline kernel issued one configuration read to
function 7 during boot.

  pci_cfg_read empty 01:00.7 @0x0 -> 0xffffffff

The trace from the patched kernel was identical except for
the absence of this read.

Patch 1 preserves the full 16-bit _ADR function number so that
acpiphp can recognize the wildcard both at boot and during
runtime slot checks.
Patch 2 matches a wildcard _ADR against each eligible bridge
in the slot so that resources can be reserved for hotplug.

Mouse Zhang (2):
  PCI: acpiphp: Avoid probing function 7 for a wildcard _ADR
  PCI: acpiphp: Match bridges covered by a wildcard _ADR

 drivers/pci/hotplug/acpiphp.h      |  3 +-
 drivers/pci/hotplug/acpiphp_glue.c | 85 ++++++++++++++++++++++++------
 2 files changed, 72 insertions(+), 16 deletions(-)


base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.39.3

